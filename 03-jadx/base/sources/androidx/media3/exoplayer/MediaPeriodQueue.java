package androidx.media3.exoplayer;

import android.util.Pair;
import androidx.media3.common.Timeline;
import androidx.media3.common.util.HandlerWrapper;
import androidx.media3.exoplayer.analytics.AnalyticsCollector;
import androidx.media3.exoplayer.source.MediaPeriod;
import androidx.media3.exoplayer.source.MediaSource;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableList;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;

/* JADX INFO: loaded from: classes6.dex */
final class MediaPeriodQueue {
    public static final long INITIAL_RENDERER_POSITION_OFFSET_US = 1000000000000L;
    private static final int MAXIMUM_BUFFER_AHEAD_PERIODS = 100;
    private static final long MAX_EFFECTIVE_START_POSITION_DIFF_WITH_PROJECTION_US = 5000000;
    static final int UPDATE_PERIOD_QUEUE_ALTERED_PREWARMING_PERIOD = 2;
    static final int UPDATE_PERIOD_QUEUE_ALTERED_READING_PERIOD = 1;
    private final AnalyticsCollector analyticsCollector;
    private final HandlerWrapper analyticsCollectorHandler;
    private int length;
    private MediaPeriodHolder loading;
    private final MediaPeriodHolder.Factory mediaPeriodHolderFactory;
    private long nextWindowSequenceNumber;
    private Object oldFrontPeriodUid;
    private long oldFrontPeriodWindowSequenceNumber;
    private MediaPeriodHolder playing;
    private ExoPlayer.PreloadConfiguration preloadConfiguration;
    private MediaPeriodHolder preloading;
    private final MediaPeriodHolder[] prewarmingPeriods;
    private final MediaPeriodHolder[] readingPeriods;
    private int repeatMode;
    private boolean shuffleModeEnabled;
    private final Timeline.Period period = new Timeline.Period();
    private final Timeline.Window window = new Timeline.Window();
    private List<MediaPeriodHolder> preloadPriorityList = new ArrayList();

    static boolean areDurationsCompatible(long j, long j2) {
        return j == -9223372036854775807L || j == j2;
    }

    public MediaPeriodQueue(AnalyticsCollector analyticsCollector, HandlerWrapper handlerWrapper, MediaPeriodHolder.Factory factory, ExoPlayer.PreloadConfiguration preloadConfiguration, int i) {
        this.analyticsCollector = analyticsCollector;
        this.analyticsCollectorHandler = handlerWrapper;
        this.mediaPeriodHolderFactory = factory;
        this.preloadConfiguration = preloadConfiguration;
        this.readingPeriods = new MediaPeriodHolder[i];
        this.prewarmingPeriods = new MediaPeriodHolder[i];
    }

    public int updateRepeatMode(Timeline timeline, int i) {
        this.repeatMode = i;
        return updateForPlaybackModeChange(timeline);
    }

    public int updateShuffleModeEnabled(Timeline timeline, boolean z) {
        this.shuffleModeEnabled = z;
        return updateForPlaybackModeChange(timeline);
    }

    public void updatePreloadConfiguration(Timeline timeline, ExoPlayer.PreloadConfiguration preloadConfiguration) {
        this.preloadConfiguration = preloadConfiguration;
        invalidatePreloadPool(timeline);
    }

    public boolean isLoading(MediaPeriod mediaPeriod) {
        MediaPeriodHolder mediaPeriodHolder = this.loading;
        return mediaPeriodHolder != null && mediaPeriodHolder.mediaPeriod == mediaPeriod;
    }

    public boolean isPreloading(MediaPeriod mediaPeriod) {
        MediaPeriodHolder mediaPeriodHolder = this.preloading;
        return mediaPeriodHolder != null && mediaPeriodHolder.mediaPeriod == mediaPeriod;
    }

    public void reevaluateBuffer(long j) {
        MediaPeriodHolder mediaPeriodHolder = this.loading;
        if (mediaPeriodHolder != null) {
            mediaPeriodHolder.reevaluateBuffer(j);
        }
    }

    public boolean shouldLoadNextMediaPeriod() {
        MediaPeriodHolder mediaPeriodHolder = this.loading;
        if (mediaPeriodHolder != null) {
            return !mediaPeriodHolder.info.isFinal && this.loading.isFullyBuffered() && this.loading.info.durationUs != -9223372036854775807L && this.length < 100;
        }
        return true;
    }

    public MediaPeriodInfo getNextMediaPeriodInfo(long j, PlaybackInfo playbackInfo) {
        if (this.loading == null) {
            return getFirstMediaPeriodInfo(playbackInfo);
        }
        return getFollowingMediaPeriodInfo(playbackInfo.timeline, this.loading, j);
    }

    public MediaPeriodHolder enqueueNextMediaPeriodHolder(MediaPeriodInfo mediaPeriodInfo) {
        MediaPeriodHolder mediaPeriodHolder = this.loading;
        long rendererOffset = mediaPeriodHolder == null ? INITIAL_RENDERER_POSITION_OFFSET_US : (mediaPeriodHolder.getRendererOffset() + this.loading.info.durationUs) - mediaPeriodInfo.startPositionUs;
        MediaPeriodHolder mediaPeriodHolderRemovePreloadedMediaPeriodHolder = removePreloadedMediaPeriodHolder(mediaPeriodInfo);
        if (mediaPeriodHolderRemovePreloadedMediaPeriodHolder == null) {
            mediaPeriodHolderRemovePreloadedMediaPeriodHolder = this.mediaPeriodHolderFactory.create(mediaPeriodInfo, rendererOffset);
        } else {
            mediaPeriodHolderRemovePreloadedMediaPeriodHolder.info = mediaPeriodInfo;
            mediaPeriodHolderRemovePreloadedMediaPeriodHolder.setRendererOffset(rendererOffset);
        }
        MediaPeriodHolder mediaPeriodHolder2 = this.loading;
        if (mediaPeriodHolder2 != null) {
            mediaPeriodHolder2.setNext(mediaPeriodHolderRemovePreloadedMediaPeriodHolder);
        } else {
            this.playing = mediaPeriodHolderRemovePreloadedMediaPeriodHolder;
            Arrays.fill(this.readingPeriods, mediaPeriodHolderRemovePreloadedMediaPeriodHolder);
            Arrays.fill(this.prewarmingPeriods, mediaPeriodHolderRemovePreloadedMediaPeriodHolder);
        }
        this.oldFrontPeriodUid = null;
        this.loading = mediaPeriodHolderRemovePreloadedMediaPeriodHolder;
        this.length++;
        notifyQueueUpdate();
        return mediaPeriodHolderRemovePreloadedMediaPeriodHolder;
    }

