.class public final Lcom/gunes/tv/VodLookAheadSubtitleEngine;
.super Ljava/lang/Object;
.source "VodLookAheadSubtitleEngine.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;,
        Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;,
        Lcom/gunes/tv/VodLookAheadSubtitleEngine$Companion;,
        Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;,
        Lcom/gunes/tv/VodLookAheadSubtitleEngine$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodLookAheadSubtitleEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodLookAheadSubtitleEngine.kt\ncom/gunes/tv/VodLookAheadSubtitleEngine\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1172:1\n1#2:1173\n1#2:1193\n1056#3:1174\n1869#3,2:1175\n1056#3:1177\n1056#3:1178\n1761#3,3:1179\n1056#3:1182\n1617#3,9:1183\n1869#3:1192\n1870#3:1194\n1626#3:1195\n*S KotlinDebug\n*F\n+ 1 VodLookAheadSubtitleEngine.kt\ncom/gunes/tv/VodLookAheadSubtitleEngine\n*L\n941#1:1193\n285#1:1174\n286#1:1175,2\n894#1:1177\n904#1:1178\n924#1:1179,3\n929#1:1182\n941#1:1183,9\n941#1:1192\n941#1:1194\n941#1:1195\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00cb\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0008\u001f\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0008\n\u0002\u0008\u000c*\u0001F\u0008\u0007\u0018\u0000 y2\u00020\u0001:\u0004yz{|BG\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u001e\u0010\n\u001a\u001a\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\r0\u000c\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\u000b\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J<\u0010H\u001a\u00020\u000f2\u0006\u0010I\u001a\u00020\u00192\u0008\u0010J\u001a\u0004\u0018\u00010\u000e2\u0006\u0010K\u001a\u00020\u00142\u0012\u0010L\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u00162\u0006\u0010M\u001a\u00020\u000eJ\u0006\u0010N\u001a\u00020\u0019J\u0008\u0010O\u001a\u00020\u000fH\u0002J\u0006\u0010P\u001a\u00020@J\u0006\u0010Q\u001a\u00020\u000fJ\u0006\u0010R\u001a\u00020\u0019J\u001e\u0010S\u001a\u00020\u000f2\u0006\u0010T\u001a\u00020 2\u000c\u0010U\u001a\u0008\u0012\u0004\u0012\u00020605H\u0002J\u0010\u0010V\u001a\u00020\u000f2\u0008\u0008\u0002\u0010W\u001a\u00020\u0019J\u0006\u0010X\u001a\u00020\u000fJ\u0008\u0010Y\u001a\u00020\u000eH\u0002J\u0016\u0010Z\u001a\u00020\u000f2\u000c\u0010[\u001a\u0008\u0012\u0004\u0012\u00020605H\u0002J\u0008\u0010\\\u001a\u00020\u000fH\u0002J\u001e\u0010]\u001a\u00020\u00192\u0006\u0010^\u001a\u00020 2\u000c\u0010U\u001a\u0008\u0012\u0004\u0012\u00020605H\u0002J\u0016\u0010_\u001a\u00020\u000f2\u000c\u0010U\u001a\u0008\u0012\u0004\u0012\u00020605H\u0002J\u0008\u0010`\u001a\u00020\u000fH\u0002J\u0010\u0010a\u001a\u00020\u000f2\u0006\u0010b\u001a\u00020 H\u0002J\u0008\u0010c\u001a\u00020\u000fH\u0002J,\u0010d\u001a\u00020e2\u0006\u0010J\u001a\u00020\u000e2\u0006\u0010K\u001a\u00020\u00142\u0012\u0010L\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u0016H\u0002J\u001b\u0010f\u001a\u00020\u000f2\u000c\u0010g\u001a\u0008\u0012\u0004\u0012\u00020%0\u000cH\u0000\u00a2\u0006\u0002\u0008hJ\u0018\u0010i\u001a\u00020\u000f2\u0006\u0010j\u001a\u00020 2\u0006\u0010k\u001a\u00020 H\u0002J\u0018\u0010l\u001a\u00020\u00192\u0006\u0010j\u001a\u00020 2\u0006\u0010k\u001a\u00020 H\u0002J\u0010\u0010m\u001a\u00020 2\u0006\u0010n\u001a\u00020 H\u0002J\u0008\u0010o\u001a\u00020\u000fH\u0002J\u0008\u0010p\u001a\u00020qH\u0002J\u0008\u0010r\u001a\u000209H\u0002J$\u0010s\u001a\u00020\u000f2\u0006\u0010t\u001a\u00020\u000e2\u0008\u0008\u0002\u0010u\u001a\u00020\u00192\u0008\u0008\u0002\u0010v\u001a\u00020 H\u0002J\u0008\u0010w\u001a\u00020\u000fH\u0002J\u0008\u0010x\u001a\u00020\u000fH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\n\u001a\u001a\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\r0\u000c\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u001b\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0019@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u000e\u0010\u001d\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010#\u001a\u0008\u0012\u0004\u0012\u00020%0$X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\'0$X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010*X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010.X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010/\u001a\u0004\u0018\u00010.X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u000203X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u00104\u001a\n\u0012\u0004\u0012\u000206\u0018\u000105X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00108\u001a\u0004\u0018\u000109X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020;X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020=X\u0082\u0004\u00a2\u0006\u0002\n\u0000R(\u0010>\u001a\u0010\u0012\u0004\u0012\u00020@\u0012\u0004\u0012\u00020\u000f\u0018\u00010?X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008A\u0010B\"\u0004\u0008C\u0010DR\u0010\u0010E\u001a\u00020FX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010G\u00a8\u0006}"
    }
    d2 = {
        "Lcom/gunes/tv/VodLookAheadSubtitleEngine;",
        "",
        "context",
        "Landroid/content/Context;",
        "mainPlayer",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "playerView",
        "Landroidx/media3/ui/PlayerView;",
        "lifecycleScope",
        "Landroidx/lifecycle/LifecycleCoroutineScope;",
        "onCuesUpdated",
        "Lkotlin/Function2;",
        "",
        "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;",
        "",
        "",
        "<init>",
        "(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function2;)V",
        "mediaUrl",
        "mediaFormat",
        "Lcom/gunes/tv/MediaSourceType;",
        "requestHeaders",
        "",
        "contentKey",
        "isVodEligible",
        "",
        "value",
        "isRunning",
        "()Z",
        "statusSummary",
        "statusError",
        "extractedHeadMs",
        "",
        "cachedMainPlayerPosMs",
        "cachedDetectedTrackLang",
        "segments",
        "Ljava/util/concurrent/CopyOnWriteArrayList;",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;",
        "coveredRanges",
        "Lkotlin/ranges/LongRange;",
        "lookAheadPlayer",
        "lookAheadTrackSelector",
        "Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;",
        "captureProcessor",
        "Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;",
        "coordinatorJob",
        "Lkotlinx/coroutines/Job;",
        "workerJob",
        "workerJobSupervisor",
        "Lkotlinx/coroutines/CompletableJob;",
        "workerScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "chunkChannel",
        "Lkotlinx/coroutines/channels/Channel;",
        "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
        "usingLiveTapFallback",
        "statusPillView",
        "Landroid/widget/TextView;",
        "mainHandler",
        "Landroid/os/Handler;",
        "autoHidePillRunnable",
        "Ljava/lang/Runnable;",
        "onStatusChanged",
        "Lkotlin/Function1;",
        "Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;",
        "getOnStatusChanged",
        "()Lkotlin/jvm/functions/Function1;",
        "setOnStatusChanged",
        "(Lkotlin/jvm/functions/Function1;)V",
        "mainPlayerListener",
        "com/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1",
        "Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;",
        "configureMediaContext",
        "isVodMode",
        "url",
        "format",
        "headers",
        "key",
        "isEligibleForCurrentPlayback",
        "refreshMainThreadSnapshots",
        "getCurrentStatus",
        "refreshDisplayModeImmediately",
        "start",
        "attachOneShotInstantFirstChunkTap",
        "anchorPosMs",
        "outChannel",
        "stop",
        "clearMemory",
        "release",
        "detectEffectiveSpokenLanguage",
        "startWorkerPipeline",
        "ch",
        "startCoordinatorLoop",
        "setupLookAheadExtractor",
        "startPositionMs",
        "activateLiveAudioTapFallback",
        "detachLiveAudioTap",
        "realignExtractorToPosition",
        "targetPosMs",
        "releaseLookAheadPlayer",
        "buildAudioOnlyMediaSource",
        "Landroidx/media3/exoplayer/source/MediaSource;",
        "mergeNewSegments",
        "incoming",
        "mergeNewSegments$app_release",
        "markRangeCovered",
        "startMs",
        "endMs",
        "isRangeAlreadyCovered",
        "findNextUncoveredTimestamp",
        "fromMs",
        "publishCurrentCues",
        "currentLeadSeconds",
        "",
        "ensureStatusPill",
        "updateStatus",
        "text",
        "isError",
        "showPillMs",
        "hideStatusPillImmediate",
        "notifyStatusListeners",
        "Companion",
        "CapturedAudioChunk",
        "EngineStatus",
        "Capture16kMonoAudioProcessor",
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

.field public static final Companion:Lcom/gunes/tv/VodLookAheadSubtitleEngine$Companion;

.field private static final INITIAL_CHUNK_MS:J = 0x2710L

.field private static final LOOKAHEAD_SPEED:F = 2.2f

.field private static final MAX_LEAD_AHEAD_MS:J = 0x14c08L

.field private static final RESUME_LEAD_BELOW_MS:J = 0xafc8L

.field private static final SEEK_REALIGN_THRESHOLD_MS:J = 0x1194L

.field private static final STEADY_CHUNK_MS:J = 0x55f0L

.field private static final TAG:Ljava/lang/String; = "VodAiSubtitleEngine"


# instance fields
.field private final autoHidePillRunnable:Ljava/lang/Runnable;

.field private volatile cachedDetectedTrackLang:Ljava/lang/String;

.field private volatile cachedMainPlayerPosMs:J

.field private captureProcessor:Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;

.field private chunkChannel:Lkotlinx/coroutines/channels/Channel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/channels/Channel<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            ">;"
        }
    .end annotation
