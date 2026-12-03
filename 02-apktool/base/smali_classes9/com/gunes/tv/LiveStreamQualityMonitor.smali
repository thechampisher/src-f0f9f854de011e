.class public final Lcom/gunes/tv/LiveStreamQualityMonitor;
.super Ljava/lang/Object;
.source "LiveStreamQualityMonitor.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/LiveStreamQualityMonitor$Companion;,
        Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000d\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0012\u0008\u0007\u0018\u0000 J2\u00020\u0001:\u0002IJB\u0017\u0012\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0010\u0010(\u001a\u00020)2\u0008\u0008\u0002\u0010*\u001a\u00020\u0004JB\u0010+\u001a\u00020)2\u0006\u0010,\u001a\u00020\u00082\n\u0008\u0002\u0010-\u001a\u0004\u0018\u00010$2\u0008\u0008\u0002\u0010.\u001a\u00020\u000e2\u0008\u0008\u0002\u0010/\u001a\u00020\u000e2\u0008\u0008\u0002\u00100\u001a\u0002012\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J \u00102\u001a\u00020)2\u0006\u00103\u001a\u0002012\u0006\u00104\u001a\u00020\u000e2\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\u0010\u00105\u001a\u0002062\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\u0010\u00107\u001a\u00020\u000e2\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\u0010\u00108\u001a\u0002092\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\u0010\u0010:\u001a\u00020\u000e2\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\u0010\u0010;\u001a\u00020\u000e2\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\u0010\u0010<\u001a\u00020)2\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\u0010\u0010=\u001a\u00020\u000e2\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\u0018\u0010>\u001a\u00020\u000e2\u0006\u0010?\u001a\u00020\u00082\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\u0010\u0010@\u001a\u00020)2\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\"\u0010A\u001a\u00020)2\u0006\u0010?\u001a\u00020\u00082\u0008\u0008\u0002\u0010B\u001a\u00020\u00042\u0008\u0008\u0002\u0010*\u001a\u00020\u0004J\u0006\u0010C\u001a\u00020\u0004J\u0006\u0010D\u001a\u00020\u0004J\u0018\u0010E\u001a\u00020)2\u0006\u0010?\u001a\u00020\u00082\u0006\u0010*\u001a\u00020\u0004H\u0002J\u0010\u0010F\u001a\u00020)2\u0006\u0010*\u001a\u00020\u0004H\u0002J\u0010\u0010G\u001a\u00020)2\u0006\u0010*\u001a\u00020\u0004H\u0002J\u0010\u0010H\u001a\u00020)2\u0006\u0010*\u001a\u00020\u0004H\u0002R\u0014\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\t\u001a\u00020\u00082\u0006\u0010\u0007\u001a\u00020\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0019\u001a\u00020\u000e2\u0006\u0010\u0007\u001a\u00020\u000e@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0014\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R*\u0010 \u001a\u001e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00040!j\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0004`\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010%\u001a\u0004\u0018\u00010$2\u0008\u0010\u0007\u001a\u0004\u0018\u00010$@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\'\u00a8\u0006K"
    }
    d2 = {
        "Lcom/gunes/tv/LiveStreamQualityMonitor;",
        "",
        "clockMs",
        "Lkotlin/Function0;",
        "",
        "<init>",
        "(Lkotlin/jvm/functions/Function0;)V",
        "value",
        "",
        "activeUrl",
        "getActiveUrl",
        "()Ljava/lang/String;",
        "sessionStartedAtMs",
        "hasReachedReadyOnce",
        "",
        "currentStableRunStartedAtMs",
        "hasPromotedHealthy",
        "bufferingStartedAtMs",
        "rebufferEvents",
        "Ljava/util/ArrayDeque;",
        "Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;",
        "behindLiveTimestamps",
        "lastMildTriggerAtMs",
        "lastSevereTriggerAtMs",
        "lastFailedBackupSearchAtMs",
        "manualLockedForChannel",
        "getManualLockedForChannel",
        "()Z",
        "autoSwitchTimestamps",
        "lastAutoSwitchAtMs",
        "circuitBreakerUntilMs",
        "hasNotifiedCircuitBreaker",
        "suppressedSuggestionUntilByUrl",
        "Ljava/util/HashMap;",
        "Lkotlin/collections/HashMap;",
        "lastSuggestionShownAtMs",
        "Lcom/gunes/tv/ChannelStreamSource;",
        "lastAutoSwitchUndoSource",
        "getLastAutoSwitchUndoSource",
        "()Lcom/gunes/tv/ChannelStreamSource;",
        "onChannelChanged",
        "",
        "nowMs",
        "onSourceChanged",
        "newUrl",
        "previousSource",
        "isAutoSwitch",
        "isManualUserSelect",
        "totalSourcesCount",
        "",
        "onPlaybackStateChanged",
        "playbackState",
        "isPlaying",
        "onBehindLiveWindow",
        "Lcom/gunes/tv/BehindLiveAction;",
        "shouldPromoteAsHealthy",
        "evaluate",
        "Lcom/gunes/tv/QualityAssessment;",
        "isCircuitBreakerActive",
        "consumeCircuitBreakerNotice",
        "recordNoHealthyBackupFound",
        "canAutoSwitchForStall",
        "canShowSuggestionFor",
        "url",
        "markSuggestionShown",
        "suppressSuggestionsFor",
        "durationMs",
        "getLastMildTriggerAtMs",
        "getLastSevereTriggerAtMs",
        "resetSessionState",
        "closeOngoingBufferingInterval",
        "pruneBehindLiveTimestamps",
        "pruneAutoSwitchTimestamps",
        "RebufferInterval",
        "Companion",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final AUTO_SWITCH_COOLDOWN_MS:J = 0x61a8L

.field public static final BEHIND_LIVE_CLEAR_STABLE_MS:J = 0x7530L

.field public static final BEHIND_LIVE_WINDOW_MS:J = 0x15f90L

.field public static final CIRCUIT_BREAKER_HOLD_MS:J = 0xea60L

.field public static final CIRCUIT_BREAKER_WINDOW_MS:J = 0x15f90L

.field public static final Companion:Lcom/gunes/tv/LiveStreamQualityMonitor$Companion;

.field public static final DEFAULT_SUGGESTION_SUPPRESS_MS:J = 0x2bf20L

.field public static final FAILED_BACKUP_SEARCH_COOLDOWN_MS:J = 0x4e20L

.field public static final HEALTHY_PROMOTION_STABLE_MS:J = 0x2ee0L

.field public static final MILD_BUFFERING_RATIO:F = 0.15f

.field public static final MILD_CONTINUOUS_BUFFERING_MS:J = 0x1388L

.field public static final MILD_REBUFFER_COUNT:I = 0x2

.field public static final MIN_RATIO_OBSERVATION_MS:J = 0x4e20L

.field public static final REBUFFER_WINDOW_MS:J = 0xafc8L

.field public static final SEVERE_BUFFERING_RATIO:F = 0.3f

.field public static final SEVERE_CONTINUOUS_BUFFERING_MS:J = 0x2328L

.field public static final SEVERE_REBUFFER_COUNT:I = 0x3

.field public static final SUGGESTION_COOLDOWN_MS:J = 0x88b8L


# instance fields
.field private activeUrl:Ljava/lang/String;

.field private final autoSwitchTimestamps:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final behindLiveTimestamps:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private bufferingStartedAtMs:J

.field private circuitBreakerUntilMs:J

.field private final clockMs:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private currentStableRunStartedAtMs:J

.field private hasNotifiedCircuitBreaker:Z

.field private hasPromotedHealthy:Z

.field private hasReachedReadyOnce:Z

.field private lastAutoSwitchAtMs:J

.field private lastAutoSwitchUndoSource:Lcom/gunes/tv/ChannelStreamSource;

.field private lastFailedBackupSearchAtMs:J

.field private lastMildTriggerAtMs:J

.field private lastSevereTriggerAtMs:J

.field private lastSuggestionShownAtMs:J

.field private manualLockedForChannel:Z

.field private final rebufferEvents:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;",
            ">;"
        }
    .end annotation