    public void invalidatePreloadPool(Timeline timeline) {
        MediaPeriodHolder mediaPeriodHolder;
        if (this.preloadConfiguration.targetPreloadDurationUs == -9223372036854775807L || (mediaPeriodHolder = this.loading) == null) {
            releasePreloadPool();
            return;
        }
        ArrayList arrayList = new ArrayList();
        Pair<Object, Long> defaultPeriodPositionOfNextWindow = getDefaultPeriodPositionOfNextWindow(timeline, mediaPeriodHolder.info.id.periodUid);
        if (defaultPeriodPositionOfNextWindow != null && !timeline.getWindow(timeline.getPeriodByUid(defaultPeriodPositionOfNextWindow.first, this.period).windowIndex, this.window).isLive()) {
            long jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods = resolvePeriodUidToWindowSequenceNumberInPreloadPeriods(defaultPeriodPositionOfNextWindow.first);
            if (jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods == -1) {
                jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods = this.nextWindowSequenceNumber;
                this.nextWindowSequenceNumber = 1 + jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods;
            }
            MediaPeriodInfo mediaPeriodInfoForPeriodPosition = getMediaPeriodInfoForPeriodPosition(timeline, defaultPeriodPositionOfNextWindow.first, ((Long) defaultPeriodPositionOfNextWindow.second).longValue(), jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods);
            MediaPeriodHolder mediaPeriodHolderRemovePreloadedMediaPeriodHolder = removePreloadedMediaPeriodHolder(mediaPeriodInfoForPeriodPosition);
            if (mediaPeriodHolderRemovePreloadedMediaPeriodHolder == null) {
                mediaPeriodHolderRemovePreloadedMediaPeriodHolder = this.mediaPeriodHolderFactory.create(mediaPeriodInfoForPeriodPosition, (mediaPeriodHolder.getRendererOffset() + mediaPeriodHolder.info.durationUs) - mediaPeriodInfoForPeriodPosition.startPositionUs);
            }
            arrayList.add(mediaPeriodHolderRemovePreloadedMediaPeriodHolder);
        }
        releaseAndResetPreloadPriorityList(arrayList);
    }

    public void releasePreloadPool() {
        if (this.preloadPriorityList.isEmpty()) {
            return;
        }
        releaseAndResetPreloadPriorityList(new ArrayList());
    }

    private MediaPeriodHolder removePreloadedMediaPeriodHolder(MediaPeriodInfo mediaPeriodInfo) {
        for (int i = 0; i < this.preloadPriorityList.size(); i++) {
            if (this.preloadPriorityList.get(i).canBeUsedForMediaPeriodInfo(mediaPeriodInfo)) {
                return this.preloadPriorityList.remove(i);
            }
        }
        return null;
    }

    private void releaseAndResetPreloadPriorityList(List<MediaPeriodHolder> list) {
        for (int i = 0; i < this.preloadPriorityList.size(); i++) {
            this.preloadPriorityList.get(i).release();
        }
        this.preloadPriorityList = list;
        this.preloading = null;
        maybeUpdatePreloadMediaPeriodHolder();
    }

    private MediaPeriodInfo getMediaPeriodInfoForPeriodPosition(Timeline timeline, Object obj, long j, long j2) {
        MediaSource.MediaPeriodId mediaPeriodIdResolveMediaPeriodIdForAds = resolveMediaPeriodIdForAds(timeline, obj, j, j2, this.window, this.period);
        if (mediaPeriodIdResolveMediaPeriodIdForAds.isAd()) {
            return getMediaPeriodInfoForAd(timeline, mediaPeriodIdResolveMediaPeriodIdForAds.periodUid, mediaPeriodIdResolveMediaPeriodIdForAds.adGroupIndex, mediaPeriodIdResolveMediaPeriodIdForAds.adIndexInAdGroup, j, mediaPeriodIdResolveMediaPeriodIdForAds.windowSequenceNumber);
        }
        return getMediaPeriodInfoForContent(timeline, mediaPeriodIdResolveMediaPeriodIdForAds.periodUid, j, -9223372036854775807L, -9223372036854775807L, mediaPeriodIdResolveMediaPeriodIdForAds.windowSequenceNumber);
    }

    private Pair<Object, Long> getDefaultPeriodPositionOfNextWindow(Timeline timeline, Object obj) {
        int nextWindowIndex = timeline.getNextWindowIndex(timeline.getPeriodByUid(obj, this.period).windowIndex, this.repeatMode, this.shuffleModeEnabled);
        if (nextWindowIndex != -1) {
            return timeline.getPeriodPositionUs(this.window, this.period, nextWindowIndex, -9223372036854775807L);
        }
        return null;
    }

    public MediaPeriodHolder getLoadingPeriod() {
        return this.loading;
    }

    public MediaPeriodHolder getPreloadingPeriod() {
        return this.preloading;
    }

    public MediaPeriodHolder getPlayingPeriod() {
        return this.playing;
    }

    public MediaPeriodHolder getReadingPeriod(int i) {
        return this.readingPeriods[i];
    }

    public MediaPeriodHolder getEarliestReadingPeriod() {
        MediaPeriodHolder next = this.playing;
        loop0: while (next != null) {
            for (MediaPeriodHolder mediaPeriodHolder : this.readingPeriods) {
                if (next.equals(mediaPeriodHolder)) {
                    break loop0;
                }
            }
            next = next.getNext();
        }
        return next;
    }

    public MediaPeriodHolder getLatestReadingPeriod() {
        MediaPeriodHolder[] mediaPeriodHolderArr = this.readingPeriods;
        if (mediaPeriodHolderArr.length == 0) {
            return null;
        }
        MediaPeriodHolder mediaPeriodHolder = mediaPeriodHolderArr[0];
        for (MediaPeriodHolder next = this.playing; next != null; next = next.getNext()) {
            for (MediaPeriodHolder mediaPeriodHolder2 : this.readingPeriods) {
                if (next.equals(mediaPeriodHolder2)) {
                    mediaPeriodHolder = next;
                    break;
                }
            }
        }
        return mediaPeriodHolder;
    }

    public MediaPeriodHolder getPrewarmingPeriod(int i) {
        return this.prewarmingPeriods[i];
    }

