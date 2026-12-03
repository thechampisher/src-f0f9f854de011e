.class public final Landroidx/media3/cast/RemoteCastPlayer;
.super Landroidx/media3/common/BasePlayer;
.source "RemoteCastPlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/cast/RemoteCastPlayer$Builder;,
        Landroidx/media3/cast/RemoteCastPlayer$CastListener;,
        Landroidx/media3/cast/RemoteCastPlayer$StatusListener;,
        Landroidx/media3/cast/RemoteCastPlayer$MediaQueueCallback;,
        Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;,
        Landroidx/media3/cast/RemoteCastPlayer$StateHolder;,
        Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;
    }
.end annotation


# static fields
.field public static final DEVICE_INFO_REMOTE_EMPTY:Landroidx/media3/common/DeviceInfo;

.field private static final EMPTY_TRACK_ID_ARRAY:[J

.field public static final MAX_SPEED_SUPPORTED:F = 2.0f

.field private static final MAX_VOLUME:I = 0x14

.field public static final MIN_SPEED_SUPPORTED:F = 0.5f

.field static final PERMANENT_AVAILABLE_COMMANDS:Landroidx/media3/common/Player$Commands;

.field private static final PROGRESS_REPORT_PERIOD_MS:J = 0x3e8L

.field private static final RANGE_DEVICE_VOLUME:Landroid/util/Range;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final RANGE_VOLUME:Landroid/util/Range;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Range<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "RemoteCastPlayer"


# instance fields
.field private final api30Impl:Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;

.field private availableCommands:Landroidx/media3/common/Player$Commands;

.field private final cast:Landroidx/media3/cast/Cast;

.field private final castListener:Lcom/google/android/gms/cast/Cast$Listener;

.field private castSession:Lcom/google/android/gms/cast/framework/CastSession;

.field private currentTimeline:Landroidx/media3/cast/CastTimeline;

.field private final currentTracks:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/cast/RemoteCastPlayer$StateHolder<",
            "Landroidx/media3/common/Tracks;",
            ">;"
        }
    .end annotation
.end field

.field private currentWindowIndex:I

.field private deviceInfo:Landroidx/media3/common/DeviceInfo;

.field private deviceVolume:I

.field private internalSessionAvailabilityListener:Landroidx/media3/cast/SessionAvailabilityListener;

.field private isMuted:Z

.field private lastReportedPositionMs:J

.field private lastSelectionRequest:Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;

.field private final listeners:Landroidx/media3/common/util/ListenerSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/common/util/ListenerSet<",
            "Landroidx/media3/common/Player$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private final maxSeekToPreviousPositionMs:J

.field private final mediaItemConverter:Landroidx/media3/cast/MediaItemConverter;

.field private mediaMetadata:Landroidx/media3/common/MediaMetadata;

.field private final mediaQueueCallback:Lcom/google/android/gms/cast/framework/media/MediaQueue$Callback;

.field private pendingMediaItemRemovalPosition:Landroidx/media3/common/Player$PositionInfo;

.field private pendingSeekCount:I

.field private pendingSeekPositionMs:J

.field private pendingSeekWindowIndex:I

.field private final period:Landroidx/media3/common/Timeline$Period;

.field private final playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/cast/RemoteCastPlayer$StateHolder<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final playbackParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/cast/RemoteCastPlayer$StateHolder<",
            "Landroidx/media3/common/PlaybackParameters;",
            ">;"
        }
    .end annotation
.end field

.field private playbackState:I

.field private playlistMetadata:Landroidx/media3/common/MediaMetadata;

.field private remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

.field private final repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/cast/RemoteCastPlayer$StateHolder<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final seekBackIncrementMs:J

.field private final seekForwardIncrementMs:J

.field private final seekResultCallback:Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;

.field private sessionAvailabilityListener:Landroidx/media3/cast/SessionAvailabilityListener;

.field private final statusListener:Landroidx/media3/cast/RemoteCastPlayer$StatusListener;

.field private final timelineTracker:Landroidx/media3/cast/CastTimelineTracker;

.field private final trackSelectionParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/cast/RemoteCastPlayer$StateHolder<",
            "Landroidx/media3/common/TrackSelectionParameters;",
            ">;"
        }
    .end annotation
.end field

.field private final trackSelector:Landroidx/media3/cast/CastTrackSelector;

