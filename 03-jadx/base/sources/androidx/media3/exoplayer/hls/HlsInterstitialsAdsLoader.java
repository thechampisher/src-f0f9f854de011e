package androidx.media3.exoplayer.hls;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.LongSparseArray;
import android.util.Pair;
import androidx.concurrent.futures.CallbackToFutureAdapter;
import androidx.media3.common.AdPlaybackState;
import androidx.media3.common.AdViewProvider;
import androidx.media3.common.MediaItem;
import androidx.media3.common.Metadata;
import androidx.media3.common.Player;
import androidx.media3.common.Timeline;
import androidx.media3.common.util.Consumer;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.Util;
import androidx.media3.datasource.DataSource;
import androidx.media3.datasource.DataSpec;
import androidx.media3.datasource.DefaultDataSource;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.PlayerMessage;
import androidx.media3.exoplayer.drm.DrmSessionManagerProvider;
import androidx.media3.exoplayer.hls.playlist.HlsMediaPlaylist;
import androidx.media3.exoplayer.source.MediaSource;
import androidx.media3.exoplayer.source.ads.AdsLoader;
import androidx.media3.exoplayer.source.ads.AdsMediaSource;
import androidx.media3.exoplayer.upstream.LoadErrorHandlingPolicy;
import androidx.media3.exoplayer.upstream.Loader;
import androidx.media3.exoplayer.upstream.ParsingLoadable;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableList;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.common.util.concurrent.MoreExecutors;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NavigableMap;
import java.util.Objects;
import java.util.Set;
import java.util.TreeMap;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes6.dex */
public final class HlsInterstitialsAdsLoader implements AdsLoader {
    private static final String TAG = "HlsInterstitiaAdsLoader";
    private static final int TARGET_DURATION_MULTIPLIER = 3;
    private final AdsMediaSourceSessionManager adsMediaSourceSessionManager;
    private final DataSource.Factory dataSourceFactory;
    private final Handler handler;
    private boolean isReleased;
    private final List<Listener> listeners;
    private Loader loader;
    private PlayerMessage pendingAssetListResolutionMessage;
    private ExoPlayer player;
    private final PlayerListener playerListener;
    private final Map<Object, AdPlaybackState> resumptionStates;

    public interface Listener {
        default void onAdCompleted(MediaItem mediaItem, Object obj, int i, int i2) {
        }

        default void onAdSkipped(MediaItem mediaItem, Object obj, int i, int i2) {
        }

        default void onAdStarted(MediaItem mediaItem, Object obj, int i, int i2) {
        }

        default void onAssetListLoadCompleted(MediaItem mediaItem, Object obj, int i, int i2, AssetList assetList, JSONObject jSONObject) {
        }

        default void onAssetListLoadFailed(MediaItem mediaItem, Object obj, int i, int i2, IOException iOException, boolean z) {
        }

        default void onAssetListLoadStarted(MediaItem mediaItem, Object obj, int i, int i2) {
        }

        default void onContentTimelineChanged(MediaItem mediaItem, Object obj, Timeline timeline) {
        }

        default void onMetadata(MediaItem mediaItem, Object obj, int i, int i2, Metadata metadata) {
        }

        default void onPrepareCompleted(MediaItem mediaItem, Object obj, int i, int i2) {
        }

        default void onPrepareError(MediaItem mediaItem, Object obj, int i, int i2, IOException iOException) {
        }

        default void onStart(MediaItem mediaItem, Object obj, AdViewProvider adViewProvider) {
        }

        default void onStop(MediaItem mediaItem, Object obj, AdPlaybackState adPlaybackState) {
        }
    }

    public static final class AssetList {
        static final AssetList EMPTY = new AssetList(ImmutableList.of(), null);
        public final ImmutableList<Asset> assets;
        public final AdPlaybackState.SkipInfo skipInfo;