    public MediaPeriodHolder getEarliestPrewarmingPeriod() {
        MediaPeriodHolder next = this.playing;
        loop0: while (next != null) {
            for (MediaPeriodHolder mediaPeriodHolder : this.prewarmingPeriods) {
                if (next.equals(mediaPeriodHolder)) {
                    break loop0;
                }
            }
            next = next.getNext();
        }
        return next;
    }

    public MediaPeriodHolder advanceReadingPeriod() {
        int i = 0;
        while (true) {
            MediaPeriodHolder[] mediaPeriodHolderArr = this.readingPeriods;
            if (i < mediaPeriodHolderArr.length) {
                advanceReadingPeriod(i);
                i++;
            } else {
                return (MediaPeriodHolder) Preconditions.checkNotNull(mediaPeriodHolderArr[0]);
            }
        }
    }

    public MediaPeriodHolder advanceReadingPeriod(int i) {
        if (Objects.equals(this.prewarmingPeriods[i], this.readingPeriods[i])) {
            this.prewarmingPeriods[i] = ((MediaPeriodHolder) Preconditions.checkNotNull(this.readingPeriods[i])).getNext();
        }
        MediaPeriodHolder[] mediaPeriodHolderArr = this.readingPeriods;
        mediaPeriodHolderArr[i] = ((MediaPeriodHolder) Preconditions.checkNotNull(mediaPeriodHolderArr[i])).getNext();
        notifyQueueUpdate();
        return (MediaPeriodHolder) Preconditions.checkNotNull(this.readingPeriods[i]);
    }

    public void advancePrewarmingPeriod() {
        for (int i = 0; i < this.prewarmingPeriods.length; i++) {
            advancePrewarmingPeriod(i);
        }
    }

    public void advancePrewarmingPeriod(int i) {
        MediaPeriodHolder[] mediaPeriodHolderArr = this.prewarmingPeriods;
        mediaPeriodHolderArr[i] = ((MediaPeriodHolder) Preconditions.checkNotNull(mediaPeriodHolderArr[i])).getNext();
        notifyQueueUpdate();
    }

    public MediaPeriodHolder advancePlayingPeriod() {
        if (this.playing == null) {
            return null;
        }
        updateReadingMatchingPlayingPeriod();
        updatePrewarmingMatchingPlayingPeriod();
        Preconditions.checkNotNull(this.playing);
        this.playing.release();
        int i = this.length - 1;
        this.length = i;
        if (i == 0) {
            this.loading = null;
            this.oldFrontPeriodUid = this.playing.uid;
            this.oldFrontPeriodWindowSequenceNumber = this.playing.info.id.windowSequenceNumber;
        }
        this.playing = this.playing.getNext();
        notifyQueueUpdate();
        return this.playing;
    }

    private void updateReadingMatchingPlayingPeriod() {
        Preconditions.checkNotNull(this.playing);
        int i = 0;
        while (true) {
            MediaPeriodHolder[] mediaPeriodHolderArr = this.readingPeriods;
            if (i >= mediaPeriodHolderArr.length) {
                return;
            }
            if (this.playing.equals(mediaPeriodHolderArr[i])) {
                this.readingPeriods[i] = this.playing.getNext();
            }
            i++;
        }
    }

    private void updatePrewarmingMatchingPlayingPeriod() {
        Preconditions.checkNotNull(this.playing);
        int i = 0;
        while (true) {
            MediaPeriodHolder[] mediaPeriodHolderArr = this.prewarmingPeriods;
            if (i >= mediaPeriodHolderArr.length) {
                return;
            }
            if (this.playing.equals(mediaPeriodHolderArr[i])) {
                this.prewarmingPeriods[i] = this.playing.getNext();
            }
            i++;
        }
    }

    public int removeAfter(MediaPeriodHolder mediaPeriodHolder) {
        Preconditions.checkNotNull(mediaPeriodHolder);
        if (mediaPeriodHolder.equals(this.loading)) {
            return 0;
        }
        this.loading = mediaPeriodHolder;
        int i = 0;
        while (mediaPeriodHolder.getNext() != null) {
            mediaPeriodHolder = (MediaPeriodHolder) Preconditions.checkNotNull(mediaPeriodHolder.getNext());
            int i2 = 0;
            while (true) {
                MediaPeriodHolder[] mediaPeriodHolderArr = this.readingPeriods;
                if (i2 >= mediaPeriodHolderArr.length) {
                    break;
                }
                if (mediaPeriodHolder.equals(mediaPeriodHolderArr[i2])) {
                    MediaPeriodHolder[] mediaPeriodHolderArr2 = this.readingPeriods;
                    MediaPeriodHolder mediaPeriodHolder2 = this.playing;
                    mediaPeriodHolderArr2[i2] = mediaPeriodHolder2;
                    this.prewarmingPeriods[i2] = mediaPeriodHolder2;
                    i = 3;
                }
                i2++;
            }
            int i3 = 0;
            while (true) {
                MediaPeriodHolder[] mediaPeriodHolderArr3 = this.prewarmingPeriods;
                if (i3 < mediaPeriodHolderArr3.length) {
                    if (mediaPeriodHolder.equals(mediaPeriodHolderArr3[i3])) {
                        this.prewarmingPeriods[i3] = this.readingPeriods[i3];
                        i |= 2;
                    }
                    i3++;
                }
            }
            mediaPeriodHolder.release();
            this.length--;
        }
        ((MediaPeriodHolder) Preconditions.checkNotNull(this.loading)).setNext(null);
        notifyQueueUpdate();
        return i;
    }

    public void maybeUpdatePreloadMediaPeriodHolder() {
        MediaPeriodHolder mediaPeriodHolder = this.preloading;
        if (mediaPeriodHolder == null || mediaPeriodHolder.isFullyPreloaded()) {
            this.preloading = null;
            for (int i = 0; i < this.preloadPriorityList.size(); i++) {
                MediaPeriodHolder mediaPeriodHolder2 = this.preloadPriorityList.get(i);
                if (!mediaPeriodHolder2.isFullyPreloaded()) {
                    this.preloading = mediaPeriodHolder2;
                    return;
                }
            }
        }
    }

    public MediaPeriodHolder getPreloadHolderByMediaPeriod(MediaPeriod mediaPeriod) {
        for (int i = 0; i < this.preloadPriorityList.size(); i++) {
            MediaPeriodHolder mediaPeriodHolder = this.preloadPriorityList.get(i);
            if (mediaPeriodHolder.mediaPeriod == mediaPeriod) {
                return mediaPeriodHolder;
            }
        }
        return null;
    }