.end field

.field private contentKey:Ljava/lang/String;

.field private final context:Landroid/content/Context;

.field private coordinatorJob:Lkotlinx/coroutines/Job;

.field private final coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lkotlin/ranges/LongRange;",
            ">;"
        }
    .end annotation
.end field

.field private volatile extractedHeadMs:J

.field private volatile isRunning:Z

.field private isVodEligible:Z

.field private final lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

.field private lookAheadPlayer:Landroidx/media3/exoplayer/ExoPlayer;

.field private lookAheadTrackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

.field private final mainHandler:Landroid/os/Handler;

.field private final mainPlayer:Landroidx/media3/exoplayer/ExoPlayer;

.field private final mainPlayerListener:Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;

.field private mediaFormat:Lcom/gunes/tv/MediaSourceType;

.field private mediaUrl:Ljava/lang/String;

.field private final onCuesUpdated:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private onStatusChanged:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final playerView:Landroidx/media3/ui/PlayerView;

.field private requestHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final segments:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;",
            ">;"
        }
    .end annotation
.end field

.field private volatile statusError:Z

.field private statusPillView:Landroid/widget/TextView;

.field private volatile statusSummary:Ljava/lang/String;

.field private usingLiveTapFallback:Z

.field private workerJob:Lkotlinx/coroutines/Job;

.field private final workerJobSupervisor:Lkotlinx/coroutines/CompletableJob;