.field private final volume:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/cast/RemoteCastPlayer$StateHolder<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$WebZ6-lgTmYaiew79Rci2MZdJQA(Landroidx/media3/cast/RemoteCastPlayer;)V
    .locals 0

    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->onTrackSelectionInvalidated()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 275
    new-instance v0, Landroidx/media3/common/DeviceInfo$Builder;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroidx/media3/common/DeviceInfo$Builder;-><init>(I)V

    const/16 v1, 0x14

    .line 276
    invoke-virtual {v0, v1}, Landroidx/media3/common/DeviceInfo$Builder;->setMaxVolume(I)Landroidx/media3/common/DeviceInfo$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/DeviceInfo$Builder;->build()Landroidx/media3/common/DeviceInfo;

    move-result-object v0

    sput-object v0, Landroidx/media3/cast/RemoteCastPlayer;->DEVICE_INFO_REMOTE_EMPTY:Landroidx/media3/common/DeviceInfo;

    .line 278
    new-instance v0, Landroid/util/Range;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    sput-object v0, Landroidx/media3/cast/RemoteCastPlayer;->RANGE_DEVICE_VOLUME:Landroid/util/Range;

    .line 279
    new-instance v0, Landroid/util/Range;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    sput-object v0, Landroidx/media3/cast/RemoteCastPlayer;->RANGE_VOLUME:Landroid/util/Range;

    .line 282
    const-string v0, "media3.cast"

    invoke-static {v0}, Landroidx/media3/common/MediaLibraryInfo;->registerModule(Ljava/lang/String;)V

    .line 288
    new-instance v0, Landroidx/media3/common/Player$Commands$Builder;

    invoke-direct {v0}, Landroidx/media3/common/Player$Commands$Builder;-><init>()V

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    .line 290
    invoke-virtual {v0, v1}, Landroidx/media3/common/Player$Commands$Builder;->addAll([I)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object v0

    .line 311
    invoke-virtual {v0}, Landroidx/media3/common/Player$Commands$Builder;->build()Landroidx/media3/common/Player$Commands;

    move-result-object v0

    sput-object v0, Landroidx/media3/cast/RemoteCastPlayer;->PERMANENT_AVAILABLE_COMMANDS:Landroidx/media3/common/Player$Commands;

    .line 319
    new-array v0, v2, [J

    sput-object v0, Landroidx/media3/cast/RemoteCastPlayer;->EMPTY_TRACK_ID_ARRAY:[J

    return-void

    :array_0
    .array-data 4
        0x1
        0x2
        0x3
        0x4
        0xa
        0x17
        0x1a
        0x22
        0x19
        0x21
        0xf
        0xd
        0x10
        0x11
        0x12
        0x13
        0x1f
        0x14
        0x1e
        0x20
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Landroidx/media3/cast/Cast;Landroidx/media3/cast/MediaItemConverter;Landroidx/media3/cast/CastTrackSelector;JJJ)V
    .locals 5

    .line 394
    invoke-direct {p0}, Landroidx/media3/common/BasePlayer;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v2, p5, v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_0

    cmp-long v2, p7, v0

    if-lez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 395
    :goto_0
    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    cmp-long v0, p9, v0

    if-ltz v0, :cond_1

    move v0, v3

    goto :goto_1

    :cond_1
    move v0, v4

    .line 396
    :goto_1
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 397
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Init "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 400
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " [AndroidXMedia3/1.11.1] ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroidx/media3/common/util/Util;->DEVICE_DEBUG_INFO:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 397
    const-string v1, "RemoteCastPlayer"

    invoke-static {v1, v0}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    iput-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->cast:Landroidx/media3/cast/Cast;

    .line 407
    iput-object p3, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaItemConverter:Landroidx/media3/cast/MediaItemConverter;

    .line 408
    iput-object p4, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelector:Landroidx/media3/cast/CastTrackSelector;

    .line 409
    iput-wide p5, p0, Landroidx/media3/cast/RemoteCastPlayer;->seekBackIncrementMs:J

    .line 410
    iput-wide p7, p0, Landroidx/media3/cast/RemoteCastPlayer;->seekForwardIncrementMs:J

    .line 411
    iput-wide p9, p0, Landroidx/media3/cast/RemoteCastPlayer;->maxSeekToPreviousPositionMs:J

    .line 412
    new-instance p5, Landroidx/media3/cast/CastTimelineTracker;

    invoke-direct {p5, p3}, Landroidx/media3/cast/CastTimelineTracker;-><init>(Landroidx/media3/cast/MediaItemConverter;)V

    iput-object p5, p0, Landroidx/media3/cast/RemoteCastPlayer;->timelineTracker:Landroidx/media3/cast/CastTimelineTracker;

    .line 413
    new-instance p3, Landroidx/media3/common/Timeline$Period;

    invoke-direct {p3}, Landroidx/media3/common/Timeline$Period;-><init>()V

    iput-object p3, p0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    .line 414
    new-instance p3, Landroidx/media3/cast/RemoteCastPlayer$CastListener;

    const/4 p5, 0x0

    invoke-direct {p3, p0, p5}, Landroidx/media3/cast/RemoteCastPlayer$CastListener;-><init>(Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/cast/RemoteCastPlayer$1;)V

    iput-object p3, p0, Landroidx/media3/cast/RemoteCastPlayer;->castListener:Lcom/google/android/gms/cast/Cast$Listener;

    .line 415
    new-instance p3, Landroidx/media3/cast/RemoteCastPlayer$StatusListener;

    invoke-direct {p3, p0, p5}, Landroidx/media3/cast/RemoteCastPlayer$StatusListener;-><init>(Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/cast/RemoteCastPlayer$1;)V

    iput-object p3, p0, Landroidx/media3/cast/RemoteCastPlayer;->statusListener:Landroidx/media3/cast/RemoteCastPlayer$StatusListener;

    .line 416
    new-instance p6, Landroidx/media3/cast/RemoteCastPlayer$MediaQueueCallback;

    invoke-direct {p6, p0, p5}, Landroidx/media3/cast/RemoteCastPlayer$MediaQueueCallback;-><init>(Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/cast/RemoteCastPlayer$1;)V

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaQueueCallback:Lcom/google/android/gms/cast/framework/media/MediaQueue$Callback;

    .line 417
    new-instance p6, Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;

    invoke-direct {p6, p0, p5}, Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;-><init>(Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/cast/RemoteCastPlayer$1;)V

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->seekResultCallback:Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;

    .line 418
    new-instance p6, Landroidx/media3/common/util/ListenerSet;

    .line 420
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p7

    sget-object p8, Landroidx/media3/common/util/Clock;->DEFAULT:Landroidx/media3/common/util/Clock;

    new-instance p9, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda4;

    invoke-direct {p9, p0}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    invoke-direct {p6, p7, p8, p9}, Landroidx/media3/common/util/ListenerSet;-><init>(Landroid/os/Looper;Landroidx/media3/common/util/Clock;Landroidx/media3/common/util/ListenerSet$IterationFinishedEvent;)V

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    .line 423
    new-instance p6, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p7

    invoke-direct {p6, p7}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;-><init>(Ljava/lang/Object;)V

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    .line 424
    new-instance p6, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p7

    invoke-direct {p6, p7}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;-><init>(Ljava/lang/Object;)V

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    const/16 p6, 0x14

    .line 425
    iput p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->deviceVolume:I

    .line 426
    new-instance p6, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    const/high16 p7, 0x3f800000    # 1.0f

    invoke-static {p7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p7

    invoke-direct {p6, p7}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;-><init>(Ljava/lang/Object;)V

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->volume:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    .line 427
    new-instance p6, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    sget-object p7, Landroidx/media3/common/PlaybackParameters;->DEFAULT:Landroidx/media3/common/PlaybackParameters;

    invoke-direct {p6, p7}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;-><init>(Ljava/lang/Object;)V

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    .line 428
    iput v3, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackState:I

    .line 429
    sget-object p6, Landroidx/media3/cast/CastTimeline;->EMPTY_CAST_TIMELINE:Landroidx/media3/cast/CastTimeline;

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    .line 430
    sget-object p6, Landroidx/media3/common/MediaMetadata;->EMPTY:Landroidx/media3/common/MediaMetadata;

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    .line 431
    sget-object p6, Landroidx/media3/common/MediaMetadata;->EMPTY:Landroidx/media3/common/MediaMetadata;

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->playlistMetadata:Landroidx/media3/common/MediaMetadata;

    .line 432
    new-instance p6, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    sget-object p7, Landroidx/media3/common/Tracks;->EMPTY:Landroidx/media3/common/Tracks;

    invoke-direct {p6, p7}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;-><init>(Ljava/lang/Object;)V

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTracks:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    .line 433
    new-instance p6, Landroidx/media3/common/Player$Commands$Builder;

    invoke-direct {p6}, Landroidx/media3/common/Player$Commands$Builder;-><init>()V

    sget-object p7, Landroidx/media3/cast/RemoteCastPlayer;->PERMANENT_AVAILABLE_COMMANDS:Landroidx/media3/common/Player$Commands;

    .line 435
    invoke-virtual {p6, p7}, Landroidx/media3/common/Player$Commands$Builder;->addAll(Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object p6

    if-eqz p4, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    const/16 p7, 0x1d

    .line 436
    invoke-virtual {p6, p7, v3}, Landroidx/media3/common/Player$Commands$Builder;->addIf(IZ)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object p6

    .line 437
    invoke-virtual {p6}, Landroidx/media3/common/Player$Commands$Builder;->build()Landroidx/media3/common/Player$Commands;

    move-result-object p6

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->availableCommands:Landroidx/media3/common/Player$Commands;

    .line 438
    new-instance p6, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    sget-object p7, Landroidx/media3/common/TrackSelectionParameters;->DEFAULT:Landroidx/media3/common/TrackSelectionParameters;

    invoke-direct {p6, p7}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;-><init>(Ljava/lang/Object;)V

    iput-object p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelectionParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    const/4 p6, -0x1

    .line 439
    iput p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekWindowIndex:I

    const-wide p6, -0x7fffffffffffffffL    # -4.9E-324

    .line 440
    iput-wide p6, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekPositionMs:J

    if-eqz p1, :cond_3

    .line 443
    invoke-virtual {p2, p1}, Landroidx/media3/cast/Cast;->ensureInitialized(Landroid/content/Context;)V

    .line 445
    :cond_3
    invoke-virtual {p2, p3}, Landroidx/media3/cast/Cast;->addSessionManagerListener(Lcom/google/android/gms/cast/framework/SessionManagerListener;)V

    .line 446
    invoke-virtual {p2}, Landroidx/media3/cast/Cast;->getCurrentCastSession()Lcom/google/android/gms/cast/framework/CastSession;

    move-result-object p2

    invoke-direct {p0, p2}, Landroidx/media3/cast/RemoteCastPlayer;->setCastSession(Lcom/google/android/gms/cast/framework/CastSession;)V

    .line 447
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->updateInternalStateAndNotifyIfChanged()V

    .line 448
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1e

    if-lt p2, p3, :cond_4

    if-eqz p1, :cond_4

    .line 449
    new-instance p2, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;

    invoke-direct {p2, p0, p1}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;-><init>(Landroidx/media3/cast/RemoteCastPlayer;Landroid/content/Context;)V

    iput-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->api30Impl:Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;

    .line 450
    invoke-virtual {p2}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->initialize()V

    .line 451
    invoke-virtual {p2}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->fetchDeviceInfo()Landroidx/media3/common/DeviceInfo;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->deviceInfo:Landroidx/media3/common/DeviceInfo;

    goto :goto_3

    .line 453
    :cond_4
    iput-object p5, p0, Landroidx/media3/cast/RemoteCastPlayer;->api30Impl:Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;

    .line 454
    sget-object p1, Landroidx/media3/cast/RemoteCastPlayer;->DEVICE_INFO_REMOTE_EMPTY:Landroidx/media3/common/DeviceInfo;

    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->deviceInfo:Landroidx/media3/common/DeviceInfo;

    :goto_3
    if-eqz p4, :cond_5

    .line 457
    new-instance p1, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda5;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    invoke-virtual {p4, p1}, Landroidx/media3/cast/CastTrackSelector;->init(Landroidx/media3/cast/CastTrackSelector$InvalidationListener;)V

    :cond_5
    return-void
.end method

.method private constructor <init>(Landroidx/media3/cast/RemoteCastPlayer$Builder;)V
    .locals 11

    .line 372
    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer$Builder;->access$100(Landroidx/media3/cast/RemoteCastPlayer$Builder;)Landroid/content/Context;

    move-result-object v1

    .line 373
    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer$Builder;->access$100(Landroidx/media3/cast/RemoteCastPlayer$Builder;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/media3/cast/Cast;->getSingletonInstance(Landroid/content/Context;)Landroidx/media3/cast/Cast;

    move-result-object v2

    .line 374
    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer$Builder;->access$200(Landroidx/media3/cast/RemoteCastPlayer$Builder;)Landroidx/media3/cast/MediaItemConverter;

    move-result-object v3

    .line 375
    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer$Builder;->access$300(Landroidx/media3/cast/RemoteCastPlayer$Builder;)Landroidx/media3/cast/CastTrackSelector;

    move-result-object v4

    .line 376
    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer$Builder;->access$400(Landroidx/media3/cast/RemoteCastPlayer$Builder;)J

    move-result-wide v5

    .line 377
    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer$Builder;->access$500(Landroidx/media3/cast/RemoteCastPlayer$Builder;)J

    move-result-wide v7

    .line 378
    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer$Builder;->access$600(Landroidx/media3/cast/RemoteCastPlayer$Builder;)J

    move-result-wide v9

    move-object v0, p0

    .line 371
    invoke-direct/range {v0 .. v10}, Landroidx/media3/cast/RemoteCastPlayer;-><init>(Landroid/content/Context;Landroidx/media3/cast/Cast;Landroidx/media3/cast/MediaItemConverter;Landroidx/media3/cast/CastTrackSelector;JJJ)V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/cast/RemoteCastPlayer$Builder;Landroidx/media3/cast/RemoteCastPlayer$1;)V
    .locals 0

    .line 112
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;-><init>(Landroidx/media3/cast/RemoteCastPlayer$Builder;)V

    return-void
.end method

.method static synthetic access$1100(Landroidx/media3/cast/RemoteCastPlayer;)Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;
    .locals 0

    .line 112
    iget-object p0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    return-object p0
.end method

.method static synthetic access$1200(Landroidx/media3/cast/RemoteCastPlayer;Lcom/google/android/gms/common/api/ResultCallback;)V
    .locals 0

    .line 112
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->updatePlayerStateAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V

    return-void
.end method

.method static synthetic access$1300(Landroidx/media3/cast/RemoteCastPlayer;)Landroidx/media3/common/util/ListenerSet;
    .locals 0

    .line 112
    iget-object p0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    return-object p0
.end method

.method static synthetic access$1400(Landroidx/media3/cast/RemoteCastPlayer;Lcom/google/android/gms/common/api/ResultCallback;)V
    .locals 0

    .line 112
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->updatePlaybackRateAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V

    return-void
.end method

.method static synthetic access$1500(Landroidx/media3/cast/RemoteCastPlayer;Lcom/google/android/gms/common/api/ResultCallback;)V
    .locals 0

    .line 112
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->updateRepeatModeAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V

    return-void
.end method

.method static synthetic access$1600(Landroidx/media3/cast/RemoteCastPlayer;Lcom/google/android/gms/common/api/ResultCallback;)V
    .locals 0

    .line 112
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->updateVolumeAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V

    return-void
.end method

.method static synthetic access$1700(Landroidx/media3/cast/RemoteCastPlayer;Lcom/google/android/gms/common/api/ResultCallback;I)V
    .locals 0

    .line 112
    invoke-direct {p0, p1, p2}, Landroidx/media3/cast/RemoteCastPlayer;->updateTracksAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;I)V

    return-void
.end method

.method static synthetic access$1802(Landroidx/media3/cast/RemoteCastPlayer;J)J
    .locals 0

    .line 112
    iput-wide p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->lastReportedPositionMs:J

    return-wide p1
.end method

.method static synthetic access$1900(Landroidx/media3/cast/RemoteCastPlayer;)V
    .locals 0

    .line 112
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->updateInternalStateAndNotifyIfChanged()V

    return-void
.end method

.method static synthetic access$2000(Landroidx/media3/cast/RemoteCastPlayer;)Z
    .locals 0

    .line 112
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->updateTimelineAndNotifyIfChanged()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2100(Landroidx/media3/cast/RemoteCastPlayer;Lcom/google/android/gms/cast/framework/CastSession;)V
    .locals 0

    .line 112
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setCastSession(Lcom/google/android/gms/cast/framework/CastSession;)V

    return-void
.end method

.method static synthetic access$2206(Landroidx/media3/cast/RemoteCastPlayer;)I
    .locals 1

    .line 112
    iget v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekCount:I

    return v0
.end method

.method static synthetic access$2302(Landroidx/media3/cast/RemoteCastPlayer;I)I
    .locals 0

    .line 112
    iput p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentWindowIndex:I

    return p1
.end method

.method static synthetic access$2400(Landroidx/media3/cast/RemoteCastPlayer;)I
    .locals 0

    .line 112
    iget p0, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekWindowIndex:I

    return p0
.end method

.method static synthetic access$2402(Landroidx/media3/cast/RemoteCastPlayer;I)I
    .locals 0

    .line 112
    iput p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekWindowIndex:I

    return p1
.end method

.method static synthetic access$2502(Landroidx/media3/cast/RemoteCastPlayer;J)J
    .locals 0

    .line 112
    iput-wide p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekPositionMs:J

    return-wide p1
.end method

.method static synthetic access$2800(Landroidx/media3/cast/RemoteCastPlayer;)Landroidx/media3/common/DeviceInfo;
    .locals 0

    .line 112
    iget-object p0, p0, Landroidx/media3/cast/RemoteCastPlayer;->deviceInfo:Landroidx/media3/common/DeviceInfo;

    return-object p0
.end method

.method static synthetic access$2802(Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/common/DeviceInfo;)Landroidx/media3/common/DeviceInfo;
    .locals 0

    .line 112
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->deviceInfo:Landroidx/media3/common/DeviceInfo;

    return-object p1
.end method

.method static synthetic access$3000(Landroidx/media3/cast/RemoteCastPlayer;)V
    .locals 0

    .line 112
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->updateDeviceVolumeAndNotifyIfChanged()V

    return-void
.end method

.method private addMediaItemsInternal(Ljava/util/List;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/MediaItem;",
            ">;I)V"
        }
    .end annotation

    .line 1612
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1615
    :cond_0
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->toMediaQueueItems(Ljava/util/List;)[Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object v0

    .line 1616
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->timelineTracker:Landroidx/media3/cast/CastTimelineTracker;

    invoke-virtual {v1, p1, v0}, Landroidx/media3/cast/CastTimelineTracker;->onMediaItemsAdded(Ljava/util/List;[Lcom/google/android/gms/cast/MediaQueueItem;)V

    .line 1617
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->queueInsertItems([Lcom/google/android/gms/cast/MediaQueueItem;ILorg/json/JSONObject;)Lcom/google/android/gms/common/api/PendingResult;

    :cond_1
    :goto_0
    return-void
.end method

.method private static fetchCurrentWindowIndex(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;Landroidx/media3/common/Timeline;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1894
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->getCurrentItem()Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object p0

    const/4 v1, -0x1

    if-eqz p0, :cond_1

    .line 1896
    invoke-virtual {p0}, Lcom/google/android/gms/cast/MediaQueueItem;->getItemId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result p0

    goto :goto_0

    :cond_1
    move p0, v1

    :goto_0
    if-ne p0, v1, :cond_2

    return v0

    :cond_2
    return p0
.end method

.method private static fetchPlaybackState(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;)I
    .locals 2

    .line 1840
    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->getPlayerState()I

    move-result p0

    const/4 v0, 0x3

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1

    :cond_1
    return v0
.end method

.method private static fetchRepeatMode(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;)I
    .locals 2

    .line 1860
    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1865
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/cast/MediaStatus;->getQueueRepeatMode()I

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p0, v1, :cond_3

    if-eq p0, v0, :cond_2

    const/4 v1, 0x3

    if-ne p0, v1, :cond_1

    goto :goto_0

    .line 1875
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_2
    return v1

    :cond_3
    :goto_0
    return v0
.end method

.method private static fetchVolume(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;)F
    .locals 2

    .line 1880
    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object p0

    if-nez p0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    .line 1884
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/cast/MediaStatus;->getStreamVolume()D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method private static getCastRepeatMode(I)I
    .locals 2

    if-eqz p0, :cond_2

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p0, v1, :cond_1

    if-ne p0, v0, :cond_0

    return v1

    .line 1915
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    :cond_1
    return v0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private getCurrentPositionInfo()Landroidx/media3/common/Player$PositionInfo;
    .locals 14

    .line 1652
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    .line 1656
    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1658
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPeriodIndex()I

    move-result v1

    iget-object v2, p0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;

    move-result-object v1

    iget-object v1, v1, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    .line 1659
    iget-object v2, p0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget v2, v2, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    iget-object v3, p0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {v0, v2, v3}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v0

    iget-object v0, v0, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    .line 1660
    iget-object v2, p0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    iget-object v2, v2, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    move-object v3, v0

    move-object v6, v1

    move-object v5, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    move-object v3, v1

    move-object v5, v3

    move-object v6, v5

    .line 1662
    :goto_0
    new-instance v2, Landroidx/media3/common/Player$PositionInfo;

    .line 1664
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentMediaItemIndex()I

    move-result v4

    .line 1667
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPeriodIndex()I

    move-result v7

    .line 1668
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPosition()J

    move-result-wide v8

    .line 1669
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getContentPosition()J

    move-result-wide v10

    const/4 v12, -0x1

    const/4 v13, -0x1

    invoke-direct/range {v2 .. v13}, Landroidx/media3/common/Player$PositionInfo;-><init>(Ljava/lang/Object;ILandroidx/media3/common/MediaItem;Ljava/lang/Object;IJJII)V

    return-object v2
.end method

.method private getMediaMetadataInternal()Landroidx/media3/common/MediaMetadata;
    .locals 1

    .line 1256
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1257
    iget-object v0, v0, Landroidx/media3/common/MediaItem;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    return-object v0

    :cond_0
    sget-object v0, Landroidx/media3/common/MediaMetadata;->EMPTY:Landroidx/media3/common/MediaMetadata;

    return-object v0
.end method

.method private getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;
    .locals 1

    .line 1832
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private isSetVolumeCommandAvailable()Z
    .locals 3

    .line 1563
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-eqz v0, :cond_0

    .line 1564
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-eqz v0, :cond_0

    const-wide/16 v1, 0x4

    .line 1566
    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/cast/MediaStatus;->isMediaCommandSupported(J)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$seekTo$1(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$Listener;)V
    .locals 1

    const/4 v0, 0x1

    .line 706
    invoke-interface {p2, v0}, Landroidx/media3/common/Player$Listener;->onPositionDiscontinuity(I)V

    .line 707
    invoke-interface {p2, p0, p1, v0}, Landroidx/media3/common/Player$Listener;->onPositionDiscontinuity(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;I)V

    return-void
.end method

.method static synthetic lambda$seekTo$2(Landroidx/media3/common/MediaItem;Landroidx/media3/common/Player$Listener;)V
    .locals 1

    const/4 v0, 0x2

    .line 716
    invoke-interface {p1, p0, v0}, Landroidx/media3/common/Player$Listener;->onMediaItemTransition(Landroidx/media3/common/MediaItem;I)V

    return-void
.end method

.method static synthetic lambda$setDeviceVolumeAndNotifyIfChanged$12(IZLandroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 1681
    invoke-interface {p2, p0, p1}, Landroidx/media3/common/Player$Listener;->onDeviceVolumeChanged(IZ)V

    return-void
.end method

.method static synthetic lambda$setPlaybackParametersAndNotifyIfChanged$15(Landroidx/media3/common/PlaybackParameters;Landroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 1710
    invoke-interface {p1, p0}, Landroidx/media3/common/Player$Listener;->onPlaybackParametersChanged(Landroidx/media3/common/PlaybackParameters;)V

    return-void
.end method

.method static synthetic lambda$setPlayerStateAndNotifyIfChanged$17(ZILandroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 1738
    invoke-interface {p2, p0, p1}, Landroidx/media3/common/Player$Listener;->onPlayerStateChanged(ZI)V

    return-void
.end method

.method static synthetic lambda$setPlayerStateAndNotifyIfChanged$18(ILandroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 1742
    invoke-interface {p1, p0}, Landroidx/media3/common/Player$Listener;->onPlaybackStateChanged(I)V

    return-void
.end method

.method static synthetic lambda$setPlayerStateAndNotifyIfChanged$19(ZILandroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 1747
    invoke-interface {p2, p0, p1}, Landroidx/media3/common/Player$Listener;->onPlayWhenReadyChanged(ZI)V

    return-void
.end method

.method static synthetic lambda$setPlayerStateAndNotifyIfChanged$20(ZLandroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 1752
    invoke-interface {p1, p0}, Landroidx/media3/common/Player$Listener;->onIsPlayingChanged(Z)V

    return-void
.end method

.method static synthetic lambda$setRepeatModeAndNotifyIfChanged$13(ILandroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 1689
    invoke-interface {p1, p0}, Landroidx/media3/common/Player$Listener;->onRepeatModeChanged(I)V

    return-void
.end method

.method static synthetic lambda$setTrackSelectionParametersAndNotifyIfChanged$16(Landroidx/media3/common/TrackSelectionParameters;Landroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 1722
    invoke-interface {p1, p0}, Landroidx/media3/common/Player$Listener;->onTrackSelectionParametersChanged(Landroidx/media3/common/TrackSelectionParameters;)V

    return-void
.end method

.method static synthetic lambda$setTracksAndNotifyIfChanged$21(Landroidx/media3/common/Tracks;Landroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 1761
    invoke-interface {p1, p0}, Landroidx/media3/common/Player$Listener;->onTracksChanged(Landroidx/media3/common/Tracks;)V

    return-void
.end method

.method static synthetic lambda$setVolumeAndNotifyIfChanged$14(FLandroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 1698
    invoke-interface {p1, p0}, Landroidx/media3/common/Player$Listener;->onVolumeChanged(F)V

    return-void
.end method

.method static synthetic lambda$updateInternalStateAndNotifyIfChanged$5(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$Listener;)V
    .locals 1

    const/4 v0, 0x0

    .line 1234
    invoke-interface {p2, v0}, Landroidx/media3/common/Player$Listener;->onPositionDiscontinuity(I)V

    .line 1235
    invoke-interface {p2, p0, p1, v0}, Landroidx/media3/common/Player$Listener;->onPositionDiscontinuity(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;I)V

    return-void
.end method

.method static synthetic lambda$updateTimelineAndNotifyIfChanged$8(Landroidx/media3/common/Timeline;Landroidx/media3/common/Player$Listener;)V
    .locals 1

    const/4 v0, 0x1

    .line 1348
    invoke-interface {p1, p0, v0}, Landroidx/media3/common/Player$Listener;->onTimelineChanged(Landroidx/media3/common/Timeline;I)V

    return-void
.end method

.method static synthetic lambda$updateTimelineAndNotifyIfChanged$9(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$Listener;)V
    .locals 1

    const/4 v0, 0x4

    .line 1384
    invoke-interface {p2, v0}, Landroidx/media3/common/Player$Listener;->onPositionDiscontinuity(I)V

    .line 1385
    invoke-interface {p2, p0, p1, v0}, Landroidx/media3/common/Player$Listener;->onPositionDiscontinuity(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;I)V

    return-void
.end method

.method private moveMediaItemsInternal([III)V
    .locals 1

    .line 1621
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-eqz v0, :cond_3

    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    if-ge p2, p3, :cond_1

    .line 1624
    array-length p2, p1

    add-int/2addr p3, p2

    .line 1626
    :cond_1
    iget-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    invoke-virtual {p2}, Landroidx/media3/cast/CastTimeline;->getWindowCount()I

    move-result p2

    if-ge p3, p2, :cond_2

    .line 1627
    iget-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {p2, p3, v0}, Landroidx/media3/cast/CastTimeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object p2

    iget-object p2, p2, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 1629
    :goto_0
    iget-object p3, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    const/4 v0, 0x0

    invoke-virtual {p3, p1, p2, v0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->queueReorderItems([IILorg/json/JSONObject;)Lcom/google/android/gms/common/api/PendingResult;

    :cond_3
    :goto_1
    return-void
.end method

.method private onTrackSelectionInvalidated()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 466
    invoke-direct {p0, v0, v1}, Landroidx/media3/cast/RemoteCastPlayer;->updateTracksAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;I)V

    .line 468
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {v0}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    return-void
.end method

.method private removeMediaItemsInternal([I)Lcom/google/android/gms/common/api/PendingResult;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Lcom/google/android/gms/common/api/PendingResult<",
            "Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$MediaChannelResult;",
            ">;"
        }
    .end annotation

    .line 1634
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 1637
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    .line 1638
    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1640
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPeriodIndex()I

    move-result v2

    iget-object v3, p0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    const/4 v4, 0x1

    invoke-virtual {v0, v2, v3, v4}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;

    move-result-object v0

    iget-object v0, v0, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    invoke-static {v0}, Landroidx/media3/common/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1641
    array-length v2, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget v4, p1, v3

    .line 1642
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1643
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPositionInfo()Landroidx/media3/common/Player$PositionInfo;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingMediaItemRemovalPosition:Landroidx/media3/common/Player$PositionInfo;

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1648
    :cond_2
    :goto_1
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->queueRemoveItems([ILorg/json/JSONObject;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_2
    return-object v1
.end method

.method private resetMaskingAndCacheState()V
    .locals 3

    const/4 v0, 0x0

    .line 1817
    iput-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->lastSelectionRequest:Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;

    .line 1818
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    .line 1819
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    .line 1820
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->volume:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    .line 1821
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    .line 1822
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTracks:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    .line 1823
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelectionParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    const/4 v1, 0x0

    .line 1824
    iput v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekCount:I

    const/4 v1, -0x1

    .line 1825
    iput v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekWindowIndex:I

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 1826
    iput-wide v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekPositionMs:J

    .line 1827
    iput-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingMediaItemRemovalPosition:Landroidx/media3/common/Player$PositionInfo;

    return-void
.end method

.method private setCastSession(Lcom/google/android/gms/cast/framework/CastSession;)V
    .locals 3

    .line 1767
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->castSession:Lcom/google/android/gms/cast/framework/CastSession;

    if-eqz v0, :cond_0

    .line 1768
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->castListener:Lcom/google/android/gms/cast/Cast$Listener;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/framework/CastSession;->removeCastListener(Lcom/google/android/gms/cast/Cast$Listener;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 1771
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->castListener:Lcom/google/android/gms/cast/Cast$Listener;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/cast/framework/CastSession;->addCastListener(Lcom/google/android/gms/cast/Cast$Listener;)V

    .line 1773
    :cond_1
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->castSession:Lcom/google/android/gms/cast/framework/CastSession;

    if-eqz p1, :cond_2

    .line 1775
    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/CastSession;->getRemoteMediaClient()Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 1776
    :goto_0
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-ne v0, p1, :cond_3

    goto :goto_1

    :cond_3
    if-eqz v0, :cond_4

    .line 1781
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->statusListener:Landroidx/media3/cast/RemoteCastPlayer$StatusListener;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->unregisterCallback(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$Callback;)V

    .line 1782
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->statusListener:Landroidx/media3/cast/RemoteCastPlayer$StatusListener;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->removeProgressListener(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$ProgressListener;)V

    .line 1783
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->getMediaQueue()Lcom/google/android/gms/cast/framework/media/MediaQueue;

    move-result-object v0

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaQueueCallback:Lcom/google/android/gms/cast/framework/media/MediaQueue$Callback;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/framework/media/MediaQueue;->unregisterCallback(Lcom/google/android/gms/cast/framework/media/MediaQueue$Callback;)V

    .line 1785
    :cond_4
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    .line 1786
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->resetMaskingAndCacheState()V

    if-eqz p1, :cond_7

    .line 1789
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->sessionAvailabilityListener:Landroidx/media3/cast/SessionAvailabilityListener;

    if-eqz v0, :cond_5

    .line 1790
    invoke-interface {v0}, Landroidx/media3/cast/SessionAvailabilityListener;->onCastSessionAvailable()V

    .line 1792
    :cond_5
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->internalSessionAvailabilityListener:Landroidx/media3/cast/SessionAvailabilityListener;

    if-eqz v0, :cond_6

    .line 1793
    invoke-interface {v0}, Landroidx/media3/cast/SessionAvailabilityListener;->onCastSessionAvailable()V

    .line 1795
    :cond_6
    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->getMediaQueue()Lcom/google/android/gms/cast/framework/media/MediaQueue;

    move-result-object v0

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaQueueCallback:Lcom/google/android/gms/cast/framework/media/MediaQueue$Callback;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/framework/media/MediaQueue;->registerCallback(Lcom/google/android/gms/cast/framework/media/MediaQueue$Callback;)V

    .line 1796
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->statusListener:Landroidx/media3/cast/RemoteCastPlayer$StatusListener;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->registerCallback(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$Callback;)V

    .line 1797
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->statusListener:Landroidx/media3/cast/RemoteCastPlayer$StatusListener;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->addProgressListener(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$ProgressListener;J)Z

    .line 1798
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->updateInternalStateAndNotifyIfChanged()V

    return-void

    .line 1800
    :cond_7
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->sessionAvailabilityListener:Landroidx/media3/cast/SessionAvailabilityListener;

    if-eqz p1, :cond_8

    .line 1801
    invoke-interface {p1}, Landroidx/media3/cast/SessionAvailabilityListener;->onCastSessionUnavailable()V

    .line 1803
    :cond_8
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->internalSessionAvailabilityListener:Landroidx/media3/cast/SessionAvailabilityListener;

    if-eqz p1, :cond_9

    .line 1804
    invoke-interface {p1}, Landroidx/media3/cast/SessionAvailabilityListener;->onCastSessionUnavailable()V

    :cond_9
    :goto_1
    return-void
.end method

.method private setDeviceVolumeAndNotifyIfChanged(IZ)V
    .locals 2

    .line 1676
    iget v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->deviceVolume:I

    if-ne v0, p1, :cond_1

    iget-boolean v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->isMuted:Z

    if-eq v0, p2, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 1677
    :cond_1
    :goto_0
    iput p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->deviceVolume:I

    .line 1678
    iput-boolean p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->isMuted:Z

    .line 1679
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda8;

    invoke-direct {v1, p1, p2}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda8;-><init>(IZ)V

    const/16 p1, 0x1e

    invoke-virtual {v0, p1, v1}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    return-void
.end method

.method private setMediaItemsInternal(Ljava/util/List;IJI)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/MediaItem;",
            ">;IJI)V"
        }
    .end annotation

    .line 1577
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p3, v0

    if-nez v0, :cond_1

    const-wide/16 p3, 0x0

    :cond_1
    const/4 v0, -0x1

    if-ne p2, v0, :cond_2

    .line 1582
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentMediaItemIndex()I

    move-result p2

    .line 1583
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPosition()J

    move-result-wide p3

    .line 1585
    :cond_2
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    .line 1586
    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1587
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPositionInfo()Landroidx/media3/common/Player$PositionInfo;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingMediaItemRemovalPosition:Landroidx/media3/common/Player$PositionInfo;

    .line 1589
    :cond_3
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->toMediaQueueItems(Ljava/util/List;)[Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object v0

    .line 1590
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->timelineTracker:Landroidx/media3/cast/CastTimelineTracker;

    invoke-virtual {v1, p1, v0}, Landroidx/media3/cast/CastTimelineTracker;->onMediaItemsSet(Ljava/util/List;[Lcom/google/android/gms/cast/MediaQueueItem;)V

    .line 1591
    new-instance v1, Lcom/google/android/gms/cast/MediaQueueData$Builder;

    invoke-direct {v1}, Lcom/google/android/gms/cast/MediaQueueData$Builder;-><init>()V

    .line 1593
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/android/gms/cast/MediaQueueData$Builder;->setItems(Ljava/util/List;)Lcom/google/android/gms/cast/MediaQueueData$Builder;

    move-result-object v0

    .line 1594
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/google/android/gms/cast/MediaQueueData$Builder;->setStartIndex(I)Lcom/google/android/gms/cast/MediaQueueData$Builder;

    move-result-object p1

    .line 1595
    invoke-static {p5}, Landroidx/media3/cast/RemoteCastPlayer;->getCastRepeatMode(I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/google/android/gms/cast/MediaQueueData$Builder;->setRepeatMode(I)Lcom/google/android/gms/cast/MediaQueueData$Builder;

    move-result-object p1

    .line 1596
    invoke-virtual {p1, p3, p4}, Lcom/google/android/gms/cast/MediaQueueData$Builder;->setStartTime(J)Lcom/google/android/gms/cast/MediaQueueData$Builder;

    move-result-object p1

    .line 1597
    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaQueueData$Builder;->build()Lcom/google/android/gms/cast/MediaQueueData;

    move-result-object p1

    .line 1601
    new-instance p2, Lcom/google/android/gms/cast/MediaLoadRequestData$Builder;

    invoke-direct {p2}, Lcom/google/android/gms/cast/MediaLoadRequestData$Builder;-><init>()V

    .line 1603
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getPlayWhenReady()Z

    move-result p5

    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p5

    invoke-virtual {p2, p5}, Lcom/google/android/gms/cast/MediaLoadRequestData$Builder;->setAutoplay(Ljava/lang/Boolean;)Lcom/google/android/gms/cast/MediaLoadRequestData$Builder;

    move-result-object p2

    .line 1604
    invoke-virtual {p2, p1}, Lcom/google/android/gms/cast/MediaLoadRequestData$Builder;->setQueueData(Lcom/google/android/gms/cast/MediaQueueData;)Lcom/google/android/gms/cast/MediaLoadRequestData$Builder;

    move-result-object p1

    .line 1605
    invoke-virtual {p1, p3, p4}, Lcom/google/android/gms/cast/MediaLoadRequestData$Builder;->setCurrentTime(J)Lcom/google/android/gms/cast/MediaLoadRequestData$Builder;

    move-result-object p1

    .line 1606
    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaLoadRequestData$Builder;->build()Lcom/google/android/gms/cast/MediaLoadRequestData;

    move-result-object p1

    .line 1608
    iget-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->load(Lcom/google/android/gms/cast/MediaLoadRequestData;)Lcom/google/android/gms/common/api/PendingResult;

    :cond_4
    :goto_0
    return-void
.end method

.method private setPlaybackParametersAndNotifyIfChanged(Landroidx/media3/common/PlaybackParameters;)V
    .locals 2

    .line 1704
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/common/PlaybackParameters;

    invoke-virtual {v0, p1}, Landroidx/media3/common/PlaybackParameters;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1707
    :cond_0
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iput-object p1, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    .line 1708
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda7;

    invoke-direct {v1, p1}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda7;-><init>(Landroidx/media3/common/PlaybackParameters;)V

    const/16 p1, 0xc

    invoke-virtual {v0, p1, v1}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 1711
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->updateAvailableCommandsAndNotifyIfChanged()V

    return-void
.end method

.method private setPlayerStateAndNotifyIfChanged(ZII)V
    .locals 9

    .line 1730
    iget v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackState:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_0

    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 1731
    :goto_0
    iget-object v4, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v4, v4, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eq v4, p1, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    move v4, v2

    .line 1732
    :goto_1
    iget v5, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackState:I

    if-eq v5, p3, :cond_2

    move v5, v1

    goto :goto_2

    :cond_2
    move v5, v2

    :goto_2
    if-nez v4, :cond_3

    if-eqz v5, :cond_7

    .line 1734
    :cond_3
    iput p3, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackState:I

    .line 1735
    iget-object v6, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iput-object v7, v6, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    .line 1736
    iget-object v6, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v7, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda22;

    invoke-direct {v7, p1, p3}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda22;-><init>(ZI)V

    const/4 v8, -0x1

    invoke-virtual {v6, v8, v7}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    if-eqz v5, :cond_4

    .line 1740
    iget-object v5, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v6, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda1;

    invoke-direct {v6, p3}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda1;-><init>(I)V

    const/4 v7, 0x4

    invoke-virtual {v5, v7, v6}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    :cond_4
    if-eqz v4, :cond_5

    .line 1745
    iget-object v4, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v5, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda2;

    invoke-direct {v5, p1, p2}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda2;-><init>(ZI)V

    const/4 p2, 0x5

    invoke-virtual {v4, p2, v5}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    :cond_5
    if-ne p3, v3, :cond_6

    if-eqz p1, :cond_6

    goto :goto_3

    :cond_6
    move v1, v2

    :goto_3
    if-eq v0, v1, :cond_7

    .line 1751
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance p2, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda3;

    invoke-direct {p2, v1}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda3;-><init>(Z)V

    const/4 p3, 0x7

    invoke-virtual {p1, p3, p2}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    :cond_7
    return-void
.end method

.method private setRepeatModeAndNotifyIfChanged(I)V
    .locals 2

    .line 1686
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 1687
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    .line 1688
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda13;

    invoke-direct {v1, p1}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda13;-><init>(I)V

    const/16 p1, 0x8

    invoke-virtual {v0, p1, v1}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 1690
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->updateAvailableCommandsAndNotifyIfChanged()V

    :cond_0
    return-void
.end method

.method private setTrackSelectionParametersAndNotifyIfChanged(Landroidx/media3/common/TrackSelectionParameters;)V
    .locals 2

    .line 1716
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelectionParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/common/TrackSelectionParameters;

    invoke-virtual {v0, p1}, Landroidx/media3/common/TrackSelectionParameters;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1719
    :cond_0
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelectionParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iput-object p1, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    .line 1720
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda6;

    invoke-direct {v1, p1}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda6;-><init>(Landroidx/media3/common/TrackSelectionParameters;)V

    const/16 p1, 0x13

    invoke-virtual {v0, p1, v1}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    return-void
.end method

.method private setTracksAndNotifyIfChanged(Landroidx/media3/common/Tracks;)V
    .locals 2

    .line 1758
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTracks:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Landroidx/media3/common/Tracks;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1759
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTracks:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iput-object p1, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    .line 1760
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda20;

    invoke-direct {v1, p1}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda20;-><init>(Landroidx/media3/common/Tracks;)V

    const/4 p1, 0x2

    invoke-virtual {v0, p1, v1}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 1762
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->updateAvailableCommandsAndNotifyIfChanged()V

    :cond_0
    return-void
.end method

.method private setVolumeAndNotifyIfChanged(F)V
    .locals 2

    .line 1695
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->volume:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 1696
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->volume:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    .line 1697
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda14;

    invoke-direct {v1, p1}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda14;-><init>(F)V

    const/16 p1, 0x16

    invoke-virtual {v0, p1, v1}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 1699
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->updateAvailableCommandsAndNotifyIfChanged()V

    :cond_0
    return-void
.end method

.method private toMediaQueueItems(Ljava/util/List;)[Lcom/google/android/gms/cast/MediaQueueItem;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/MediaItem;",
            ">;)[",
            "Lcom/google/android/gms/cast/MediaQueueItem;"
        }
    .end annotation

    .line 1920
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/google/android/gms/cast/MediaQueueItem;

    const/4 v1, 0x0

    .line 1921
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 1922
    iget-object v2, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaItemConverter:Landroidx/media3/cast/MediaItemConverter;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/MediaItem;

    invoke-interface {v2, v3}, Landroidx/media3/cast/MediaItemConverter;->toMediaQueueItem(Landroidx/media3/common/MediaItem;)Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private updateAvailableCommandsAndNotifyIfChanged()V
    .locals 4

    .line 1547
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->availableCommands:Landroidx/media3/common/Player$Commands;

    .line 1548
    sget-object v1, Landroidx/media3/cast/RemoteCastPlayer;->PERMANENT_AVAILABLE_COMMANDS:Landroidx/media3/common/Player$Commands;

    .line 1549
    invoke-static {p0, v1}, Landroidx/media3/common/util/Util;->getAvailableCommands(Landroidx/media3/common/Player;Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    move-result-object v1

    .line 1550
    invoke-virtual {v1}, Landroidx/media3/common/Player$Commands;->buildUpon()Landroidx/media3/common/Player$Commands$Builder;

    move-result-object v1

    const/16 v2, 0x16

    .line 1551
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->isSetVolumeCommandAvailable()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroidx/media3/common/Player$Commands$Builder;->addIf(IZ)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object v1

    const/16 v2, 0x18

    .line 1552
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->isSetVolumeCommandAvailable()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroidx/media3/common/Player$Commands$Builder;->addIf(IZ)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object v1

    iget-object v2, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelector:Landroidx/media3/cast/CastTrackSelector;

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x1d

    .line 1553
    invoke-virtual {v1, v3, v2}, Landroidx/media3/common/Player$Commands$Builder;->addIf(IZ)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object v1

    .line 1554
    invoke-virtual {v1}, Landroidx/media3/common/Player$Commands$Builder;->build()Landroidx/media3/common/Player$Commands;

    move-result-object v1

    iput-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->availableCommands:Landroidx/media3/common/Player$Commands;

    .line 1555
    invoke-virtual {v1, v0}, Landroidx/media3/common/Player$Commands;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1556
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda21;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    const/16 v2, 0xd

    invoke-virtual {v0, v2, v1}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    :cond_1
    return-void
.end method

.method private updateDeviceVolumeAndNotifyIfChanged()V
    .locals 6
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "castSession"
        }
    .end annotation

    .line 1302
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->castSession:Lcom/google/android/gms/cast/framework/CastSession;

    if-eqz v0, :cond_0

    .line 1303
    sget-object v1, Landroidx/media3/cast/RemoteCastPlayer;->RANGE_DEVICE_VOLUME:Landroid/util/Range;

    .line 1304
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastSession;->getVolume()D

    move-result-wide v2

    const-wide/high16 v4, 0x4034000000000000L    # 20.0

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1305
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->castSession:Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {v1}, Lcom/google/android/gms/cast/framework/CastSession;->isMute()Z

    move-result v1

    invoke-direct {p0, v0, v1}, Landroidx/media3/cast/RemoteCastPlayer;->setDeviceVolumeAndNotifyIfChanged(IZ)V

    :cond_0
    return-void
.end method

.method private updateInternalStateAndNotifyIfChanged()V
    .locals 21

    move-object/from16 v0, p0

    .line 1175
    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-nez v1, :cond_0

    return-void

    .line 1179
    :cond_0
    iget v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->currentWindowIndex:I

    .line 1180
    iget-object v2, v0, Landroidx/media3/cast/RemoteCastPlayer;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    .line 1183
    invoke-virtual {v0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_1

    .line 1184
    invoke-virtual {v0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v3

    iget-object v6, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v3, v1, v6, v4}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;

    move-result-object v3

    iget-object v3, v3, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    goto :goto_0

    :cond_1
    move-object v3, v5

    .line 1186
    :goto_0
    invoke-direct {v0, v5}, Landroidx/media3/cast/RemoteCastPlayer;->updatePlayerStateAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V

    .line 1187
    invoke-direct {v0}, Landroidx/media3/cast/RemoteCastPlayer;->updateDeviceVolumeAndNotifyIfChanged()V

    .line 1188
    invoke-direct {v0, v5}, Landroidx/media3/cast/RemoteCastPlayer;->updateRepeatModeAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V

    .line 1189
    invoke-direct {v0, v5}, Landroidx/media3/cast/RemoteCastPlayer;->updateVolumeAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V

    .line 1190
    invoke-direct {v0, v5}, Landroidx/media3/cast/RemoteCastPlayer;->updatePlaybackRateAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V

    .line 1191
    invoke-direct {v0}, Landroidx/media3/cast/RemoteCastPlayer;->updateTimelineAndNotifyIfChanged()Z

    move-result v6

    .line 1192
    invoke-virtual {v0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v7

    .line 1193
    iget-object v8, v0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-static {v8, v7}, Landroidx/media3/cast/RemoteCastPlayer;->fetchCurrentWindowIndex(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;Landroidx/media3/common/Timeline;)I

    move-result v8

    iput v8, v0, Landroidx/media3/cast/RemoteCastPlayer;->currentWindowIndex:I

    .line 1194
    invoke-direct {v0}, Landroidx/media3/cast/RemoteCastPlayer;->getMediaMetadataInternal()Landroidx/media3/common/MediaMetadata;

    move-result-object v8

    iput-object v8, v0, Landroidx/media3/cast/RemoteCastPlayer;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    .line 1197
    invoke-virtual {v7}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_2

    .line 1198
    iget v8, v0, Landroidx/media3/cast/RemoteCastPlayer;->currentWindowIndex:I

    iget-object v9, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v7, v8, v9, v4}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;

    move-result-object v8

    iget-object v8, v8, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    goto :goto_1

    :cond_2
    move-object v8, v5

    :goto_1
    if-nez v6, :cond_3

    .line 1201
    invoke-static {v3, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    iget v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekCount:I

    if-nez v3, :cond_3

    .line 1204
    iget-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v7, v1, v3, v4}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;

    .line 1205
    iget-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {v7, v1, v3}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    .line 1206
    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {v1}, Landroidx/media3/common/Timeline$Window;->getDurationMs()J

    move-result-wide v14

    .line 1207
    new-instance v8, Landroidx/media3/common/Player$PositionInfo;

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    iget-object v9, v1, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget v10, v1, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    iget-object v11, v1, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget-object v12, v1, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget v13, v1, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    const/16 v18, -0x1

    const/16 v19, -0x1

    move-wide/from16 v16, v14

    invoke-direct/range {v8 .. v19}, Landroidx/media3/common/Player$PositionInfo;-><init>(Ljava/lang/Object;ILandroidx/media3/common/MediaItem;Ljava/lang/Object;IJJII)V

    .line 1218
    iget v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->currentWindowIndex:I

    iget-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v7, v1, v3, v4}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;

    .line 1219
    iget v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->currentWindowIndex:I

    iget-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {v7, v1, v3}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    .line 1220
    new-instance v9, Landroidx/media3/common/Player$PositionInfo;

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    iget-object v10, v1, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget v11, v1, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    iget-object v12, v1, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget-object v13, v1, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget v14, v1, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    .line 1227
    invoke-virtual {v1}, Landroidx/media3/common/Timeline$Window;->getDefaultPositionMs()J

    move-result-wide v15

    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    .line 1228
    invoke-virtual {v1}, Landroidx/media3/common/Timeline$Window;->getDefaultPositionMs()J

    move-result-wide v17

    const/16 v20, -0x1

    invoke-direct/range {v9 .. v20}, Landroidx/media3/common/Player$PositionInfo;-><init>(Ljava/lang/Object;ILandroidx/media3/common/MediaItem;Ljava/lang/Object;IJJII)V

    .line 1231
    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v3, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda17;

    invoke-direct {v3, v8, v9}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda17;-><init>(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;)V

    const/16 v6, 0xb

    invoke-virtual {v1, v6, v3}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 1238
    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v3, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda18;

    invoke-direct {v3, v0}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda18;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    invoke-virtual {v1, v4, v3}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 1244
    :cond_3
    invoke-direct {v0, v5, v4}, Landroidx/media3/cast/RemoteCastPlayer;->updateTracksAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;I)V

    .line 1246
    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    invoke-virtual {v2, v1}, Landroidx/media3/common/MediaMetadata;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1247
    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v2, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda19;

    invoke-direct {v2, v0}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda19;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    const/16 v3, 0xe

    invoke-virtual {v1, v3, v2}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 1251
    :cond_4
    invoke-direct {v0}, Landroidx/media3/cast/RemoteCastPlayer;->updateAvailableCommandsAndNotifyIfChanged()V

    .line 1252
    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {v1}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    return-void
.end method

.method private updatePlaybackRateAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/ResultCallback<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "remoteMediaClient"
        }
    .end annotation

    .line 1286
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v0, p1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->acceptsUpdate(Lcom/google/android/gms/common/api/ResultCallback;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1287
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1290
    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaStatus;->getPlaybackRate()D

    move-result-wide v0

    double-to-float p1, v0

    goto :goto_0

    .line 1291
    :cond_0
    sget-object p1, Landroidx/media3/common/PlaybackParameters;->DEFAULT:Landroidx/media3/common/PlaybackParameters;

    iget p1, p1, Landroidx/media3/common/PlaybackParameters;->speed:F

    :goto_0
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_1

    .line 1294
    new-instance v0, Landroidx/media3/common/PlaybackParameters;

    invoke-direct {v0, p1}, Landroidx/media3/common/PlaybackParameters;-><init>(F)V

    invoke-direct {p0, v0}, Landroidx/media3/cast/RemoteCastPlayer;->setPlaybackParametersAndNotifyIfChanged(Landroidx/media3/common/PlaybackParameters;)V

    .line 1296
    :cond_1
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {p1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    :cond_2
    return-void
.end method

.method private updatePlayerStateAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/ResultCallback<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "remoteMediaClient"
        }
    .end annotation

    .line 1269
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 1270
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v1, p1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->acceptsUpdate(Lcom/google/android/gms/common/api/ResultCallback;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 1271
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->isPaused()Z

    move-result p1

    xor-int/lit8 v0, p1, 0x1

    .line 1272
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {p1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    .line 1276
    :cond_0
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object p1, p1, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eq v0, p1, :cond_1

    const/4 v1, 0x4

    .line 1280
    :cond_1
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    .line 1281
    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer;->fetchPlaybackState(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;)I

    move-result p1

    .line 1280
    invoke-direct {p0, v0, v1, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setPlayerStateAndNotifyIfChanged(ZII)V

    return-void
.end method

.method private updateRepeatModeAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/ResultCallback<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "remoteMediaClient"
        }
    .end annotation

    .line 1320
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v0, p1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->acceptsUpdate(Lcom/google/android/gms/common/api/ResultCallback;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1321
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer;->fetchRepeatMode(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;)I

    move-result p1

    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setRepeatModeAndNotifyIfChanged(I)V

    .line 1322
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {p1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    :cond_0
    return-void
.end method

.method private updateTimeline()Z
    .locals 3

    .line 1411
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    .line 1412
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1415
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->timelineTracker:Landroidx/media3/cast/CastTimelineTracker;

    iget-object v2, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-virtual {v1, v2}, Landroidx/media3/cast/CastTimelineTracker;->getCastTimeline(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;)Landroidx/media3/cast/CastTimeline;

    move-result-object v1

    goto :goto_0

    .line 1416
    :cond_0
    sget-object v1, Landroidx/media3/cast/CastTimeline;->EMPTY_CAST_TIMELINE:Landroidx/media3/cast/CastTimeline;

    :goto_0
    iput-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    .line 1417
    invoke-virtual {v0, v1}, Landroidx/media3/cast/CastTimeline;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    if-nez v0, :cond_1

    .line 1419
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    iget-object v2, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    invoke-static {v0, v2}, Landroidx/media3/cast/RemoteCastPlayer;->fetchCurrentWindowIndex(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;Landroidx/media3/common/Timeline;)I

    move-result v0

    iput v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentWindowIndex:I

    :cond_1
    return v1
.end method

.method private updateTimelineAndNotifyIfChanged()Z
    .locals 20

    move-object/from16 v0, p0

    .line 1333
    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 1337
    :cond_0
    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    .line 1338
    iget v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->currentWindowIndex:I

    .line 1340
    invoke-direct {v0}, Landroidx/media3/cast/RemoteCastPlayer;->updateTimeline()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 1343
    iget-object v4, v0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    .line 1345
    iget-object v5, v0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v6, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda11;

    invoke-direct {v6, v4}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda11;-><init>(Landroidx/media3/common/Timeline;)V

    invoke-virtual {v5, v2, v6}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 1351
    invoke-virtual {v0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v4

    .line 1353
    invoke-virtual {v1}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_1

    .line 1354
    iget-object v5, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    .line 1355
    invoke-virtual {v1, v3, v5, v6}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;

    move-result-object v5

    iget-object v5, v5, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    invoke-static {v5}, Landroidx/media3/common/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 1356
    invoke-virtual {v4, v5}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v5

    const/4 v7, -0x1

    if-ne v5, v7, :cond_1

    move v5, v6

    goto :goto_0

    :cond_1
    move v5, v2

    :goto_0
    if-eqz v5, :cond_3

    .line 1360
    iget-object v7, v0, Landroidx/media3/cast/RemoteCastPlayer;->pendingMediaItemRemovalPosition:Landroidx/media3/common/Player$PositionInfo;

    if-eqz v7, :cond_2

    const/4 v3, 0x0

    .line 1362
    iput-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->pendingMediaItemRemovalPosition:Landroidx/media3/common/Player$PositionInfo;

    goto :goto_1

    .line 1366
    :cond_2
    iget-object v7, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v1, v3, v7, v6}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;

    .line 1367
    iget-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget v3, v3, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    iget-object v7, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {v1, v3, v7}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    .line 1368
    new-instance v8, Landroidx/media3/common/Player$PositionInfo;

    iget-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    iget-object v9, v3, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    iget-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget v10, v3, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    iget-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    iget-object v11, v3, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget-object v12, v3, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    iget-object v3, v0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    iget v13, v3, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    .line 1375
    invoke-virtual {v0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPosition()J

    move-result-wide v14

    .line 1376
    invoke-virtual {v0}, Landroidx/media3/cast/RemoteCastPlayer;->getContentPosition()J

    move-result-wide v16

    const/16 v18, -0x1

    const/16 v19, -0x1

    invoke-direct/range {v8 .. v19}, Landroidx/media3/common/Player$PositionInfo;-><init>(Ljava/lang/Object;ILandroidx/media3/common/MediaItem;Ljava/lang/Object;IJJII)V

    move-object v7, v8

    .line 1380
    :goto_1
    invoke-direct {v0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPositionInfo()Landroidx/media3/common/Player$PositionInfo;

    move-result-object v3

    .line 1381
    iget-object v8, v0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v9, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda15;

    invoke-direct {v9, v7, v3}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda15;-><init>(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;)V

    const/16 v3, 0xb

    invoke-virtual {v8, v3, v9}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 1392
    :cond_3
    invoke-virtual {v4}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v3

    invoke-virtual {v1}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v1

    if-ne v3, v1, :cond_4

    if-eqz v5, :cond_5

    :cond_4
    move v2, v6

    :cond_5
    if-eqz v2, :cond_6

    .line 1394
    iget-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v3, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda16;

    invoke-direct {v3, v0}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda16;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    invoke-virtual {v1, v6, v3}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 1400
    :cond_6
    invoke-direct {v0}, Landroidx/media3/cast/RemoteCastPlayer;->updateAvailableCommandsAndNotifyIfChanged()V

    :cond_7
    return v2
.end method

.method private updateTracksAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;I)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/ResultCallback<",
            "Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$MediaChannelResult;",
            ">;I)V"
        }
    .end annotation

    .line 1438
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 1442
    :cond_0
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTracks:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v0, p1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->acceptsUpdate(Lcom/google/android/gms/common/api/ResultCallback;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 1443
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTracks:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {p1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    goto :goto_0

    :cond_1
    if-ne p2, v0, :cond_2

    goto/16 :goto_3

    .line 1448
    :cond_2
    :goto_0
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 1449
    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaStatus;->getMediaInfo()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v2, v1

    :goto_1
    if-eqz v2, :cond_4

    .line 1451
    invoke-virtual {v2}, Lcom/google/android/gms/cast/MediaInfo;->getMediaTracks()Ljava/util/List;

    move-result-object v1

    :cond_4
    if-eqz v1, :cond_10

    .line 1452
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_7

    .line 1456
    :cond_5
    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaStatus;->getActiveTrackIds()[J

    move-result-object v2

    if-nez v2, :cond_6

    .line 1458
    sget-object v2, Landroidx/media3/cast/RemoteCastPlayer;->EMPTY_TRACK_ID_ARRAY:[J

    .line 1460
    :cond_6
    invoke-static {v2}, Lcom/google/common/primitives/Longs;->asList([J)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableSet;

    move-result-object v2

    .line 1461
    invoke-static {v1}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableList;

    move-result-object v7

    .line 1462
    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaStatus;->getCurrentItemId()I

    move-result v4

    .line 1463
    new-instance p1, Lcom/google/common/collect/ImmutableSet$Builder;

    invoke-direct {p1}, Lcom/google/common/collect/ImmutableSet$Builder;-><init>()V

    .line 1465
    new-instance v3, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v3}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    const/4 v10, 0x0

    move v5, v10

    .line 1466
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_8

    .line 1467
    invoke-virtual {v7, v5}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/gms/cast/MediaTrack;

    .line 1468
    invoke-static {v4, v6}, Landroidx/media3/cast/CastUtils;->mediaTrackToTrackGroup(ILcom/google/android/gms/cast/MediaTrack;)Landroidx/media3/common/TrackGroup;

    move-result-object v8

    .line 1469
    invoke-virtual {v3, v8}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 1470
    invoke-virtual {v6}, Lcom/google/android/gms/cast/MediaTrack;->getId()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/google/common/collect/ImmutableSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 1471
    invoke-virtual {p1, v8}, Lcom/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableSet$Builder;

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 1474
    :cond_8
    invoke-virtual {v3}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v6

    .line 1475
    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableSet$Builder;->build()Lcom/google/common/collect/ImmutableSet;

    move-result-object v8

    .line 1478
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelector:Landroidx/media3/cast/CastTrackSelector;

    if-eqz p1, :cond_a

    .line 1479
    new-instance v3, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;

    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelectionParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object p1, p1, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, Landroidx/media3/common/TrackSelectionParameters;

    move v9, p2

    invoke-direct/range {v3 .. v9}, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;-><init>(ILandroidx/media3/common/TrackSelectionParameters;Lcom/google/common/collect/ImmutableList;Lcom/google/common/collect/ImmutableList;Lcom/google/common/collect/ImmutableSet;I)V

    if-eqz v9, :cond_9

    .line 1487
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->lastSelectionRequest:Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;

    .line 1488
    invoke-virtual {v3, p1}, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    :goto_3
    return-void

    .line 1492
    :cond_9
    iput-object v3, p0, Landroidx/media3/cast/RemoteCastPlayer;->lastSelectionRequest:Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;

    .line 1493
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelector:Landroidx/media3/cast/CastTrackSelector;

    invoke-virtual {p1, v3}, Landroidx/media3/cast/CastTrackSelector;->evaluate(Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;)Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;

    move-result-object p1

    goto :goto_4

    .line 1495
    :cond_a
    new-instance p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;

    iget-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelectionParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object p2, p2, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast p2, Landroidx/media3/common/TrackSelectionParameters;

    invoke-direct {p1, v8, p2}, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;-><init>(Lcom/google/common/collect/ImmutableSet;Landroidx/media3/common/TrackSelectionParameters;)V

    .line 1498
    :goto_4
    iget-object p2, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelectionParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v1, v1, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    invoke-virtual {p2, v1}, Landroidx/media3/common/TrackSelectionParameters;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_b

    .line 1499
    iget-object p2, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    invoke-direct {p0, p2}, Landroidx/media3/cast/RemoteCastPlayer;->setTrackSelectionParametersAndNotifyIfChanged(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 1501
    :cond_b
    iget-object p1, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;->selections:Lcom/google/common/collect/ImmutableSet;

    .line 1502
    invoke-virtual {v8, p1}, Lcom/google/common/collect/ImmutableSet;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_e

    .line 1503
    iget-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTracks:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$5;

    invoke-direct {v1, p0}, Landroidx/media3/cast/RemoteCastPlayer$5;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    iput-object v1, p2, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->pendingResultCallback:Lcom/google/android/gms/common/api/ResultCallback;

    .line 1514
    new-instance p2, Ljava/util/ArrayList;

    .line 1515
    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableSet;->size()I

    move-result v1

    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1516
    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableSet;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/common/TrackGroup;

    .line 1517
    invoke-virtual {v6, v2}, Lcom/google/common/collect/ImmutableList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_c

    .line 1519
    invoke-virtual {v7, v3}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/MediaTrack;

    invoke-virtual {v2}, Lcom/google/android/gms/cast/MediaTrack;->getId()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1521
    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "CastTrackSelector produced a TrackGroup that was not in the list of available track groups: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1527
    :cond_d
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    .line 1528
    invoke-static {p2}, Lcom/google/common/primitives/Longs;->toArray(Ljava/util/Collection;)[J

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->setActiveMediaTracks([J)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p2

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTracks:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v1, v1, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->pendingResultCallback:Lcom/google/android/gms/common/api/ResultCallback;

    .line 1529
    invoke-virtual {p2, v1}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    .line 1532
    :cond_e
    invoke-virtual {v6}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result p2

    new-array v1, p2, [Landroidx/media3/common/Tracks$Group;

    move v2, v10

    :goto_6
    if-ge v2, p2, :cond_f

    .line 1534
    invoke-virtual {v6, v2}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/TrackGroup;

    const/4 v4, 0x4

    .line 1535
    filled-new-array {v4}, [I

    move-result-object v4

    .line 1536
    invoke-virtual {p1, v3}, Lcom/google/common/collect/ImmutableSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    .line 1537
    new-array v7, v0, [Z

    aput-boolean v5, v7, v10

    .line 1538
    new-instance v5, Landroidx/media3/common/Tracks$Group;

    invoke-direct {v5, v3, v10, v4, v7}, Landroidx/media3/common/Tracks$Group;-><init>(Landroidx/media3/common/TrackGroup;Z[I[Z)V

    aput-object v5, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 1542
    :cond_f
    new-instance p1, Landroidx/media3/common/Tracks;

    invoke-static {v1}, Lcom/google/common/collect/ImmutableList;->copyOf([Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object p2

    invoke-direct {p1, p2}, Landroidx/media3/common/Tracks;-><init>(Ljava/util/List;)V

    .line 1543
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setTracksAndNotifyIfChanged(Landroidx/media3/common/Tracks;)V

    return-void

    .line 1453
    :cond_10
    :goto_7
    sget-object p1, Landroidx/media3/common/Tracks;->EMPTY:Landroidx/media3/common/Tracks;

    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setTracksAndNotifyIfChanged(Landroidx/media3/common/Tracks;)V

    return-void
.end method

.method private updateVolumeAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/ResultCallback<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "remoteMediaClient"
        }
    .end annotation

    .line 1311
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->volume:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {v0, p1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->acceptsUpdate(Lcom/google/android/gms/common/api/ResultCallback;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1312
    sget-object p1, Landroidx/media3/cast/RemoteCastPlayer;->RANGE_VOLUME:Landroid/util/Range;

    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-static {v0}, Landroidx/media3/cast/RemoteCastPlayer;->fetchVolume(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1313
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setVolumeAndNotifyIfChanged(F)V

    .line 1314
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->volume:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    invoke-virtual {p1}, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->clearPendingResultCallback()V

    :cond_0
    return-void
.end method


# virtual methods
.method public addListener(Landroidx/media3/common/Player$Listener;)V
    .locals 1

    .line 524
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {v0, p1}, Landroidx/media3/common/util/ListenerSet;->add(Ljava/lang/Object;)V

    return-void
.end method

.method public addMediaItems(ILjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroidx/media3/common/MediaItem;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-ltz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    .line 546
    :goto_0
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 548
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    invoke-virtual {v1}, Landroidx/media3/cast/CastTimeline;->getWindowCount()I

    move-result v1

    if-ge p1, v1, :cond_1

    .line 549
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {v0, p1, v1}, Landroidx/media3/cast/CastTimeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object p1

    iget-object p1, p1, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 551
    :cond_1
    invoke-direct {p0, p2, v0}, Landroidx/media3/cast/RemoteCastPlayer;->addMediaItemsInternal(Ljava/util/List;I)V

    return-void
.end method

.method public clearVideoSurface()V
    .locals 0

    return-void
.end method

.method public clearVideoSurface(Landroid/view/Surface;)V
    .locals 0

    return-void
.end method

.method public clearVideoSurfaceHolder(Landroid/view/SurfaceHolder;)V
    .locals 0

    return-void
.end method

.method public clearVideoSurfaceView(Landroid/view/SurfaceView;)V
    .locals 0

    return-void
.end method

.method public clearVideoTextureView(Landroid/view/TextureView;)V
    .locals 0

    return-void
.end method

.method public decreaseDeviceVolume()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 1133
    invoke-virtual {p0, v0}, Landroidx/media3/cast/RemoteCastPlayer;->decreaseDeviceVolume(I)V

    return-void
.end method

.method public decreaseDeviceVolume(I)V
    .locals 1

    .line 1138
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getDeviceVolume()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setDeviceVolume(II)V

    return-void
.end method

.method public getApplicationLooper()Landroid/os/Looper;
    .locals 1

    .line 519
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public getAudioAttributes()Landroidx/media3/common/AudioAttributes;
    .locals 1

    .line 968
    sget-object v0, Landroidx/media3/common/AudioAttributes;->DEFAULT:Landroidx/media3/common/AudioAttributes;

    return-object v0
.end method

.method public getAvailableCommands()Landroidx/media3/common/Player$Commands;
    .locals 1

    .line 601
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->availableCommands:Landroidx/media3/common/Player$Commands;

    return-object v0
.end method

.method public getBufferedPosition()J
    .locals 2

    .line 923
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getContentBufferedPosition()J
    .locals 2

    .line 962
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getBufferedPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getContentPosition()J
    .locals 2

    .line 957
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentAdGroupIndex()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public getCurrentAdIndexInAdGroup()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public getCurrentCues()Landroidx/media3/common/text/CueGroup;
    .locals 1

    .line 1060
    sget-object v0, Landroidx/media3/common/text/CueGroup;->EMPTY_TIME_ZERO:Landroidx/media3/common/text/CueGroup;

    return-object v0
.end method

.method public getCurrentMediaItemIndex()I
    .locals 2

    .line 902
    iget v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekWindowIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    :cond_0
    iget v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentWindowIndex:I

    return v0
.end method

.method public getCurrentPeriodIndex()I
    .locals 1

    .line 897
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentMediaItemIndex()I

    move-result v0

    return v0
.end method

.method public getCurrentPosition()J
    .locals 4

    .line 914
    iget-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekPositionMs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    return-wide v0

    .line 916
    :cond_0
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-eqz v0, :cond_1

    .line 917
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->getApproximateStreamPosition()J

    move-result-wide v0

    return-wide v0

    .line 918
    :cond_1
    iget-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->lastReportedPositionMs:J

    return-wide v0
.end method

.method public getCurrentTimeline()Landroidx/media3/common/Timeline;
    .locals 1

    .line 892
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    return-object v0
.end method

.method public getCurrentTracks()Landroidx/media3/common/Tracks;
    .locals 1

    .line 849
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTracks:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/common/Tracks;

    return-object v0
.end method

.method public getDeviceInfo()Landroidx/media3/common/DeviceInfo;
    .locals 1

    .line 1070
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->deviceInfo:Landroidx/media3/common/DeviceInfo;

    return-object v0
.end method

.method public getDeviceVolume()I
    .locals 1

    .line 1075
    iget v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->deviceVolume:I

    return v0
.end method

.method public getDuration()J
    .locals 2

    .line 909
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getContentDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public getItem(I)Lcom/google/android/gms/cast/MediaQueueItem;
    .locals 3

    .line 482
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 483
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/media3/cast/CastTimeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 484
    invoke-virtual {v0, p1}, Lcom/google/android/gms/cast/MediaStatus;->getItemById(I)Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getMaxSeekToPreviousPosition()J
    .locals 2

    .line 742
    iget-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->maxSeekToPreviousPositionMs:J

    return-wide v0
.end method

.method public getMediaMetadata()Landroidx/media3/common/MediaMetadata;
    .locals 1

    .line 870
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    return-object v0
.end method

.method public getPlayWhenReady()Z
    .locals 1

    .line 665
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;
    .locals 1

    .line 747
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/common/PlaybackParameters;

    return-object v0
.end method

.method public getPlaybackState()I
    .locals 1

    .line 615
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    iget v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackState:I

    return v0
.end method

.method public getPlaybackSuppressionReason()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPlayerError()Landroidx/media3/common/PlaybackException;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPlaylistMetadata()Landroidx/media3/common/MediaMetadata;
    .locals 1

    .line 875
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playlistMetadata:Landroidx/media3/common/MediaMetadata;

    return-object v0
.end method

.method public getRepeatMode()I
    .locals 1

    .line 833
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getSeekBackIncrement()J
    .locals 2

    .line 732
    iget-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->seekBackIncrementMs:J

    return-wide v0
.end method

.method public getSeekForwardIncrement()J
    .locals 2

    .line 737
    iget-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->seekForwardIncrementMs:J

    return-wide v0
.end method

.method public getShuffleModeEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSurfaceSize()Landroidx/media3/common/util/Size;
    .locals 1

    .line 1054
    sget-object v0, Landroidx/media3/common/util/Size;->UNKNOWN:Landroidx/media3/common/util/Size;

    return-object v0
.end method

.method public getTotalBufferedDuration()J
    .locals 7

    .line 928
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getBufferedPosition()J

    move-result-wide v0

    .line 929
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPosition()J

    move-result-wide v2

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v0, v4

    if-eqz v6, :cond_1

    cmp-long v4, v2, v4

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    sub-long/2addr v0, v2

    return-wide v0

    :cond_1
    :goto_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;
    .locals 1

    .line 854
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelectionParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/common/TrackSelectionParameters;

    return-object v0
.end method

.method public getVideoSize()Landroidx/media3/common/VideoSize;
    .locals 1

    .line 1048
    sget-object v0, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    return-object v0
.end method

.method public getVolume()F
    .locals 1

    .line 998
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->volume:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public increaseDeviceVolume()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 1118
    invoke-virtual {p0, v0}, Landroidx/media3/cast/RemoteCastPlayer;->increaseDeviceVolume(I)V

    return-void
.end method

.method public increaseDeviceVolume(I)V
    .locals 1

    .line 1123
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getDeviceVolume()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setDeviceVolume(II)V

    return-void
.end method

.method public isCastSessionAvailable()Z
    .locals 1

    .line 492
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isDeviceMuted()Z
    .locals 1

    .line 1080
    iget-boolean v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->isMuted:Z

    return v0
.end method

.method public isLoading()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isPlayingAd()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$new$0$androidx-media3-cast-RemoteCastPlayer(Landroidx/media3/common/Player$Listener;Landroidx/media3/common/FlagSet;)V
    .locals 1

    .line 422
    new-instance v0, Landroidx/media3/common/Player$Events;

    invoke-direct {v0, p2}, Landroidx/media3/common/Player$Events;-><init>(Landroidx/media3/common/FlagSet;)V

    invoke-interface {p1, p0, v0}, Landroidx/media3/common/Player$Listener;->onEvents(Landroidx/media3/common/Player;Landroidx/media3/common/Player$Events;)V

    return-void
.end method

.method synthetic lambda$seekTo$3$androidx-media3-cast-RemoteCastPlayer(Landroidx/media3/common/Player$Listener;)V
    .locals 1

    .line 722
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    invoke-interface {p1, v0}, Landroidx/media3/common/Player$Listener;->onMediaMetadataChanged(Landroidx/media3/common/MediaMetadata;)V

    return-void
.end method

.method synthetic lambda$setPlaylistMetadata$4$androidx-media3-cast-RemoteCastPlayer(Landroidx/media3/common/Player$Listener;)V
    .locals 1

    .line 887
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playlistMetadata:Landroidx/media3/common/MediaMetadata;

    invoke-interface {p1, v0}, Landroidx/media3/common/Player$Listener;->onPlaylistMetadataChanged(Landroidx/media3/common/MediaMetadata;)V

    return-void
.end method

.method synthetic lambda$updateAvailableCommandsAndNotifyIfChanged$11$androidx-media3-cast-RemoteCastPlayer(Landroidx/media3/common/Player$Listener;)V
    .locals 1

    .line 1558
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->availableCommands:Landroidx/media3/common/Player$Commands;

    invoke-interface {p1, v0}, Landroidx/media3/common/Player$Listener;->onAvailableCommandsChanged(Landroidx/media3/common/Player$Commands;)V

    return-void
.end method

.method synthetic lambda$updateInternalStateAndNotifyIfChanged$6$androidx-media3-cast-RemoteCastPlayer(Landroidx/media3/common/Player$Listener;)V
    .locals 2

    .line 1242
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    const/4 v1, 0x1

    .line 1241
    invoke-interface {p1, v0, v1}, Landroidx/media3/common/Player$Listener;->onMediaItemTransition(Landroidx/media3/common/MediaItem;I)V

    return-void
.end method

.method synthetic lambda$updateInternalStateAndNotifyIfChanged$7$androidx-media3-cast-RemoteCastPlayer(Landroidx/media3/common/Player$Listener;)V
    .locals 1

    .line 1249
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    invoke-interface {p1, v0}, Landroidx/media3/common/Player$Listener;->onMediaMetadataChanged(Landroidx/media3/common/MediaMetadata;)V

    return-void
.end method

.method synthetic lambda$updateTimelineAndNotifyIfChanged$10$androidx-media3-cast-RemoteCastPlayer(Landroidx/media3/common/Player$Listener;)V
    .locals 2

    .line 1398
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    const/4 v1, 0x3

    .line 1397
    invoke-interface {p1, v0, v1}, Landroidx/media3/common/Player$Listener;->onMediaItemTransition(Landroidx/media3/common/MediaItem;I)V

    return-void
.end method

.method public moveMediaItems(III)V
    .locals 5

    const/4 v0, 0x0

    if-ltz p1, :cond_0

    if-gt p1, p2, :cond_0

    if-ltz p3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    .line 556
    :goto_0
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 557
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    invoke-virtual {v1}, Landroidx/media3/cast/CastTimeline;->getWindowCount()I

    move-result v1

    .line 558
    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    sub-int v2, p2, p1

    sub-int v3, v1, v2

    .line 559
    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result p3

    if-ge p1, v1, :cond_3

    if-eq p1, p2, :cond_3

    if-ne p1, p3, :cond_1

    goto :goto_2

    .line 564
    :cond_1
    new-array p2, v2, [I

    :goto_1
    if-ge v0, v2, :cond_2

    .line 566
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    add-int v3, v0, p1

    iget-object v4, p0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {v1, v3, v4}, Landroidx/media3/cast/CastTimeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v1

    iget-object v1, v1, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 568
    :cond_2
    invoke-direct {p0, p2, p1, p3}, Landroidx/media3/cast/RemoteCastPlayer;->moveMediaItemsInternal([III)V

    :cond_3
    :goto_2
    return-void
.end method

.method public mute()V
    .locals 0

    return-void
.end method

.method public prepare()V
    .locals 0

    return-void
.end method

.method public release()V
    .locals 2

    .line 761
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Release "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 764
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " [AndroidXMedia3/1.11.1] ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroidx/media3/common/util/Util;->DEVICE_DEBUG_INFO:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 770
    invoke-static {}, Landroidx/media3/common/MediaLibraryInfo;->registeredModules()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 761
    const-string v1, "RemoteCastPlayer"

    invoke-static {v1, v0}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->api30Impl:Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;

    if-eqz v0, :cond_0

    .line 774
    invoke-virtual {v0}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->release()V

    .line 776
    :cond_0
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->cast:Landroidx/media3/cast/Cast;

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->statusListener:Landroidx/media3/cast/RemoteCastPlayer$StatusListener;

    invoke-virtual {v0, v1}, Landroidx/media3/cast/Cast;->removeSessionManagerListener(Lcom/google/android/gms/cast/framework/SessionManagerListener;)V

    .line 777
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->cast:Landroidx/media3/cast/Cast;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/media3/cast/Cast;->endCurrentSession(Z)V

    return-void
.end method

.method public removeListener(Landroidx/media3/common/Player$Listener;)V
    .locals 1

    .line 529
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {v0, p1}, Landroidx/media3/common/util/ListenerSet;->remove(Ljava/lang/Object;)V

    return-void
.end method

.method public removeMediaItems(II)V
    .locals 5

    const/4 v0, 0x0

    if-ltz p1, :cond_0

    if-lt p2, p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    .line 585
    :goto_0
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 586
    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    invoke-virtual {v1}, Landroidx/media3/cast/CastTimeline;->getWindowCount()I

    move-result v1

    .line 587
    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    if-ge p1, v1, :cond_3

    if-ne p1, p2, :cond_1

    goto :goto_2

    :cond_1
    sub-int/2addr p2, p1

    .line 592
    new-array v1, p2, [I

    :goto_1
    if-ge v0, p2, :cond_2

    .line 594
    iget-object v2, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    add-int v3, v0, p1

    iget-object v4, p0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {v2, v3, v4}, Landroidx/media3/cast/CastTimeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v2

    iget-object v2, v2, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 596
    :cond_2
    invoke-direct {p0, v1}, Landroidx/media3/cast/RemoteCastPlayer;->removeMediaItemsInternal([I)Lcom/google/android/gms/common/api/PendingResult;

    :cond_3
    :goto_2
    return-void
.end method

.method public replaceMediaItems(IILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Landroidx/media3/common/MediaItem;",
            ">;)V"
        }
    .end annotation

    if-ltz p1, :cond_0

    if-gt p1, p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 573
    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 574
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    invoke-virtual {v0}, Landroidx/media3/cast/CastTimeline;->getWindowCount()I

    move-result v0

    if-le p1, v0, :cond_1

    return-void

    .line 578
    :cond_1
    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 579
    invoke-virtual {p0, p2, p3}, Landroidx/media3/cast/RemoteCastPlayer;->addMediaItems(ILjava/util/List;)V

    .line 580
    invoke-virtual {p0, p1, p2}, Landroidx/media3/cast/RemoteCastPlayer;->removeMediaItems(II)V

    return-void
.end method

.method protected seekTo(IJIZ)V
    .locals 2

    const/4 p4, -0x1

    if-ne p1, p4, :cond_0

    goto :goto_1

    :cond_0
    const/4 p4, 0x1

    if-ltz p1, :cond_1

    move p5, p4

    goto :goto_0

    :cond_1
    const/4 p5, 0x0

    .line 681
    :goto_0
    invoke-static {p5}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 682
    iget-object p5, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    invoke-virtual {p5}, Landroidx/media3/cast/CastTimeline;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_2

    iget-object p5, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    invoke-virtual {p5}, Landroidx/media3/cast/CastTimeline;->getWindowCount()I

    move-result p5

    if-lt p1, p5, :cond_2

    :goto_1
    return-void

    .line 685
    :cond_2
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object p5

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p2, v0

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    const-wide/16 p2, 0x0

    :goto_2
    if-eqz p5, :cond_6

    .line 690
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentMediaItemIndex()I

    move-result p5

    if-eq p5, p1, :cond_4

    .line 691
    iget-object p5, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->currentTimeline:Landroidx/media3/cast/CastTimeline;

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->period:Landroidx/media3/common/Timeline$Period;

    .line 693
    invoke-virtual {v0, p1, v1}, Landroidx/media3/cast/CastTimeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;

    move-result-object v0

    iget-object v0, v0, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x0

    .line 692
    invoke-virtual {p5, v0, p2, p3, v1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->queueJumpToItem(IJLorg/json/JSONObject;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p5

    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->seekResultCallback:Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;

    .line 694
    invoke-virtual {p5, v0}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    goto :goto_3

    .line 696
    :cond_4
    iget-object p5, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-virtual {p5, p2, p3}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->seek(J)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p5

    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->seekResultCallback:Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;

    invoke-virtual {p5, v0}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    .line 698
    :goto_3
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPositionInfo()Landroidx/media3/common/Player$PositionInfo;

    move-result-object p5

    .line 699
    iget v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekCount:I

    add-int/2addr v0, p4

    iput v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekCount:I

    .line 700
    iput p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekWindowIndex:I

    .line 701
    iput-wide p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->pendingSeekPositionMs:J

    .line 702
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentPositionInfo()Landroidx/media3/common/Player$PositionInfo;

    move-result-object p2

    .line 703
    iget-object p3, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v0, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda9;

    invoke-direct {v0, p5, p2}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda9;-><init>(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;)V

    const/16 v1, 0xb

    invoke-virtual {p3, v1, v0}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 709
    iget p3, p5, Landroidx/media3/common/Player$PositionInfo;->mediaItemIndex:I

    iget p2, p2, Landroidx/media3/common/Player$PositionInfo;->mediaItemIndex:I

    if-eq p3, p2, :cond_5

    .line 712
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object p2

    iget-object p3, p0, Landroidx/media3/cast/RemoteCastPlayer;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {p2, p1, p3}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object p1

    iget-object p1, p1, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 713
    iget-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance p3, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda10;

    invoke-direct {p3, p1}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda10;-><init>(Landroidx/media3/common/MediaItem;)V

    invoke-virtual {p2, p4, p3}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 717
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    .line 718
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getMediaMetadataInternal()Landroidx/media3/common/MediaMetadata;

    move-result-object p2

    iput-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    .line 719
    invoke-virtual {p1, p2}, Landroidx/media3/common/MediaMetadata;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 720
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance p2, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda12;

    invoke-direct {p2, p0}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda12;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    const/16 p3, 0xe

    invoke-virtual {p1, p3, p2}, Landroidx/media3/common/util/ListenerSet;->queueEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    .line 725
    :cond_5
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->updateAvailableCommandsAndNotifyIfChanged()V

    .line 727
    :cond_6
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {p1}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    return-void
.end method

.method public setAudioAttributes(Landroidx/media3/common/AudioAttributes;Z)V
    .locals 0

    return-void
.end method

.method public setDeviceMuted(Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 1148
    invoke-virtual {p0, p1, v0}, Landroidx/media3/cast/RemoteCastPlayer;->setDeviceMuted(ZI)V

    return-void
.end method

.method public setDeviceMuted(ZI)V
    .locals 1

    .line 1153
    iget-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->castSession:Lcom/google/android/gms/cast/framework/CastSession;

    if-nez p2, :cond_0

    return-void

    .line 1157
    :cond_0
    :try_start_0
    invoke-virtual {p2, p1}, Lcom/google/android/gms/cast/framework/CastSession;->setMute(Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1162
    iget p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->deviceVolume:I

    invoke-direct {p0, p2, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setDeviceVolumeAndNotifyIfChanged(IZ)V

    .line 1163
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {p1}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    return-void

    :catch_0
    move-exception p1

    .line 1159
    const-string p2, "RemoteCastPlayer"

    const-string v0, "Ignoring setDeviceMuted due to exception"

    invoke-static {p2, v0, p1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public setDeviceVolume(I)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 1090
    invoke-virtual {p0, p1, v0}, Landroidx/media3/cast/RemoteCastPlayer;->setDeviceVolume(II)V

    return-void
.end method

.method public setDeviceVolume(II)V
    .locals 2

    .line 1095
    iget-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->castSession:Lcom/google/android/gms/cast/framework/CastSession;

    if-nez p2, :cond_0

    return-void

    .line 1098
    :cond_0
    sget-object p2, Landroidx/media3/cast/RemoteCastPlayer;->RANGE_DEVICE_VOLUME:Landroid/util/Range;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1102
    :try_start_0
    iget-object p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->castSession:Lcom/google/android/gms/cast/framework/CastSession;

    int-to-float v0, p1

    const/high16 v1, 0x41a00000    # 20.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-virtual {p2, v0, v1}, Lcom/google/android/gms/cast/framework/CastSession;->setVolume(D)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1107
    iget-boolean p2, p0, Landroidx/media3/cast/RemoteCastPlayer;->isMuted:Z

    invoke-direct {p0, p1, p2}, Landroidx/media3/cast/RemoteCastPlayer;->setDeviceVolumeAndNotifyIfChanged(IZ)V

    .line 1108
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {p1}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    return-void

    :catch_0
    move-exception p1

    .line 1104
    const-string p2, "RemoteCastPlayer"

    const-string v0, "Ignoring setDeviceVolume due to exception"

    invoke-static {p2, v0, p1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method setInternalSessionAvailabilityListener(Landroidx/media3/cast/SessionAvailabilityListener;)V
    .locals 0

    .line 512
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->internalSessionAvailabilityListener:Landroidx/media3/cast/SessionAvailabilityListener;

    return-void
.end method

.method public setMediaItems(Ljava/util/List;IJ)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/MediaItem;",
            ">;IJ)V"
        }
    .end annotation

    .line 541
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-direct/range {v1 .. v6}, Landroidx/media3/cast/RemoteCastPlayer;->setMediaItemsInternal(Ljava/util/List;IJI)V

    return-void
.end method

.method public setMediaItems(Ljava/util/List;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/MediaItem;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 534
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getCurrentMediaItemIndex()I

    move-result v0

    :goto_0
    if-eqz p2, :cond_1

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_1

    .line 535
    :cond_1
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getContentPosition()J

    move-result-wide v1

    .line 536
    :goto_1
    invoke-virtual {p0, p1, v0, v1, v2}, Landroidx/media3/cast/RemoteCastPlayer;->setMediaItems(Ljava/util/List;IJ)V

    return-void
.end method

.method public setPlayWhenReady(Z)V
    .locals 2

    .line 631
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 637
    iget v1, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackState:I

    invoke-direct {p0, p1, v0, v1}, Landroidx/media3/cast/RemoteCastPlayer;->setPlayerStateAndNotifyIfChanged(ZII)V

    .line 639
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {v0}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    .line 640
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer;->getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 649
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->play()Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p1

    goto :goto_1

    :cond_2
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->pause()Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p1

    .line 650
    :goto_1
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$1;

    invoke-direct {v1, p0}, Landroidx/media3/cast/RemoteCastPlayer$1;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    iput-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->pendingResultCallback:Lcom/google/android/gms/common/api/ResultCallback;

    .line 660
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playWhenReady:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->pendingResultCallback:Lcom/google/android/gms/common/api/ResultCallback;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    return-void
.end method

.method public setPlaybackParameters(Landroidx/media3/common/PlaybackParameters;)V
    .locals 3

    .line 782
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-nez v0, :cond_0

    return-void

    .line 785
    :cond_0
    new-instance v0, Landroidx/media3/common/PlaybackParameters;

    iget p1, p1, Landroidx/media3/common/PlaybackParameters;->speed:F

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x40000000    # 2.0f

    .line 787
    invoke-static {p1, v1, v2}, Landroidx/media3/common/util/Util;->constrainValue(FFF)F

    move-result p1

    invoke-direct {v0, p1}, Landroidx/media3/common/PlaybackParameters;-><init>(F)V

    .line 789
    invoke-direct {p0, v0}, Landroidx/media3/cast/RemoteCastPlayer;->setPlaybackParametersAndNotifyIfChanged(Landroidx/media3/common/PlaybackParameters;)V

    .line 790
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {p1}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    .line 791
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    iget v0, v0, Landroidx/media3/common/PlaybackParameters;->speed:F

    float-to-double v0, v0

    const/4 v2, 0x0

    .line 792
    invoke-virtual {p1, v0, v1, v2}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->setPlaybackRate(DLorg/json/JSONObject;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p1

    .line 793
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$2;

    invoke-direct {v1, p0}, Landroidx/media3/cast/RemoteCastPlayer$2;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    iput-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->pendingResultCallback:Lcom/google/android/gms/common/api/ResultCallback;

    .line 803
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackParameters:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->pendingResultCallback:Lcom/google/android/gms/common/api/ResultCallback;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    return-void
.end method

.method public setPlaylistMetadata(Landroidx/media3/common/MediaMetadata;)V
    .locals 2

    .line 880
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 881
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playlistMetadata:Landroidx/media3/common/MediaMetadata;

    invoke-virtual {p1, v0}, Landroidx/media3/common/MediaMetadata;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 884
    :cond_0
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->playlistMetadata:Landroidx/media3/common/MediaMetadata;

    .line 885
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    new-instance v0, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    const/16 v1, 0xf

    invoke-virtual {p1, v1, v0}, Landroidx/media3/common/util/ListenerSet;->sendEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    return-void
.end method

.method public setRepeatMode(I)V
    .locals 2

    .line 808
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-nez v0, :cond_0

    return-void

    .line 814
    :cond_0
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setRepeatModeAndNotifyIfChanged(I)V

    .line 815
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {v0}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    .line 816
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    .line 817
    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer;->getCastRepeatMode(I)I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->queueSetRepeatMode(ILorg/json/JSONObject;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p1

    .line 818
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$3;

    invoke-direct {v1, p0}, Landroidx/media3/cast/RemoteCastPlayer$3;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    iput-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->pendingResultCallback:Lcom/google/android/gms/common/api/ResultCallback;

    .line 828
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->repeatMode:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->pendingResultCallback:Lcom/google/android/gms/common/api/ResultCallback;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    return-void
.end method

.method public setSessionAvailabilityListener(Landroidx/media3/cast/SessionAvailabilityListener;)V
    .locals 0

    .line 501
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->sessionAvailabilityListener:Landroidx/media3/cast/SessionAvailabilityListener;

    return-void
.end method

.method public setShuffleModeEnabled(Z)V
    .locals 0

    return-void
.end method

.method public setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V
    .locals 1

    .line 859
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->trackSelector:Landroidx/media3/cast/CastTrackSelector;

    if-nez v0, :cond_0

    return-void

    .line 862
    :cond_0
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setTrackSelectionParametersAndNotifyIfChanged(Landroidx/media3/common/TrackSelectionParameters;)V

    const/4 p1, 0x0

    const/4 v0, 0x2

    .line 863
    invoke-direct {p0, p1, v0}, Landroidx/media3/cast/RemoteCastPlayer;->updateTracksAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;I)V

    .line 865
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {p1}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    return-void
.end method

.method public setVideoSurface(Landroid/view/Surface;)V
    .locals 0

    return-void
.end method

.method public setVideoSurfaceHolder(Landroid/view/SurfaceHolder;)V
    .locals 0

    return-void
.end method

.method public setVideoSurfaceView(Landroid/view/SurfaceView;)V
    .locals 0

    return-void
.end method

.method public setVideoTextureView(Landroid/view/TextureView;)V
    .locals 0

    return-void
.end method

.method public setVolume(F)V
    .locals 3

    .line 973
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-nez v0, :cond_0

    return-void

    .line 979
    :cond_0
    sget-object v0, Landroidx/media3/cast/RemoteCastPlayer;->RANGE_VOLUME:Landroid/util/Range;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 980
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setVolumeAndNotifyIfChanged(F)V

    .line 981
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->listeners:Landroidx/media3/common/util/ListenerSet;

    invoke-virtual {v0}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    .line 982
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    float-to-double v1, p1

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->setStreamVolume(D)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p1

    .line 983
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->volume:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$4;

    invoke-direct {v1, p0}, Landroidx/media3/cast/RemoteCastPlayer$4;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    iput-object v1, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->pendingResultCallback:Lcom/google/android/gms/common/api/ResultCallback;

    .line 993
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->volume:Landroidx/media3/cast/RemoteCastPlayer$StateHolder;

    iget-object v0, v0, Landroidx/media3/cast/RemoteCastPlayer$StateHolder;->pendingResultCallback:Lcom/google/android/gms/common/api/ResultCallback;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    return-void
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x1

    .line 752
    iput v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->playbackState:I

    .line 753
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer;->remoteMediaClient:Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    if-eqz v0, :cond_0

    .line 755
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;->stop()Lcom/google/android/gms/common/api/PendingResult;

    :cond_0
    return-void
.end method

.method public unmute()V
    .locals 0

    return-void
.end method