    public void clear() {
        if (this.length == 0) {
            return;
        }
        MediaPeriodHolder next = (MediaPeriodHolder) Preconditions.checkNotNull(this.playing);
        this.oldFrontPeriodUid = next.uid;
        this.oldFrontPeriodWindowSequenceNumber = next.info.id.windowSequenceNumber;
        while (next != null) {
            next.release();
            next = next.getNext();
        }
        this.playing = null;
        this.loading = null;
        Arrays.fill(this.readingPeriods, (Object) null);
        Arrays.fill(this.prewarmingPeriods, (Object) null);
        this.length = 0;
        notifyQueueUpdate();
    }

    public int updateQueuedPeriods(Timeline timeline, long j, long[] jArr, long[] jArr2) {
        MediaPeriodInfo mediaPeriodInfoCopyWithStartPositionUs;
        MediaPeriodHolder next = this.playing;
        MediaPeriodHolder mediaPeriodHolder = null;
        while (true) {
            MediaPeriodHolder mediaPeriodHolder2 = next;
            int i = 0;
            if (mediaPeriodHolder2 == null) {
                return 0;
            }
            MediaPeriodInfo mediaPeriodInfo = mediaPeriodHolder2.info;
            if (mediaPeriodHolder == null) {
                mediaPeriodInfoCopyWithStartPositionUs = getUpdatedMediaPeriodInfo(timeline, mediaPeriodInfo);
            } else {
                MediaPeriodInfo followingMediaPeriodInfo = getFollowingMediaPeriodInfo(timeline, mediaPeriodHolder, j);
                if (followingMediaPeriodInfo == null || !canKeepMediaPeriodHolder(mediaPeriodInfo, followingMediaPeriodInfo)) {
                    return removeAfter(mediaPeriodHolder);
                }
                mediaPeriodInfoCopyWithStartPositionUs = mediaPeriodInfo.startPositionUs != followingMediaPeriodInfo.startPositionUs ? followingMediaPeriodInfo.copyWithStartPositionUs(mediaPeriodInfo.startPositionUs, mediaPeriodInfo.liveStreamStartPositionProjectionUs) : followingMediaPeriodInfo;
            }
            mediaPeriodHolder2.info = mediaPeriodInfoCopyWithStartPositionUs.copyWithRequestedContentPositionUs(mediaPeriodInfo.requestedContentPositionUs);
            if (mediaPeriodInfo.durationUs != mediaPeriodInfoCopyWithStartPositionUs.durationUs) {
                long rendererTime = mediaPeriodInfoCopyWithStartPositionUs.durationUs == -9223372036854775807L ? Long.MAX_VALUE : mediaPeriodHolder2.toRendererTime(mediaPeriodInfoCopyWithStartPositionUs.durationUs);
                boolean z = !mediaPeriodHolder2.info.isFollowedByTransitionToSameStream && hasAnyRendererReadBeyondDuration(this.readingPeriods, jArr, mediaPeriodHolder2, rendererTime);
                boolean zHasAnyRendererReadBeyondDuration = hasAnyRendererReadBeyondDuration(this.prewarmingPeriods, jArr2, mediaPeriodHolder2, rendererTime);
                int iRemoveAfter = removeAfter(mediaPeriodHolder2);
                if (iRemoveAfter != 0) {
                    return iRemoveAfter;
                }
                if (z && (mediaPeriodInfo.durationUs != -9223372036854775807L || mediaPeriodInfo.id.nextAdGroupIndex != -1)) {
                    i = 1;
                }
                return zHasAnyRendererReadBeyondDuration ? i | 2 : i;
            }
            next = mediaPeriodHolder2.getNext();
            mediaPeriodHolder = mediaPeriodHolder2;
        }
    }

    private boolean hasAnyRendererReadBeyondDuration(MediaPeriodHolder[] mediaPeriodHolderArr, long[] jArr, MediaPeriodHolder mediaPeriodHolder, long j) {
        for (int i = 0; i < mediaPeriodHolderArr.length; i++) {
            MediaPeriodHolder mediaPeriodHolder2 = mediaPeriodHolderArr[i];
            if (mediaPeriodHolder2 != null) {
                if (isPeriodAfter(mediaPeriodHolder2, mediaPeriodHolder)) {
                    return true;
                }
                if (mediaPeriodHolder2.equals(mediaPeriodHolder)) {
                    long j2 = jArr[i];
                    if (j2 == Long.MIN_VALUE || j2 >= j) {
                        return true;
                    }
                } else {
                    continue;
                }
            }
        }
        return false;
    }

    private boolean isPeriodAfter(MediaPeriodHolder mediaPeriodHolder, MediaPeriodHolder mediaPeriodHolder2) {
        for (MediaPeriodHolder next = mediaPeriodHolder2.getNext(); next != null; next = next.getNext()) {
            if (next.equals(mediaPeriodHolder)) {
                return true;
            }
        }
        return false;
    }

    public MediaPeriodInfo getUpdatedMediaPeriodInfo(Timeline timeline, MediaPeriodInfo mediaPeriodInfo) {
        boolean zIsServerSideInsertedAdGroup;
        MediaSource.MediaPeriodId mediaPeriodId = mediaPeriodInfo.id;
        boolean zIsLastInPeriod = isLastInPeriod(mediaPeriodId);
        boolean zIsLastInWindow = isLastInWindow(timeline, mediaPeriodId);
        boolean zIsLastInTimeline = isLastInTimeline(timeline, mediaPeriodId, zIsLastInPeriod);
        long mediaPeriodDuration = getMediaPeriodDuration(timeline, mediaPeriodInfo.id);
        timeline.getPeriodByUid(mediaPeriodInfo.id.periodUid, this.period);
        if (mediaPeriodId.isAd()) {
            zIsServerSideInsertedAdGroup = this.period.isServerSideInsertedAdGroup(mediaPeriodId.adGroupIndex);
        } else {
            zIsServerSideInsertedAdGroup = (mediaPeriodId.nextAdGroupIndex == -1 || !this.period.isServerSideInsertedAdGroup(mediaPeriodId.nextAdGroupIndex) || this.period.isLivePostrollPlaceholder(mediaPeriodId.nextAdGroupIndex)) ? false : true;
        }
        return new MediaPeriodInfo(mediaPeriodId, mediaPeriodInfo.startPositionUs, mediaPeriodInfo.liveStreamStartPositionProjectionUs, mediaPeriodInfo.requestedContentPositionUs, mediaPeriodDuration, zIsServerSideInsertedAdGroup, zIsLastInPeriod, zIsLastInWindow, zIsLastInTimeline);
    }