.field private final workerScope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public static synthetic $r8$lambda$13t-YA_3HCmdX3Ou0AuvfyUnffQ(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlinx/coroutines/channels/Channel;Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->setupLookAheadExtractor$lambda$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlinx/coroutines/channels/Channel;Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3onEUNGSFG_unx0v4h411wKGb84(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->autoHidePillRunnable$lambda$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    return-void
.end method

.method public static synthetic $r8$lambda$CrQRKAAK5VcZFatsnav5758W0B8(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->autoHidePillRunnable$lambda$0$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XDJlYUtuVb_tSxXgj6O0CF-Dq6Q(JJLcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mergeNewSegments$lambda$0$2(JJLcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->Companion:Lcom/gunes/tv/VodLookAheadSubtitleEngine$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function2;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/exoplayer/ExoPlayer;",
            "Landroidx/media3/ui/PlayerView;",
            "Landroidx/lifecycle/LifecycleCoroutineScope;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;",
            ">;-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainPlayer"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "playerView"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycleScope"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onCuesUpdated"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    .line 83
    iput-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    .line 84
    iput-object p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->playerView:Landroidx/media3/ui/PlayerView;

    .line 85
    iput-object p4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    .line 86
    iput-object p5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->onCuesUpdated:Lkotlin/jvm/functions/Function2;

    .line 114
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mediaFormat:Lcom/gunes/tv/MediaSourceType;

    .line 115
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->requestHeaders:Ljava/util/Map;

    .line 116
    const-string p1, "generic_vod"

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->contentKey:Ljava/lang/String;

    .line 124
    const-string p1, "Haz\u0131r"

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusSummary:Ljava/lang/String;

    .line 138
    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 139
    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 p1, 0x0

    const/4 p3, 0x1

    .line 146
    invoke-static {p1, p3, p1}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->workerJobSupervisor:Lkotlinx/coroutines/CompletableJob;

    .line 147
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p3

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    invoke-virtual {p3, p1}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->workerScope:Lkotlinx/coroutines/CoroutineScope;

    .line 152
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainHandler:Landroid/os/Handler;

    .line 153
    new-instance p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->autoHidePillRunnable:Ljava/lang/Runnable;

    .line 161
    new-instance p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayerListener:Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;

    .line 183
    check-cast p1, Landroidx/media3/common/Player$Listener;

    invoke-interface {p2, p1}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    return-void
.end method

.method public static final synthetic access$activateLiveAudioTapFallback(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlinx/coroutines/channels/Channel;)V
    .locals 0

    .line 81
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->activateLiveAudioTapFallback(Lkotlinx/coroutines/channels/Channel;)V

    return-void
.end method

.method public static final synthetic access$currentLeadSeconds(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)I
    .locals 0

    .line 81
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->currentLeadSeconds()I

    move-result p0

    return p0
.end method

.method public static final synthetic access$detectEffectiveSpokenLanguage(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/lang/String;
    .locals 0

    .line 81
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->detectEffectiveSpokenLanguage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$findNextUncoveredTimestamp(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)J
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->findNextUncoveredTimestamp(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final synthetic access$getCachedMainPlayerPosMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)J
    .locals 2

    .line 81
    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    return-wide v0
.end method

.method public static final synthetic access$getChunkChannel$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Lkotlinx/coroutines/channels/Channel;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->chunkChannel:Lkotlinx/coroutines/channels/Channel;

    return-object p0
.end method

.method public static final synthetic access$getContentKey$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/lang/String;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->contentKey:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/content/Context;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getCoveredRanges$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method public static final synthetic access$getExtractedHeadMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)J
    .locals 2

    .line 81
    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->extractedHeadMs:J

    return-wide v0
.end method

.method public static final synthetic access$getLookAheadPlayer$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroidx/media3/exoplayer/ExoPlayer;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->lookAheadPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    return-object p0
.end method

.method public static final synthetic access$getMainHandler$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/os/Handler;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getMainPlayer$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroidx/media3/exoplayer/ExoPlayer;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    return-object p0
.end method

.method public static final synthetic access$getSegments$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method public static final synthetic access$getUsingLiveTapFallback$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Z
    .locals 0

    .line 81
    iget-boolean p0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->usingLiveTapFallback:Z

    return p0
.end method

.method public static final synthetic access$isRangeAlreadyCovered(Lcom/gunes/tv/VodLookAheadSubtitleEngine;JJ)Z
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRangeAlreadyCovered(JJ)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$markRangeCovered(Lcom/gunes/tv/VodLookAheadSubtitleEngine;JJ)V
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->markRangeCovered(JJ)V

    return-void
.end method

.method public static final synthetic access$notifyStatusListeners(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->notifyStatusListeners()V

    return-void
.end method

.method public static final synthetic access$publishCurrentCues(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->publishCurrentCues()V

    return-void
.end method

.method public static final synthetic access$realignExtractorToPosition(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)V
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->realignExtractorToPosition(J)V

    return-void
.end method

.method public static final synthetic access$refreshMainThreadSnapshots(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->refreshMainThreadSnapshots()V

    return-void
.end method

.method public static final synthetic access$releaseLookAheadPlayer(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->releaseLookAheadPlayer()V

    return-void
.end method

.method public static final synthetic access$setCachedMainPlayerPosMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)V
    .locals 0

    .line 81
    iput-wide p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    return-void
.end method

.method public static final synthetic access$setExtractedHeadMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)V
    .locals 0

    .line 81
    iput-wide p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->extractedHeadMs:J

    return-void
.end method

.method public static final synthetic access$updateStatus(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;ZJ)V
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->updateStatus(Ljava/lang/String;ZJ)V

    return-void
.end method

.method private final activateLiveAudioTapFallback(Lkotlinx/coroutines/channels/Channel;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/channels/Channel<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 747
    iput-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->usingLiveTapFallback:Z

    const v0, 0x80e80

    .line 749
    new-array v6, v0, [F

    .line 750
    new-instance v4, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 751
    new-instance v3, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    const v0, 0xbb80

    iput v0, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 752
    new-instance v5, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    iput-wide v0, v5, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 754
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;

    const v7, 0x27100

    move-object v2, p0

    move-object v8, p1

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;[FILkotlinx/coroutines/channels/Channel;)V

    check-cast v1, Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesAudioProEngine;->setLivePcmTapListener(Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;)V

    const/4 p1, 0x0

    const-wide/16 v0, 0xdac

    .line 781
    const-string/jumbo v3, "\ud83d\udfe2 AI Altyaz\u0131 aktif (Tek-Ba\u011flant\u0131 Canl\u0131 Ses Korumas\u0131)"

    invoke-direct {p0, v3, p1, v0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->updateStatus(Ljava/lang/String;ZJ)V

    return-void
.end method

.method private final attachOneShotInstantFirstChunkTap(JLkotlinx/coroutines/channels/Channel;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlinx/coroutines/channels/Channel<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            ">;)V"
        }
    .end annotation

    const v0, 0x46500

    .line 335
    new-array v6, v0, [F

    .line 336
    new-instance v5, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 337
    new-instance v4, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    const v0, 0xbb80

    iput v0, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 338
    new-instance v3, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 340
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;

    move-object v2, p0

    move-wide v8, p1

    move-object v7, p3

    invoke-direct/range {v1 .. v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;[FLkotlinx/coroutines/channels/Channel;J)V

    check-cast v1, Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesAudioProEngine;->setLivePcmTapListener(Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;)V

    return-void
.end method

.method private static final autoHidePillRunnable$lambda$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V
    .locals 3

    .line 154
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusPillView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    const-wide/16 v1, 0x118

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 156
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_0
    return-void
.end method

.method private static final autoHidePillRunnable$lambda$0$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V
    .locals 1

    .line 155
    iget-object p0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusPillView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private final buildAudioOnlyMediaSource(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;)Landroidx/media3/exoplayer/source/MediaSource;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MediaSourceType;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroidx/media3/exoplayer/source/MediaSource;"
        }
    .end annotation

    .line 819
    const-string v0, "file://"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const-string v0, "content://"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 823
    :cond_0
    new-instance v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;

    iget-object v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v3, p3, v2, v1}, Lcom/gunes/tv/ConfiguredDataSourceFactory;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/lang/Long;Z)V

    check-cast v0, Landroidx/media3/datasource/DataSource$Factory;

    goto :goto_1

    .line 821
    :cond_1
    :goto_0
    new-instance p3, Landroidx/media3/datasource/DefaultDataSource$Factory;

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-direct {p3, v0}, Landroidx/media3/datasource/DefaultDataSource$Factory;-><init>(Landroid/content/Context;)V

    move-object v0, p3

    check-cast v0, Landroidx/media3/datasource/DataSource$Factory;

    .line 826
    :goto_1
    new-instance p3, Landroidx/media3/common/MediaItem$Builder;

    invoke-direct {p3}, Landroidx/media3/common/MediaItem$Builder;-><init>()V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {p3, v3}, Landroidx/media3/common/MediaItem$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object p3

    const-string/jumbo v3, "setUri(...)"

    invoke-static {p3, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 827
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "ROOT"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "toLowerCase(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, ".ts"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v3, v4, v5, v6, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 828
    const-string/jumbo v2, "video/mp2t"

    invoke-virtual {p3, v2}, Landroidx/media3/common/MediaItem$Builder;->setMimeType(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    .line 830
    :cond_2
    invoke-virtual {p3}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object p3

    const-string v2, "build(...)"

    invoke-static {p3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 831
    new-instance v2, Landroidx/media3/exoplayer/upstream/DefaultLoadErrorHandlingPolicy;

    invoke-direct {v2, v6}, Landroidx/media3/exoplayer/upstream/DefaultLoadErrorHandlingPolicy;-><init>(I)V

    .line 833
    new-instance v3, Landroidx/media3/extractor/DefaultExtractorsFactory;

    invoke-direct {v3}, Landroidx/media3/extractor/DefaultExtractorsFactory;-><init>()V

    const/16 v4, 0x9

    .line 834
    invoke-virtual {v3, v4}, Landroidx/media3/extractor/DefaultExtractorsFactory;->setTsExtractorFlags(I)Landroidx/media3/extractor/DefaultExtractorsFactory;

    move-result-object v3

    .line 838
    invoke-virtual {v3, v1}, Landroidx/media3/extractor/DefaultExtractorsFactory;->setConstantBitrateSeekingEnabled(Z)Landroidx/media3/extractor/DefaultExtractorsFactory;

    move-result-object v3

    const-string/jumbo v5, "setConstantBitrateSeekingEnabled(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 840
    check-cast p1, Ljava/lang/CharSequence;

    const-string v5, ".m3u8"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {p1, v5, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 841
    sget-object p2, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 846
    :cond_3
    sget-object p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/gunes/tv/MediaSourceType;->ordinal()I

    move-result p2

    aget p1, p1, p2

    if-eq p1, v1, :cond_5

    if-eq p1, v6, :cond_4

    .line 873
    new-instance p1, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;

    check-cast v3, Landroidx/media3/extractor/ExtractorsFactory;

    invoke-direct {p1, v0, v3}, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;Landroidx/media3/extractor/ExtractorsFactory;)V

    .line 874
    check-cast v2, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;

    invoke-virtual {p1, v2}, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;->setLoadErrorHandlingPolicy(Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;)Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;

    move-result-object p1

    .line 875
    invoke-virtual {p1, p3}, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;->createMediaSource(Landroidx/media3/common/MediaItem;)Landroidx/media3/exoplayer/source/ProgressiveMediaSource;

    move-result-object p1

    .line 872
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Landroidx/media3/exoplayer/source/MediaSource;

    return-object p1

    .line 867
    :cond_4
    new-instance p1, Landroidx/media3/exoplayer/dash/DashMediaSource$Factory;

    invoke-direct {p1, v0}, Landroidx/media3/exoplayer/dash/DashMediaSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;)V

    .line 868
    check-cast v2, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;

    invoke-virtual {p1, v2}, Landroidx/media3/exoplayer/dash/DashMediaSource$Factory;->setLoadErrorHandlingPolicy(Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;)Landroidx/media3/exoplayer/dash/DashMediaSource$Factory;

    move-result-object p1

    .line 869
    invoke-virtual {p1, p3}, Landroidx/media3/exoplayer/dash/DashMediaSource$Factory;->createMediaSource(Landroidx/media3/common/MediaItem;)Landroidx/media3/exoplayer/dash/DashMediaSource;

    move-result-object p1

    .line 866
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Landroidx/media3/exoplayer/source/MediaSource;

    return-object p1

    .line 848
    :cond_5
    new-instance p1, Landroidx/media3/exoplayer/hls/DefaultHlsExtractorFactory;

    invoke-direct {p1, v4, v1}, Landroidx/media3/exoplayer/hls/DefaultHlsExtractorFactory;-><init>(IZ)V

    .line 853
    new-instance p2, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    invoke-direct {p2, v0}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;)V

    .line 854
    check-cast p1, Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    invoke-virtual {p2, p1}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setExtractorFactory(Landroidx/media3/exoplayer/hls/HlsExtractorFactory;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object p1

    .line 856
    new-instance v3, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;

    .line 855
    invoke-virtual {p1, v3}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setPlaylistParserFactory(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object p1

    .line 861
    invoke-virtual {p1, v1}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setAllowChunklessPreparation(Z)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object p1

    .line 862
    check-cast v2, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;

    invoke-virtual {p1, v2}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setLoadErrorHandlingPolicy(Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object p1

    .line 863
    invoke-virtual {p1, p3}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->createMediaSource(Landroidx/media3/common/MediaItem;)Landroidx/media3/exoplayer/hls/HlsMediaSource;

    move-result-object p1

    .line 847
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Landroidx/media3/exoplayer/source/MediaSource;

    return-object p1
.end method

.method private final currentLeadSeconds()I
    .locals 4

    .line 949
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 950
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    iget-wide v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    .line 952
    :cond_1
    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->extractedHeadMs:J

    iget-wide v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v0, v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    return v0
.end method

.method private final detachLiveAudioTap()V
    .locals 2

    .line 785
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesAudioProEngine;->setLivePcmTapListener(Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;)V

    const/4 v0, 0x0

    .line 786
    iput-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->usingLiveTapFallback:Z

    return-void
.end method

.method private final detectEffectiveSpokenLanguage()Ljava/lang/String;
    .locals 3

    .line 398
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getSourceLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 399
    const-string v1, "auto"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    return-object v0

    .line 400
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 401
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->refreshMainThreadSnapshots()V

    .line 403
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedDetectedTrackLang:Ljava/lang/String;

    if-nez v0, :cond_2

    return-object v1

    :cond_2
    return-object v0
.end method

.method private final ensureStatusPill()Landroid/widget/TextView;
    .locals 5

    .line 958
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusPillView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    return-object v0

    .line 959
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 960
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v2, -0x1

    .line 961
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x2

    const/high16 v3, 0x41480000    # 12.5f

    .line 962
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 963
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v2, 0xe

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-int v2, v2

    const/4 v3, 0x7

    int-to-float v3, v3

    mul-float/2addr v3, v0

    float-to-int v3, v3

    .line 964
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 970
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v3, 0x0

    .line 971
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v3, v0

    .line 972
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 973
    const-string v3, "#CC0F172A"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v3, v0

    float-to-int v3, v3

    const/4 v4, 0x1

    .line 974
    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    const-string v4, "#80F59E0B"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 970
    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x8

    .line 976
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v0

    .line 977
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setElevation(F)V

    .line 979
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v3, 0x800035

    .line 983
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v3, 0x38

    int-to-float v3, v3

    mul-float/2addr v3, v0

    float-to-int v3, v3

    .line 984
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/16 v3, 0x14

    int-to-float v3, v3

    mul-float/2addr v3, v0

    float-to-int v0, v3

    .line 985
    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 987
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->playerView:Landroidx/media3/ui/PlayerView;

    move-object v3, v1

    check-cast v3, Landroid/view/View;

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v3, v2}, Landroidx/media3/ui/PlayerView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 988
    iput-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusPillView:Landroid/widget/TextView;

    return-object v1
.end method

.method private final findNextUncoveredTimestamp(J)J
    .locals 6

    const-wide/16 v0, 0x0

    .line 928
    invoke-static {p1, p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p1

    .line 929
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast v0, Ljava/lang/Iterable;

    .line 1182
    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$findNextUncoveredTimestamp$$inlined$sortedBy$1;

    invoke-direct {v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$findNextUncoveredTimestamp$$inlined$sortedBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 929
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/ranges/LongRange;

    .line 930
    invoke-virtual {v1}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v2

    invoke-virtual {v1}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v4

    cmp-long v4, p1, v4

    if-gtz v4, :cond_0

    cmp-long v2, v2, p1

    if-gtz v2, :cond_0

    .line 931
    invoke-virtual {v1}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide p1

    goto :goto_0

    :cond_1
    return-wide p1
.end method

.method private final hideStatusPillImmediate()V
    .locals 2

    .line 1012
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->autoHidePillRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1013
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusPillView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private final isRangeAlreadyCovered(JJ)Z
    .locals 7

    .line 924
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast v0, Ljava/lang/Iterable;

    .line 1179
    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    .line 1180
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/ranges/LongRange;

    .line 924
    invoke-virtual {v1}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v3

    const-wide/16 v5, 0x190

    sub-long/2addr v3, v5

    cmp-long v3, p1, v3

    if-ltz v3, :cond_1

    invoke-virtual {v1}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v3

    add-long/2addr v3, v5

    cmp-long v1, p3, v3

    if-gtz v1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v2
.end method

.method private final markRangeCovered(JJ)V
    .locals 7

    cmp-long v0, p3, p1

    if-gtz v0, :cond_0

    return-void

    .line 902
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    monitor-enter v0

    .line 903
    :try_start_0
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Lkotlin/ranges/LongRange;

    invoke-direct {v2, p1, p2, p3, p4}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 904
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast p1, Ljava/lang/Iterable;

    .line 1178
    new-instance p2, Lcom/gunes/tv/VodLookAheadSubtitleEngine$markRangeCovered$lambda$0$$inlined$sortedBy$1;

    invoke-direct {p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$markRangeCovered$lambda$0$$inlined$sortedBy$1;-><init>()V

    check-cast p2, Ljava/util/Comparator;

    invoke-static {p1, p2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    .line 905
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/List;

    .line 906
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lkotlin/ranges/LongRange;

    .line 907
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_1

    .line 908
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 910
    :cond_1
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lkotlin/ranges/LongRange;

    .line 911
    invoke-virtual {p3}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v1

    invoke-virtual {p4}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v3

    const-wide/16 v5, 0x1f4

    add-long/2addr v3, v5

    cmp-long v1, v1, v3

    if-gtz v1, :cond_2

    .line 912
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v1

    new-instance v2, Lkotlin/ranges/LongRange;

    invoke-virtual {p4}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v3

    invoke-virtual {p4}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v5

    invoke-virtual {p3}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide p3

    invoke-static {v5, v6, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p3

    invoke-direct {v2, v3, v4, p3, p4}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    invoke-interface {p2, v1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 914
    :cond_2
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 918
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 919
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast p2, Ljava/util/Collection;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 902
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method private static final mergeNewSegments$lambda$0$2(JJLcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;)Z
    .locals 2

    .line 889
    invoke-virtual {p4}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getStartMs()J

    move-result-wide v0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 890
    invoke-virtual {p4}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getEndMs()J

    move-result-wide v0

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    sub-long/2addr p2, p0

    const-wide/16 p0, 0x258

    cmp-long p0, p2, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private final notifyStatusListeners()V
    .locals 2

    .line 1017
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->onStatusChanged:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->getCurrentStatus()Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private final publishCurrentCues()V
    .locals 6

    .line 938
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getDisplayMode(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    move-result-object v0

    .line 939
    sget-object v1, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getTargetLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 940
    sget-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->findTargetLanguageOption(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move-result-object v1

    .line 941
    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast v2, Ljava/lang/Iterable;

    .line 1183
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 1192
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1191
    check-cast v4, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    .line 942
    sget-object v5, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v5, v4, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager;->buildTimedCue(Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;)Lcom/gunes/tv/SubtitleParserHelper$TimedCue;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 1191
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1195
    :cond_1
    check-cast v3, Ljava/util/List;

    .line 944
    invoke-virtual {v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getNativeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->getShortBadge()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\ud83e\udd16 AI "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 945
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->onCuesUpdated:Lkotlin/jvm/functions/Function2;

    invoke-interface {v1, v3, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final realignExtractorToPosition(J)V
    .locals 3

    .line 790
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->findNextUncoveredTimestamp(J)J

    move-result-wide p1

    .line 791
    iput-wide p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->extractedHeadMs:J

    .line 792
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->captureProcessor:Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->resetAnchor(JZ)V

    .line 793
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->lookAheadPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_1

    .line 794
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    .line 795
    invoke-interface {v0, p1, p2}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    .line 796
    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 797
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 794
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 797
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    :cond_1
    return-void
.end method

.method private final refreshMainThreadSnapshots()V
    .locals 4

    .line 210
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 211
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    iget-wide v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v0, v1

    :cond_1
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    .line 213
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getAudioFormat()Landroidx/media3/common/Format;

    move-result-object v0

    .line 214
    sget-object v1, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v3, v0, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v3, v2

    :goto_1
    if-eqz v0, :cond_3

    iget-object v2, v0, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    :cond_3
    invoke-virtual {v1, v3, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager;->normalizeSpokenLanguageCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 216
    iput-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedDetectedTrackLang:Ljava/lang/String;

    return-void

    .line 219
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentTracks()Landroidx/media3/common/Tracks;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v0

    const-string v1, "iterator(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_5
    invoke-virtual {v0}, Lcom/google/common/collect/UnmodifiableIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Lcom/google/common/collect/UnmodifiableIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/Tracks$Group;

    .line 220
    invoke-virtual {v1}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_5

    invoke-virtual {v1}, Landroidx/media3/common/Tracks$Group;->isSelected()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v2

    iget v2, v2, Landroidx/media3/common/TrackGroup;->length:I

    if-lez v2, :cond_5

    .line 221
    invoke-virtual {v1}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v1

    const-string v2, "getFormat(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 222
    sget-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v3, v1, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    iget-object v1, v1, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->normalizeSpokenLanguageCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 224
    iput-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedDetectedTrackLang:Ljava/lang/String;

    :cond_6
    :goto_2
    return-void
.end method

.method private final releaseLookAheadPlayer()V
    .locals 3

    const/4 v0, 0x0

    .line 802
    iput-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->captureProcessor:Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;

    .line 803
    iput-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->lookAheadTrackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    .line 804
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->lookAheadPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v1, :cond_0

    .line 805
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v2, 0x0

    .line 806
    invoke-interface {v1, v2}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 807
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->stop()V

    .line 808
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->release()V

    .line 809
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 805
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 809
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 811
    :cond_0
    iput-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->lookAheadPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    return-void
.end method

.method private final setupLookAheadExtractor(JLkotlinx/coroutines/channels/Channel;)Z
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlinx/coroutines/channels/Channel<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            ">;)Z"
        }
    .end annotation

    move-object/from16 v1, p0

    .line 627
    const-string v0, "build(...)"

    const-string v10, "VodAiSubtitleEngine"

    .line 0
    const-string/jumbo v11, "\ud83d\ude80 VOD \u00d6nden Ses \u00c7\u0131kar\u0131c\u0131 (2.2x) ba\u015flat\u0131ld\u0131: pos="

    .line 627
    iget-object v12, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mediaUrl:Ljava/lang/String;

    const/4 v13, 0x0

    if-nez v12, :cond_0

    return v13

    .line 629
    :cond_0
    :try_start_0
    new-instance v2, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;

    new-instance v9, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda3;

    move-object/from16 v3, p3

    invoke-direct {v9, v1, v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlinx/coroutines/channels/Channel;)V

    const-wide/16 v5, 0x2710

    const-wide/16 v7, 0x55f0

    move-wide/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;-><init>(JJJLkotlin/jvm/functions/Function1;)V

    .line 638
    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->captureProcessor:Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;

    .line 640
    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    new-instance v6, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$renderersFactory$1;

    invoke-direct {v6, v2, v5}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$renderersFactory$1;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 686
    invoke-virtual {v6, v2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$renderersFactory$1;->setExtensionRendererMode(I)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    move-result-object v5

    .line 687
    invoke-virtual {v5, v2}, Landroidx/media3/exoplayer/DefaultRenderersFactory;->setEnableDecoderFallback(Z)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    move-result-object v5

    const-string/jumbo v6, "setEnableDecoderFallback(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 689
    iget-object v6, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v6}, Landroidx/media3/exoplayer/ExoPlayer;->getAudioFormat()Landroidx/media3/common/Format;

    move-result-object v6

    if-eqz v6, :cond_1

    iget-object v6, v6, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    .line 690
    :goto_0
    new-instance v7, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    iget-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;-><init>(Landroid/content/Context;)V

    .line 691
    invoke-virtual {v7}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;->buildUponParameters()Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v8

    .line 692
    invoke-virtual {v8, v2}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setForceLowestBitrate(Z)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v8

    const/4 v9, 0x2

    .line 693
    invoke-virtual {v8, v9, v2}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v8

    const/4 v9, 0x3

    .line 694
    invoke-virtual {v8, v9, v2}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v8

    const/4 v9, 0x5

    .line 695
    invoke-virtual {v8, v9, v2}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v8

    const-string/jumbo v9, "setTrackTypeDisabled(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 696
    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    if-eqz v9, :cond_3

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_1

    .line 697
    :cond_2
    invoke-virtual {v8, v6}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setPreferredAudioLanguage(Ljava/lang/String;)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    .line 699
    :cond_3
    :goto_1
    invoke-virtual {v8}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->build()Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v6

    check-cast v6, Landroidx/media3/common/TrackSelectionParameters;

    invoke-virtual {v7, v6}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;->setParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 701
    iput-object v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->lookAheadTrackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    .line 703
    new-instance v6, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    invoke-direct {v6}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;-><init>()V

    const/16 v8, 0x1f4

    const/16 v9, 0x3e8

    const/16 v14, 0x7d0

    const/16 v15, 0x2ee0

    .line 704
    invoke-virtual {v6, v14, v15, v8, v9}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->setBufferDurationsMs(IIII)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    move-result-object v6

    .line 710
    invoke-virtual {v6}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->build()Landroidx/media3/exoplayer/DefaultLoadControl;

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 712
    new-instance v8, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;)V

    .line 713
    check-cast v5, Landroidx/media3/exoplayer/RenderersFactory;

    invoke-virtual {v8, v5}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setRenderersFactory(Landroidx/media3/exoplayer/RenderersFactory;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v5

    .line 714
    check-cast v7, Landroidx/media3/exoplayer/trackselection/TrackSelector;

    invoke-virtual {v5, v7}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setTrackSelector(Landroidx/media3/exoplayer/trackselection/TrackSelector;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v5

    .line 715
    check-cast v6, Landroidx/media3/exoplayer/LoadControl;

    invoke-virtual {v5, v6}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setLoadControl(Landroidx/media3/exoplayer/LoadControl;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v5

    .line 716
    invoke-virtual {v5}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 718
    invoke-interface {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V

    .line 719
    new-instance v0, Landroidx/media3/common/PlaybackParameters;

    const v6, 0x400ccccd    # 2.2f

    invoke-direct {v0, v6}, Landroidx/media3/common/PlaybackParameters;-><init>(F)V

    invoke-interface {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setPlaybackParameters(Landroidx/media3/common/PlaybackParameters;)V

    .line 720
    new-instance v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1;

    invoke-direct {v0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    check-cast v0, Landroidx/media3/common/Player$Listener;

    invoke-interface {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 730
    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mediaFormat:Lcom/gunes/tv/MediaSourceType;

    iget-object v6, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->requestHeaders:Ljava/util/Map;

    invoke-direct {v1, v12, v0, v6}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->buildAudioOnlyMediaSource(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;)Landroidx/media3/exoplayer/source/MediaSource;

    move-result-object v0

    .line 731
    invoke-interface {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setMediaSource(Landroidx/media3/exoplayer/source/MediaSource;)V

    .line 732
    invoke-interface {v5}, Landroidx/media3/exoplayer/ExoPlayer;->prepare()V

    const-wide/16 v6, 0x0

    cmp-long v0, v3, v6

    if-lez v0, :cond_4

    .line 734
    invoke-interface {v5, v3, v4}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    .line 736
    :cond_4
    invoke-interface {v5, v2}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 737
    iput-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->lookAheadPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "ms"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception v0

    .line 741
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u00d6nden ses \u00e7\u0131kar\u0131c\u0131 kurulamad\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v13
.end method

.method private static final setupLookAheadExtractor$lambda$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlinx/coroutines/channels/Channel;Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;)Lkotlin/Unit;
    .locals 6

    const-string v0, "chunk"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 634
    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->extractedHeadMs:J

    invoke-virtual {p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getStartMs()J

    move-result-wide v2

    invoke-virtual {p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getDurationMs()J

    move-result-wide v4

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->extractedHeadMs:J

    .line 635
    invoke-interface {p1, p2}, Lkotlinx/coroutines/channels/Channel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    .line 636
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final startCoordinatorLoop()V
    .locals 8

    .line 580
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coordinatorJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 581
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;

    invoke-direct {v0, p0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coordinatorJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final startWorkerPipeline(Lkotlinx/coroutines/channels/Channel;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/channels/Channel<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            ">;)V"
        }
    .end annotation

    .line 407
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->workerScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p0, v2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;-><init>(Lkotlinx/coroutines/channels/Channel;Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/coroutines/Continuation;)V

    move-object v3, v1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->workerJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic stop$default(Lcom/gunes/tv/VodLookAheadSubtitleEngine;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 366
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->stop(Z)V

    return-void
.end method

.method private final updateStatus(Ljava/lang/String;ZJ)V
    .locals 3

    .line 993
    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusSummary:Ljava/lang/String;

    .line 994
    iput-boolean p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusError:Z

    .line 995
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->notifyStatusListeners()V

    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-lez v0, :cond_3

    .line 998
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->ensureStatusPill()Landroid/widget/TextView;

    move-result-object v0

    .line 999
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->autoHidePillRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1000
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1001
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    instance-of v1, p1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_0

    check-cast p1, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 1002
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const v2, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    if-eqz p2, :cond_1

    .line 1003
    const-string p2, "#CCEF4444"

    goto :goto_1

    :cond_1
    const-string p2, "#99F59E0B"

    :goto_1
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    .line 1001
    invoke-virtual {p1, v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_2
    const/high16 p1, 0x3f800000    # 1.0f

    .line 1005
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    const/4 p1, 0x0

    .line 1006
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1007
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->autoHidePillRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    return-void
.end method

.method static synthetic updateStatus$default(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;ZJILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_1

    const-wide/16 p3, 0x0

    .line 992
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->updateStatus(Ljava/lang/String;ZJ)V

    return-void
.end method


# virtual methods
.method public final configureMediaContext(ZLjava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MediaSourceType;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "format"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mediaUrl:Ljava/lang/String;

    invoke-static {v0, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->contentKey:Ljava/lang/String;

    invoke-static {v0, p5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    :goto_1
    if-eqz p1, :cond_3

    .line 194
    move-object p1, p2

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_3

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :cond_3
    :goto_2
    iput-boolean v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isVodEligible:Z

    .line 195
    iput-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mediaUrl:Ljava/lang/String;

    .line 196
    iput-object p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mediaFormat:Lcom/gunes/tv/MediaSourceType;

    .line 197
    iput-object p4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->requestHeaders:Ljava/util/Map;

    .line 198
    iput-object p5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->contentKey:Ljava/lang/String;

    if-nez v1, :cond_4

    .line 201
    invoke-virtual {p0, v2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->stop(Z)V

    return-void

    :cond_4
    if-eqz v0, :cond_5

    .line 202
    iget-boolean p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning:Z

    if-eqz p1, :cond_5

    .line 203
    invoke-virtual {p0, v2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->stop(Z)V

    :cond_5
    return-void
.end method

.method public final getCurrentStatus()Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;
    .locals 7

    .line 232
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 233
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    iget-wide v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    .line 235
    :cond_1
    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    .line 236
    iget-boolean v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning:Z

    if-eqz v2, :cond_2

    iget-wide v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->extractedHeadMs:J

    cmp-long v2, v2, v0

    if-lez v2, :cond_2

    .line 237
    iget-wide v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->extractedHeadMs:J

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr v2, v0

    long-to-int v0, v2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    move v4, v0

    .line 239
    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;

    .line 240
    iget-boolean v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning:Z

    .line 241
    iget-object v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusSummary:Ljava/lang/String;

    .line 243
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v5

    .line 244
    iget-boolean v6, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusError:Z

    .line 239
    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;-><init>(ZLjava/lang/String;IIZ)V

    return-object v1
.end method

.method public final getOnStatusChanged()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 159
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->onStatusChanged:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final isEligibleForCurrentPlayback()Z
    .locals 1

    .line 207
    iget-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isVodEligible:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mediaUrl:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isRunning()Z
    .locals 1

    .line 120
    iget-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning:Z

    return v0
.end method

.method public final mergeNewSegments$app_release(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;",
            ">;)V"
        }
    .end annotation

    const-string v0, "incoming"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 883
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 884
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    monitor-enter v0

    .line 885
    :try_start_0
    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    invoke-virtual {v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getStartMs()J

    move-result-wide v2

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    invoke-virtual {v4}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getStartMs()J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    move-wide v2, v4

    goto :goto_0

    .line 886
    :cond_2
    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    invoke-virtual {v4}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getEndMs()J

    move-result-wide v4

    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    invoke-virtual {v6}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getEndMs()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-gez v8, :cond_3

    move-wide v4, v6

    goto :goto_1

    .line 888
    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast v1, Ljava/util/List;

    new-instance v6, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda2;

    invoke-direct {v6, v2, v3, v4, v5}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda2;-><init>(JJ)V

    invoke-static {v1, v6}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 893
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    .line 894
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast p1, Ljava/lang/Iterable;

    .line 1177
    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$mergeNewSegments$lambda$0$$inlined$sortedBy$1;

    invoke-direct {v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$mergeNewSegments$lambda$0$$inlined$sortedBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    .line 895
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 896
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 884
    monitor-exit v0

    return-void

    .line 886
    :cond_5
    :try_start_1
    new-instance p1, Ljava/util/NoSuchElementException;

    invoke-direct {p1}, Ljava/util/NoSuchElementException;-><init>()V

    throw p1

    .line 885
    :cond_6
    new-instance p1, Ljava/util/NoSuchElementException;

    invoke-direct {p1}, Ljava/util/NoSuchElementException;-><init>()V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 884
    monitor-exit v0

    throw p1
.end method

.method public final refreshDisplayModeImmediately()V
    .locals 1

    .line 253
    iget-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 254
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->publishCurrentCues()V

    return-void
.end method

.method public final release()V
    .locals 4

    .line 389
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mainPlayerListener:Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;

    check-cast v1, Landroidx/media3/common/Player$Listener;

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->removeListener(Landroidx/media3/common/Player$Listener;)V

    const/4 v0, 0x1

    .line 390
    invoke-virtual {p0, v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->stop(Z)V

    .line 391
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusPillView:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 392
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/FrameLayout;

    if-eqz v3, :cond_0

    check-cast v2, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_1

    check-cast v0, Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 394
    :cond_1
    iput-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusPillView:Landroid/widget/TextView;

    return-void
.end method

.method public final setOnStatusChanged(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 159
    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->onStatusChanged:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final start()Z
    .locals 11

    .line 258
    invoke-virtual {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isEligibleForCurrentPlayback()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 259
    :cond_0
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getProvider(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    move-result-object v0

    .line 260
    sget-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GEMINI_API:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    const-wide/16 v3, 0x1194

    const/4 v5, 0x1

    if-ne v0, v2, :cond_2

    .line 261
    sget-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v6, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-virtual {v2, v6}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGeminiApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_1

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 263
    :cond_1
    const-string/jumbo v0, "\u26a0\ufe0f \u00d6nce Gemini API anahtar\u0131 ekleyin veya \u00dccretsiz AI modunu se\u00e7in"

    invoke-direct {p0, v0, v5, v3, v4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->updateStatus(Ljava/lang/String;ZJ)V

    return v1

    .line 266
    :cond_2
    sget-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GROQ_WHISPER:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    if-ne v0, v2, :cond_4

    .line 267
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGroqApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 269
    :cond_3
    const-string/jumbo v0, "\u26a0\ufe0f \u00d6nce Groq API anahtar\u0131 ekleyin veya \u00dccretsiz AI modunu se\u00e7in"

    invoke-direct {p0, v0, v5, v3, v4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->updateStatus(Ljava/lang/String;ZJ)V

    return v1

    .line 273
    :cond_4
    invoke-virtual {p0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->stop(Z)V

    .line 274
    iput-boolean v5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning:Z

    .line 275
    iput-boolean v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->usingLiveTapFallback:Z

    .line 276
    iput-boolean v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusError:Z

    .line 278
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getTargetLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 279
    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 280
    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 283
    sget-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->contentKey:Ljava/lang/String;

    invoke-virtual {v2, v3, v4, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager;->loadCachedSubtitles(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 284
    invoke-virtual {v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;->getSegments()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    .line 285
    iget-object v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;->getSegments()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 1174
    new-instance v6, Lcom/gunes/tv/VodLookAheadSubtitleEngine$start$$inlined$sortedBy$1;

    invoke-direct {v6}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$start$$inlined$sortedBy$1;-><init>()V

    check-cast v6, Ljava/util/Comparator;

    invoke-static {v4, v6}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    .line 285
    invoke-virtual {v3, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    .line 286
    invoke-virtual {v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;->getCoveredRangesMs()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1175
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 287
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/4 v6, 0x2

    if-lt v4, v6, :cond_5

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    cmp-long v4, v6, v8

    if-lez v4, :cond_5

    .line 288
    iget-object v4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v6, Lkotlin/ranges/LongRange;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    invoke-direct {v6, v7, v8, v9, v10}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    invoke-virtual {v4, v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 291
    :cond_6
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->publishCurrentCues()V

    goto :goto_1

    .line 293
    :cond_7
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->publishCurrentCues()V

    .line 296
    :goto_1
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->refreshMainThreadSnapshots()V

    .line 297
    iget-wide v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->cachedMainPlayerPosMs:J

    .line 298
    invoke-direct {p0, v2, v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->findNextUncoveredTimestamp(J)J

    move-result-wide v6

    .line 299
    iput-wide v6, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->extractedHeadMs:J

    const/4 v4, 0x6

    const/4 v8, 0x0

    .line 301
    invoke-static {v4, v8, v8, v4, v8}, Lkotlinx/coroutines/channels/ChannelKt;->Channel$default(ILkotlinx/coroutines/channels/BufferOverflow;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlinx/coroutines/channels/Channel;

    move-result-object v4

    .line 302
    iput-object v4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->chunkChannel:Lkotlinx/coroutines/channels/Channel;

    .line 304
    sget-object v8, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    invoke-virtual {v8, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager;->findTargetLanguageOption(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move-result-object v0

    .line 306
    invoke-virtual {v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getFlag()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getNativeName()Ljava/lang/String;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "\ud83e\udd16 AI Altyaz\u0131 haz\u0131rlan\u0131yor ("

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")..."

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v8, 0x61a8

    .line 305
    invoke-direct {p0, v0, v1, v8, v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->updateStatus(Ljava/lang/String;ZJ)V

    .line 311
    invoke-direct {p0, v4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->startWorkerPipeline(Lkotlinx/coroutines/channels/Channel;)V

    const-wide/16 v0, 0x1770

    add-long/2addr v0, v2

    .line 312
    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRangeAlreadyCovered(JJ)Z

    move-result v0

    if-nez v0, :cond_8

    .line 314
    invoke-direct {p0, v2, v3, v4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->attachOneShotInstantFirstChunkTap(JLkotlinx/coroutines/channels/Channel;)V

    const-wide/16 v0, 0x1b58

    add-long/2addr v2, v0

    .line 315
    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 319
    :cond_8
    invoke-direct {p0, v6, v7, v4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->setupLookAheadExtractor(JLkotlinx/coroutines/channels/Channel;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 321
    invoke-direct {p0, v4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->activateLiveAudioTapFallback(Lkotlinx/coroutines/channels/Channel;)V

    .line 323
    :cond_9
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->startCoordinatorLoop()V

    return v5
.end method

.method public final stop(Z)V
    .locals 4

    const/4 v0, 0x0

    .line 367
    iput-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning:Z

    .line 368
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coordinatorJob:Lkotlinx/coroutines/Job;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-static {v1, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 369
    :cond_0
    iput-object v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coordinatorJob:Lkotlinx/coroutines/Job;

    .line 370
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->workerJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_1

    invoke-static {v1, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 371
    :cond_1
    iput-object v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->workerJob:Lkotlinx/coroutines/Job;

    .line 372
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->workerJobSupervisor:Lkotlinx/coroutines/CompletableJob;

    check-cast v1, Lkotlinx/coroutines/Job;

    invoke-static {v1, v3, v2, v3}, Lkotlinx/coroutines/JobKt;->cancelChildren$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 373
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->chunkChannel:Lkotlinx/coroutines/channels/Channel;

    if-eqz v1, :cond_2

    check-cast v1, Lkotlinx/coroutines/channels/SendChannel;

    invoke-static {v1, v3, v2, v3}, Lkotlinx/coroutines/channels/SendChannel$DefaultImpls;->close$default(Lkotlinx/coroutines/channels/SendChannel;Ljava/lang/Throwable;ILjava/lang/Object;)Z

    .line 374
    :cond_2
    iput-object v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->chunkChannel:Lkotlinx/coroutines/channels/Channel;

    .line 375
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->detachLiveAudioTap()V

    .line 376
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->releaseLookAheadPlayer()V

    if-eqz p1, :cond_3

    .line 379
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->segments:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 380
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->coveredRanges:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 382
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->hideStatusPillImmediate()V

    .line 383
    const-string p1, "Kapal\u0131"

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusSummary:Ljava/lang/String;

    .line 384
    iput-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->statusError:Z

    .line 385
    invoke-direct {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->notifyStatusListeners()V

    return-void
.end method
