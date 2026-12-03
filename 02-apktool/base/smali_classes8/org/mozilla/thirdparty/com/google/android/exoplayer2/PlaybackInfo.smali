.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
.super Ljava/lang/Object;
.source "PlaybackInfo.java"


# static fields
.field private static final DUMMY_MEDIA_PERIOD_ID:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;


# instance fields
.field public volatile bufferedPositionUs:J

.field public final contentPositionUs:J

.field public final isLoading:Z

.field public final loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

.field public final periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

.field public final playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

.field public final playbackState:I

.field public volatile positionUs:J

.field public final startPositionUs:J

.field public final timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

.field public volatile totalBufferedDurationUs:J

.field public final trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

.field public final trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 33
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->DUMMY_MEDIA_PERIOD_ID:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V
    .locals 0

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 140
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 141
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    .line 142
    iput-wide p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    .line 143
    iput p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    .line 144
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    .line 145
    iput-boolean p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    .line 146
    iput-object p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 147
    iput-object p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 148
    iput-object p12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 149
    iput-wide p13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    move-wide p1, p15

    .line 150
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    move-wide/from16 p1, p17

    .line 151
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    return-void
.end method

.method public static createDummy(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 19

    .line 93
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->DUMMY_MEDIA_PERIOD_ID:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    sget-object v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    const-wide/16 v15, 0x0

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v12, v2

    move-wide/from16 v13, p0

    move-wide/from16 v17, p0

    move-wide/from16 v3, p0

    move-object/from16 v11, p2

    invoke-direct/range {v0 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    return-object v0
.end method


# virtual methods
.method public copyWithIsLoading(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 22

    move-object/from16 v0, p0

    .line 293
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    move-object v10, v1

    move-object/from16 v16, v2

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    move-wide/from16 v17, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    move-wide/from16 v20, v1

    move-object/from16 v2, v16

    move-wide/from16 v16, v17

    move-wide/from16 v18, v20

    move-object v1, v10

    move/from16 v10, p1

    invoke-direct/range {v1 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    return-object v1
.end method

.method public copyWithLoadingMediaPeriodId(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 22

    move-object/from16 v0, p0

    .line 343
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    iget-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    move-object v13, v1

    move-object/from16 v16, v2

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    move-wide/from16 v17, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    move-wide/from16 v20, v1

    move-object/from16 v2, v16

    move-wide/from16 v16, v17

    move-wide/from16 v18, v20

    move-object v1, v13

    move-object/from16 v13, p1

    invoke-direct/range {v1 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    return-object v1
.end method

.method public copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 20

    move-object/from16 v0, p0

    .line 197
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 201
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v3

    if-eqz v3, :cond_0

    move-wide/from16 v6, p4

    goto :goto_0

    :cond_0
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v6, v3

    :goto_0
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    iget-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    move-wide/from16 v18, p2

    move-object/from16 v3, p1

    move-wide/from16 v4, p2

    move-wide/from16 v16, p6

    invoke-direct/range {v1 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    return-object v1
.end method

.method public copyWithPlaybackError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 22

    move-object/from16 v0, p0

    .line 269
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    iget-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    move-object v9, v1

    move-object/from16 v16, v2

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    move-wide/from16 v17, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    move-wide/from16 v20, v1

    move-object/from16 v2, v16

    move-wide/from16 v16, v17

    move-wide/from16 v18, v20

    move-object v1, v9

    move-object/from16 v9, p1

    invoke-direct/range {v1 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    return-object v1
.end method

.method public copyWithPlaybackState(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 22

    move-object/from16 v0, p0

    .line 245
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    iget-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    move-object v8, v1

    move-object/from16 v16, v2

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    move-wide/from16 v17, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    move-wide/from16 v20, v1

    move-object/from16 v2, v16

    move-wide/from16 v16, v17

    move-wide/from16 v18, v20

    move-object v1, v8

    move/from16 v8, p1

    invoke-direct/range {v1 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    return-object v1
.end method

.method public copyWithTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 22

    move-object/from16 v0, p0

    .line 221
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    iget-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    move-object/from16 v16, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    move-wide/from16 v17, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    move-wide/from16 v20, v1

    move-object/from16 v1, v16

    move-wide/from16 v16, v17

    move-wide/from16 v18, v20

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public copyWithTrackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 20

    move-object/from16 v0, p0

    .line 319
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    iget-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    move-wide/from16 v18, v1

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-wide/from16 v16, v11

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    invoke-direct/range {v1 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public getDummyFirstMediaPeriodId(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 2

    .line 164
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->DUMMY_MEDIA_PERIOD_ID:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    return-object p1

    .line 167
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getFirstWindowIndex(Z)I

    move-result p1

    .line 168
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object p2

    iget p2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->firstPeriodIndex:I

    .line 169
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 172
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v1, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object p3

    iget p3, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    if-ne p1, p3, :cond_1

    .line 175
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    goto :goto_0

    :cond_1
    const-wide/16 v0, -0x1

    .line 178
    :goto_0
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p3, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getUidOfPeriod(I)Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;J)V

    return-object p1
.end method