    public MediaSource.MediaPeriodId resolveMediaPeriodIdForAds(Timeline timeline, Object obj, long j) {
        return resolveMediaPeriodIdForAds(timeline, obj, j, resolvePeriodUidToWindowSequenceNumber(timeline, obj), this.window, this.period);
    }

    private static MediaSource.MediaPeriodId resolveMediaPeriodIdForAds(Timeline timeline, Object obj, long j, long j2, Timeline.Window window, Timeline.Period period) {
        timeline.getPeriodByUid(obj, period);
        timeline.getWindow(period.windowIndex, window);
        for (int indexOfPeriod = timeline.getIndexOfPeriod(obj); isSkippableAdPeriod(period) && indexOfPeriod <= window.lastPeriodIndex; indexOfPeriod++) {
            timeline.getPeriod(indexOfPeriod, period, true);
            obj = Preconditions.checkNotNull(period.uid);
        }
        timeline.getPeriodByUid(obj, period);
        int adGroupIndexForPositionUs = period.getAdGroupIndexForPositionUs(j);
        if (adGroupIndexForPositionUs == -1) {
            return new MediaSource.MediaPeriodId(obj, j2, period.getAdGroupIndexAfterPositionUs(j));
        }
        return new MediaSource.MediaPeriodId(obj, adGroupIndexForPositionUs, period.getFirstAdIndexToPlay(adGroupIndexForPositionUs), j2);
    }

    private static boolean isSkippableAdPeriod(Timeline.Period period) {
        int adGroupCount = period.getAdGroupCount();
        if (adGroupCount != 0 && ((adGroupCount != 1 || !period.isLivePostrollPlaceholder(0)) && period.isServerSideInsertedAdGroup(period.getRemovedAdGroupCount()))) {
            long contentResumeOffsetUs = 0;
            if (period.getAdGroupIndexForPositionUs(0L) == -1) {
                if (period.durationUs == 0) {
                    return true;
                }
                int i = adGroupCount - (period.isLivePostrollPlaceholder(adGroupCount + (-1)) ? 2 : 1);
                for (int i2 = 0; i2 <= i; i2++) {
                    contentResumeOffsetUs += period.getContentResumeOffsetUs(i2);
                }
                if (period.durationUs <= contentResumeOffsetUs) {
                    return true;
                }
            }
        }
        return false;
    }

    public MediaSource.MediaPeriodId resolveMediaPeriodIdForAdsAfterPeriodPositionChange(PlaybackInfo playbackInfo, Timeline timeline, Object obj, long j, boolean z, boolean z2) {
        Object objCheckNotNull = obj;
        long jResolvePeriodUidToWindowSequenceNumber = resolvePeriodUidToWindowSequenceNumber(timeline, objCheckNotNull);
        if (!z && !z2) {
            MediaSource.MediaPeriodId mediaPeriodId = playbackInfo.periodId;
            MediaSource.MediaPeriodId mediaPeriodIdResolveMediaPeriodIdForAds = resolveMediaPeriodIdForAds(timeline, objCheckNotNull, j, jResolvePeriodUidToWindowSequenceNumber, this.window, this.period);
            if (mediaPeriodId.isAd() && mediaPeriodId.equals(mediaPeriodIdResolveMediaPeriodIdForAds)) {
                return mediaPeriodId;
            }
            timeline.getPeriodByUid(objCheckNotNull, this.period);
            return new MediaSource.MediaPeriodId(objCheckNotNull, jResolvePeriodUidToWindowSequenceNumber, this.period.getAdGroupIndexAfterPositionUs(j));
        }
        timeline.getPeriodByUid(objCheckNotNull, this.period);
        timeline.getWindow(this.period.windowIndex, this.window);
        boolean z3 = false;
        for (int indexOfPeriod = timeline.getIndexOfPeriod(obj); indexOfPeriod >= this.window.firstPeriodIndex; indexOfPeriod--) {
            timeline.getPeriod(indexOfPeriod, this.period, true);
            boolean z4 = this.period.getAdGroupCount() > 0;
            z3 |= z4;
            Timeline.Period period = this.period;
            if (period.getAdGroupIndexForPositionUs(period.durationUs) != -1) {
                objCheckNotNull = Preconditions.checkNotNull(this.period.uid);
            }
            if (z3 && (!z4 || this.period.durationUs != 0)) {
                break;
            }
        }
        MediaSource.MediaPeriodId mediaPeriodIdResolveMediaPeriodIdForAds2 = resolveMediaPeriodIdForAds(timeline, objCheckNotNull, j, jResolvePeriodUidToWindowSequenceNumber, this.window, this.period);
        if (mediaPeriodIdResolveMediaPeriodIdForAds2.adGroupIndex != -1 && !z) {
            timeline.getPeriodByUid(mediaPeriodIdResolveMediaPeriodIdForAds2.periodUid, this.period);
            if (this.period.adPlaybackState.getAdGroup(mediaPeriodIdResolveMediaPeriodIdForAds2.adGroupIndex).timeUs != j) {
                return new MediaSource.MediaPeriodId(mediaPeriodIdResolveMediaPeriodIdForAds2.periodUid, mediaPeriodIdResolveMediaPeriodIdForAds2.windowSequenceNumber, this.period.getAdGroupIndexAfterPositionUs(j));
            }
        }
        return mediaPeriodIdResolveMediaPeriodIdForAds2;
    }

