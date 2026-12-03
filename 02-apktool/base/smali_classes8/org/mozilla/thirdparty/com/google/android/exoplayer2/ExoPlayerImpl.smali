.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;
.source "ExoPlayerImpl.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ExoPlayerImpl"


# instance fields
.field final emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

.field private final eventHandler:Landroid/os/Handler;

.field private foregroundMode:Z

.field private hasPendingPrepare:Z

.field private hasPendingSeek:Z

.field private final internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

.field private final internalPlayerHandler:Landroid/os/Handler;

.field private final listeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;",
            ">;"
        }
    .end annotation
.end field

.field private maskingPeriodIndex:I

.field private maskingWindowIndex:I

.field private maskingWindowPositionMs:J

.field private mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private final pendingListenerNotifications:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private pendingOperationAcks:I

.field private pendingSetPlaybackParametersAcks:I

.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

.field private playWhenReady:Z

.field private playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

.field private playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

.field private playbackSuppressionReason:I

.field private final renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

.field private repeatMode:I

.field private seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

.field private shuffleModeEnabled:Z

.field private final trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;


# direct methods
.method public constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Landroid/os/Looper;)V
    .locals 11

    .line 104
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;-><init>()V

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Init "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " [ExoPlayerLib/2.11.4] ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE_DEBUG_INFO:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ExoPlayerImpl"

    invoke-static {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    array-length v0, p1

    const/4 v2, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 108
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 109
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    .line 110
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    .line 111
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->repeatMode:I

    .line 112
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    .line 113
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 114
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    array-length v0, p1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    array-length v4, p1

    new-array v4, v4, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    const/4 v5, 0x0

    invoke-direct {v3, v0, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;Ljava/lang/Object;)V

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 119
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 120
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 121
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 122
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackSuppressionReason:I

    .line 123
    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$1;

    move-object/from16 v0, p6

    invoke-direct {v9, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;Landroid/os/Looper;)V

    iput-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->eventHandler:Landroid/os/Handler;

    const-wide/16 v4, 0x0

    .line 130
    invoke-static {v4, v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->createDummy(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 131
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    .line 132
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->repeatMode:I

    iget-boolean v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move-object/from16 v10, p5

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;ZIZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    .line 144
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getPlaybackLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayerHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V
    .locals 0

    .line 43
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->invokeAll(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    return-void
.end method

.method private getResetPlaybackInfo(ZZZI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 24

    move-object/from16 v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    .line 667
    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowIndex:I

    .line 668
    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    .line 669
    iput-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    goto :goto_0

    .line 671
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentWindowIndex()I

    move-result v4

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowIndex:I

    .line 672
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentPeriodIndex()I

    move-result v4

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    .line 673
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentPosition()J

    move-result-wide v4

    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    :goto_0
    if-nez p1, :cond_1

    if-eqz p2, :cond_2

    :cond_1
    const/4 v3, 0x1

    :cond_2
    if-eqz v3, :cond_3

    .line 679
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-boolean v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v4, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->getDummyFirstMediaPeriodId(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v4

    goto :goto_1

    .line 680
    :cond_3
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    :goto_1
    move-object v7, v4

    if-eqz v3, :cond_4

    goto :goto_2

    .line 681
    :cond_4
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    :goto_2
    move-wide v8, v1

    if-eqz v3, :cond_5

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_3

    .line 682
    :cond_5
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    :goto_3
    move-wide v10, v1

    .line 683
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    if-eqz p2, :cond_6

    .line 684
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    goto :goto_4

    :cond_6
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    :goto_4
    move-object v6, v1

    if-eqz p3, :cond_7

    const/4 v1, 0x0

    goto :goto_5

    .line 689
    :cond_7
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    :goto_5
    move-object v13, v1

    if-eqz p2, :cond_8

    .line 691
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    goto :goto_6

    :cond_8
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    :goto_6
    move-object v15, v1

    if-eqz p2, :cond_9

    .line 692
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    goto :goto_7

    :cond_9
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    :goto_7
    move-object/from16 v16, v1

    const-wide/16 v20, 0x0

    const/4 v14, 0x0

    move-object/from16 v17, v7

    move-wide/from16 v18, v8

    move-wide/from16 v22, v8

    move/from16 v12, p4

    invoke-direct/range {v5 .. v23}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    return-object v5
.end method

.method private handlePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;IZI)V
    .locals 8

    .line 627
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    sub-int/2addr v0, p2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    if-nez v0, :cond_3

    .line 629
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p2, v0, v2

    if-nez p2, :cond_0

    .line 631
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    iget-wide v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    const-wide/16 v2, 0x0

    move-object v0, p1

    .line 632
    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object p1

    move-object v1, p1

    goto :goto_0

    :cond_0
    move-object v0, p1

    move-object v1, v0

    .line 638
    :goto_0
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_1

    iget-object p1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 640
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    .line 641
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowIndex:I

    const-wide/16 v2, 0x0

    .line 642
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    .line 646
    :cond_1
    iget-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingPrepare:Z

    if-eqz p1, :cond_2

    move v4, p2

    goto :goto_1

    :cond_2
    const/4 p1, 0x2

    move v4, p1

    .line 649
    :goto_1
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingSeek:Z

    .line 650
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingPrepare:Z

    .line 651
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingSeek:Z

    move-object v0, p0

    move v2, p3

    move v3, p4

    .line 652
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->updatePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;ZIIZ)V

    :cond_3
    return-void
.end method

.method private handlePlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 612
    iget p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingSetPlaybackParametersAcks:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingSetPlaybackParametersAcks:I

    .line 614
    :cond_0
    iget p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingSetPlaybackParametersAcks:I

    if-nez p2, :cond_1

    .line 615
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    invoke-virtual {p2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 616
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 617
    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda6;

    invoke-direct {p2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    :cond_1
    return-void
.end method

.method private static invokeAll(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;",
            ")V"
        }
    .end annotation

    .line 844
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;

    .line 845
    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->invoke(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$handlePlaybackParameters$5(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0

    .line 617
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    return-void
.end method

.method static synthetic lambda$notifyListeners$6(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V
    .locals 0

    .line 726
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->invokeAll(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    return-void
.end method

.method static synthetic lambda$seekTo$3(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 1

    const/4 v0, 0x1

    .line 362
    invoke-interface {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPositionDiscontinuity(I)V

    return-void
.end method

.method static synthetic lambda$setPlayWhenReady$0(ZZIZIZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 277
    invoke-interface {p7, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPlayerStateChanged(ZI)V

    :cond_0
    if-eqz p3, :cond_1

    .line 280
    invoke-interface {p7, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPlaybackSuppressionReasonChanged(I)V

    :cond_1
    if-eqz p5, :cond_2

    .line 283
    invoke-interface {p7, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onIsPlayingChanged(Z)V

    :cond_2
    return-void
.end method

.method static synthetic lambda$setPlaybackParameters$4(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0

    .line 377
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    return-void
.end method

.method static synthetic lambda$setRepeatMode$1(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0

    .line 299
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onRepeatModeChanged(I)V

    return-void
.end method

.method static synthetic lambda$setShuffleModeEnabled$2(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0

    .line 313
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onShuffleModeEnabledChanged(Z)V

    return-void
.end method

.method private notifyListeners(Ljava/lang/Runnable;)V
    .locals 2

    .line 730
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    .line 731
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    if-nez v0, :cond_0

    goto :goto_1

    .line 735
    :cond_0
    :goto_0
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 736
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 737
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V
    .locals 2

    .line 725
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    .line 726
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda5;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Ljava/lang/Runnable;)V

    return-void
.end method

.method private periodPositionUsToWindowPositionMs(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;J)J
    .locals 2

    .line 742
    invoke-static {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide p2

    .line 743
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 744
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getPositionInWindowMs()J

    move-result-wide v0

    add-long/2addr p2, v0

    return-wide p2
.end method

.method private shouldMaskPosition()Z
    .locals 1

    .line 749
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private updatePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;ZIIZ)V
    .locals 12

    .line 705
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlaying()Z

    move-result v0

    .line 707
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 708
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 709
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlaying()Z

    move-result v1

    .line 710
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    iget-boolean v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move v6, p2

    move v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move v11, v0

    move-object v1, v2

    move-object v2, p1

    invoke-direct/range {v1 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;ZIIZZZ)V

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 2

    .line 183
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;

    invoke-direct {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;
    .locals 6

    .line 452
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 456
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentWindowIndex()I

    move-result v4

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayerHandler:Landroid/os/Handler;

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Sender;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;ILandroid/os/Handler;)V

    return-object v0
.end method

.method public getApplicationLooper()Landroid/os/Looper;
    .locals 1

    .line 178
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->eventHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public getAudioComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$AudioComponent;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getBufferedPosition()J
    .locals 2

    .line 503
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 504
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 505
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0

    .line 506
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getDuration()J

    move-result-wide v0

    return-wide v0

    .line 508
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getContentBufferedPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getContentBufferedPosition()J
    .locals 5

    .line 545
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shouldMaskPosition()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 546
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    return-wide v0

    .line 548
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 550
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentWindowIndex()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDurationMs()J

    move-result-wide v0

    return-wide v0

    .line 552
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    .line 553
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 554
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 555
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    .line 556
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    .line 557
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupTimeUs(I)J

    move-result-wide v1

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v3, v1, v3

    if-nez v3, :cond_2

    .line 559
    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->durationUs:J

    goto :goto_0

    :cond_2
    move-wide v0, v1

    .line 562
    :cond_3
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-direct {p0, v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->periodPositionUsToWindowPositionMs(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getContentPosition()J
    .locals 4

    .line 533
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 534
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 535
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 536
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentWindowIndex()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDefaultPositionMs()J

    move-result-wide v0

    return-wide v0

    .line 537
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getPositionInWindowMs()J

    move-result-wide v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0

    .line 539
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentAdGroupIndex()I
    .locals 1

    .line 523
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public getCurrentAdIndexInAdGroup()I
    .locals 1

    .line 528
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public getCurrentPeriodIndex()I
    .locals 2

    .line 462
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shouldMaskPosition()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 463
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    return v0

    .line 465
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getCurrentPosition()J
    .locals 3

    .line 492
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shouldMaskPosition()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 493
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    return-wide v0

    .line 494
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 495
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0

    .line 497
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    invoke-direct {p0, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->periodPositionUsToWindowPositionMs(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .locals 1

    .line 588
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    return-object v0
.end method

.method public getCurrentTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 578
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public getCurrentTrackSelections()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;
    .locals 1

    .line 583
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    return-object v0
.end method

.method public getCurrentWindowIndex()I
    .locals 3

    .line 471
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shouldMaskPosition()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 472
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowIndex:I

    return v0

    .line 474
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    return v0
.end method

.method public getDuration()J
    .locals 4

    .line 481
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 482
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 483
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 484
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdDurationUs(II)J

    move-result-wide v0

    .line 485
    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0

    .line 487
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getContentDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMetadataComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$MetadataComponent;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPlayWhenReady()Z
    .locals 1

    .line 291
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    return v0
.end method

.method public getPlaybackError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    .locals 1

    .line 211
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    return-object v0
.end method

.method public getPlaybackLooper()Landroid/os/Looper;
    .locals 1

    .line 173
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getPlaybackLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 1

    .line 382
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    return-object v0
.end method

.method public getPlaybackState()I
    .locals 1

    .line 199
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    return v0
.end method

.method public getPlaybackSuppressionReason()I
    .locals 1

    .line 205
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackSuppressionReason:I

    return v0
.end method

.method public getRendererCount()I
    .locals 1

    .line 568
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v0, v0

    return v0
.end method

.method public getRendererType(I)I
    .locals 1

    .line 573
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object p1, v0, p1

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result p1

    return p1
.end method

.method public getRepeatMode()I
    .locals 1

    .line 305
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->repeatMode:I

    return v0
.end method

.method public getSeekParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;
    .locals 1

    .line 398
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    return-object v0
.end method

.method public getShuffleModeEnabled()Z
    .locals 1

    .line 319
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    return v0
.end method

.method public getTextComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$TextComponent;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getTotalBufferedDuration()J
    .locals 2

    .line 513
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getVideoComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$VideoComponent;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method handleEvent(Landroid/os/Message;)V
    .locals 6

    .line 593
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-ne v0, v2, :cond_1

    .line 602
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-eqz p1, :cond_0

    move v1, v2

    :cond_0
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->handlePlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Z)V

    return-void

    .line 605
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 595
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v3, p1, Landroid/os/Message;->arg1:I

    iget v4, p1, Landroid/os/Message;->arg2:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_3

    move v1, v2

    :cond_3
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v0, v3, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->handlePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;IZI)V

    return-void
.end method

.method public isLoading()Z
    .locals 1

    .line 324
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    return v0
.end method

.method public isPlayingAd()Z
    .locals 1

    .line 518
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shouldMaskPosition()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 1

    const/4 v0, 0x1

    .line 223
    invoke-virtual {p0, p1, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V

    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V
    .locals 8

    .line 228
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    const/4 v0, 0x2

    const/4 v1, 0x1

    .line 230
    invoke-direct {p0, p2, p3, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getResetPlaybackInfo(ZZZI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v3

    .line 239
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingPrepare:Z

    .line 240
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    .line 241
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x4

    move-object v2, p0

    .line 242
    invoke-direct/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->updatePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;ZIIZ)V

    return-void
.end method

.method public release()V
    .locals 2

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Release "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " [ExoPlayerLib/2.11.4] ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE_DEBUG_INFO:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 438
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerLibraryInfo;->registeredModules()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 436
    const-string v1, "ExoPlayerImpl"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 439
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 440
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->release()V

    .line 441
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->eventHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 443
    invoke-direct {p0, v0, v0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getResetPlaybackInfo(ZZZI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    return-void
.end method

.method public removeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 3

    .line 188
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;

    .line 189
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 190
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->release()V

    .line 191
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public retry()V
    .locals 2

    .line 216
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 217
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V

    :cond_0
    return-void
.end method

.method public seekTo(IJ)V
    .locals 7

    .line 329
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    if-ltz p1, :cond_5

    .line 330
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v0

    if-ge p1, v0, :cond_5

    :cond_0
    const/4 v0, 0x1

    .line 333
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingSeek:Z

    .line 334
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    .line 335
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 339
    const-string p1, "ExoPlayerImpl"

    const-string p2, "seekTo ignored because an ad is playing"

    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->eventHandler:Landroid/os/Handler;

    const/4 p2, -0x1

    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 341
    invoke-virtual {p1, v3, v0, p2, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 346
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    .line 349
    :cond_1
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowIndex:I

    .line 350
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_3

    cmp-long v0, p2, v4

    if-nez v0, :cond_2

    const-wide/16 v4, 0x0

    goto :goto_0

    :cond_2
    move-wide v4, p2

    .line 351
    :goto_0
    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    .line 352
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    move v4, p1

    goto :goto_2

    :cond_3
    cmp-long v0, p2, v4

    if-nez v0, :cond_4

    .line 355
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDefaultPositionUs()J

    move-result-wide v2

    goto :goto_1

    :cond_4
    invoke-static {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v2

    :goto_1
    move-wide v5, v2

    .line 356
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move v4, p1

    .line 357
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJ)Landroid/util/Pair;

    move-result-object p1

    .line 358
    invoke-static {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    .line 359
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    .line 361
    :goto_2
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-static {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide p2

    invoke-virtual {p1, v1, v4, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)V

    .line 362
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    return-void

    :cond_5
    move v4, p1

    .line 331
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/IllegalSeekPositionException;

    invoke-direct {p1, v1, v4, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/IllegalSeekPositionException;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)V

    throw p1
.end method

.method public setForegroundMode(Z)V
    .locals 1

    .line 403
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->foregroundMode:Z

    if-eq v0, p1, :cond_0

    .line 404
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->foregroundMode:Z

    .line 405
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setForegroundMode(Z)V

    :cond_0
    return-void
.end method

.method public setPlayWhenReady(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 253
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->setPlayWhenReady(ZI)V

    return-void
.end method

.method public setPlayWhenReady(ZI)V
    .locals 12

    .line 258
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlaying()Z

    move-result v0

    .line 259
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackSuppressionReason:I

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz p1, :cond_1

    if-nez p2, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    if-eq v1, v4, :cond_2

    .line 264
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setPlayWhenReady(Z)V

    .line 266
    :cond_2
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    if-eq v1, p1, :cond_3

    move v5, v2

    goto :goto_2

    :cond_3
    move v5, v3

    .line 267
    :goto_2
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackSuppressionReason:I

    if-eq v1, p2, :cond_4

    move v8, v2

    goto :goto_3

    :cond_4
    move v8, v3

    .line 268
    :goto_3
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    .line 269
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackSuppressionReason:I

    .line 270
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlaying()Z

    move-result v11

    if-eq v0, v11, :cond_5

    move v10, v2

    goto :goto_4

    :cond_5
    move v10, v3

    :goto_4
    if-nez v5, :cond_7

    if-nez v8, :cond_7

    if-eqz v10, :cond_6

    goto :goto_5

    :cond_6
    return-void

    .line 273
    :cond_7
    :goto_5
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    .line 274
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;

    move v6, p1

    move v9, p2

    invoke-direct/range {v4 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;-><init>(ZZIZIZZ)V

    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    return-void
.end method

.method public setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 1

    if-nez p1, :cond_0

    .line 368
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 370
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 373
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingSetPlaybackParametersAcks:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingSetPlaybackParametersAcks:I

    .line 374
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 375
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 377
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    return-void
.end method

.method public setRepeatMode(I)V
    .locals 1

    .line 296
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->repeatMode:I

    if-eq v0, p1, :cond_0

    .line 297
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->repeatMode:I

    .line 298
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setRepeatMode(I)V

    .line 299
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    :cond_0
    return-void
.end method

.method public setSeekParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)V
    .locals 1

    if-nez p1, :cond_0

    .line 388
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 390
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 391
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 392
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setSeekParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)V

    :cond_1
    return-void
.end method

.method public setShuffleModeEnabled(Z)V
    .locals 1

    .line 310
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    if-eq v0, p1, :cond_0

    .line 311
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    .line 312
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setShuffleModeEnabled(Z)V

    .line 313
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda4;-><init>(Z)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    :cond_0
    return-void
.end method

.method public stop(Z)V
    .locals 7

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 412
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    :cond_0
    const/4 v0, 0x1

    .line 415
    invoke-direct {p0, p1, p1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getResetPlaybackInfo(ZZZI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v2

    .line 424
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    .line 425
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->stop(Z)V

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x4

    move-object v1, p0

    .line 426
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->updatePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;ZIIZ)V

    return-void
.end method