        AssetList(ImmutableList<Asset> immutableList, AdPlaybackState.SkipInfo skipInfo) {
            this.assets = immutableList;
            this.skipInfo = skipInfo;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof AssetList)) {
                return false;
            }
            AssetList assetList = (AssetList) obj;
            return Objects.equals(this.assets, assetList.assets) && Objects.equals(this.skipInfo, assetList.skipInfo);
        }

        public int hashCode() {
            return Objects.hash(this.assets, this.skipInfo);
        }
    }

    public static final class Asset {
        public final long durationUs;
        public final Uri uri;

        Asset(Uri uri, long j) {
            this.uri = uri;
            this.durationUs = j;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Asset)) {
                return false;
            }
            Asset asset = (Asset) obj;
            return this.durationUs == asset.durationUs && Objects.equals(this.uri, asset.uri);
        }

        public int hashCode() {
            return Objects.hash(this.uri, Long.valueOf(this.durationUs));
        }
    }

    public static class AdsResumptionState {
        private static final String FIELD_ADS_ID = Util.intToStringMaxRadix(0);
        private static final String FIELD_AD_PLAYBACK_STATE = Util.intToStringMaxRadix(1);
        private final AdPlaybackState adPlaybackState;
        public final String adsId;

        public AdsResumptionState(String str, AdPlaybackState adPlaybackState) {
            Preconditions.checkArgument(str.equals(adPlaybackState.adsId));
            this.adsId = str;
            this.adPlaybackState = adPlaybackState;
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof AdsResumptionState)) {
                return false;
            }
            AdsResumptionState adsResumptionState = (AdsResumptionState) obj;
            return Objects.equals(this.adsId, adsResumptionState.adsId) && Objects.equals(this.adPlaybackState, adsResumptionState.adPlaybackState);
        }

        public int hashCode() {
            return Objects.hash(this.adsId, this.adPlaybackState);
        }

        public Bundle toBundle() {
            Bundle bundle = new Bundle();
            bundle.putString(FIELD_ADS_ID, this.adsId);
            bundle.putBundle(FIELD_AD_PLAYBACK_STATE, this.adPlaybackState.toBundle(10));
            return bundle;
        }

        public static AdsResumptionState fromBundle(Bundle bundle) {
            String str = (String) Preconditions.checkNotNull(bundle.getString(FIELD_ADS_ID));
            return new AdsResumptionState(str, AdPlaybackState.fromBundle((Bundle) Preconditions.checkNotNull(bundle.getBundle(FIELD_AD_PLAYBACK_STATE)), 10).withAdsId(str));
        }
    }

    public static final class AdsMediaSourceFactory implements MediaSource.Factory {
        private final AdViewProvider adViewProvider;
        private final HlsInterstitialsAdsLoader adsLoader;
        private final MediaSource.Factory mediaSourceFactory;

        public AdsMediaSourceFactory(HlsInterstitialsAdsLoader hlsInterstitialsAdsLoader, AdViewProvider adViewProvider, Context context) {
            this(hlsInterstitialsAdsLoader, context, null, adViewProvider);
        }

        public AdsMediaSourceFactory(HlsInterstitialsAdsLoader hlsInterstitialsAdsLoader, AdViewProvider adViewProvider, MediaSource.Factory factory) {
            this(hlsInterstitialsAdsLoader, null, factory, adViewProvider);
        }

        private AdsMediaSourceFactory(HlsInterstitialsAdsLoader hlsInterstitialsAdsLoader, Context context, MediaSource.Factory factory, AdViewProvider adViewProvider) {
            boolean z = false;
            Preconditions.checkArgument((context == null && factory == null) ? false : true);
            this.adsLoader = hlsInterstitialsAdsLoader;
            factory = factory == null ? new HlsMediaSource.Factory(new DefaultDataSource.Factory((Context) Preconditions.checkNotNull(context))) : factory;
            this.mediaSourceFactory = factory;
            this.adViewProvider = adViewProvider;
            int[] supportedTypes = factory.getSupportedTypes();
            for (int i : supportedTypes) {
                if (i == 2) {
                    z = true;
                    break;
                }
            }
            Preconditions.checkState(z);
        }

        @Override // androidx.media3.exoplayer.source.MediaSource.Factory
        public int[] getSupportedTypes() {
            return new int[]{2};
        }

        @Override // androidx.media3.exoplayer.source.MediaSource.Factory
        public AdsMediaSourceFactory setDrmSessionManagerProvider(DrmSessionManagerProvider drmSessionManagerProvider) {
            this.mediaSourceFactory.setDrmSessionManagerProvider(drmSessionManagerProvider);
            return this;
        }

        @Override // androidx.media3.exoplayer.source.MediaSource.Factory
        public AdsMediaSourceFactory setLoadErrorHandlingPolicy(LoadErrorHandlingPolicy loadErrorHandlingPolicy) {
            this.mediaSourceFactory.setLoadErrorHandlingPolicy(loadErrorHandlingPolicy);
            return this;
        }

        @Override // androidx.media3.exoplayer.source.MediaSource.Factory
        public MediaSource createMediaSource(MediaItem mediaItem) {
            Preconditions.checkNotNull(mediaItem.localConfiguration);
            MediaSource mediaSourceCreateMediaSource = this.mediaSourceFactory.createMediaSource(mediaItem);
            if (mediaItem.localConfiguration.adsConfiguration == null) {
                return mediaSourceCreateMediaSource;
            }
            if (!(mediaItem.localConfiguration.adsConfiguration.adsId instanceof String)) {
                throw new IllegalArgumentException("Please use an AdsConfiguration with an adsId of type String when using HlsInterstitialsAdsLoader");
            }
            return new AdsMediaSource(mediaSourceCreateMediaSource, new DataSpec(mediaItem.localConfiguration.adsConfiguration.adTagUri), Preconditions.checkNotNull(mediaItem.localConfiguration.adsConfiguration.adsId), this.mediaSourceFactory, this.adsLoader, this.adViewProvider, false, true);
        }
    }

    public HlsInterstitialsAdsLoader(Context context) {
        this(new DefaultDataSource.Factory(context));
    }

    public HlsInterstitialsAdsLoader(DataSource.Factory factory) {
        this.dataSourceFactory = factory;
        this.playerListener = new PlayerListener();
        this.adsMediaSourceSessionManager = new AdsMediaSourceSessionManager();
        this.resumptionStates = new HashMap();
        this.listeners = new ArrayList();
        this.handler = new Handler((Looper) Preconditions.checkNotNull(Looper.myLooper()));
    }

    public void addListener(Listener listener) {
        this.listeners.add(listener);
    }

    public void removeListener(Listener listener) {
        this.listeners.remove(listener);
    }

    @Override // androidx.media3.exoplayer.source.ads.AdsLoader
    public void setPlayer(Player player) {
        boolean z = true;
        Preconditions.checkState(!this.isReleased);
        Preconditions.checkArgument(player == null || (player instanceof ExoPlayer));
        if (Objects.equals(this.player, player)) {
            return;
        }
        ExoPlayer exoPlayer = this.player;
        if (exoPlayer != null && !this.adsMediaSourceSessionManager.isIdle()) {
            exoPlayer.removeListener(this.playerListener);
        }
        Preconditions.checkState(player == null || player.getApplicationLooper() == this.handler.getLooper());
        if (player != null && !this.adsMediaSourceSessionManager.isIdle()) {
            z = false;
        }
        Preconditions.checkState(z);
        this.player = (ExoPlayer) player;
    }

    @Override // androidx.media3.exoplayer.source.ads.AdsLoader
    public void setSupportedContentTypes(int... iArr) {
        for (int i : iArr) {
            if (i == 2) {
                return;
            }
        }
        throw new IllegalArgumentException();
    }

    public ImmutableList<AdsResumptionState> getAdsResumptionStates() {
        String str;
        ImmutableList.Builder builder = new ImmutableList.Builder();
        Iterator<HlsAdSession> it = this.adsMediaSourceSessionManager.getSessions().iterator();
        while (it.hasNext()) {
            AdPlaybackState adPlaybackState = it.next().adPlaybackState;
            if (!adPlaybackState.equals(AdPlaybackState.NONE)) {
                boolean zEndsWithLivePostrollPlaceHolder = adPlaybackState.endsWithLivePostrollPlaceHolder();
                if (!zEndsWithLivePostrollPlaceHolder && (adPlaybackState.adsId instanceof String)) {
                    builder.add(new AdsResumptionState((String) adPlaybackState.adsId, adPlaybackState.copy()));
                } else {
                    if (zEndsWithLivePostrollPlaceHolder) {
                        str = "getAdsResumptionStates(): ignoring active ad playback state of live stream. adsId=" + adPlaybackState.adsId;
                    } else {
                        str = "getAdsResumptionStates(): ignoring active ad playback state when creating resumption states. `adsId` is not of type String: " + Util.castNonNull(adPlaybackState.adsId).getClass();
                    }
                    Log.i(TAG, str);
                }
            }
        }
        return builder.build();
    }

    public void addAdResumptionState(AdsResumptionState adsResumptionState) {
        addAdResumptionState(adsResumptionState.adsId, adsResumptionState.adPlaybackState);
    }

    public void addAdResumptionState(Object obj, AdPlaybackState adPlaybackState) {
        Preconditions.checkArgument(!adPlaybackState.endsWithLivePostrollPlaceHolder());
        if (!this.adsMediaSourceSessionManager.isStartedContentMediaSource(obj)) {
            this.resumptionStates.put(obj, adPlaybackState.copy().withAdsId(obj));
            return;
        }
        Log.w(TAG, "Attempting to add an ad resumption state for an adsId that is currently active. adsId=" + obj);
    }

    public boolean removeAdResumptionState(Object obj) {
        return this.resumptionStates.remove(obj) != null;
    }

    public void clearAllAdResumptionStates() {
        this.resumptionStates.clear();
    }

    public void skipCurrentAd() {
        Preconditions.checkNotNull(this.player);
        if (this.player.isPlayingAd()) {
            setWithSkippedAd(this.player.getCurrentAdGroupIndex(), this.player.getCurrentAdIndexInAdGroup());
        }
    }

    public void skipCurrentAdGroup() {
        Preconditions.checkNotNull(this.player);
        if (this.player.isPlayingAd()) {
            setWithSkippedAdGroup(this.player.getCurrentAdGroupIndex());
        }
    }

    public void setWithSkippedAd(int i, int i2) {
        Preconditions.checkState(this.player != null);
        AdPlaybackState adPlaybackState = getAdPlaybackState();
        if (adPlaybackState != null) {
            Preconditions.checkArgument(i < adPlaybackState.adGroupCount);
            AdPlaybackState.AdGroup adGroup = adPlaybackState.getAdGroup(i);
            Preconditions.checkArgument(i2 < adGroup.count);
            if (adGroup.states[i2] == 3 || adGroup.states[i2] == 4) {
                Log.w(TAG, "ignoring request to set ad for state AD_STATE_SKIPPED for played or failed ad at adGroupIndex=" + i + ", adIndexInAgGroup=" + i2);
                return;
            }
            if (adGroup.states[i2] != 2) {
                AdPlaybackState adPlaybackStateWithSkippedAd = adPlaybackState.withSkippedAd(i, i2);
                putAndNotifyAdPlaybackStateUpdate(Preconditions.checkNotNull(adPlaybackStateWithSkippedAd.adsId), adPlaybackStateWithSkippedAd);
                removeUnresolvedAssetListOfAdGroup(adPlaybackStateWithSkippedAd, adGroup);
            }
        }
    }

    public void setWithSkippedAdGroup(int i) {
        Preconditions.checkState(this.player != null);
        AdPlaybackState adPlaybackState = getAdPlaybackState();
        if (adPlaybackState != null) {
            Preconditions.checkArgument(i < adPlaybackState.adGroupCount);
            AdPlaybackState adPlaybackStateWithSkippedAdGroup = adPlaybackState.withSkippedAdGroup(i);
            AdPlaybackState.AdGroup adGroup = adPlaybackStateWithSkippedAdGroup.getAdGroup(i);
            putAndNotifyAdPlaybackStateUpdate(Preconditions.checkNotNull(adPlaybackStateWithSkippedAdGroup.adsId), adPlaybackStateWithSkippedAdGroup);
            removeUnresolvedAssetListOfAdGroup(adPlaybackStateWithSkippedAdGroup, adGroup);
        }
    }

    public void setWithAvailableAdMediaItem(int i, int i2, MediaItem mediaItem) {
        Preconditions.checkState(this.player != null);
        if (mediaItem != null) {
            Preconditions.checkArgument(isHlsMediaItem(mediaItem));
        }
        AdPlaybackState adPlaybackState = getAdPlaybackState();
        if (adPlaybackState != null) {
            Preconditions.checkArgument(i < adPlaybackState.adGroupCount);
            AdPlaybackState.AdGroup adGroup = adPlaybackState.getAdGroup(i);
            Preconditions.checkArgument(i2 < adGroup.count);
            if (mediaItem == null) {
                mediaItem = adGroup.mediaItems[i2];
                Preconditions.checkState(mediaItem != null);
            }
            if (adGroup.states[i2] != 1) {
                AdPlaybackState adPlaybackStateWithAvailableAdMediaItem = adPlaybackState.withAvailableAdMediaItem(i, i2, mediaItem);
                putAndNotifyAdPlaybackStateUpdate(Preconditions.checkNotNull(adPlaybackStateWithAvailableAdMediaItem.adsId), adPlaybackStateWithAvailableAdMediaItem);
                removeUnresolvedAssetListOfAdGroup(adPlaybackStateWithAvailableAdMediaItem, adGroup);
            }
        }
    }

    public void setWithAvailableAdGroup(int i) {
        Preconditions.checkState(this.player != null);
        AdPlaybackState adPlaybackState = getAdPlaybackState();
        if (adPlaybackState != null) {
            Preconditions.checkArgument(i < adPlaybackState.adGroupCount);
            AdPlaybackState.AdGroup adGroup = adPlaybackState.getAdGroup(i);
            for (int i2 = 0; i2 < adGroup.states.length; i2++) {
                if ((adGroup.states[i2] == 3 || adGroup.states[i2] == 2) && adGroup.mediaItems[i2] != null) {
                    MediaItem mediaItem = adGroup.mediaItems[i2];
                    Preconditions.checkState(mediaItem != null);
                    adPlaybackState = adPlaybackState.withAvailableAdMediaItem(i, i2, mediaItem);
                }
            }
            putAndNotifyAdPlaybackStateUpdate(Preconditions.checkNotNull(adPlaybackState.adsId), adPlaybackState);
            removeUnresolvedAssetListOfAdGroup(adPlaybackState, adGroup);
        }
    }

    public boolean setWithAssetListReset(Object obj, int i) {
        HlsAdSession session = this.adsMediaSourceSessionManager.getSession(obj);
        if (session == null || session.adPlaybackState.equals(AdPlaybackState.NONE) || i < 0 || i >= session.adPlaybackState.adGroupCount) {
            Log.w(TAG, "no ad playback state or ad group found for ads ID " + obj + " with adGroupIndex=" + i);
            return false;
        }
        AdPlaybackState.AdGroup adGroup = session.adPlaybackState.getAdGroup(i);
        HlsMediaPlaylist.Interstitial assetListInterstitial = getAssetListInterstitial(obj, (String) Preconditions.checkNotNull(adGroup.ids[0]));
        return assetListInterstitial != null && validateAdGroupForReset(assetListInterstitial, adGroup) && setWithAssetListReset(assetListInterstitial, i, session);
    }

    private boolean setWithAssetListReset(HlsMediaPlaylist.Interstitial interstitial, int i, HlsAdSession hlsAdSession) {
        if (i == -1) {
            return false;
        }
        Player player = (Player) Preconditions.checkNotNull(this.player);
        MediaItem mediaItem = (MediaItem) Preconditions.checkNotNull(player.getCurrentMediaItem());
        AdPlaybackState adPlaybackStateWithUnavailableAdGroup = hlsAdSession.adPlaybackState.withRemovedAdsAfterIndex(i, 0).withUnavailableAdGroup(i);
        hlsAdSession.addUnresolvedAssetList(interstitial, i, 0, adPlaybackStateWithUnavailableAdGroup.getAdGroup(i).timeUs, ((HlsMediaPlaylist) Preconditions.checkNotNull(hlsAdSession.lastProcessedPlaylist)).targetDurationUs);
        hlsAdSession.removeAssetListDurations(interstitial.id);
        putAndNotifyAdPlaybackStateUpdate(hlsAdSession.adsId, adPlaybackStateWithUnavailableAdGroup);
        MediaItem.AdsConfiguration adsConfiguration = ((MediaItem.LocalConfiguration) Preconditions.checkNotNull(mediaItem.localConfiguration)).adsConfiguration;
        if (adsConfiguration == null || !Objects.equals(hlsAdSession.adsId, adsConfiguration.adsId)) {
            return true;
        }
        Timeline currentTimeline = player.getCurrentTimeline();
        maybeExecuteOrSetNextAssetListResolutionMessage(hlsAdSession.adsId, currentTimeline, player.getCurrentMediaItemIndex(), currentTimeline.getWindow(player.getCurrentMediaItemIndex(), new Timeline.Window()).positionInFirstPeriodUs, Util.msToUs(player.getContentPosition()));
        return true;
    }

    public boolean setWithAssetListReset(Object obj, String str) {
        HlsAdSession session = this.adsMediaSourceSessionManager.getSession(obj);
        if (session == null || session.adPlaybackState.equals(AdPlaybackState.NONE)) {
            Log.w(TAG, "no ad playback state found for ads ID " + obj);
            return false;
        }
        AdPlaybackState adPlaybackState = session.adPlaybackState;
        HlsMediaPlaylist.Interstitial assetListInterstitial = getAssetListInterstitial(obj, str);
        if (assetListInterstitial == null) {
            Log.w(TAG, "asset list interstitial with ID '" + str + "' not found");
            return false;
        }
        int i = adPlaybackState.removedAdGroupCount;
        while (i < adPlaybackState.adGroupCount) {
            if (adPlaybackState.getAdGroup(i).getIndexOfAdId(assetListInterstitial.id) != -1) {
                if (!validateAdGroupForReset(assetListInterstitial, adPlaybackState.getAdGroup(i))) {
                    return false;
                }
                return setWithAssetListReset(assetListInterstitial, i, session);
            }
            i++;
        }
        i = -1;
        return setWithAssetListReset(assetListInterstitial, i, session);
    }

    public ListenableFuture<Boolean> setWithAssetListResetAsync(final Object obj, final int i) {
        return CallbackToFutureAdapter.getFuture(new CallbackToFutureAdapter.Resolver() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda13
            @Override // androidx.concurrent.futures.CallbackToFutureAdapter.Resolver
            public final Object attachCompleter(CallbackToFutureAdapter.Completer completer) {
                return this.f$0.m9689x9b7535fd(obj, i, completer);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setWithAssetListResetAsync$2$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader, reason: not valid java name */
    /* synthetic */ Object m9689x9b7535fd(final Object obj, final int i, final CallbackToFutureAdapter.Completer completer) throws Exception {
        final Runnable runnable = new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m9688x504d23fb(obj, i, completer);
            }
        };
        final Handler handler = this.handler;
        handler.post(runnable);
        completer.addCancellationListener(new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                handler.removeCallbacks(runnable);
            }
        }, MoreExecutors.directExecutor());
        return "setWithAssetListReset for adsId=" + obj + " at index=" + i;
    }

    /* JADX INFO: renamed from: lambda$setWithAssetListResetAsync$0$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader, reason: not valid java name */
    /* synthetic */ void m9688x504d23fb(Object obj, int i, CallbackToFutureAdapter.Completer completer) {
        try {
            completer.set(Boolean.valueOf(setWithAssetListReset(obj, i)));
        } catch (RuntimeException e) {
            completer.setException(e);
        }
    }

    public ListenableFuture<Boolean> setWithAssetListResetAsync(final Object obj, final String str) {
        return CallbackToFutureAdapter.getFuture(new CallbackToFutureAdapter.Resolver() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda8
            @Override // androidx.concurrent.futures.CallbackToFutureAdapter.Resolver
            public final Object attachCompleter(CallbackToFutureAdapter.Completer completer) {
                return this.f$0.m9691xc315100(obj, str, completer);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setWithAssetListResetAsync$5$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader, reason: not valid java name */
    /* synthetic */ Object m9691xc315100(final Object obj, final String str, final CallbackToFutureAdapter.Completer completer) throws Exception {
        final Runnable runnable = new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m9690xc1093efe(obj, str, completer);
            }
        };
        final Handler handler = this.handler;
        handler.post(runnable);
        completer.addCancellationListener(new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                handler.removeCallbacks(runnable);
            }
        }, MoreExecutors.directExecutor());
        return "setWithAssetListReset for adsId=" + obj + " with interstitialsId=" + str;
    }

    /* JADX INFO: renamed from: lambda$setWithAssetListResetAsync$3$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader, reason: not valid java name */
    /* synthetic */ void m9690xc1093efe(Object obj, String str, CallbackToFutureAdapter.Completer completer) {
        try {
            completer.set(Boolean.valueOf(setWithAssetListReset(obj, str)));
        } catch (RuntimeException e) {
            completer.setException(e);
        }
    }

    private boolean validateAdGroupForReset(HlsMediaPlaylist.Interstitial interstitial, AdPlaybackState.AdGroup adGroup) {
        for (int i = 0; i < adGroup.count; i++) {
            if (!interstitial.id.equals(adGroup.ids[i])) {
                Log.w(TAG, "only ad groups populated by a single interstitial can be reset");
                return false;
            }
            if (adGroup.states[i] == 0 || adGroup.states[i] == 1) {
                Log.w(TAG, "an ad group with playable ads can't be reset");
                return false;
            }
        }
        return true;
    }

    private void removeUnresolvedAssetListOfAdGroup(AdPlaybackState adPlaybackState, AdPlaybackState.AdGroup adGroup) {
        Preconditions.checkArgument(adPlaybackState.adsId != null);
        HlsAdSession session = this.adsMediaSourceSessionManager.getSession(adPlaybackState.adsId);
        if (session != null) {
            session.removeUnresolvedAssetList(adGroup.timeUs);
        }
    }

    private AdPlaybackState getAdPlaybackState() {
        ExoPlayer exoPlayer = this.player;
        if (exoPlayer == null) {
            return null;
        }
        Timeline currentTimeline = exoPlayer.getCurrentTimeline();
        if (currentTimeline.isEmpty()) {
            return null;
        }
        Timeline.Period period = currentTimeline.getPeriod(exoPlayer.getCurrentPeriodIndex(), new Timeline.Period());
        HlsAdSession session = period.adPlaybackState.adsId != null ? this.adsMediaSourceSessionManager.getSession(period.adPlaybackState.adsId) : null;
        if (session != null) {
            return session.adPlaybackState;
        }
        return null;
    }

    @Override // androidx.media3.exoplayer.source.ads.AdsLoader
    public void start(AdsMediaSource adsMediaSource, DataSpec dataSpec, final Object obj, final AdViewProvider adViewProvider, AdsLoader.EventListener eventListener) {
        if (this.isReleased) {
            eventListener.onAdPlaybackState(new AdPlaybackState(obj, new long[0]));
            return;
        }
        if (this.adsMediaSourceSessionManager.isStartedContentMediaSource(obj)) {
            throw new IllegalStateException("media item with adsId='" + obj + "' already started. Make sure adsIds are unique within the same playlist.");
        }
        if (this.adsMediaSourceSessionManager.isIdle()) {
            ((ExoPlayer) Preconditions.checkNotNull(this.player, "setPlayer(Player) needs to be called")).addListener(this.playerListener);
        }
        this.adsMediaSourceSessionManager.startContentSource(obj, adsMediaSource.getMediaItem(), eventListener);
        final MediaItem mediaItem = adsMediaSource.getMediaItem();
        if (isHlsMediaItem(mediaItem)) {
            if ((obj instanceof String) && this.resumptionStates.containsKey(obj)) {
                putAndNotifyAdPlaybackStateUpdate(obj, (AdPlaybackState) Preconditions.checkNotNull(this.resumptionStates.remove(obj)));
            } else {
                HlsAdSession session = this.adsMediaSourceSessionManager.getSession(obj);
                if (session != null) {
                    session.adPlaybackState = AdPlaybackState.NONE;
                }
            }
            notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda10
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj2) {
                    ((HlsInterstitialsAdsLoader.Listener) obj2).onStart(mediaItem, obj, adViewProvider);
                }
            });
            return;
        }
        Log.w(TAG, "Unsupported media item. Playing without ads for adsId=" + obj);
        putAndNotifyAdPlaybackStateUpdate(obj, new AdPlaybackState(obj, new long[0]));
        this.adsMediaSourceSessionManager.addUnsupportedContentMediaSource(obj);
    }

    @Override // androidx.media3.exoplayer.source.ads.AdsLoader
    public boolean handleContentTimelineChanged(final AdsMediaSource adsMediaSource, Timeline timeline) {
        final Timeline timeline2;
        final Object obj;
        AdPlaybackState adPlaybackStateMapInterstitialsForVod;
        HlsInterstitialsAdsLoader hlsInterstitialsAdsLoader = this;
        Object adsId = adsMediaSource.getAdsId();
        HlsAdSession session = hlsInterstitialsAdsLoader.adsMediaSourceSessionManager.getSession(adsId);
        if (hlsInterstitialsAdsLoader.isReleased) {
            if (session != null && session.eventListener != null) {
                AdsLoader.EventListener eventListener = session.eventListener;
                if (((AdPlaybackState) Preconditions.checkNotNull(hlsInterstitialsAdsLoader.adsMediaSourceSessionManager.stopContentSource(adsId))).equals(AdPlaybackState.NONE)) {
                    eventListener.onAdPlaybackState(new AdPlaybackState(adsId, new long[0]));
                }
            }
            return false;
        }
        AdPlaybackState adPlaybackState = ((HlsAdSession) Preconditions.checkNotNull(session)).adPlaybackState;
        if (!adPlaybackState.equals(AdPlaybackState.NONE) && !adPlaybackState.endsWithLivePostrollPlaceHolder()) {
            return false;
        }
        if (adPlaybackState.equals(AdPlaybackState.NONE)) {
            adPlaybackState = new AdPlaybackState(adsId, new long[0]);
            if (isLiveMediaItem(adsMediaSource.getMediaItem(), timeline)) {
                adPlaybackState = adPlaybackState.withLivePostrollPlaceholderAppended(false);
            }
        }
        AdPlaybackState adPlaybackState2 = adPlaybackState;
        Timeline.Window window = timeline.getWindow(0, new Timeline.Window());
        if (window.manifest instanceof HlsManifest) {
            HlsMediaPlaylist hlsMediaPlaylist = ((HlsManifest) window.manifest).mediaPlaylist;
            session.lastProcessedPlaylist = hlsMediaPlaylist;
            int size = session.unresolvedAssetLists.size();
            if (window.isLive()) {
                adPlaybackStateMapInterstitialsForVod = hlsInterstitialsAdsLoader.mapInterstitialsForLive(window.mediaItem, hlsMediaPlaylist, adPlaybackState2, session, window.positionInFirstPeriodUs, window.defaultPositionUs);
                hlsInterstitialsAdsLoader = this;
            } else {
                hlsInterstitialsAdsLoader = this;
                adPlaybackStateMapInterstitialsForVod = hlsInterstitialsAdsLoader.mapInterstitialsForVod(window.mediaItem, hlsMediaPlaylist, adPlaybackState2, session, window.durationUs, window.positionInFirstPeriodUs, window.defaultPositionUs);
            }
            AdPlaybackState adPlaybackState3 = adPlaybackStateMapInterstitialsForVod;
            ExoPlayer exoPlayer = hlsInterstitialsAdsLoader.player;
            if (size == session.unresolvedAssetLists.size() || exoPlayer == null || !Objects.equals(window.mediaItem, exoPlayer.getCurrentMediaItem())) {
                timeline2 = timeline;
                obj = adsId;
            } else {
                int currentPeriodIndex = exoPlayer.getCurrentPeriodIndex();
                long jMsToUs = Util.msToUs(exoPlayer.getContentPosition());
                Timeline.Period period = exoPlayer.getCurrentTimeline().getPeriod(currentPeriodIndex, new Timeline.Period());
                long j = -period.positionInWindowUs;
                if (period.isPlaceholder) {
                    if (jMsToUs >= window.durationUs) {
                        jMsToUs = window.durationUs - 1;
                    }
                    if (window.isLive()) {
                        jMsToUs = window.defaultPositionUs;
                    }
                    int adGroupIndexForPositionUs = adPlaybackState3.getAdGroupIndexForPositionUs(jMsToUs, window.isLive() ? -9223372036854775807L : window.durationUs);
                    if (adGroupIndexForPositionUs != -1) {
                        jMsToUs = adPlaybackState3.getAdGroup(adGroupIndexForPositionUs).timeUs;
                    }
                    j = window.positionInFirstPeriodUs;
                }
                timeline2 = timeline;
                obj = adsId;
                hlsInterstitialsAdsLoader.maybeExecuteOrSetNextAssetListResolutionMessage(obj, timeline2, 0, j, jMsToUs);
            }
            adPlaybackState2 = adPlaybackState3;
        } else {
            timeline2 = timeline;
            obj = adsId;
        }
        boolean zPutAndNotifyAdPlaybackStateUpdate = hlsInterstitialsAdsLoader.putAndNotifyAdPlaybackStateUpdate(obj, adPlaybackState2);
        if (!hlsInterstitialsAdsLoader.adsMediaSourceSessionManager.isUnsupportedContentMediaSource(obj)) {
            hlsInterstitialsAdsLoader.notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda7
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj2) {
                    HlsInterstitialsAdsLoader.Listener listener = (HlsInterstitialsAdsLoader.Listener) obj2;
                    listener.onContentTimelineChanged(adsMediaSource.getMediaItem(), obj, timeline2);
                }
            });
        }
        return zPutAndNotifyAdPlaybackStateUpdate;
    }

    @Override // androidx.media3.exoplayer.source.ads.AdsLoader
    public void handlePrepareComplete(final AdsMediaSource adsMediaSource, final int i, final int i2) {
        final Object adsId = adsMediaSource.getAdsId();
        if (this.isReleased || this.adsMediaSourceSessionManager.isUnsupportedContentMediaSource(adsId)) {
            return;
        }
        notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda1
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                HlsInterstitialsAdsLoader.Listener listener = (HlsInterstitialsAdsLoader.Listener) obj;
                listener.onPrepareCompleted(adsMediaSource.getMediaItem(), adsId, i, i2);
            }
        });
    }

    @Override // androidx.media3.exoplayer.source.ads.AdsLoader
    public void handlePrepareError(final AdsMediaSource adsMediaSource, final int i, final int i2, final IOException iOException) {
        final Object adsId = adsMediaSource.getAdsId();
        putAndNotifyAdPlaybackStateUpdate(adsId, ((HlsAdSession) Preconditions.checkNotNull(this.adsMediaSourceSessionManager.getSession(adsId))).adPlaybackState.withAdLoadError(i, i2));
        if (this.isReleased || this.adsMediaSourceSessionManager.isUnsupportedContentMediaSource(adsId)) {
            return;
        }
        notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda6
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                HlsInterstitialsAdsLoader.Listener listener = (HlsInterstitialsAdsLoader.Listener) obj;
                listener.onPrepareError(adsMediaSource.getMediaItem(), adsId, i, i2, iOException);
            }
        });
    }

    @Override // androidx.media3.exoplayer.source.ads.AdsLoader
    public void stop(final AdsMediaSource adsMediaSource, AdsLoader.EventListener eventListener) {
        Object adsId = adsMediaSource.getAdsId();
        Preconditions.checkState(this.adsMediaSourceSessionManager.isStartedContentMediaSource(adsId) || this.isReleased);
        boolean zIsUnsupportedContentMediaSource = this.adsMediaSourceSessionManager.isUnsupportedContentMediaSource(adsId);
        final AdPlaybackState adPlaybackStateStopContentSource = this.adsMediaSourceSessionManager.stopContentSource(adsId);
        ExoPlayer exoPlayer = this.player;
        if (exoPlayer != null && this.adsMediaSourceSessionManager.isIdle()) {
            exoPlayer.removeListener(this.playerListener);
            if (this.isReleased) {
                this.player = null;
            }
        }
        if (!this.isReleased && !zIsUnsupportedContentMediaSource) {
            if (adPlaybackStateStopContentSource != null && (adsId instanceof String) && this.resumptionStates.containsKey(adsId)) {
                this.resumptionStates.put(adsId, adPlaybackStateStopContentSource);
            }
            notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda12
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj) {
                    AdsMediaSource adsMediaSource2 = adsMediaSource;
                    ((HlsInterstitialsAdsLoader.Listener) obj).onStop(adsMediaSource2.getMediaItem(), adsMediaSource2.getAdsId(), (AdPlaybackState) Preconditions.checkNotNull(adPlaybackStateStopContentSource));
                }
            });
        }
        if (this.pendingAssetListResolutionMessage == null || !adsMediaSource.getMediaItem().equals(((PlayerMessage) Util.castNonNull(this.pendingAssetListResolutionMessage)).getPayload())) {
            return;
        }
        cancelPendingAssetListResolutionMessage();
    }

    @Override // androidx.media3.exoplayer.source.ads.AdsLoader
    public void release() {
        if (this.adsMediaSourceSessionManager.isIdle()) {
            this.player = null;
        }
        clearAllAdResumptionStates();
        cancelPendingAssetListResolutionMessage();
        Loader loader = this.loader;
        if (loader != null) {
            loader.release();
            this.loader = null;
        }
        this.isReleased = true;
    }

    public boolean isReleased() {
        return this.isReleased;
    }

    private void startLoadingAssetList(final AssetListData assetListData) {
        cancelPendingAssetListResolutionMessage();
        getLoader().startLoading(new ParsingLoadable(this.dataSourceFactory.createDataSource(), (Uri) Preconditions.checkNotNull(assetListData.interstitial.assetListUri), 6, new AssetListParser()), new LoaderCallback(assetListData), 1);
        notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda11
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                HlsInterstitialsAdsLoader.AssetListData assetListData2 = assetListData;
                ((HlsInterstitialsAdsLoader.Listener) obj).onAssetListLoadStarted(assetListData2.mediaItem, assetListData2.adsId, assetListData2.adGroupIndex, assetListData2.adIndexInAdGroup);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void maybeExecuteOrSetNextAssetListResolutionMessage(Object obj, Timeline timeline, int i, long j, long j2) {
        long j3;
        Loader loader = this.loader;
        if (loader == null || !loader.isLoading()) {
            cancelPendingAssetListResolutionMessage();
            Timeline.Window window = timeline.getWindow(i, new Timeline.Window());
            long j4 = j2 + j;
            final RunnableAtPosition nextAssetResolution = getNextAssetResolution(obj, j4);
            if (nextAssetResolution == null) {
                return;
            }
            if (nextAssetResolution.adStartTimeUs != Long.MAX_VALUE) {
                j3 = nextAssetResolution.adStartTimeUs;
            } else {
                j3 = window.durationUs;
            }
            long jMax = Math.max(j4, j3 - (nextAssetResolution.targetDurationUs * 3));
            if (jMax - j4 < 200000) {
                nextAssetResolution.run();
                return;
            }
            long jMax2 = jMax - j;
            AdPlaybackState adPlaybackState = ((HlsAdSession) Preconditions.checkNotNull(this.adsMediaSourceSessionManager.getSession(obj))).adPlaybackState;
            int adGroupIndexForPositionUs = adPlaybackState.getAdGroupIndexForPositionUs(jMax, timeline.getPeriod(0, new Timeline.Period()).durationUs);
            if (adGroupIndexForPositionUs != -1) {
                AdPlaybackState.AdGroup adGroup = adPlaybackState.getAdGroup(adGroupIndexForPositionUs);
                jMax2 = Math.max(jMax2, (adGroup.timeUs + adGroup.contentResumeOffsetUs) - j);
            }
            PlayerMessage position = ((ExoPlayer) Preconditions.checkNotNull(this.player)).createMessage(new PlayerMessage.Target() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda2
                @Override // androidx.media3.exoplayer.PlayerMessage.Target
                public final void handleMessage(int i2, Object obj2) {
                    nextAssetResolution.run();
                }
            }).setPayload(window.mediaItem).setLooper((Looper) Preconditions.checkNotNull(Looper.myLooper())).setPosition(Math.max(Util.usToMs(jMax2), 0L));
            this.pendingAssetListResolutionMessage = position;
            position.send();
        }
    }

    private RunnableAtPosition getNextAssetResolution(Object obj, long j) {
        final AssetListData nextUnresolvedAssetListData;
        final HlsAdSession session = this.adsMediaSourceSessionManager.getSession(obj);
        if (session == null || (nextUnresolvedAssetListData = session.getNextUnresolvedAssetListData(j)) == null) {
            return null;
        }
        return new RunnableAtPosition(nextUnresolvedAssetListData.adGroupTimeUs, nextUnresolvedAssetListData.targetDurationUs, new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m9687x591387d5(session, nextUnresolvedAssetListData);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$getNextAssetResolution$13$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader, reason: not valid java name */
    /* synthetic */ void m9687x591387d5(HlsAdSession hlsAdSession, AssetListData assetListData) {
        if (hlsAdSession.removeUnresolvedAssetList(assetListData.adGroupTimeUs) != null) {
            startLoadingAssetList(assetListData);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cancelPendingAssetListResolutionMessage() {
        PlayerMessage playerMessage = this.pendingAssetListResolutionMessage;
        if (playerMessage != null) {
            playerMessage.cancel();
            this.pendingAssetListResolutionMessage = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long getUnresolvedAssetListWindowPositionForContentPositionUs(long j, Timeline timeline, int i) {
        int adGroupIndexForPositionUs;
        Timeline.Period period = timeline.getPeriod(i, new Timeline.Period());
        long j2 = j - period.positionInWindowUs;
        AdPlaybackState adPlaybackState = period.adPlaybackState;
        if (adPlaybackState.adsId != null && (adGroupIndexForPositionUs = adPlaybackState.getAdGroupIndexForPositionUs(j2, -9223372036854775807L)) != -1) {
            AdPlaybackState.AdGroup adGroup = adPlaybackState.getAdGroup(adGroupIndexForPositionUs);
            HlsAdSession session = this.adsMediaSourceSessionManager.getSession(adPlaybackState.adsId);
            if (session != null && session.unresolvedAssetLists.containsKey(Long.valueOf(adGroup.timeUs))) {
                return adGroup.timeUs - timeline.getWindow(period.windowIndex, new Timeline.Window()).positionInFirstPeriodUs;
            }
        }
        return -9223372036854775807L;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyListeners(Consumer<Listener> consumer) {
        for (int i = 0; i < this.listeners.size(); i++) {
            consumer.accept(this.listeners.get(i));
        }
    }

    private Loader getLoader() {
        if (this.loader == null) {
            this.loader = new Loader("HLS-interstitials");
        }
        return this.loader;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean putAndNotifyAdPlaybackStateUpdate(Object obj, AdPlaybackState adPlaybackState) {
        HlsAdSession session = this.adsMediaSourceSessionManager.getSession(obj);
        if (session == null) {
            return false;
        }
        AdPlaybackState adPlaybackState2 = session.adPlaybackState;
        session.adPlaybackState = adPlaybackState;
        if (adPlaybackState.equals(adPlaybackState2)) {
            return false;
        }
        if (session.eventListener == null) {
            this.adsMediaSourceSessionManager.stopContentSource(obj);
            return false;
        }
        session.eventListener.onAdPlaybackState(adPlaybackState);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyAssetResolutionFailed(Object obj, int i, int i2) {
        HlsAdSession session = this.adsMediaSourceSessionManager.getSession(obj);
        if (session != null) {
            putAndNotifyAdPlaybackStateUpdate(obj, session.adPlaybackState.withAdLoadError(i, i2));
        }
    }

    private static boolean isLiveMediaItem(MediaItem mediaItem, Timeline timeline) {
        int firstWindowIndex = timeline.getFirstWindowIndex(false);
        Timeline.Window window = new Timeline.Window();
        while (firstWindowIndex != -1) {
            timeline.getWindow(firstWindowIndex, window);
            if (window.mediaItem.equals(mediaItem)) {
                return window.isLive();
            }
            firstWindowIndex = timeline.getNextWindowIndex(firstWindowIndex, 0, false);
        }
        return false;
    }

    private static boolean isHlsMediaItem(MediaItem mediaItem) {
        MediaItem.LocalConfiguration localConfiguration = (MediaItem.LocalConfiguration) Preconditions.checkNotNull(mediaItem.localConfiguration);
        return Objects.equals(localConfiguration.mimeType, "application/x-mpegURL") || Util.inferContentType(localConfiguration.uri) == 2;
    }

    private AdPlaybackState mapInterstitialsForLive(MediaItem mediaItem, HlsMediaPlaylist hlsMediaPlaylist, AdPlaybackState adPlaybackState, HlsAdSession hlsAdSession, long j, long j2) {
        int i;
        LongSparseArray<List<HlsMediaPlaylist.Interstitial>> longSparseArrayFilterAndSortWithResolvedStartPositions = filterAndSortWithResolvedStartPositions(hlsMediaPlaylist.interstitials, hlsAdSession, hlsMediaPlaylist, j2, true);
        AdPlaybackState adPlaybackStateWithNewAdGroup = adPlaybackState;
        int i2 = 0;
        while (i2 < longSparseArrayFilterAndSortWithResolvedStartPositions.size()) {
            long jKeyAt = longSparseArrayFilterAndSortWithResolvedStartPositions.keyAt(i2);
            List<HlsMediaPlaylist.Interstitial> list = longSparseArrayFilterAndSortWithResolvedStartPositions.get(jKeyAt);
            int i3 = 0;
            while (i3 < list.size()) {
                HlsMediaPlaylist.Interstitial interstitial = list.get(i3);
                long j3 = jKeyAt - hlsMediaPlaylist.startTimeUs;
                if (j3 >= 0) {
                    i = i2;
                    if (hlsMediaPlaylist.durationUs + (hlsMediaPlaylist.targetDurationUs * 3) >= j3) {
                        long j4 = j + j3;
                        boolean z = true;
                        int i4 = adPlaybackStateWithNewAdGroup.adGroupCount - 1;
                        int i5 = adPlaybackStateWithNewAdGroup.adGroupCount - 2;
                        while (true) {
                            int i6 = i5;
                            int i7 = i4;
                            i4 = i6;
                            if (i4 < adPlaybackStateWithNewAdGroup.removedAdGroupCount) {
                                i4 = i7;
                                break;
                            }
                            AdPlaybackState.AdGroup adGroup = adPlaybackStateWithNewAdGroup.getAdGroup(i4);
                            if (adGroup.timeUs == j4) {
                                z = false;
                                break;
                            }
                            if (adGroup.timeUs < j4) {
                                i4++;
                                break;
                            }
                            i5 = i4 - 1;
                        }
                        if (z) {
                            if (i4 < getLowestValidAdGroupInsertionIndex(adPlaybackStateWithNewAdGroup)) {
                                Log.w(TAG, "Skipping insertion of interstitial attempted to be inserted behind an already initialized ad group.");
                            } else {
                                adPlaybackStateWithNewAdGroup = adPlaybackStateWithNewAdGroup.withNewAdGroup(i4, j4);
                                AdPlaybackState adPlaybackStateInsertOrUpdateInterstitialInAdGroup = insertOrUpdateInterstitialInAdGroup(hlsMediaPlaylist, mediaItem, interstitial, adPlaybackStateWithNewAdGroup, i4, hlsMediaPlaylist.targetDurationUs, hlsAdSession);
                                hlsAdSession.insertedInterstitialIds.add(interstitial.id);
                                adPlaybackStateWithNewAdGroup = adPlaybackStateInsertOrUpdateInterstitialInAdGroup;
                            }
                        } else {
                            AdPlaybackState adPlaybackStateInsertOrUpdateInterstitialInAdGroup2 = insertOrUpdateInterstitialInAdGroup(hlsMediaPlaylist, mediaItem, interstitial, adPlaybackStateWithNewAdGroup, i4, hlsMediaPlaylist.targetDurationUs, hlsAdSession);
                            hlsAdSession.insertedInterstitialIds.add(interstitial.id);
                            adPlaybackStateWithNewAdGroup = adPlaybackStateInsertOrUpdateInterstitialInAdGroup2;
                        }
                    }
                } else {
                    i = i2;
                }
                i3++;
                i2 = i;
            }
            i2++;
        }
        return maybeResolvePendingSnapInResolutions(adPlaybackStateWithNewAdGroup, hlsMediaPlaylist, hlsAdSession);
    }

    private AdPlaybackState maybeResolvePendingSnapInResolutions(AdPlaybackState adPlaybackState, HlsMediaPlaylist hlsMediaPlaylist, HlsAdSession hlsAdSession) {
        NavigableMap<Long, PendingSnapInResolution> navigableMapHeadMap = hlsAdSession.pendingSnapInResolutions.headMap(Long.valueOf(hlsMediaPlaylist.startTimeUs + hlsMediaPlaylist.durationUs), true);
        if (navigableMapHeadMap.isEmpty()) {
            return adPlaybackState;
        }
        Iterator<Map.Entry<Long, PendingSnapInResolution>> it = navigableMapHeadMap.entrySet().iterator();
        while (it.hasNext()) {
            PendingSnapInResolution value = it.next().getValue();
            HlsMediaPlaylist.Interstitial interstitialById = getInterstitialById(hlsMediaPlaylist, value.interstitialId);
            if (interstitialById != null) {
                long sumOfAssetListDurationsUs = hlsAdSession.getSumOfAssetListDurationsUs(interstitialById.id);
                if (sumOfAssetListDurationsUs == -9223372036854775807L) {
                    sumOfAssetListDurationsUs = resolveInterstitialDurationUs(interstitialById, 0L);
                }
                long jResolveInterstitialResumeOffsetUs = resolveInterstitialResumeOffsetUs(interstitialById, sumOfAssetListDurationsUs, hlsMediaPlaylist);
                AdPlaybackState.AdGroup adGroup = adPlaybackState.getAdGroup(value.adGroupIndex);
                if (interstitialById.resumeOffsetUs != -9223372036854775807L) {
                    sumOfAssetListDurationsUs = interstitialById.resumeOffsetUs;
                }
                adPlaybackState = adPlaybackState.withContentResumeOffsetUs(value.adGroupIndex, (adGroup.contentResumeOffsetUs - sumOfAssetListDurationsUs) + jResolveInterstitialResumeOffsetUs);
            }
            it.remove();
        }
        return adPlaybackState;
    }

    private LongSparseArray<List<HlsMediaPlaylist.Interstitial>> filterAndSortWithResolvedStartPositions(ImmutableList<HlsMediaPlaylist.Interstitial> immutableList, HlsAdSession hlsAdSession, HlsMediaPlaylist hlsMediaPlaylist, long j, boolean z) {
        List<HlsMediaPlaylist.Interstitial> arrayList;
        LongSparseArray<List<HlsMediaPlaylist.Interstitial>> longSparseArray = new LongSparseArray<>();
        for (int i = 0; i < immutableList.size(); i++) {
            HlsMediaPlaylist.Interstitial interstitial = immutableList.get(i);
            if (!hlsAdSession.insertedInterstitialIds.contains(interstitial.id) && (!z || !interstitial.cue.contains("POST"))) {
                long jResolveInterstitialStartTimeUs = resolveInterstitialStartTimeUs(interstitial, hlsMediaPlaylist, j);
                if (longSparseArray.indexOfKey(jResolveInterstitialStartTimeUs) < 0) {
                    arrayList = new ArrayList<>();
                } else {
                    arrayList = longSparseArray.get(jResolveInterstitialStartTimeUs);
                }
                longSparseArray.put(jResolveInterstitialStartTimeUs, arrayList);
                arrayList.add(interstitial);
            }
        }
        return longSparseArray;
    }

    private AdPlaybackState mapInterstitialsForVod(MediaItem mediaItem, HlsMediaPlaylist hlsMediaPlaylist, AdPlaybackState adPlaybackState, HlsAdSession hlsAdSession, long j, long j2, long j3) {
        int i;
        int i2;
        AdPlaybackState adPlaybackStateWithNewAdGroup = adPlaybackState;
        Preconditions.checkArgument(adPlaybackStateWithNewAdGroup.adGroupCount == adPlaybackStateWithNewAdGroup.removedAdGroupCount);
        LongSparseArray<List<HlsMediaPlaylist.Interstitial>> longSparseArrayFilterAndSortWithResolvedStartPositions = filterAndSortWithResolvedStartPositions(hlsMediaPlaylist.interstitials, hlsAdSession, hlsMediaPlaylist, j2, false);
        HlsMediaPlaylist hlsMediaPlaylist2 = hlsMediaPlaylist;
        long j4 = hlsMediaPlaylist2.startTimeUs + j2;
        long j5 = j4 + j;
        int i3 = 0;
        while (i3 < longSparseArrayFilterAndSortWithResolvedStartPositions.size()) {
            int i4 = 0;
            for (List<HlsMediaPlaylist.Interstitial> list = longSparseArrayFilterAndSortWithResolvedStartPositions.get(longSparseArrayFilterAndSortWithResolvedStartPositions.keyAt(i3)); i4 < list.size(); list = list) {
                HlsMediaPlaylist.Interstitial interstitial = list.get(i4);
                long jResolveInterstitialStartTimeUs = resolveInterstitialStartTimeUs(interstitial, hlsMediaPlaylist2, j3);
                if (jResolveInterstitialStartTimeUs < j4 && interstitial.cue.contains(HlsMediaPlaylist.Interstitial.CUE_TRIGGER_PRE)) {
                    jResolveInterstitialStartTimeUs = j4;
                } else if (jResolveInterstitialStartTimeUs <= j5 || !interstitial.cue.contains("POST")) {
                    if (jResolveInterstitialStartTimeUs < j4 || j5 < jResolveInterstitialStartTimeUs) {
                        i = i4;
                    }
                    i4 = i + 1;
                    hlsMediaPlaylist2 = hlsMediaPlaylist;
                } else {
                    jResolveInterstitialStartTimeUs = j5;
                }
                long j6 = j5 == jResolveInterstitialStartTimeUs ? Long.MIN_VALUE : jResolveInterstitialStartTimeUs - hlsMediaPlaylist2.startTimeUs;
                int i5 = i4;
                int adGroupIndexForPositionUs = adPlaybackStateWithNewAdGroup.getAdGroupIndexForPositionUs(j6, hlsMediaPlaylist2.durationUs);
                if (adGroupIndexForPositionUs == -1) {
                    i2 = adPlaybackStateWithNewAdGroup.removedAdGroupCount;
                    adPlaybackStateWithNewAdGroup = adPlaybackStateWithNewAdGroup.withNewAdGroup(adPlaybackStateWithNewAdGroup.removedAdGroupCount, j6);
                } else if (adPlaybackStateWithNewAdGroup.getAdGroup(adGroupIndexForPositionUs).timeUs != j6) {
                    i2 = adGroupIndexForPositionUs + 1;
                    adPlaybackStateWithNewAdGroup = adPlaybackStateWithNewAdGroup.withNewAdGroup(i2, j6);
                } else {
                    i2 = adGroupIndexForPositionUs;
                }
                i = i5;
                adPlaybackStateWithNewAdGroup = insertOrUpdateInterstitialInAdGroup(hlsMediaPlaylist2, mediaItem, interstitial, adPlaybackStateWithNewAdGroup, i2, hlsMediaPlaylist2.targetDurationUs, hlsAdSession);
                hlsAdSession.insertedInterstitialIds.add(interstitial.id);
                i4 = i + 1;
                hlsMediaPlaylist2 = hlsMediaPlaylist;
            }
            i3++;
            hlsMediaPlaylist2 = hlsMediaPlaylist;
        }
        return adPlaybackStateWithNewAdGroup;
    }

    private AdPlaybackState insertOrUpdateInterstitialInAdGroup(HlsMediaPlaylist hlsMediaPlaylist, MediaItem mediaItem, HlsMediaPlaylist.Interstitial interstitial, AdPlaybackState adPlaybackState, int i, long j, HlsAdSession hlsAdSession) {
        long[] jArr;
        AdPlaybackState.AdGroup adGroup = adPlaybackState.getAdGroup(i);
        if (adGroup.getIndexOfAdId(interstitial.id) != -1) {
            return adPlaybackState;
        }
        int iMax = Math.max(adGroup.count, 0);
        long jResolveInterstitialDurationUs = resolveInterstitialDurationUs(interstitial, -9223372036854775807L);
        if (iMax == 0) {
            jArr = new long[1];
        } else {
            long[] jArr2 = adGroup.durationsUs;
            long[] jArr3 = new long[jArr2.length + 1];
            System.arraycopy(jArr2, 0, jArr3, 0, jArr2.length);
            jArr = jArr3;
        }
        jArr[jArr.length - 1] = interstitial.playoutLimitUs;
        AdPlaybackState adPlaybackStateWithContentResumeOffsetUs = adPlaybackState.withAdCount(i, iMax + 1).withAdId(i, iMax, interstitial.id).withAdDurationsUs(i, jArr).withContentResumeOffsetUs(i, Math.max(adGroup.contentResumeOffsetUs, 0L) + getResumeOffsetUsOrDeferSnapInResolution(interstitial, jResolveInterstitialDurationUs, i, hlsMediaPlaylist, hlsAdSession));
        if (interstitial.skipControlDurationUs != -9223372036854775807L || interstitial.skipControlOffsetUs != -9223372036854775807L || interstitial.skipControlLabelId != null) {
            adPlaybackStateWithContentResumeOffsetUs = adPlaybackStateWithContentResumeOffsetUs.withAdSkipInfo(i, iMax, new AdPlaybackState.SkipInfo(interstitial.skipControlOffsetUs, interstitial.skipControlDurationUs, interstitial.skipControlLabelId));
        }
        AdPlaybackState adPlaybackState2 = adPlaybackStateWithContentResumeOffsetUs;
        if (interstitial.assetUri != null) {
            return adPlaybackState2.withAvailableAdMediaItem(i, iMax, new MediaItem.Builder().setUri(interstitial.assetUri).setMimeType("application/x-mpegURL").build());
        }
        hlsAdSession.addUnresolvedAssetList(interstitial, i, iMax, adGroup.timeUs, j);
        return adPlaybackState2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long getResumeOffsetUsOrDeferSnapInResolution(HlsMediaPlaylist.Interstitial interstitial, long j, int i, HlsMediaPlaylist hlsMediaPlaylist, HlsAdSession hlsAdSession) {
        if (interstitial.resumeOffsetUs != -9223372036854775807L) {
            return interstitial.resumeOffsetUs;
        }
        long j2 = j != -9223372036854775807L ? j : 0L;
        if (interstitial.snapTypes.contains(HlsMediaPlaylist.Interstitial.SNAP_TYPE_IN)) {
            long j3 = interstitial.startDateUnixUs + j2;
            if (j3 < hlsMediaPlaylist.startTimeUs + hlsMediaPlaylist.durationUs) {
                return resolveInterstitialResumeOffsetUs(interstitial, j, hlsMediaPlaylist);
            }
            hlsAdSession.addPendingSnapInResolution(j3, i, interstitial);
        }
        return j2;
    }

    private static int getLowestValidAdGroupInsertionIndex(AdPlaybackState adPlaybackState) {
        int i = adPlaybackState.adGroupCount;
        while (true) {
            i--;
            if (i >= adPlaybackState.removedAdGroupCount) {
                for (int i2 : adPlaybackState.getAdGroup(i).states) {
                    if (i2 != 0) {
                        return i + 1;
                    }
                }
            } else {
                return adPlaybackState.removedAdGroupCount;
            }
        }
    }

    private static long resolveInterstitialDurationUs(HlsMediaPlaylist.Interstitial interstitial, long j) {
        if (interstitial.playoutLimitUs != -9223372036854775807L) {
            return interstitial.playoutLimitUs;
        }
        if (interstitial.durationUs != -9223372036854775807L) {
            return interstitial.durationUs;
        }
        if (interstitial.endDateUnixUs != -9223372036854775807L) {
            return interstitial.endDateUnixUs - interstitial.startDateUnixUs;
        }
        return interstitial.plannedDurationUs != -9223372036854775807L ? interstitial.plannedDurationUs : j;
    }

    private static long resolveInterstitialStartTimeUs(HlsMediaPlaylist.Interstitial interstitial, HlsMediaPlaylist hlsMediaPlaylist, long j) {
        if (interstitial.cue.contains(HlsMediaPlaylist.Interstitial.CUE_TRIGGER_PRE)) {
            return hlsMediaPlaylist.startTimeUs + j;
        }
        if (interstitial.cue.contains("POST")) {
            return hlsMediaPlaylist.startTimeUs + hlsMediaPlaylist.durationUs;
        }
        if (interstitial.snapTypes.contains(HlsMediaPlaylist.Interstitial.SNAP_TYPE_OUT)) {
            return getClosestSegmentBoundaryUs(interstitial.startDateUnixUs, hlsMediaPlaylist);
        }
        return interstitial.startDateUnixUs;
    }

    private static long resolveInterstitialResumeOffsetUs(HlsMediaPlaylist.Interstitial interstitial, long j, HlsMediaPlaylist hlsMediaPlaylist) {
        long jResolveInterstitialDurationUs;
        long closestSegmentBoundaryUs;
        if (!interstitial.snapTypes.contains(HlsMediaPlaylist.Interstitial.SNAP_TYPE_IN)) {
            if (interstitial.resumeOffsetUs != -9223372036854775807L) {
                return interstitial.resumeOffsetUs;
            }
            return resolveInterstitialDurationUs(interstitial, j);
        }
        if (interstitial.resumeOffsetUs != -9223372036854775807L) {
            jResolveInterstitialDurationUs = interstitial.resumeOffsetUs;
        } else {
            if (j == -9223372036854775807L) {
                j = 0;
            }
            jResolveInterstitialDurationUs = resolveInterstitialDurationUs(interstitial, j);
        }
        if (interstitial.snapTypes.contains(HlsMediaPlaylist.Interstitial.SNAP_TYPE_OUT)) {
            closestSegmentBoundaryUs = getClosestSegmentBoundaryUs(interstitial.startDateUnixUs, hlsMediaPlaylist);
        } else {
            closestSegmentBoundaryUs = interstitial.startDateUnixUs;
        }
        return Math.max(0L, getClosestSegmentBoundaryUs(jResolveInterstitialDurationUs + closestSegmentBoundaryUs, hlsMediaPlaylist) - closestSegmentBoundaryUs);
    }

    HlsMediaPlaylist.Interstitial getAssetListInterstitial(Object obj, String str) {
        HlsMediaPlaylist.Interstitial interstitialById;
        HlsAdSession session = this.adsMediaSourceSessionManager.getSession(obj);
        HlsMediaPlaylist hlsMediaPlaylist = session != null ? session.lastProcessedPlaylist : null;
        if (hlsMediaPlaylist == null || (interstitialById = getInterstitialById(hlsMediaPlaylist, str)) == null || interstitialById.assetListUri == null) {
            return null;
        }
        return interstitialById;
    }

    private static HlsMediaPlaylist.Interstitial getInterstitialById(HlsMediaPlaylist hlsMediaPlaylist, String str) {
        for (int i = 0; i < hlsMediaPlaylist.interstitials.size(); i++) {
            HlsMediaPlaylist.Interstitial interstitial = hlsMediaPlaylist.interstitials.get(i);
            if (interstitial.id.equals(str)) {
                return interstitial;
            }
        }
        return null;
    }

    static long getClosestSegmentBoundaryUs(long j, HlsMediaPlaylist hlsMediaPlaylist) {
        long j2;
        long j3;
        long j4 = j - hlsMediaPlaylist.startTimeUs;
        if (j4 <= 0 || hlsMediaPlaylist.segments.isEmpty()) {
            return hlsMediaPlaylist.startTimeUs;
        }
        if (j4 >= hlsMediaPlaylist.durationUs) {
            j2 = hlsMediaPlaylist.startTimeUs;
            j3 = hlsMediaPlaylist.durationUs;
        } else {
            int size = hlsMediaPlaylist.segments.size() - 1;
            int i = 0;
            int i2 = 0;
            while (i <= size) {
                i2 = ((size - i) / 2) + i;
                HlsMediaPlaylist.Segment segment = hlsMediaPlaylist.segments.get(i2);
                long j5 = segment.relativeStartTimeUs;
                long j6 = segment.durationUs + j5;
                if (j4 >= j5 && j4 <= j6) {
                    break;
                }
                if (j4 < j5) {
                    size = i2 - 1;
                } else {
                    i = i2 + 1;
                }
            }
            HlsMediaPlaylist.Segment segment2 = hlsMediaPlaylist.segments.get(i2);
            if (j4 - segment2.relativeStartTimeUs < Math.abs(j4 - (segment2.relativeStartTimeUs + segment2.durationUs))) {
                j2 = hlsMediaPlaylist.startTimeUs;
                j3 = segment2.relativeStartTimeUs;
            } else {
                j2 = hlsMediaPlaylist.startTimeUs + segment2.relativeStartTimeUs;
                j3 = segment2.durationUs;
            }
        }
        return j2 + j3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    class PlayerListener implements Player.Listener {
        private final Timeline.Period period;

        private PlayerListener() {
            this.period = new Timeline.Period();
        }

        @Override // androidx.media3.common.Player.Listener
        public void onMetadata(final Metadata metadata) {
            Util.postOrRun(HlsInterstitialsAdsLoader.this.handler, new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9698x75c25023(metadata);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: handleMetadataInternal, reason: merged with bridge method [inline-methods] */
        public void m9698x75c25023(final Metadata metadata) {
            ExoPlayer exoPlayer = HlsInterstitialsAdsLoader.this.player;
            if (exoPlayer == null || !exoPlayer.isPlayingAd()) {
                return;
            }
            exoPlayer.getCurrentTimeline().getPeriod(exoPlayer.getCurrentPeriodIndex(), this.period);
            final Object obj = this.period.adPlaybackState.adsId;
            if (obj == null || HlsInterstitialsAdsLoader.this.adsMediaSourceSessionManager.getSession(obj) == null) {
                return;
            }
            final MediaItem mediaItem = (MediaItem) Preconditions.checkNotNull(exoPlayer.getCurrentMediaItem());
            final int currentAdGroupIndex = exoPlayer.getCurrentAdGroupIndex();
            final int currentAdIndexInAdGroup = exoPlayer.getCurrentAdIndexInAdGroup();
            HlsInterstitialsAdsLoader.this.notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda9
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj2) {
                    ((HlsInterstitialsAdsLoader.Listener) obj2).onMetadata(mediaItem, obj, currentAdGroupIndex, currentAdIndexInAdGroup, metadata);
                }
            });
        }

        @Override // androidx.media3.common.Player.Listener
        public void onTimelineChanged(final Timeline timeline, int i) {
            Util.postOrRun(HlsInterstitialsAdsLoader.this.handler, new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9701x41fbdad5(timeline);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onTimelineChanged$2$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$PlayerListener, reason: not valid java name */
        /* synthetic */ void m9701x41fbdad5(Timeline timeline) {
            if (timeline.isEmpty()) {
                HlsInterstitialsAdsLoader.this.cancelPendingAssetListResolutionMessage();
            }
        }

        @Override // androidx.media3.common.Player.Listener
        public void onPositionDiscontinuity(final Player.PositionInfo positionInfo, final Player.PositionInfo positionInfo2, final int i) {
            Util.postOrRun(HlsInterstitialsAdsLoader.this.handler, new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9700xbe1429ef(positionInfo, positionInfo2, i);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onPositionDiscontinuity$6$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$PlayerListener, reason: not valid java name */
        /* synthetic */ void m9700xbe1429ef(final Player.PositionInfo positionInfo, final Player.PositionInfo positionInfo2, int i) {
            long j;
            long j2;
            if (HlsInterstitialsAdsLoader.this.player == null || positionInfo.mediaItem == null || positionInfo2.mediaItem == null || i == 4 || i == 6 || i == 5) {
                HlsInterstitialsAdsLoader.this.cancelPendingAssetListResolutionMessage();
                return;
            }
            Timeline currentTimeline = HlsInterstitialsAdsLoader.this.player.getCurrentTimeline();
            currentTimeline.getPeriod(positionInfo2.periodIndex, this.period);
            final Object obj = this.period.adPlaybackState.adsId;
            if (obj == null) {
                HlsInterstitialsAdsLoader.this.cancelPendingAssetListResolutionMessage();
                return;
            }
            HlsAdSession session = HlsInterstitialsAdsLoader.this.adsMediaSourceSessionManager.getSession(obj);
            if (session == null) {
                HlsInterstitialsAdsLoader.this.cancelPendingAssetListResolutionMessage();
                return;
            }
            if (i == 0) {
                if (positionInfo.adGroupIndex != -1) {
                    markAdAsPlayedAndNotifyListeners(positionInfo.mediaItem, obj, positionInfo.adGroupIndex, positionInfo.adIndexInAdGroup);
                }
                if (positionInfo2.adIndexInAdGroup != -1) {
                    if (session.awaitingFirstAdToStart) {
                        session.awaitingFirstAdToStart = false;
                    }
                    HlsInterstitialsAdsLoader.this.notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda5
                        @Override // androidx.media3.common.util.Consumer
                        public final void accept(Object obj2) {
                            Player.PositionInfo positionInfo3 = positionInfo2;
                            ((HlsInterstitialsAdsLoader.Listener) obj2).onAdStarted((MediaItem) Preconditions.checkNotNull(positionInfo3.mediaItem), obj, positionInfo3.adGroupIndex, positionInfo3.adIndexInAdGroup);
                        }
                    });
                    return;
                }
                return;
            }
            if (i != 1 && i != 2) {
                if (positionInfo.adGroupIndex == -1 || i != 3) {
                    return;
                }
                HlsInterstitialsAdsLoader.this.notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda7
                    @Override // androidx.media3.common.util.Consumer
                    public final void accept(Object obj2) {
                        Player.PositionInfo positionInfo3 = positionInfo;
                        ((HlsInterstitialsAdsLoader.Listener) obj2).onAdSkipped((MediaItem) Preconditions.checkNotNull(positionInfo3.mediaItem), obj, positionInfo3.adGroupIndex, positionInfo3.adIndexInAdGroup);
                    }
                });
                return;
            }
            long jMsToUs = Util.msToUs(positionInfo2.contentPositionMs);
            long unresolvedAssetListWindowPositionForContentPositionUs = HlsInterstitialsAdsLoader.this.getUnresolvedAssetListWindowPositionForContentPositionUs(jMsToUs, currentTimeline, positionInfo2.periodIndex);
            HlsInterstitialsAdsLoader hlsInterstitialsAdsLoader = HlsInterstitialsAdsLoader.this;
            int i2 = positionInfo2.mediaItemIndex;
            long j3 = -this.period.positionInWindowUs;
            if (unresolvedAssetListWindowPositionForContentPositionUs != -9223372036854775807L) {
                j2 = unresolvedAssetListWindowPositionForContentPositionUs;
                j = j3;
            } else {
                j = j3;
                j2 = jMsToUs;
            }
            hlsInterstitialsAdsLoader.maybeExecuteOrSetNextAssetListResolutionMessage(obj, currentTimeline, i2, j, j2);
            if (positionInfo.adIndexInAdGroup != -1 || positionInfo2.adIndexInAdGroup == -1) {
                return;
            }
            HlsInterstitialsAdsLoader.this.notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda6
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj2) {
                    Player.PositionInfo positionInfo3 = positionInfo2;
                    ((HlsInterstitialsAdsLoader.Listener) obj2).onAdStarted((MediaItem) Preconditions.checkNotNull(positionInfo3.mediaItem), obj, positionInfo3.adGroupIndex, positionInfo3.adIndexInAdGroup);
                }
            });
        }

        @Override // androidx.media3.common.Player.Listener
        public void onPlaybackStateChanged(final int i) {
            Util.postOrRun(HlsInterstitialsAdsLoader.this.handler, new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9699xc67a368c(i);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onPlaybackStateChanged$8$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$PlayerListener, reason: not valid java name */
        /* synthetic */ void m9699xc67a368c(int i) {
            HlsAdSession session;
            final ExoPlayer exoPlayer = HlsInterstitialsAdsLoader.this.player;
            if (i == 3 && exoPlayer != null && exoPlayer.isPlayingAd()) {
                exoPlayer.getCurrentTimeline().getPeriod(exoPlayer.getCurrentPeriodIndex(), this.period);
                final Object obj = this.period.adPlaybackState.adsId;
                if (obj == null || (session = HlsInterstitialsAdsLoader.this.adsMediaSourceSessionManager.getSession(obj)) == null || !session.awaitingFirstAdToStart) {
                    return;
                }
                session.awaitingFirstAdToStart = false;
                HlsInterstitialsAdsLoader.this.notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda0
                    @Override // androidx.media3.common.util.Consumer
                    public final void accept(Object obj2) {
                        Player player = exoPlayer;
                        ((HlsInterstitialsAdsLoader.Listener) obj2).onAdStarted((MediaItem) Preconditions.checkNotNull(player.getCurrentMediaItem()), obj, player.getCurrentAdGroupIndex(), player.getCurrentAdIndexInAdGroup());
                    }
                });
            }
        }

        private void markAdAsPlayedAndNotifyListeners(final MediaItem mediaItem, final Object obj, final int i, final int i2) {
            HlsAdSession session = HlsInterstitialsAdsLoader.this.adsMediaSourceSessionManager.getSession(obj);
            if (session != null) {
                AdPlaybackState adPlaybackState = session.adPlaybackState;
                if (adPlaybackState.getAdGroup(i).states[i2] == 1) {
                    HlsInterstitialsAdsLoader.this.putAndNotifyAdPlaybackStateUpdate(obj, adPlaybackState.withPlayedAd(i, i2));
                    HlsInterstitialsAdsLoader.this.notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda3
                        @Override // androidx.media3.common.util.Consumer
                        public final void accept(Object obj2) {
                            ((HlsInterstitialsAdsLoader.Listener) obj2).onAdCompleted(mediaItem, obj, i, i2);
                        }
                    });
                }
            }
        }
    }

    static final class HlsAdSession {
        private final Object adsId;
        private final MediaItem contentMediaItem;
        private final AdsLoader.EventListener eventListener;
        private HlsMediaPlaylist lastProcessedPlaylist;
        private final Map<String, long[]> assetListDurations = new HashMap();
        private final Set<String> insertedInterstitialIds = new HashSet();
        final TreeMap<Long, AssetListData> unresolvedAssetLists = new TreeMap<>();
        final TreeMap<Long, PendingSnapInResolution> pendingSnapInResolutions = new TreeMap<>();
        private AdPlaybackState adPlaybackState = AdPlaybackState.NONE;
        private boolean awaitingFirstAdToStart = true;

        HlsAdSession(Object obj, MediaItem mediaItem, AdsLoader.EventListener eventListener) {
            this.adsId = obj;
            this.contentMediaItem = mediaItem;
            this.eventListener = eventListener;
        }

        AssetListData getNextUnresolvedAssetListData(long j) {
            Map.Entry<Long, AssetListData> entryCeilingEntry = this.unresolvedAssetLists.ceilingEntry(Long.valueOf(j));
            if (entryCeilingEntry != null) {
                return entryCeilingEntry.getValue();
            }
            return null;
        }

        void addUnresolvedAssetList(HlsMediaPlaylist.Interstitial interstitial, int i, int i2, long j, long j2) {
            long j3 = j != Long.MIN_VALUE ? j : Long.MAX_VALUE;
            this.unresolvedAssetLists.put(Long.valueOf(j3), new AssetListData(this.contentMediaItem, this.adsId, interstitial, i, i2, j3, j2));
        }

        AssetListData removeUnresolvedAssetList(long j) {
            if (j == Long.MIN_VALUE) {
                j = Long.MAX_VALUE;
            }
            return this.unresolvedAssetLists.remove(Long.valueOf(j));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setAssetListDurations(String str, long[] jArr) {
            this.assetListDurations.put(str, jArr);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void removeAssetListDurations(String str) {
            this.assetListDurations.remove(str);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public long getSumOfAssetListDurationsUs(String str) {
            long[] jArr = this.assetListDurations.get(str);
            if (jArr == null) {
                return -9223372036854775807L;
            }
            long j = 0;
            for (long j2 : jArr) {
                j += j2;
            }
            return j;
        }

        void addPendingSnapInResolution(long j, int i, HlsMediaPlaylist.Interstitial interstitial) {
            PendingSnapInResolution pendingSnapInResolution = new PendingSnapInResolution(i, interstitial.id);
            Iterator<Map.Entry<Long, PendingSnapInResolution>> it = this.pendingSnapInResolutions.entrySet().iterator();
            while (it.hasNext()) {
                if (pendingSnapInResolution.equals(it.next().getValue())) {
                    it.remove();
                    break;
                }
            }
            this.pendingSnapInResolutions.put(Long.valueOf(j), pendingSnapInResolution);
        }
    }

    static final class AdsMediaSourceSessionManager {
        private final Map<Object, HlsAdSession> activeSessions = new HashMap();
        private final Set<Object> unsupportedAdsIds = new HashSet();

        public HlsAdSession getSession(Object obj) {
            return this.activeSessions.get(obj);
        }

        public Collection<HlsAdSession> getSessions() {
            return this.activeSessions.values();
        }

        public boolean isIdle() {
            return this.activeSessions.isEmpty();
        }

        public void startContentSource(Object obj, MediaItem mediaItem, AdsLoader.EventListener eventListener) {
            if (this.activeSessions.get(obj) != null) {
                throw new IllegalStateException("session of adsId already started. adsId=" + obj);
            }
            this.activeSessions.put(obj, new HlsAdSession(obj, mediaItem, eventListener));
        }

        public boolean isStartedContentMediaSource(Object obj) {
            return this.activeSessions.containsKey(obj);
        }

        public void addUnsupportedContentMediaSource(Object obj) {
            this.unsupportedAdsIds.add(obj);
        }

        public boolean isUnsupportedContentMediaSource(Object obj) {
            return this.unsupportedAdsIds.contains(obj);
        }

        public AdPlaybackState stopContentSource(Object obj) {
            HlsAdSession hlsAdSessionRemove = this.activeSessions.remove(obj);
            this.unsupportedAdsIds.remove(obj);
            if (hlsAdSessionRemove != null) {
                return hlsAdSessionRemove.adPlaybackState;
            }
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    class LoaderCallback implements Loader.Callback<ParsingLoadable<Pair<AssetList, JSONObject>>> {
        private final AssetListData assetListData;
        private final Timeline.Window window = new Timeline.Window();

        public LoaderCallback(AssetListData assetListData) {
            this.assetListData = assetListData;
        }

        @Override // androidx.media3.exoplayer.upstream.Loader.Callback
        public void onLoadCompleted(final ParsingLoadable<Pair<AssetList, JSONObject>> parsingLoadable, long j, long j2) {
            Util.postOrRun(HlsInterstitialsAdsLoader.this.handler, new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$LoaderCallback$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9696x531e3c06(parsingLoadable);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onLoadCompleted$2$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$LoaderCallback, reason: not valid java name */
        /* synthetic */ void m9696x531e3c06(ParsingLoadable parsingLoadable) {
            final Pair pair = (Pair) Preconditions.checkNotNull((Pair) parsingLoadable.getResult());
            final AssetList assetList = (AssetList) pair.first;
            HlsAdSession session = HlsInterstitialsAdsLoader.this.adsMediaSourceSessionManager.getSession(this.assetListData.adsId);
            if (session == null) {
                return;
            }
            AdPlaybackState adPlaybackStateWithAdId = session.adPlaybackState;
            if (adPlaybackStateWithAdId.getAdGroup(this.assetListData.adGroupIndex).states[this.assetListData.adIndexInAdGroup] != 0) {
                maybeContinueAssetResolution();
                HlsInterstitialsAdsLoader.this.notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$LoaderCallback$$ExternalSyntheticLambda3
                    @Override // androidx.media3.common.util.Consumer
                    public final void accept(Object obj) {
                        this.f$0.m9694x4e88d248((HlsInterstitialsAdsLoader.Listener) obj);
                    }
                });
                return;
            }
            if (assetList == null || assetList.assets.isEmpty()) {
                handleAssetResolutionFailed(new IOException("empty asset list"), false);
                return;
            }
            AdPlaybackState.AdGroup adGroup = ((AdPlaybackState) Preconditions.checkNotNull(adPlaybackStateWithAdId)).getAdGroup(this.assetListData.adGroupIndex);
            int i = adGroup.count;
            if (assetList.assets.size() > 1) {
                adPlaybackStateWithAdId = adPlaybackStateWithAdId.withAdCount(this.assetListData.adGroupIndex, (assetList.assets.size() + i) - 1);
                adGroup = adPlaybackStateWithAdId.getAdGroup(this.assetListData.adGroupIndex);
            }
            int i2 = this.assetListData.adIndexInAdGroup;
            long[] jArr = new long[assetList.assets.size()];
            long[] jArr2 = (long[]) adGroup.durationsUs.clone();
            long j = 0;
            for (int i3 = 0; i3 < assetList.assets.size(); i3++) {
                Asset asset = assetList.assets.get(i3);
                if (i3 > 0) {
                    i2 = (i + i3) - 1;
                }
                jArr2[i2] = asset.durationUs;
                jArr[i3] = asset.durationUs;
                j += asset.durationUs;
                adPlaybackStateWithAdId = adPlaybackStateWithAdId.withAvailableAdMediaItem(this.assetListData.adGroupIndex, i2, new MediaItem.Builder().setUri(asset.uri).setMimeType("application/x-mpegURL").build()).withAdId(this.assetListData.adGroupIndex, i2, this.assetListData.interstitial.id);
                if (assetList.skipInfo != null) {
                    adPlaybackStateWithAdId = adPlaybackStateWithAdId.withAdSkipInfo(this.assetListData.adGroupIndex, i2, assetList.skipInfo);
                }
            }
            session.setAssetListDurations(this.assetListData.interstitial.id, jArr);
            HlsInterstitialsAdsLoader.this.putAndNotifyAdPlaybackStateUpdate(this.assetListData.adsId, adPlaybackStateWithAdId.withAdDurationsUs(this.assetListData.adGroupIndex, jArr2).withContentResumeOffsetUs(this.assetListData.adGroupIndex, HlsInterstitialsAdsLoader.this.getResumeOffsetUsOrDeferSnapInResolution(this.assetListData.interstitial, j, this.assetListData.adGroupIndex, (HlsMediaPlaylist) Preconditions.checkNotNull(session.lastProcessedPlaylist), session)));
            HlsInterstitialsAdsLoader.this.notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$LoaderCallback$$ExternalSyntheticLambda4
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj) {
                    this.f$0.m9695xd0d38727(assetList, pair, (HlsInterstitialsAdsLoader.Listener) obj);
                }
            });
            maybeContinueAssetResolution();
        }

        /* JADX INFO: renamed from: lambda$onLoadCompleted$0$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$LoaderCallback, reason: not valid java name */
        /* synthetic */ void m9694x4e88d248(Listener listener) {
            listener.onAssetListLoadFailed(this.assetListData.mediaItem, this.assetListData.adsId, this.assetListData.adGroupIndex, this.assetListData.adIndexInAdGroup, null, true);
        }

        /* JADX INFO: renamed from: lambda$onLoadCompleted$1$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$LoaderCallback, reason: not valid java name */
        /* synthetic */ void m9695xd0d38727(AssetList assetList, Pair pair, Listener listener) {
            listener.onAssetListLoadCompleted(this.assetListData.mediaItem, this.assetListData.adsId, this.assetListData.adGroupIndex, this.assetListData.adIndexInAdGroup, assetList, (JSONObject) pair.second);
        }

        @Override // androidx.media3.exoplayer.upstream.Loader.Callback
        public void onLoadCanceled(ParsingLoadable<Pair<AssetList, JSONObject>> parsingLoadable, long j, long j2, boolean z) {
            Util.postOrRun(HlsInterstitialsAdsLoader.this.handler, new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$LoaderCallback$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9693x53f63d13();
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onLoadCanceled$3$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$LoaderCallback, reason: not valid java name */
        /* synthetic */ void m9693x53f63d13() {
            handleAssetResolutionFailed(null, true);
        }

        /* JADX INFO: renamed from: lambda$onLoadError$4$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$LoaderCallback, reason: not valid java name */
        /* synthetic */ void m9697xe3eba7a7(IOException iOException) {
            handleAssetResolutionFailed(iOException, false);
        }

        @Override // androidx.media3.exoplayer.upstream.Loader.Callback
        public Loader.LoadErrorAction onLoadError(ParsingLoadable<Pair<AssetList, JSONObject>> parsingLoadable, long j, long j2, final IOException iOException, int i) {
            Util.postOrRun(HlsInterstitialsAdsLoader.this.handler, new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$LoaderCallback$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9697xe3eba7a7(iOException);
                }
            });
            return Loader.DONT_RETRY;
        }

        private void handleAssetResolutionFailed(final IOException iOException, final boolean z) {
            HlsInterstitialsAdsLoader.this.notifyAssetResolutionFailed(this.assetListData.adsId, this.assetListData.adGroupIndex, this.assetListData.adIndexInAdGroup);
            HlsInterstitialsAdsLoader.this.notifyListeners(new Consumer() { // from class: androidx.media3.exoplayer.hls.HlsInterstitialsAdsLoader$LoaderCallback$$ExternalSyntheticLambda2
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj) {
                    this.f$0.m9692x63729e18(iOException, z, (HlsInterstitialsAdsLoader.Listener) obj);
                }
            });
            maybeContinueAssetResolution();
        }

        /* JADX INFO: renamed from: lambda$handleAssetResolutionFailed$5$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$LoaderCallback, reason: not valid java name */
        /* synthetic */ void m9692x63729e18(IOException iOException, boolean z, Listener listener) {
            listener.onAssetListLoadFailed(this.assetListData.mediaItem, this.assetListData.adsId, this.assetListData.adGroupIndex, this.assetListData.adIndexInAdGroup, iOException, z);
        }

        private void maybeContinueAssetResolution() {
            ExoPlayer exoPlayer = HlsInterstitialsAdsLoader.this.player;
            if (exoPlayer == null || exoPlayer.getPlaybackState() == 1 || !this.assetListData.mediaItem.equals(exoPlayer.getCurrentMediaItem())) {
                return;
            }
            long jMsToUs = Util.msToUs(exoPlayer.getContentPosition());
            Timeline currentTimeline = exoPlayer.getCurrentTimeline();
            int currentMediaItemIndex = exoPlayer.getCurrentMediaItemIndex();
            HlsInterstitialsAdsLoader.this.maybeExecuteOrSetNextAssetListResolutionMessage(this.assetListData.adsId, currentTimeline, currentMediaItemIndex, currentTimeline.getWindow(currentMediaItemIndex, this.window).positionInFirstPeriodUs, jMsToUs);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class RunnableAtPosition implements Runnable {
        public final long adStartTimeUs;
        private final Runnable runnable;
        private final long targetDurationUs;

        public RunnableAtPosition(long j, long j2, Runnable runnable) {
            this.adStartTimeUs = j;
            this.targetDurationUs = j2;
            this.runnable = runnable;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.runnable.run();
        }
    }

    static class AssetListData {
        private final int adGroupIndex;
        private final long adGroupTimeUs;
        private final int adIndexInAdGroup;
        private final Object adsId;
        private final HlsMediaPlaylist.Interstitial interstitial;
        private final MediaItem mediaItem;
        private final long targetDurationUs;

        public AssetListData(MediaItem mediaItem, Object obj, HlsMediaPlaylist.Interstitial interstitial, int i, int i2, long j, long j2) {
            Preconditions.checkArgument(interstitial.assetListUri != null);
            this.mediaItem = mediaItem;
            this.adsId = obj;
            this.adGroupIndex = i;
            this.adIndexInAdGroup = i2;
            this.adGroupTimeUs = j;
            this.targetDurationUs = j2;
            this.interstitial = interstitial;
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof AssetListData)) {
                return false;
            }
            AssetListData assetListData = (AssetListData) obj;
            return this.adGroupIndex == assetListData.adGroupIndex && this.adIndexInAdGroup == assetListData.adIndexInAdGroup && this.targetDurationUs == assetListData.targetDurationUs && this.adGroupTimeUs == assetListData.adGroupTimeUs && Objects.equals(this.mediaItem, assetListData.mediaItem) && Objects.equals(this.adsId, assetListData.adsId) && Objects.equals(this.interstitial, assetListData.interstitial);
        }

        public int hashCode() {
            return (int) ((((long) ((int) ((((long) ((((((((this.mediaItem.hashCode() * 31) + this.adsId.hashCode()) * 31) + this.interstitial.hashCode()) * 31) + this.adGroupIndex) * 31) + this.adIndexInAdGroup)) * 31) + this.adGroupTimeUs))) * 31) + this.targetDurationUs);
        }
    }

    static class PendingSnapInResolution {
        private final int adGroupIndex;
        private final String interstitialId;

        PendingSnapInResolution(int i, String str) {
            this.adGroupIndex = i;
            this.interstitialId = str;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof PendingSnapInResolution)) {
                return false;
            }
            PendingSnapInResolution pendingSnapInResolution = (PendingSnapInResolution) obj;
            return this.adGroupIndex == pendingSnapInResolution.adGroupIndex && Objects.equals(this.interstitialId, pendingSnapInResolution.interstitialId);
        }

        public int hashCode() {
            return (this.interstitialId.hashCode() * 31) + this.adGroupIndex;
        }
    }
}