    private void notifyQueueUpdate() {
        MediaPeriodHolder mediaPeriodHolder;
        final ImmutableList.Builder builder = ImmutableList.builder();
        for (MediaPeriodHolder next = this.playing; next != null; next = next.getNext()) {
            builder.add(next.info.id);
        }
        MediaPeriodHolder[] mediaPeriodHolderArr = this.readingPeriods;
        final MediaSource.MediaPeriodId mediaPeriodId = (mediaPeriodHolderArr.length == 0 || (mediaPeriodHolder = mediaPeriodHolderArr[0]) == null) ? null : mediaPeriodHolder.info.id;
        this.analyticsCollectorHandler.post(new Runnable() { // from class: androidx.media3.exoplayer.MediaPeriodQueue$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m9599x6b40a91a(builder, mediaPeriodId);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$notifyQueueUpdate$0$androidx-media3-exoplayer-MediaPeriodQueue, reason: not valid java name */
    /* synthetic */ void m9599x6b40a91a(ImmutableList.Builder builder, MediaSource.MediaPeriodId mediaPeriodId) {
        this.analyticsCollector.updateMediaPeriodQueueInfo(builder.build(), mediaPeriodId);
    }

    private long resolvePeriodUidToWindowSequenceNumber(Timeline timeline, Object obj) {
        int indexOfPeriod;
        int i = timeline.getPeriodByUid(obj, this.period).windowIndex;
        Object obj2 = this.oldFrontPeriodUid;
        if (obj2 != null && (indexOfPeriod = timeline.getIndexOfPeriod(obj2)) != -1 && timeline.getPeriod(indexOfPeriod, this.period).windowIndex == i) {
            return this.oldFrontPeriodWindowSequenceNumber;
        }
        for (MediaPeriodHolder next = this.playing; next != null; next = next.getNext()) {
            if (next.uid.equals(obj)) {
                return next.info.id.windowSequenceNumber;
            }
        }
        for (MediaPeriodHolder next2 = this.playing; next2 != null; next2 = next2.getNext()) {
            int indexOfPeriod2 = timeline.getIndexOfPeriod(next2.uid);
            if (indexOfPeriod2 != -1 && timeline.getPeriod(indexOfPeriod2, this.period).windowIndex == i) {
                return next2.info.id.windowSequenceNumber;
            }
        }
        long jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods = resolvePeriodUidToWindowSequenceNumberInPreloadPeriods(obj);
        if (jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods != -1) {
            return jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods;
        }
        long j = this.nextWindowSequenceNumber;
        this.nextWindowSequenceNumber = 1 + j;
        if (this.playing == null) {
            this.oldFrontPeriodUid = obj;
            this.oldFrontPeriodWindowSequenceNumber = j;
        }
        return j;
    }

    private long resolvePeriodUidToWindowSequenceNumberInPreloadPeriods(Object obj) {
        for (int i = 0; i < this.preloadPriorityList.size(); i++) {
            MediaPeriodHolder mediaPeriodHolder = this.preloadPriorityList.get(i);
            if (mediaPeriodHolder.uid.equals(obj)) {
                return mediaPeriodHolder.info.id.windowSequenceNumber;
            }
        }
        return -1L;
    }

    private boolean canKeepMediaPeriodHolder(MediaPeriodInfo mediaPeriodInfo, MediaPeriodInfo mediaPeriodInfo2) {
        if (!mediaPeriodInfo.id.equals(mediaPeriodInfo2.id)) {
            return false;
        }
        if (mediaPeriodInfo.startPositionUs == mediaPeriodInfo2.startPositionUs) {
            return true;
        }
        if (mediaPeriodInfo.liveStreamStartPositionProjectionUs != -9223372036854775807L && mediaPeriodInfo2.liveStreamStartPositionProjectionUs != -9223372036854775807L) {
            if (Math.abs((mediaPeriodInfo2.startPositionUs - mediaPeriodInfo2.liveStreamStartPositionProjectionUs) - (mediaPeriodInfo.startPositionUs - mediaPeriodInfo.liveStreamStartPositionProjectionUs)) < 5000000) {
                return true;
            }
        }
        return false;
    }

    private int updateForPlaybackModeChange(Timeline timeline) {
        Timeline timeline2;
        MediaPeriodHolder next = this.playing;
        if (next == null) {
            return 0;
        }
        int indexOfPeriod = timeline.getIndexOfPeriod(next.uid);
        while (true) {
            timeline2 = timeline;
            indexOfPeriod = timeline2.getNextPeriodIndex(indexOfPeriod, this.period, this.window, this.repeatMode, this.shuffleModeEnabled);
            while (((MediaPeriodHolder) Preconditions.checkNotNull(next)).getNext() != null && !next.info.isLastInTimelinePeriod) {
                next = next.getNext();
            }
            MediaPeriodHolder next2 = next.getNext();
            if (indexOfPeriod == -1 || next2 == null || timeline2.getIndexOfPeriod(next2.uid) != indexOfPeriod) {
                break;
            }
            next = next2;
            timeline = timeline2;
        }
        int iRemoveAfter = removeAfter(next);
        next.info = getUpdatedMediaPeriodInfo(timeline2, next.info);
        return iRemoveAfter;
    }

    private MediaPeriodInfo getFirstMediaPeriodInfo(PlaybackInfo playbackInfo) {
        return getMediaPeriodInfo(playbackInfo.timeline, playbackInfo.periodId, playbackInfo.requestedContentPositionUs, playbackInfo.positionUs, -9223372036854775807L);
    }

    private MediaPeriodInfo getFollowingMediaPeriodInfo(Timeline timeline, MediaPeriodHolder mediaPeriodHolder, long j) {
        MediaPeriodInfo mediaPeriodInfo = mediaPeriodHolder.info;
        long rendererOffset = (mediaPeriodHolder.getRendererOffset() + mediaPeriodInfo.durationUs) - j;
        if (mediaPeriodInfo.isLastInTimelinePeriod) {
            return getFirstMediaPeriodInfoOfNextPeriod(timeline, mediaPeriodHolder, rendererOffset);
        }
        return getFollowingMediaPeriodInfoOfCurrentPeriod(timeline, mediaPeriodHolder, rendererOffset);
    }

    private MediaPeriodInfo getFirstMediaPeriodInfoOfNextPeriod(Timeline timeline, MediaPeriodHolder mediaPeriodHolder, long j) {
        Object obj;
        long j2;
        long j3;
        long j4;
        long j5;
        long j6;
        MediaPeriodInfo mediaPeriodInfo = mediaPeriodHolder.info;
        int nextPeriodIndex = timeline.getNextPeriodIndex(timeline.getIndexOfPeriod(mediaPeriodInfo.id.periodUid), this.period, this.window, this.repeatMode, this.shuffleModeEnabled);
        if (nextPeriodIndex == -1) {
            return null;
        }
        int i = timeline.getPeriod(nextPeriodIndex, this.period, true).windowIndex;
        Object objCheckNotNull = Preconditions.checkNotNull(this.period.uid);
        long j7 = mediaPeriodInfo.id.windowSequenceNumber;
        if (timeline.getWindow(i, this.window).firstPeriodIndex == nextPeriodIndex) {
            long jMax = shouldUseLiveStartPositionProjection(timeline, this.period.windowIndex, this.period.durationUs, this.window) ? Math.max(0L, j) : -9223372036854775807L;
            Pair<Object, Long> periodPositionUs = timeline.getPeriodPositionUs(this.window, this.period, i, -9223372036854775807L, jMax);
            if (periodPositionUs == null) {
                return null;
            }
            Object obj2 = periodPositionUs.first;
            long jLongValue = ((Long) periodPositionUs.second).longValue();
            MediaPeriodHolder next = mediaPeriodHolder.getNext();
            if (next != null && next.uid.equals(obj2)) {
                j7 = next.info.id.windowSequenceNumber;
            } else {
                long jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods = resolvePeriodUidToWindowSequenceNumberInPreloadPeriods(obj2);
                if (jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods == -1) {
                    jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods = this.nextWindowSequenceNumber;
                    this.nextWindowSequenceNumber = 1 + jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods;
                }
                j7 = jResolvePeriodUidToWindowSequenceNumberInPreloadPeriods;
            }
            obj = obj2;
            j2 = jLongValue;
            j3 = -9223372036854775807L;
            j4 = jMax;
        } else {
            obj = objCheckNotNull;
            j2 = 0;
            j3 = 0;
            j4 = -9223372036854775807L;
        }
        MediaSource.MediaPeriodId mediaPeriodIdResolveMediaPeriodIdForAds = resolveMediaPeriodIdForAds(timeline, obj, j2, j7, this.window, this.period);
        if (j3 == -9223372036854775807L || mediaPeriodInfo.requestedContentPositionUs == -9223372036854775807L) {
            j5 = j2;
            j6 = j3;
        } else {
            boolean zHasServerSideInsertedAds = hasServerSideInsertedAds(mediaPeriodInfo.id.periodUid, timeline);
            if (mediaPeriodIdResolveMediaPeriodIdForAds.isAd() && zHasServerSideInsertedAds) {
                j5 = j2;
                j6 = mediaPeriodInfo.requestedContentPositionUs;
            } else {
                if (zHasServerSideInsertedAds) {
                    j2 = mediaPeriodInfo.requestedContentPositionUs;
                }
                j5 = j2;
                j6 = j3;
            }
        }
        return getMediaPeriodInfo(timeline, mediaPeriodIdResolveMediaPeriodIdForAds, j6, j5, j4);
    }

    private MediaPeriodInfo getFollowingMediaPeriodInfoOfCurrentPeriod(Timeline timeline, MediaPeriodHolder mediaPeriodHolder, long j) {
        MediaPeriodInfo mediaPeriodInfo = mediaPeriodHolder.info;
        MediaSource.MediaPeriodId mediaPeriodId = mediaPeriodInfo.id;
        timeline.getPeriodByUid(mediaPeriodId.periodUid, this.period);
        if (mediaPeriodId.isAd()) {
            int i = mediaPeriodId.adGroupIndex;
            int adCountInAdGroup = this.period.getAdCountInAdGroup(i);
            if (adCountInAdGroup == -1) {
                return null;
            }
            int nextAdIndexToPlay = this.period.getNextAdIndexToPlay(i, mediaPeriodId.adIndexInAdGroup);
            if (nextAdIndexToPlay < adCountInAdGroup) {
                return getMediaPeriodInfoForAd(timeline, mediaPeriodId.periodUid, i, nextAdIndexToPlay, mediaPeriodInfo.requestedContentPositionUs, mediaPeriodId.windowSequenceNumber);
            }
            long jLongValue = mediaPeriodInfo.requestedContentPositionUs;
            long j2 = -9223372036854775807L;
            if (jLongValue == -9223372036854775807L) {
                long jMax = shouldUseLiveStartPositionProjection(timeline, this.period.windowIndex, this.period.durationUs, this.window) ? Math.max(0L, j) : -9223372036854775807L;
                Timeline.Window window = this.window;
                Timeline.Period period = this.period;
                Pair<Object, Long> periodPositionUs = timeline.getPeriodPositionUs(window, period, period.windowIndex, -9223372036854775807L, jMax);
                if (periodPositionUs == null) {
                    return null;
                }
                jLongValue = ((Long) periodPositionUs.second).longValue();
                j2 = jMax;
            }
            return getMediaPeriodInfoForContent(timeline, mediaPeriodId.periodUid, Math.max(getMinStartPositionAfterAdGroupUs(timeline, mediaPeriodId.periodUid, mediaPeriodId.adGroupIndex), jLongValue), j2, mediaPeriodInfo.requestedContentPositionUs, mediaPeriodId.windowSequenceNumber);
        }
        if (mediaPeriodId.nextAdGroupIndex != -1 && this.period.isLivePostrollPlaceholder(mediaPeriodId.nextAdGroupIndex)) {
            return getFirstMediaPeriodInfoOfNextPeriod(timeline, mediaPeriodHolder, j);
        }
        int firstAdIndexToPlay = this.period.getFirstAdIndexToPlay(mediaPeriodId.nextAdGroupIndex);
        boolean z = this.period.isServerSideInsertedAdGroup(mediaPeriodId.nextAdGroupIndex) && this.period.getAdState(mediaPeriodId.nextAdGroupIndex, firstAdIndexToPlay) == 3;
        if (firstAdIndexToPlay == this.period.getAdCountInAdGroup(mediaPeriodId.nextAdGroupIndex) || z) {
            return getMediaPeriodInfoForContent(timeline, mediaPeriodId.periodUid, getMinStartPositionAfterAdGroupUs(timeline, mediaPeriodId.periodUid, mediaPeriodId.nextAdGroupIndex), -9223372036854775807L, mediaPeriodInfo.durationUs, mediaPeriodId.windowSequenceNumber);
        }
        return getMediaPeriodInfoForAd(timeline, mediaPeriodId.periodUid, mediaPeriodId.nextAdGroupIndex, firstAdIndexToPlay, mediaPeriodInfo.durationUs, mediaPeriodId.windowSequenceNumber);
    }

    private boolean hasServerSideInsertedAds(Object obj, Timeline timeline) {
        int adGroupCount = timeline.getPeriodByUid(obj, this.period).getAdGroupCount();
        int removedAdGroupCount = this.period.getRemovedAdGroupCount();
        if (adGroupCount <= 0 || !this.period.isServerSideInsertedAdGroup(removedAdGroupCount)) {
            return false;
        }
        return adGroupCount > 1 || this.period.getAdGroupTimeUs(removedAdGroupCount) != Long.MIN_VALUE;
    }

    private MediaPeriodInfo getMediaPeriodInfo(Timeline timeline, MediaSource.MediaPeriodId mediaPeriodId, long j, long j2, long j3) {
        timeline.getPeriodByUid(mediaPeriodId.periodUid, this.period);
        if (mediaPeriodId.isAd()) {
            return getMediaPeriodInfoForAd(timeline, mediaPeriodId.periodUid, mediaPeriodId.adGroupIndex, mediaPeriodId.adIndexInAdGroup, j, mediaPeriodId.windowSequenceNumber);
        }
        return getMediaPeriodInfoForContent(timeline, mediaPeriodId.periodUid, j2, j3, j, mediaPeriodId.windowSequenceNumber);
    }

    private MediaPeriodInfo getMediaPeriodInfoForAd(Timeline timeline, Object obj, int i, int i2, long j, long j2) {
        MediaSource.MediaPeriodId mediaPeriodId = new MediaSource.MediaPeriodId(obj, i, i2, j2);
        long adDurationUs = timeline.getPeriodByUid(mediaPeriodId.periodUid, this.period).getAdDurationUs(mediaPeriodId.adGroupIndex, mediaPeriodId.adIndexInAdGroup);
        long adResumePositionUs = i2 == this.period.getFirstAdIndexToPlay(i) ? this.period.getAdResumePositionUs() : 0L;
        boolean zIsServerSideInsertedAdGroup = this.period.isServerSideInsertedAdGroup(mediaPeriodId.adGroupIndex);
        if (adDurationUs != -9223372036854775807L && adResumePositionUs >= adDurationUs) {
            adResumePositionUs = Math.max(0L, adDurationUs - 1);
        }
        return new MediaPeriodInfo(mediaPeriodId, adResumePositionUs, -9223372036854775807L, j, adDurationUs, zIsServerSideInsertedAdGroup, false, false, false);
    }

    private MediaPeriodInfo getMediaPeriodInfoForContent(Timeline timeline, Object obj, long j, long j2, long j3, long j4) {
        long jMax = j;
        timeline.getPeriodByUid(obj, this.period);
        int adGroupIndexAfterPositionUs = this.period.getAdGroupIndexAfterPositionUs(jMax);
        if (adGroupIndexAfterPositionUs != -1 && this.period.isServerSideInsertedAdGroup(adGroupIndexAfterPositionUs) && this.period.getAdGroupTimeUs(adGroupIndexAfterPositionUs) == this.period.durationUs && this.period.hasPlayedAdGroup(adGroupIndexAfterPositionUs)) {
            adGroupIndexAfterPositionUs = -1;
        }
        boolean z = (adGroupIndexAfterPositionUs == -1 || !this.period.isServerSideInsertedAdGroup(adGroupIndexAfterPositionUs) || this.period.isLivePostrollPlaceholder(adGroupIndexAfterPositionUs)) ? false : true;
        MediaSource.MediaPeriodId mediaPeriodId = new MediaSource.MediaPeriodId(obj, j4, adGroupIndexAfterPositionUs);
        boolean zIsLastInPeriod = isLastInPeriod(mediaPeriodId);
        boolean zIsLastInWindow = isLastInWindow(timeline, mediaPeriodId);
        boolean zIsLastInTimeline = isLastInTimeline(timeline, mediaPeriodId, zIsLastInPeriod);
        long mediaPeriodDuration = getMediaPeriodDuration(timeline, mediaPeriodId);
        if (mediaPeriodDuration != -9223372036854775807L && jMax >= mediaPeriodDuration) {
            jMax = Math.max(0L, mediaPeriodDuration - 1);
        }
        return new MediaPeriodInfo(mediaPeriodId, jMax, j2, j3, mediaPeriodDuration, z, zIsLastInPeriod, zIsLastInWindow, zIsLastInTimeline);
    }

    private boolean isLastInPeriod(MediaSource.MediaPeriodId mediaPeriodId) {
        return !mediaPeriodId.isAd() && mediaPeriodId.nextAdGroupIndex == -1;
    }

    private boolean isLastInWindow(Timeline timeline, MediaSource.MediaPeriodId mediaPeriodId) {
        if (isLastInPeriod(mediaPeriodId)) {
            return timeline.getWindow(timeline.getPeriodByUid(mediaPeriodId.periodUid, this.period).windowIndex, this.window).lastPeriodIndex == timeline.getIndexOfPeriod(mediaPeriodId.periodUid);
        }
        return false;
    }

    private boolean isLastInTimeline(Timeline timeline, MediaSource.MediaPeriodId mediaPeriodId, boolean z) {
        int indexOfPeriod = timeline.getIndexOfPeriod(mediaPeriodId.periodUid);
        return !timeline.getWindow(timeline.getPeriod(indexOfPeriod, this.period).windowIndex, this.window).isDynamic && timeline.isLastPeriod(indexOfPeriod, this.period, this.window, this.repeatMode, this.shuffleModeEnabled) && z;
    }

    private long getMediaPeriodDuration(Timeline timeline, MediaSource.MediaPeriodId mediaPeriodId) {
        timeline.getPeriodByUid(mediaPeriodId.periodUid, this.period);
        if (mediaPeriodId.isAd()) {
            return this.period.getAdDurationUs(mediaPeriodId.adGroupIndex, mediaPeriodId.adIndexInAdGroup);
        }
        if (mediaPeriodId.nextAdGroupIndex != -1) {
            long adGroupTimeUs = this.period.getAdGroupTimeUs(mediaPeriodId.nextAdGroupIndex);
            return adGroupTimeUs == Long.MIN_VALUE ? this.period.getDurationUs() : adGroupTimeUs;
        }
        return this.period.getDurationUs();
    }

    private long getMinStartPositionAfterAdGroupUs(Timeline timeline, Object obj, int i) {
        timeline.getPeriodByUid(obj, this.period);
        long adGroupTimeUs = this.period.getAdGroupTimeUs(i);
        if (adGroupTimeUs == Long.MIN_VALUE) {
            return this.period.durationUs;
        }
        return adGroupTimeUs + this.period.getContentResumeOffsetUs(i);
    }

    private static boolean shouldUseLiveStartPositionProjection(Timeline timeline, int i, long j, Timeline.Window window) {
        if (j != -9223372036854775807L) {
            return false;
        }
        timeline.getWindow(i, window);
        return window.isDynamic && !window.isPlaceholder;
    }
}
