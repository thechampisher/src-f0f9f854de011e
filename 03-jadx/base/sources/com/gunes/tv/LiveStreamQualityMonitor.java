package com.gunes.tv;

import android.os.SystemClock;
import com.google.android.gms.common.internal.ImagesContract;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: LiveStreamQualityMonitor.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000d\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0012\b\u0007\u0018\u0000 J2\u00020\u0001:\u0002IJB\u0017\u0012\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u0010\u0010(\u001a\u00020)2\b\b\u0002\u0010*\u001a\u00020\u0004JB\u0010+\u001a\u00020)2\u0006\u0010,\u001a\u00020\b2\n\b\u0002\u0010-\u001a\u0004\u0018\u00010$2\b\b\u0002\u0010.\u001a\u00020\u000e2\b\b\u0002\u0010/\u001a\u00020\u000e2\b\b\u0002\u00100\u001a\u0002012\b\b\u0002\u0010*\u001a\u00020\u0004J \u00102\u001a\u00020)2\u0006\u00103\u001a\u0002012\u0006\u00104\u001a\u00020\u000e2\b\b\u0002\u0010*\u001a\u00020\u0004J\u0010\u00105\u001a\u0002062\b\b\u0002\u0010*\u001a\u00020\u0004J\u0010\u00107\u001a\u00020\u000e2\b\b\u0002\u0010*\u001a\u00020\u0004J\u0010\u00108\u001a\u0002092\b\b\u0002\u0010*\u001a\u00020\u0004J\u0010\u0010:\u001a\u00020\u000e2\b\b\u0002\u0010*\u001a\u00020\u0004J\u0010\u0010;\u001a\u00020\u000e2\b\b\u0002\u0010*\u001a\u00020\u0004J\u0010\u0010<\u001a\u00020)2\b\b\u0002\u0010*\u001a\u00020\u0004J\u0010\u0010=\u001a\u00020\u000e2\b\b\u0002\u0010*\u001a\u00020\u0004J\u0018\u0010>\u001a\u00020\u000e2\u0006\u0010?\u001a\u00020\b2\b\b\u0002\u0010*\u001a\u00020\u0004J\u0010\u0010@\u001a\u00020)2\b\b\u0002\u0010*\u001a\u00020\u0004J\"\u0010A\u001a\u00020)2\u0006\u0010?\u001a\u00020\b2\b\b\u0002\u0010B\u001a\u00020\u00042\b\b\u0002\u0010*\u001a\u00020\u0004J\u0006\u0010C\u001a\u00020\u0004J\u0006\u0010D\u001a\u00020\u0004J\u0018\u0010E\u001a\u00020)2\u0006\u0010?\u001a\u00020\b2\u0006\u0010*\u001a\u00020\u0004H\u0002J\u0010\u0010F\u001a\u00020)2\u0006\u0010*\u001a\u00020\u0004H\u0002J\u0010\u0010G\u001a\u00020)2\u0006\u0010*\u001a\u00020\u0004H\u0002J\u0010\u0010H\u001a\u00020)2\u0006\u0010*\u001a\u00020\u0004H\u0002R\u0014\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u001e\u0010\t\u001a\u00020\b2\u0006\u0010\u0007\u001a\u00020\b@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u000e\u0010\f\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00140\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00040\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010\u0019\u001a\u00020\u000e2\u0006\u0010\u0007\u001a\u00020\u000e@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u001bR\u0014\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00040\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R*\u0010 \u001a\u001e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\u00040!j\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\u0004`\"X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\"\u0010%\u001a\u0004\u0018\u00010$2\b\u0010\u0007\u001a\u0004\u0018\u00010$@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b&\u0010'¨\u0006K"}, d2 = {"Lcom/gunes/tv/LiveStreamQualityMonitor;", "", "clockMs", "Lkotlin/Function0;", "", "<init>", "(Lkotlin/jvm/functions/Function0;)V", "value", "", "activeUrl", "getActiveUrl", "()Ljava/lang/String;", "sessionStartedAtMs", "hasReachedReadyOnce", "", "currentStableRunStartedAtMs", "hasPromotedHealthy", "bufferingStartedAtMs", "rebufferEvents", "Ljava/util/ArrayDeque;", "Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;", "behindLiveTimestamps", "lastMildTriggerAtMs", "lastSevereTriggerAtMs", "lastFailedBackupSearchAtMs", "manualLockedForChannel", "getManualLockedForChannel", "()Z", "autoSwitchTimestamps", "lastAutoSwitchAtMs", "circuitBreakerUntilMs", "hasNotifiedCircuitBreaker", "suppressedSuggestionUntilByUrl", "Ljava/util/HashMap;", "Lkotlin/collections/HashMap;", "lastSuggestionShownAtMs", "Lcom/gunes/tv/ChannelStreamSource;", "lastAutoSwitchUndoSource", "getLastAutoSwitchUndoSource", "()Lcom/gunes/tv/ChannelStreamSource;", "onChannelChanged", "", "nowMs", "onSourceChanged", "newUrl", "previousSource", "isAutoSwitch", "isManualUserSelect", "totalSourcesCount", "", "onPlaybackStateChanged", "playbackState", "isPlaying", "onBehindLiveWindow", "Lcom/gunes/tv/BehindLiveAction;", "shouldPromoteAsHealthy", "evaluate", "Lcom/gunes/tv/QualityAssessment;", "isCircuitBreakerActive", "consumeCircuitBreakerNotice", "recordNoHealthyBackupFound", "canAutoSwitchForStall", "canShowSuggestionFor", ImagesContract.URL, "markSuggestionShown", "suppressSuggestionsFor", "durationMs", "getLastMildTriggerAtMs", "getLastSevereTriggerAtMs", "resetSessionState", "closeOngoingBufferingInterval", "pruneBehindLiveTimestamps", "pruneAutoSwitchTimestamps", "RebufferInterval", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class LiveStreamQualityMonitor {
    public static final long AUTO_SWITCH_COOLDOWN_MS = 25000;
    public static final long BEHIND_LIVE_CLEAR_STABLE_MS = 30000;
    public static final long BEHIND_LIVE_WINDOW_MS = 90000;
    public static final long CIRCUIT_BREAKER_HOLD_MS = 60000;
    public static final long CIRCUIT_BREAKER_WINDOW_MS = 90000;
    public static final long DEFAULT_SUGGESTION_SUPPRESS_MS = 180000;
    public static final long FAILED_BACKUP_SEARCH_COOLDOWN_MS = 20000;
    public static final long HEALTHY_PROMOTION_STABLE_MS = 12000;
    public static final float MILD_BUFFERING_RATIO = 0.15f;
    public static final long MILD_CONTINUOUS_BUFFERING_MS = 5000;
    public static final int MILD_REBUFFER_COUNT = 2;
    public static final long MIN_RATIO_OBSERVATION_MS = 20000;
    public static final long REBUFFER_WINDOW_MS = 45000;
    public static final float SEVERE_BUFFERING_RATIO = 0.3f;
    public static final long SEVERE_CONTINUOUS_BUFFERING_MS = 9000;
    public static final int SEVERE_REBUFFER_COUNT = 3;
    public static final long SUGGESTION_COOLDOWN_MS = 35000;
    private String activeUrl;
    private final ArrayDeque<Long> autoSwitchTimestamps;
    private final ArrayDeque<Long> behindLiveTimestamps;
    private long bufferingStartedAtMs;
    private long circuitBreakerUntilMs;
    private final Function0<Long> clockMs;
    private long currentStableRunStartedAtMs;
    private boolean hasNotifiedCircuitBreaker;
    private boolean hasPromotedHealthy;
    private boolean hasReachedReadyOnce;
    private long lastAutoSwitchAtMs;
    private ChannelStreamSource lastAutoSwitchUndoSource;
    private long lastFailedBackupSearchAtMs;
    private long lastMildTriggerAtMs;
    private long lastSevereTriggerAtMs;
    private long lastSuggestionShownAtMs;
    private boolean manualLockedForChannel;
    private final ArrayDeque<RebufferInterval> rebufferEvents;
    private long sessionStartedAtMs;
    private final HashMap<String, Long> suppressedSuggestionUntilByUrl;
    public static final int $stable = 8;

    /* JADX WARN: Multi-variable type inference failed */
    public LiveStreamQualityMonitor() {
        this(null, 1, 0 == true ? 1 : 0);
    }

    public LiveStreamQualityMonitor(Function0<Long> clockMs) {
        Intrinsics.checkNotNullParameter(clockMs, "clockMs");
        this.clockMs = clockMs;
        this.activeUrl = "";
        this.rebufferEvents = new ArrayDeque<>();
        this.behindLiveTimestamps = new ArrayDeque<>();
        this.autoSwitchTimestamps = new ArrayDeque<>();
        this.suppressedSuggestionUntilByUrl = new HashMap<>();
    }

    public /* synthetic */ LiveStreamQualityMonitor(Function0 function0, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? new Function0() { // from class: com.gunes.tv.LiveStreamQualityMonitor$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Long.valueOf(SystemClock.elapsedRealtime());
            }
        } : function0);
    }

    /* JADX INFO: compiled from: LiveStreamQualityMonitor.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\b\"\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;", "", "startMs", "", "endMs", "<init>", "(JJ)V", "getStartMs", "()J", "getEndMs", "setEndMs", "(J)V", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class RebufferInterval {
        private long endMs;
        private final long startMs;

        public static /* synthetic */ RebufferInterval copy$default(RebufferInterval rebufferInterval, long j, long j2, int i, Object obj) {
            if ((i & 1) != 0) {
                j = rebufferInterval.startMs;
            }
            if ((i & 2) != 0) {
                j2 = rebufferInterval.endMs;
            }
            return rebufferInterval.copy(j, j2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getStartMs() {
            return this.startMs;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getEndMs() {
            return this.endMs;
        }

        public final RebufferInterval copy(long startMs, long endMs) {
            return new RebufferInterval(startMs, endMs);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof RebufferInterval)) {
                return false;
            }
            RebufferInterval rebufferInterval = (RebufferInterval) other;
            return this.startMs == rebufferInterval.startMs && this.endMs == rebufferInterval.endMs;
        }

        public int hashCode() {
            return (Long.hashCode(this.startMs) * 31) + Long.hashCode(this.endMs);
        }

        public String toString() {
            return "RebufferInterval(startMs=" + this.startMs + ", endMs=" + this.endMs + ")";
        }

        public RebufferInterval(long j, long j2) {
            this.startMs = j;
            this.endMs = j2;
        }

        public final long getStartMs() {
            return this.startMs;
        }

        public final long getEndMs() {
            return this.endMs;
        }

        public final void setEndMs(long j) {
            this.endMs = j;
        }
    }

    public final String getActiveUrl() {
        return this.activeUrl;
    }

    public final boolean getManualLockedForChannel() {
        return this.manualLockedForChannel;
    }

    public final ChannelStreamSource getLastAutoSwitchUndoSource() {
        return this.lastAutoSwitchUndoSource;
    }

    public static /* synthetic */ void onChannelChanged$default(LiveStreamQualityMonitor liveStreamQualityMonitor, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        liveStreamQualityMonitor.onChannelChanged(j);
    }

    public final void onChannelChanged(long nowMs) {
        this.manualLockedForChannel = false;
        this.autoSwitchTimestamps.clear();
        this.lastAutoSwitchAtMs = 0L;
        this.circuitBreakerUntilMs = 0L;
        this.hasNotifiedCircuitBreaker = false;
        this.suppressedSuggestionUntilByUrl.clear();
        this.lastSuggestionShownAtMs = 0L;
        this.lastAutoSwitchUndoSource = null;
        resetSessionState("", nowMs);
    }

    public final void onSourceChanged(String newUrl, ChannelStreamSource previousSource, boolean isAutoSwitch, boolean isManualUserSelect, int totalSourcesCount, long nowMs) {
        Intrinsics.checkNotNullParameter(newUrl, "newUrl");
        resetSessionState(StringsKt.trim((CharSequence) newUrl).toString(), nowMs);
        if (isManualUserSelect) {
            this.manualLockedForChannel = true;
            this.lastAutoSwitchUndoSource = null;
            this.lastSuggestionShownAtMs = 0L;
        }
        if (isAutoSwitch) {
            this.lastAutoSwitchAtMs = nowMs;
            this.lastAutoSwitchUndoSource = previousSource;
            long j = this.circuitBreakerUntilMs;
            if (1 <= j && j <= nowMs) {
                this.circuitBreakerUntilMs = 0L;
                this.hasNotifiedCircuitBreaker = false;
            }
            pruneAutoSwitchTimestamps(nowMs);
            this.autoSwitchTimestamps.addLast(Long.valueOf(nowMs));
            if (this.autoSwitchTimestamps.size() >= Math.max(totalSourcesCount, 2)) {
                this.circuitBreakerUntilMs = nowMs + 60000;
                this.hasNotifiedCircuitBreaker = false;
            }
        }
    }

    public static /* synthetic */ void onPlaybackStateChanged$default(LiveStreamQualityMonitor liveStreamQualityMonitor, int i, boolean z, long j, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        liveStreamQualityMonitor.onPlaybackStateChanged(i, z, j);
    }

    public final void onPlaybackStateChanged(int playbackState, boolean isPlaying, long nowMs) {
        if (playbackState != 1) {
            if (playbackState == 2) {
                if (this.hasReachedReadyOnce && this.bufferingStartedAtMs == 0) {
                    this.bufferingStartedAtMs = nowMs;
                    this.rebufferEvents.addLast(new RebufferInterval(nowMs, 0L));
                }
                this.currentStableRunStartedAtMs = 0L;
                return;
            }
            if (playbackState == 3) {
                closeOngoingBufferingInterval(nowMs);
                this.hasReachedReadyOnce = true;
                if (this.currentStableRunStartedAtMs == 0) {
                    this.currentStableRunStartedAtMs = nowMs;
                    return;
                }
                return;
            }
            if (playbackState != 4) {
                return;
            }
        }
        closeOngoingBufferingInterval(nowMs);
        this.currentStableRunStartedAtMs = 0L;
    }

    public static /* synthetic */ BehindLiveAction onBehindLiveWindow$default(LiveStreamQualityMonitor liveStreamQualityMonitor, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        return liveStreamQualityMonitor.onBehindLiveWindow(j);
    }

    public final BehindLiveAction onBehindLiveWindow(long nowMs) {
        pruneBehindLiveTimestamps(nowMs);
        this.behindLiveTimestamps.addLast(Long.valueOf(nowMs));
        this.currentStableRunStartedAtMs = 0L;
        if (this.behindLiveTimestamps.size() >= 2) {
            return BehindLiveAction.TRIGGER_SEVERE_FAILOVER;
        }
        return BehindLiveAction.SEEK_TO_LIVE_EDGE;
    }

    public static /* synthetic */ boolean shouldPromoteAsHealthy$default(LiveStreamQualityMonitor liveStreamQualityMonitor, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        return liveStreamQualityMonitor.shouldPromoteAsHealthy(j);
    }

    public final boolean shouldPromoteAsHealthy(long nowMs) {
        if (this.hasReachedReadyOnce && this.bufferingStartedAtMs == 0) {
            long j = this.currentStableRunStartedAtMs;
            if (j > 0) {
                long j2 = nowMs - j;
                if (j2 >= 30000) {
                    this.behindLiveTimestamps.clear();
                }
                if (!this.hasPromotedHealthy && j2 >= HEALTHY_PROMOTION_STABLE_MS) {
                    this.hasPromotedHealthy = true;
                    return true;
                }
            }
        }
        return false;
    }

    public static /* synthetic */ QualityAssessment evaluate$default(LiveStreamQualityMonitor liveStreamQualityMonitor, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        return liveStreamQualityMonitor.evaluate(j);
    }

    public final QualityAssessment evaluate(long nowMs) {
        Pair pair;
        long j = nowMs - REBUFFER_WINDOW_MS;
        while (!this.rebufferEvents.isEmpty()) {
            RebufferInterval rebufferInterval = (RebufferInterval) CollectionsKt.first(this.rebufferEvents);
            if (rebufferInterval.getEndMs() <= 0 || rebufferInterval.getEndMs() >= j) {
                break;
            }
            this.rebufferEvents.removeFirst();
        }
        pruneBehindLiveTimestamps(nowMs);
        long j2 = this.bufferingStartedAtMs;
        long jCoerceAtLeast = j2 > 0 ? RangesKt.coerceAtLeast(nowMs - j2, 0L) : 0L;
        Iterator<RebufferInterval> it = this.rebufferEvents.iterator();
        Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
        long j3 = 0;
        while (it.hasNext()) {
            RebufferInterval next = it.next();
            long jMax = Math.max(next.getStartMs(), j);
            long jMin = next.getEndMs() > 0 ? Math.min(next.getEndMs(), nowMs) : nowMs;
            if (jMin > jMax) {
                j3 += jMin - jMax;
            }
        }
        int size = this.rebufferEvents.size();
        int size2 = this.behindLiveTimestamps.size();
        long jCoerceIn = RangesKt.coerceIn(nowMs - this.sessionStartedAtMs, 1L, REBUFFER_WINDOW_MS);
        float fCoerceIn = jCoerceIn >= 20000 ? RangesKt.coerceIn(j3 / jCoerceIn, 0.0f, 1.0f) : 0.0f;
        if (jCoerceAtLeast >= SEVERE_CONTINUOUS_BUFFERING_MS) {
            this.lastSevereTriggerAtMs = nowMs;
            pair = TuplesKt.to(QualityVerdict.SEVERE_STALL, "continuous_buffering");
        } else if (size >= 3) {
            this.lastSevereTriggerAtMs = nowMs;
            pair = TuplesKt.to(QualityVerdict.SEVERE_STALL, "rebuffer_storm");
        } else if (fCoerceIn >= 0.3f) {
            this.lastSevereTriggerAtMs = nowMs;
            pair = TuplesKt.to(QualityVerdict.SEVERE_STALL, "high_buffering_ratio");
        } else if (size2 >= 2) {
            this.lastSevereTriggerAtMs = nowMs;
            pair = TuplesKt.to(QualityVerdict.SEVERE_STALL, "repeated_behind_live_window");
        } else if (jCoerceAtLeast >= 5000) {
            this.lastMildTriggerAtMs = nowMs;
            pair = TuplesKt.to(QualityVerdict.MILD_DEGRADATION, "mild_buffering");
        } else if (size >= 2) {
            this.lastMildTriggerAtMs = nowMs;
            pair = TuplesKt.to(QualityVerdict.MILD_DEGRADATION, "mild_rebuffer");
        } else if (fCoerceIn >= 0.15f) {
            this.lastMildTriggerAtMs = nowMs;
            pair = TuplesKt.to(QualityVerdict.MILD_DEGRADATION, "elevated_buffering_ratio");
        } else {
            pair = TuplesKt.to(QualityVerdict.HEALTHY, "healthy");
        }
        return new QualityAssessment((QualityVerdict) pair.component1(), jCoerceAtLeast, size, fCoerceIn, size2, (String) pair.component2());
    }

    public static /* synthetic */ boolean isCircuitBreakerActive$default(LiveStreamQualityMonitor liveStreamQualityMonitor, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        return liveStreamQualityMonitor.isCircuitBreakerActive(j);
    }

    public final boolean isCircuitBreakerActive(long nowMs) {
        long j = this.circuitBreakerUntilMs;
        return j > 0 && nowMs < j;
    }

    public static /* synthetic */ boolean consumeCircuitBreakerNotice$default(LiveStreamQualityMonitor liveStreamQualityMonitor, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        return liveStreamQualityMonitor.consumeCircuitBreakerNotice(j);
    }

    public final boolean consumeCircuitBreakerNotice(long nowMs) {
        if (!isCircuitBreakerActive(nowMs) || this.hasNotifiedCircuitBreaker) {
            return false;
        }
        this.hasNotifiedCircuitBreaker = true;
        return true;
    }

    public static /* synthetic */ void recordNoHealthyBackupFound$default(LiveStreamQualityMonitor liveStreamQualityMonitor, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        liveStreamQualityMonitor.recordNoHealthyBackupFound(j);
    }

    public final void recordNoHealthyBackupFound(long nowMs) {
        this.lastFailedBackupSearchAtMs = nowMs;
    }

    public static /* synthetic */ boolean canAutoSwitchForStall$default(LiveStreamQualityMonitor liveStreamQualityMonitor, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        return liveStreamQualityMonitor.canAutoSwitchForStall(j);
    }

    public final boolean canAutoSwitchForStall(long nowMs) {
        if (this.manualLockedForChannel || isCircuitBreakerActive(nowMs)) {
            return false;
        }
        long j = this.lastAutoSwitchAtMs;
        if (j > 0 && nowMs - j < AUTO_SWITCH_COOLDOWN_MS) {
            return false;
        }
        long j2 = this.lastFailedBackupSearchAtMs;
        return j2 <= 0 || nowMs - j2 >= 20000;
    }

    public static /* synthetic */ boolean canShowSuggestionFor$default(LiveStreamQualityMonitor liveStreamQualityMonitor, String str, long j, int i, Object obj) {
        if ((i & 2) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        return liveStreamQualityMonitor.canShowSuggestionFor(str, j);
    }

    public final boolean canShowSuggestionFor(String url, long nowMs) {
        Long l;
        Intrinsics.checkNotNullParameter(url, "url");
        String string = StringsKt.trim((CharSequence) url).toString();
        if (string.length() > 0 && (l = this.suppressedSuggestionUntilByUrl.get(string)) != null) {
            if (nowMs < l.longValue()) {
                return false;
            }
            this.suppressedSuggestionUntilByUrl.remove(string);
        }
        long j = this.lastSuggestionShownAtMs;
        return j <= 0 || nowMs - j >= SUGGESTION_COOLDOWN_MS;
    }

    public static /* synthetic */ void markSuggestionShown$default(LiveStreamQualityMonitor liveStreamQualityMonitor, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        liveStreamQualityMonitor.markSuggestionShown(j);
    }

    public final void markSuggestionShown(long nowMs) {
        this.lastSuggestionShownAtMs = nowMs;
    }

    public static /* synthetic */ void suppressSuggestionsFor$default(LiveStreamQualityMonitor liveStreamQualityMonitor, String str, long j, long j2, int i, Object obj) {
        if ((i & 2) != 0) {
            j = DEFAULT_SUGGESTION_SUPPRESS_MS;
        }
        long j3 = j;
        if ((i & 4) != 0) {
            j2 = liveStreamQualityMonitor.clockMs.invoke().longValue();
        }
        liveStreamQualityMonitor.suppressSuggestionsFor(str, j3, j2);
    }

    public final void suppressSuggestionsFor(String url, long durationMs, long nowMs) {
        Intrinsics.checkNotNullParameter(url, "url");
        String string = StringsKt.trim((CharSequence) url).toString();
        if (string.length() > 0) {
            this.suppressedSuggestionUntilByUrl.put(string, Long.valueOf(nowMs + durationMs));
        }
    }

    public final long getLastMildTriggerAtMs() {
        return this.lastMildTriggerAtMs;
    }

    public final long getLastSevereTriggerAtMs() {
        return this.lastSevereTriggerAtMs;
    }

    private final void resetSessionState(String url, long nowMs) {
        this.activeUrl = url;
        this.sessionStartedAtMs = nowMs;
        this.hasReachedReadyOnce = false;
        this.currentStableRunStartedAtMs = 0L;
        this.hasPromotedHealthy = false;
        this.bufferingStartedAtMs = 0L;
        this.rebufferEvents.clear();
        this.behindLiveTimestamps.clear();
        this.lastMildTriggerAtMs = 0L;
        this.lastSevereTriggerAtMs = 0L;
        this.lastFailedBackupSearchAtMs = 0L;
    }

    private final void closeOngoingBufferingInterval(long nowMs) {
        if (this.bufferingStartedAtMs > 0) {
            RebufferInterval rebufferInterval = (RebufferInterval) CollectionsKt.lastOrNull(this.rebufferEvents);
            if (rebufferInterval != null && rebufferInterval.getEndMs() == 0) {
                rebufferInterval.setEndMs(Math.max(nowMs, rebufferInterval.getStartMs()));
            }
            this.bufferingStartedAtMs = 0L;
        }
    }

    private final void pruneBehindLiveTimestamps(long nowMs) {
        long j = nowMs - 90000;
        while (!this.behindLiveTimestamps.isEmpty() && ((Number) CollectionsKt.first(this.behindLiveTimestamps)).longValue() < j) {
            this.behindLiveTimestamps.removeFirst();
        }
    }

    private final void pruneAutoSwitchTimestamps(long nowMs) {
        long j = nowMs - 90000;
        while (!this.autoSwitchTimestamps.isEmpty() && ((Number) CollectionsKt.first(this.autoSwitchTimestamps)).longValue() < j) {
            this.autoSwitchTimestamps.removeFirst();
        }
    }
}