.end field

.field private sessionStartedAtMs:J

.field private final suppressedSuggestionUntilByUrl:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$5KiSfuR3-vZ2SHQm7THW04Vc0Gk()J
    .locals 2

    invoke-static {}, Lcom/gunes/tv/LiveStreamQualityMonitor;->_init_$lambda$0()J

    move-result-wide v0

    return-wide v0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/LiveStreamQualityMonitor$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/LiveStreamQualityMonitor$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->Companion:Lcom/gunes/tv/LiveStreamQualityMonitor$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/gunes/tv/LiveStreamQualityMonitor;-><init>(Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    const-string v0, "clockMs"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    .line 64
    const-string p1, ""

    iput-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->activeUrl:Ljava/lang/String;

    .line 71
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->rebufferEvents:Ljava/util/ArrayDeque;

    .line 72
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->behindLiveTimestamps:Ljava/util/ArrayDeque;

    .line 80
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->autoSwitchTimestamps:Ljava/util/ArrayDeque;

    .line 84
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->suppressedSuggestionUntilByUrl:Ljava/util/HashMap;

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 33
    new-instance p1, Lcom/gunes/tv/LiveStreamQualityMonitor$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/gunes/tv/LiveStreamQualityMonitor$$ExternalSyntheticLambda0;-><init>()V

    .line 32
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/LiveStreamQualityMonitor;-><init>(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final _init_$lambda$0()J
    .locals 2

    .line 33
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic canAutoSwitchForStall$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 279
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->canAutoSwitchForStall(J)Z

    move-result p0

    return p0
.end method

.method public static synthetic canShowSuggestionFor$default(Lcom/gunes/tv/LiveStreamQualityMonitor;Ljava/lang/String;JILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    .line 287
    iget-object p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide p2

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/LiveStreamQualityMonitor;->canShowSuggestionFor(Ljava/lang/String;J)Z

    move-result p0

    return p0
.end method

.method private final closeOngoingBufferingInterval(J)V
    .locals 6

    .line 335
    iget-wide v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->bufferingStartedAtMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 336
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->rebufferEvents:Ljava/util/ArrayDeque;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;

    if-eqz v0, :cond_0

    .line 337
    invoke-virtual {v0}, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;->getEndMs()J

    move-result-wide v4

    cmp-long v1, v4, v2

    if-nez v1, :cond_0

    .line 338
    invoke-virtual {v0}, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;->getStartMs()J

    move-result-wide v4

    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;->setEndMs(J)V

    .line 340
    :cond_0
    iput-wide v2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->bufferingStartedAtMs:J

    :cond_1
    return-void
.end method

.method public static synthetic consumeCircuitBreakerNotice$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 269
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->consumeCircuitBreakerNotice(J)Z

    move-result p0

    return p0
.end method

.method public static synthetic evaluate$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)Lcom/gunes/tv/QualityAssessment;
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 187
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->evaluate(J)Lcom/gunes/tv/QualityAssessment;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic isCircuitBreakerActive$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 265
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->isCircuitBreakerActive(J)Z

    move-result p0

    return p0
.end method

.method public static synthetic markSuggestionShown$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 302
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->markSuggestionShown(J)V

    return-void
.end method

.method public static synthetic onBehindLiveWindow$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)Lcom/gunes/tv/BehindLiveAction;
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 161
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->onBehindLiveWindow(J)Lcom/gunes/tv/BehindLiveAction;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic onChannelChanged$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 89
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->onChannelChanged(J)V

    return-void
.end method

.method public static synthetic onPlaybackStateChanged$default(Lcom/gunes/tv/LiveStreamQualityMonitor;IZJILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    .line 137
    iget-object p3, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->longValue()J

    move-result-wide p3

    .line 134
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/LiveStreamQualityMonitor;->onPlaybackStateChanged(IZJ)V

    return-void
.end method

.method public static synthetic onSourceChanged$default(Lcom/gunes/tv/LiveStreamQualityMonitor;Ljava/lang/String;Lcom/gunes/tv/ChannelStreamSource;ZZIJILjava/lang/Object;)V
    .locals 7

    and-int/lit8 v0, p8, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    move-object v0, p2

    :goto_0
    and-int/lit8 v1, p8, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, p3

    :goto_1
    and-int/lit8 v3, p8, 0x8

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    move v2, p4

    :goto_2
    and-int/lit8 v3, p8, 0x10

    if-eqz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_3

    :cond_3
    move v3, p5

    :goto_3
    and-int/lit8 v4, p8, 0x20

    if-eqz v4, :cond_4

    .line 107
    iget-object v5, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {v5}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    move-wide p8, v5

    goto :goto_4

    :cond_4
    move-wide p8, p6

    :goto_4
    move-object p2, p0

    move-object p3, p1

    move-object p4, v0

    move p5, v1

    move p6, v2

    move p7, v3

    .line 101
    invoke-virtual/range {p2 .. p9}, Lcom/gunes/tv/LiveStreamQualityMonitor;->onSourceChanged(Ljava/lang/String;Lcom/gunes/tv/ChannelStreamSource;ZZIJ)V

    return-void
.end method

.method private final pruneAutoSwitchTimestamps(J)V
    .locals 2

    const-wide/32 v0, 0x15f90

    sub-long/2addr p1, v0

    .line 353
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->autoSwitchTimestamps:Ljava/util/ArrayDeque;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->autoSwitchTimestamps:Ljava/util/ArrayDeque;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->first(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-gez v0, :cond_0

    .line 354
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->autoSwitchTimestamps:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final pruneBehindLiveTimestamps(J)V
    .locals 2

    const-wide/32 v0, 0x15f90

    sub-long/2addr p1, v0

    .line 346
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->behindLiveTimestamps:Ljava/util/ArrayDeque;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->behindLiveTimestamps:Ljava/util/ArrayDeque;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->first(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-gez v0, :cond_0

    .line 347
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->behindLiveTimestamps:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static synthetic recordNoHealthyBackupFound$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 275
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->recordNoHealthyBackupFound(J)V

    return-void
.end method

.method private final resetSessionState(Ljava/lang/String;J)V
    .locals 0

    .line 321
    iput-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->activeUrl:Ljava/lang/String;

    .line 322
    iput-wide p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->sessionStartedAtMs:J

    const/4 p1, 0x0

    .line 323
    iput-boolean p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasReachedReadyOnce:Z

    const-wide/16 p2, 0x0

    .line 324
    iput-wide p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->currentStableRunStartedAtMs:J

    .line 325
    iput-boolean p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasPromotedHealthy:Z

    .line 326
    iput-wide p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->bufferingStartedAtMs:J

    .line 327
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->rebufferEvents:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    .line 328
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->behindLiveTimestamps:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    .line 329
    iput-wide p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastMildTriggerAtMs:J

    .line 330
    iput-wide p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastSevereTriggerAtMs:J

    .line 331
    iput-wide p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastFailedBackupSearchAtMs:J

    return-void
.end method

.method public static synthetic shouldPromoteAsHealthy$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 172
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->shouldPromoteAsHealthy(J)Z

    move-result p0

    return p0
.end method

.method public static synthetic suppressSuggestionsFor$default(Lcom/gunes/tv/LiveStreamQualityMonitor;Ljava/lang/String;JJILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_0

    const-wide/32 p2, 0x2bf20

    :cond_0
    move-wide v2, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_1

    .line 309
    iget-object p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->clockMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide p4

    :cond_1
    move-object v0, p0

    move-object v1, p1

    move-wide v4, p4

    .line 306
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/LiveStreamQualityMonitor;->suppressSuggestionsFor(Ljava/lang/String;JJ)V

    return-void
.end method


# virtual methods
.method public final canAutoSwitchForStall(J)Z
    .locals 8

    .line 280
    iget-boolean v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->manualLockedForChannel:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 281
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->isCircuitBreakerActive(J)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 282
    :cond_1
    iget-wide v2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastAutoSwitchAtMs:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_2

    sub-long v2, p1, v2

    const-wide/16 v6, 0x61a8

    cmp-long v0, v2, v6

    if-gez v0, :cond_2

    return v1

    .line 283
    :cond_2
    iget-wide v2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastFailedBackupSearchAtMs:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_3

    sub-long/2addr p1, v2

    const-wide/16 v2, 0x4e20

    cmp-long p1, p1, v2

    if-gez p1, :cond_3

    return v1

    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method public final canShowSuggestionFor(Ljava/lang/String;J)Z
    .locals 6

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 288
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 289
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 290
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->suppressedSuggestionUntilByUrl:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_1

    .line 292
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v0, p2, v2

    if-gez v0, :cond_0

    return v1

    .line 293
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->suppressedSuggestionUntilByUrl:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    :cond_1
    iget-wide v2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastSuggestionShownAtMs:J

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_2

    sub-long/2addr p2, v2

    const-wide/32 v2, 0x88b8

    cmp-long p1, p2, v2

    if-gez p1, :cond_2

    return v1

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public final consumeCircuitBreakerNotice(J)Z
    .locals 0

    .line 270
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->isCircuitBreakerActive(J)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasNotifiedCircuitBreaker:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 271
    iput-boolean p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasNotifiedCircuitBreaker:Z

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final evaluate(J)Lcom/gunes/tv/QualityAssessment;
    .locals 21

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    const-wide/32 v3, 0xafc8

    sub-long v3, v1, v3

    .line 189
    :goto_0
    iget-object v5, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->rebufferEvents:Ljava/util/ArrayDeque;

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    const-wide/16 v6, 0x0

    if-nez v5, :cond_0

    .line 190
    iget-object v5, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->rebufferEvents:Ljava/util/ArrayDeque;

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->first(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;

    .line 191
    invoke-virtual {v5}, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;->getEndMs()J

    move-result-wide v8

    cmp-long v8, v8, v6

    if-lez v8, :cond_0

    invoke-virtual {v5}, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;->getEndMs()J

    move-result-wide v8

    cmp-long v5, v8, v3

    if-gez v5, :cond_0

    .line 192
    iget-object v5, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->rebufferEvents:Ljava/util/ArrayDeque;

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;

    goto :goto_0

    .line 197
    :cond_0
    invoke-direct/range {p0 .. p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->pruneBehindLiveTimestamps(J)V

    .line 199
    iget-wide v8, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->bufferingStartedAtMs:J

    cmp-long v5, v8, v6

    if-lez v5, :cond_1

    sub-long v8, v1, v8

    .line 200
    invoke-static {v8, v9, v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v8

    move-wide v12, v8

    goto :goto_1

    :cond_1
    move-wide v12, v6

    .line 206
    :goto_1
    iget-object v5, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->rebufferEvents:Ljava/util/ArrayDeque;

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-string v8, "iterator(...)"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-wide v8, v6

    :cond_2
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;

    .line 207
    invoke-virtual {v10}, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;->getStartMs()J

    move-result-wide v14

    invoke-static {v14, v15, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    .line 208
    invoke-virtual {v10}, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;->getEndMs()J

    move-result-wide v16

    cmp-long v11, v16, v6

    if-lez v11, :cond_3

    invoke-virtual {v10}, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;->getEndMs()J

    move-result-wide v10

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    goto :goto_3

    :cond_3
    move-wide v10, v1

    :goto_3
    cmp-long v16, v10, v14

    if-lez v16, :cond_2

    sub-long/2addr v10, v14

    add-long/2addr v8, v10

    goto :goto_2

    .line 214
    :cond_4
    iget-object v3, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->rebufferEvents:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->size()I

    move-result v14

    .line 215
    iget-object v3, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->behindLiveTimestamps:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->size()I

    move-result v3

    .line 216
    iget-wide v4, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->sessionStartedAtMs:J

    sub-long v15, v1, v4

    const-wide/16 v17, 0x1

    const-wide/32 v19, 0xafc8

    invoke-static/range {v15 .. v20}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v4

    const-wide/16 v6, 0x4e20

    cmp-long v6, v4, v6

    const/4 v7, 0x0

    if-ltz v6, :cond_5

    long-to-float v6, v8

    long-to-float v4, v4

    div-float/2addr v6, v4

    const/high16 v4, 0x3f800000    # 1.0f

    .line 218
    invoke-static {v6, v7, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v7

    :cond_5
    move v15, v7

    const-wide/16 v4, 0x2328

    cmp-long v4, v12, v4

    if-ltz v4, :cond_6

    .line 225
    iput-wide v1, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastSevereTriggerAtMs:J

    .line 226
    sget-object v1, Lcom/gunes/tv/QualityVerdict;->SEVERE_STALL:Lcom/gunes/tv/QualityVerdict;

    const-string v2, "continuous_buffering"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_4

    :cond_6
    const/4 v4, 0x3

    if-lt v14, v4, :cond_7

    .line 229
    iput-wide v1, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastSevereTriggerAtMs:J

    .line 230
    sget-object v1, Lcom/gunes/tv/QualityVerdict;->SEVERE_STALL:Lcom/gunes/tv/QualityVerdict;

    const-string/jumbo v2, "rebuffer_storm"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_4

    :cond_7
    const v4, 0x3e99999a    # 0.3f

    cmpl-float v4, v15, v4

    if-ltz v4, :cond_8

    .line 233
    iput-wide v1, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastSevereTriggerAtMs:J

    .line 234
    sget-object v1, Lcom/gunes/tv/QualityVerdict;->SEVERE_STALL:Lcom/gunes/tv/QualityVerdict;

    const-string v2, "high_buffering_ratio"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_4

    :cond_8
    const/4 v4, 0x2

    if-lt v3, v4, :cond_9

    .line 237
    iput-wide v1, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastSevereTriggerAtMs:J

    .line 238
    sget-object v1, Lcom/gunes/tv/QualityVerdict;->SEVERE_STALL:Lcom/gunes/tv/QualityVerdict;

    const-string/jumbo v2, "repeated_behind_live_window"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_4

    :cond_9
    const-wide/16 v5, 0x1388

    cmp-long v5, v12, v5

    if-ltz v5, :cond_a

    .line 241
    iput-wide v1, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastMildTriggerAtMs:J

    .line 242
    sget-object v1, Lcom/gunes/tv/QualityVerdict;->MILD_DEGRADATION:Lcom/gunes/tv/QualityVerdict;

    const-string v2, "mild_buffering"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_4

    :cond_a
    if-lt v14, v4, :cond_b

    .line 245
    iput-wide v1, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastMildTriggerAtMs:J

    .line 246
    sget-object v1, Lcom/gunes/tv/QualityVerdict;->MILD_DEGRADATION:Lcom/gunes/tv/QualityVerdict;

    const-string v2, "mild_rebuffer"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_4

    :cond_b
    const v4, 0x3e19999a    # 0.15f

    cmpl-float v4, v15, v4

    if-ltz v4, :cond_c

    .line 249
    iput-wide v1, v0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastMildTriggerAtMs:J

    .line 250
    sget-object v1, Lcom/gunes/tv/QualityVerdict;->MILD_DEGRADATION:Lcom/gunes/tv/QualityVerdict;

    const-string v2, "elevated_buffering_ratio"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_4

    .line 252
    :cond_c
    sget-object v1, Lcom/gunes/tv/QualityVerdict;->HEALTHY:Lcom/gunes/tv/QualityVerdict;

    const-string v2, "healthy"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 223
    :goto_4
    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/gunes/tv/QualityVerdict;

    invoke-virtual {v1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Ljava/lang/String;

    .line 255
    new-instance v10, Lcom/gunes/tv/QualityAssessment;

    move/from16 v16, v3

    invoke-direct/range {v10 .. v17}, Lcom/gunes/tv/QualityAssessment;-><init>(Lcom/gunes/tv/QualityVerdict;JIFILjava/lang/String;)V

    return-object v10
.end method

.method public final getActiveUrl()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->activeUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastAutoSwitchUndoSource()Lcom/gunes/tv/ChannelStreamSource;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastAutoSwitchUndoSource:Lcom/gunes/tv/ChannelStreamSource;

    return-object v0
.end method

.method public final getLastMildTriggerAtMs()J
    .locals 2

    .line 317
    iget-wide v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastMildTriggerAtMs:J

    return-wide v0
.end method

.method public final getLastSevereTriggerAtMs()J
    .locals 2

    .line 318
    iget-wide v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastSevereTriggerAtMs:J

    return-wide v0
.end method

.method public final getManualLockedForChannel()Z
    .locals 1

    .line 78
    iget-boolean v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->manualLockedForChannel:Z

    return v0
.end method

.method public final isCircuitBreakerActive(J)Z
    .locals 4

    .line 266
    iget-wide v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->circuitBreakerUntilMs:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    cmp-long p1, p1, v0

    if-gez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final markSuggestionShown(J)V
    .locals 0

    .line 303
    iput-wide p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastSuggestionShownAtMs:J

    return-void
.end method

.method public final onBehindLiveWindow(J)Lcom/gunes/tv/BehindLiveAction;
    .locals 1

    .line 162
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->pruneBehindLiveTimestamps(J)V

    .line 163
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->behindLiveTimestamps:Ljava/util/ArrayDeque;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    const-wide/16 p1, 0x0

    .line 164
    iput-wide p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->currentStableRunStartedAtMs:J

    .line 165
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->behindLiveTimestamps:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->size()I

    move-result p1

    const/4 p2, 0x2

    if-lt p1, p2, :cond_0

    .line 166
    sget-object p1, Lcom/gunes/tv/BehindLiveAction;->TRIGGER_SEVERE_FAILOVER:Lcom/gunes/tv/BehindLiveAction;

    return-object p1

    .line 168
    :cond_0
    sget-object p1, Lcom/gunes/tv/BehindLiveAction;->SEEK_TO_LIVE_EDGE:Lcom/gunes/tv/BehindLiveAction;

    return-object p1
.end method

.method public final onChannelChanged(J)V
    .locals 3

    const/4 v0, 0x0

    .line 90
    iput-boolean v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->manualLockedForChannel:Z

    .line 91
    iget-object v1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->autoSwitchTimestamps:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    const-wide/16 v1, 0x0

    .line 92
    iput-wide v1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastAutoSwitchAtMs:J

    .line 93
    iput-wide v1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->circuitBreakerUntilMs:J

    .line 94
    iput-boolean v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasNotifiedCircuitBreaker:Z

    .line 95
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->suppressedSuggestionUntilByUrl:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 96
    iput-wide v1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastSuggestionShownAtMs:J

    const/4 v0, 0x0

    .line 97
    iput-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastAutoSwitchUndoSource:Lcom/gunes/tv/ChannelStreamSource;

    .line 98
    const-string v0, ""

    invoke-direct {p0, v0, p1, p2}, Lcom/gunes/tv/LiveStreamQualityMonitor;->resetSessionState(Ljava/lang/String;J)V

    return-void
.end method

.method public final onPlaybackStateChanged(IZJ)V
    .locals 3

    const-wide/16 v0, 0x0

    const/4 p2, 0x1

    if-eq p1, p2, :cond_4

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    const/4 p2, 0x4

    if-eq p1, p2, :cond_4

    goto :goto_0

    .line 148
    :cond_0
    invoke-direct {p0, p3, p4}, Lcom/gunes/tv/LiveStreamQualityMonitor;->closeOngoingBufferingInterval(J)V

    .line 149
    iput-boolean p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasReachedReadyOnce:Z

    .line 150
    iget-wide p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->currentStableRunStartedAtMs:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_1

    .line 151
    iput-wide p3, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->currentStableRunStartedAtMs:J

    :cond_1
    :goto_0
    return-void

    .line 141
    :cond_2
    iget-boolean p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasReachedReadyOnce:Z

    if-eqz p1, :cond_3

    iget-wide p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->bufferingStartedAtMs:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_3

    .line 142
    iput-wide p3, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->bufferingStartedAtMs:J

    .line 143
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->rebufferEvents:Ljava/util/ArrayDeque;

    new-instance p2, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;

    invoke-direct {p2, p3, p4, v0, v1}, Lcom/gunes/tv/LiveStreamQualityMonitor$RebufferInterval;-><init>(JJ)V

    invoke-virtual {p1, p2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 145
    :cond_3
    iput-wide v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->currentStableRunStartedAtMs:J

    return-void

    .line 155
    :cond_4
    invoke-direct {p0, p3, p4}, Lcom/gunes/tv/LiveStreamQualityMonitor;->closeOngoingBufferingInterval(J)V

    .line 156
    iput-wide v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->currentStableRunStartedAtMs:J

    return-void
.end method

.method public final onSourceChanged(Ljava/lang/String;Lcom/gunes/tv/ChannelStreamSource;ZZIJ)V
    .locals 2

    const-string v0, "newUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p6, p7}, Lcom/gunes/tv/LiveStreamQualityMonitor;->resetSessionState(Ljava/lang/String;J)V

    const-wide/16 v0, 0x0

    if-eqz p4, :cond_0

    const/4 p1, 0x1

    .line 112
    iput-boolean p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->manualLockedForChannel:Z

    const/4 p1, 0x0

    .line 113
    iput-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastAutoSwitchUndoSource:Lcom/gunes/tv/ChannelStreamSource;

    .line 114
    iput-wide v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastSuggestionShownAtMs:J

    :cond_0
    if-eqz p3, :cond_2

    .line 118
    iput-wide p6, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastAutoSwitchAtMs:J

    .line 119
    iput-object p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastAutoSwitchUndoSource:Lcom/gunes/tv/ChannelStreamSource;

    .line 120
    iget-wide p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->circuitBreakerUntilMs:J

    const-wide/16 p3, 0x1

    cmp-long p3, p3, p1

    const/4 p4, 0x0

    if-gtz p3, :cond_1

    cmp-long p1, p1, p6

    if-gtz p1, :cond_1

    .line 121
    iput-wide v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->circuitBreakerUntilMs:J

    .line 122
    iput-boolean p4, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasNotifiedCircuitBreaker:Z

    .line 124
    :cond_1
    invoke-direct {p0, p6, p7}, Lcom/gunes/tv/LiveStreamQualityMonitor;->pruneAutoSwitchTimestamps(J)V

    .line 125
    iget-object p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->autoSwitchTimestamps:Ljava/util/ArrayDeque;

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    const/4 p1, 0x2

    .line 126
    invoke-static {p5, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 127
    iget-object p2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->autoSwitchTimestamps:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->size()I

    move-result p2

    if-lt p2, p1, :cond_2

    const-wide/32 p1, 0xea60

    add-long/2addr p6, p1

    .line 128
    iput-wide p6, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->circuitBreakerUntilMs:J

    .line 129
    iput-boolean p4, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasNotifiedCircuitBreaker:Z

    :cond_2
    return-void
.end method

.method public final recordNoHealthyBackupFound(J)V
    .locals 0

    .line 276
    iput-wide p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->lastFailedBackupSearchAtMs:J

    return-void
.end method

.method public final shouldPromoteAsHealthy(J)Z
    .locals 6

    .line 173
    iget-boolean v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasReachedReadyOnce:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-wide v2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->bufferingStartedAtMs:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_2

    iget-wide v2, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->currentStableRunStartedAtMs:J

    cmp-long v0, v2, v4

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    sub-long/2addr p1, v2

    const-wide/16 v2, 0x7530

    cmp-long v0, p1, v2

    if-ltz v0, :cond_1

    .line 178
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->behindLiveTimestamps:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 180
    :cond_1
    iget-boolean v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasPromotedHealthy:Z

    if-nez v0, :cond_2

    const-wide/16 v2, 0x2ee0

    cmp-long p1, p1, v2

    if-ltz p1, :cond_2

    const/4 p1, 0x1

    .line 181
    iput-boolean p1, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->hasPromotedHealthy:Z

    return p1

    :cond_2
    :goto_0
    return v1
.end method

.method public final suppressSuggestionsFor(Ljava/lang/String;JJ)V
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 311
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 312
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 313
    iget-object v0, p0, Lcom/gunes/tv/LiveStreamQualityMonitor;->suppressedSuggestionUntilByUrl:Ljava/util/HashMap;

    check-cast v0, Ljava/util/Map;

    add-long/2addr p4, p2

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
