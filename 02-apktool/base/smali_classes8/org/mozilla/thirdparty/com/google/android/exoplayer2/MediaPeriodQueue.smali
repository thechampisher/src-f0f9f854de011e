.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;
.super Ljava/lang/Object;
.source "MediaPeriodQueue.java"


# static fields
.field private static final MAXIMUM_BUFFER_AHEAD_PERIODS:I = 0x64


# instance fields
.field private length:I

.field private loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

.field private nextWindowSequenceNumber:J

.field private oldFrontPeriodUid:Ljava/lang/Object;

.field private oldFrontPeriodWindowSequenceNumber:J

.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

.field private playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

.field private reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

.field private repeatMode:I

.field private shuffleModeEnabled:Z

.field private timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

.field private final window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 60
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 61
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    return-void
.end method

.method private areDurationsCompatible(JJ)Z
    .locals 2

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p1, v0

    if-eqz v0, :cond_1

    cmp-long p1, p1, p3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private canKeepMediaPeriodHolder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Z
    .locals 4

    .line 471
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object p2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private getFirstMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 6

    .line 527
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object p1

    return-object p1
.end method

.method private getFollowingMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 546
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 551
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v3

    iget-wide v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    add-long/2addr v3, v5

    sub-long v3, v3, p2

    .line 552
    iget-boolean v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    const/4 v8, -0x1

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    if-eqz v5, :cond_4

    .line 553
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v12, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v12, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v5, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v14

    .line 554
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->repeatMode:I

    const-wide p2, -0x7fffffffffffffffL    # -4.9E-324

    iget-boolean v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->shuffleModeEnabled:Z

    move-object/from16 v16, v5

    move/from16 v18, v6

    move/from16 v17, v12

    .line 555
    invoke-virtual/range {v13 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getNextPeriodIndex(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;IZ)I

    move-result v5

    if-ne v5, v8, :cond_0

    return-object v11

    .line 564
    :cond_0
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    const/4 v8, 0x1

    .line 565
    invoke-virtual {v6, v5, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v6

    iget v15, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 566
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->uid:Ljava/lang/Object;

    .line 567
    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    .line 568
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v2, v15, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v2

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->firstPeriodIndex:I

    if-ne v2, v5, :cond_3

    .line 573
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 579
    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v18

    .line 574
    invoke-virtual/range {v12 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJJ)Landroid/util/Pair;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v11

    .line 583
    :cond_1
    iget-object v6, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 584
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 585
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 586
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 587
    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    goto :goto_0

    .line 589
    :cond_2
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->nextWindowSequenceNumber:J

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    iput-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->nextWindowSequenceNumber:J

    :goto_0
    move-wide v7, v1

    move-object v1, v6

    move-wide v4, v7

    move-wide v2, v9

    move-wide/from16 v6, p2

    goto :goto_1

    :cond_3
    move-object v1, v6

    move-wide v4, v7

    move-wide v2, v9

    move-wide v6, v2

    .line 597
    :goto_1
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolveMediaPeriodIdForAds(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v1

    move-wide v4, v2

    move-wide v2, v6

    .line 598
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v1

    return-object v1

    :cond_4
    const-wide p2, -0x7fffffffffffffffL    # -4.9E-324

    .line 601
    iget-object v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 602
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 603
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v5

    if-eqz v5, :cond_a

    .line 604
    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    .line 605
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdCountInAdGroup(I)I

    move-result v6

    if-ne v6, v8, :cond_5

    return-object v11

    .line 609
    :cond_5
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    .line 610
    invoke-virtual {v7, v5, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getNextAdIndexToPlay(II)I

    move-result v7

    if-ge v7, v6, :cond_7

    .line 613
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v3, v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->isAdAvailable(II)Z

    move-result v3

    if-nez v3, :cond_6

    return-object v11

    .line 615
    :cond_6
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    move v6, v5

    iget-wide v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    move-object v8, v3

    move v2, v6

    move v3, v7

    iget-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    move-object v1, v8

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForAd(Ljava/lang/Object;IIJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v1

    return-object v1

    .line 623
    :cond_7
    iget-wide v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    cmp-long v2, v5, p2

    if-nez v2, :cond_9

    .line 627
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v15, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 633
    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v18

    .line 628
    invoke-virtual/range {v12 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJJ)Landroid/util/Pair;

    move-result-object v2

    if-nez v2, :cond_8

    return-object v11

    .line 637
    :cond_8
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    :cond_9
    move-wide v2, v5

    .line 639
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    move-object v6, v4

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForContent(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v1

    return-object v1

    .line 644
    :cond_a
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-wide v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    invoke-virtual {v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupIndexForPositionUs(J)I

    move-result v3

    if-ne v3, v8, :cond_b

    .line 647
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    move-object v4, v3

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    move-object v6, v4

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForContent(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v1

    return-object v1

    .line 652
    :cond_b
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getFirstAdIndexToPlay(I)I

    move-result v4

    .line 653
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v5, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->isAdAvailable(II)Z

    move-result v5

    if-nez v5, :cond_c

    return-object v11

    .line 655
    :cond_c
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-wide v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    move-wide/from16 v20, v1

    move v2, v3

    move v3, v4

    move-object v1, v5

    move-wide v4, v6

    move-wide/from16 v6, v20

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForAd(Ljava/lang/Object;IIJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v1

    return-object v1
.end method

.method private getMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 8

    .line 666
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 667
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 668
    iget-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget p5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    invoke-virtual {p4, p5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->isAdAvailable(II)Z

    move-result p4

    if-nez p4, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 671
    :cond_0
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    iget-wide v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    move-object v0, p0

    move-wide v4, p2

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForAd(Ljava/lang/Object;IIJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object p1

    return-object p1

    .line 678
    :cond_1
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    move-object v0, p0

    move-wide v2, p4

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForContent(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object p1

    return-object p1
.end method

.method private getMediaPeriodInfoForAd(Ljava/lang/Object;IIJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 12

    .line 688
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-wide/from16 v4, p6

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;IIJ)V

    .line 690
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 692
    invoke-virtual {p1, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object p1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    .line 693
    invoke-virtual {p1, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdDurationUs(II)J

    move-result-wide v8

    .line 695
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getFirstAdIndexToPlay(I)I

    move-result p1

    if-ne p3, p1, :cond_0

    .line 696
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdResumePositionUs()J

    move-result-wide p1

    goto :goto_0

    :cond_0
    const-wide/16 p1, 0x0

    :goto_0
    move-wide v2, p1

    move-object v1, v0

    .line 698
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    move-wide/from16 v4, p4

    invoke-direct/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJJZZ)V

    return-object v0
.end method

.method private getMediaPeriodInfoForContent(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 13

    .line 710
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-wide v3, p2

    invoke-virtual {v0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupIndexAfterPositionUs(J)I

    move-result v0

    .line 711
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-wide/from16 v5, p4

    invoke-direct {v2, p1, v5, v6, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;JI)V

    .line 712
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->isLastInPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z

    move-result v11

    .line 713
    invoke-direct {p0, v2, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->isLastInTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Z)Z

    move-result v12

    const/4 p1, -0x1

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    if-eq v0, p1, :cond_0

    .line 716
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupTimeUs(I)J

    move-result-wide v0

    move-wide v7, v0

    goto :goto_0

    :cond_0
    move-wide v7, v5

    :goto_0
    cmp-long p1, v7, v5

    if-eqz p1, :cond_2

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long p1, v7, v0

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move-wide v9, v7

    goto :goto_2

    .line 720
    :cond_2
    :goto_1
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->durationUs:J

    move-wide v9, v0

    .line 722
    :goto_2
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v1 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJJZZ)V

    return-object v1
.end method

.method private isLastInPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z
    .locals 1

    .line 733
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-nez v0, :cond_0

    iget p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->nextAdGroupIndex:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private isLastInTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Z)Z
    .locals 7

    .line 737
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v2

    .line 738
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {p1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object p1

    iget p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 739
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object p1

    iget-boolean p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isDynamic:Z

    if-nez p1, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->repeatMode:I

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->shuffleModeEnabled:Z

    .line 740
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isLastPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;IZ)Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private resolveMediaPeriodIdForAds(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 7

    .line 405
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 406
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupIndexForPositionUs(J)I

    move-result v3

    const/4 v0, -0x1

    if-ne v3, v0, :cond_0

    .line 408
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupIndexAfterPositionUs(J)I

    move-result p2

    .line 409
    new-instance p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-direct {p3, p1, p4, p5, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;JI)V

    return-object p3

    .line 411
    :cond_0
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getFirstAdIndexToPlay(I)I

    move-result v4

    .line 412
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-object v2, p1

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;IIJ)V

    return-object v1
.end method

.method private resolvePeriodIndexToWindowSequenceNumber(Ljava/lang/Object;)J
    .locals 6

    .line 425
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 426
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    .line 427
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v1

    if-eq v1, v2, :cond_0

    .line 429
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v3, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v1

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    if-ne v1, v0, :cond_0

    .line 432
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodWindowSequenceNumber:J

    return-wide v0

    .line 436
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    :goto_0
    if-eqz v1, :cond_2

    .line 438
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 440
    iget-object p1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    return-wide v0

    .line 442
    :cond_1
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    goto :goto_0

    .line 444
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    :goto_1
    if-eqz v1, :cond_4

    .line 446
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v3

    if-eq v3, v2, :cond_3

    .line 448
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v4, v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v3

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    if-ne v3, v0, :cond_3

    .line 451
    iget-object p1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    return-wide v0

    .line 454
    :cond_3
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    goto :goto_1

    .line 457
    :cond_4
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->nextWindowSequenceNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->nextWindowSequenceNumber:J

    .line 458
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-nez v2, :cond_5

    .line 460
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    .line 461
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodWindowSequenceNumber:J

    :cond_5
    return-wide v0
.end method

.method private updateForPlaybackModeChange()Z
    .locals 8

    .line 487
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 491
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v2

    move v3, v2

    .line 493
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->repeatMode:I

    iget-boolean v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->shuffleModeEnabled:Z

    .line 494
    invoke-virtual/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getNextPeriodIndex(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;IZ)I

    move-result v3

    .line 496
    :goto_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-boolean v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    if-nez v2, :cond_1

    .line 498
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    goto :goto_1

    .line 501
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v2

    const/4 v4, -0x1

    if-eq v3, v4, :cond_4

    if-nez v2, :cond_2

    goto :goto_2

    .line 505
    :cond_2
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v4

    if-eq v4, v3, :cond_3

    goto :goto_2

    :cond_3
    move-object v0, v2

    goto :goto_0

    .line 514
    :cond_4
    :goto_2
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    move-result v2

    .line 517
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getUpdatedMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v3

    iput-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    xor-int/lit8 v0, v2, 0x1

    return v0
.end method


# virtual methods
.method public advancePlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 3

    .line 219
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 222
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-ne v0, v2, :cond_1

    .line 223
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 225
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->release()V

    .line 226
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    if-nez v0, :cond_2

    .line 228
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 229
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    .line 230
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodWindowSequenceNumber:J

    .line 232
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public advanceReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 1

    .line 206
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 207
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public clear(Z)V
    .locals 4

    .line 268
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 270
    iget-object p1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    .line 271
    iget-object p1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodWindowSequenceNumber:J

    .line 272
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    .line 273
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->release()V

    goto :goto_1

    :cond_1
    if-nez p1, :cond_2

    .line 275
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    .line 277
    :cond_2
    :goto_1
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 278
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 279
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    const/4 p1, 0x0

    .line 280
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    return-void
.end method

.method public enqueueNextMediaPeriodHolder([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 9

    .line 150
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-nez v0, :cond_1

    .line 151
    iget-object v0, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 152
    iget-wide v0, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    goto :goto_0

    .line 154
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    add-long/2addr v0, v2

    iget-wide v2, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    sub-long/2addr v0, v2

    :goto_0
    move-wide v2, v0

    .line 155
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)V

    .line 164
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-eqz v1, :cond_2

    .line 165
    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->setNext(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)V

    goto :goto_1

    .line 167
    :cond_2
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 168
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    :goto_1
    const/4 v1, 0x0

    .line 170
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    .line 171
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 172
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    return-object v0
.end method

.method public getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 1

    .line 182
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public getNextMediaPeriodInfo(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 1

    .line 125
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-nez v0, :cond_0

    .line 126
    invoke-direct {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getFirstMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object p1

    return-object p1

    .line 127
    :cond_0
    invoke-direct {p0, v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getFollowingMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object p1

    return-object p1
.end method

.method public getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 1

    .line 191
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public getReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 1

    .line 197
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public getUpdatedMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 12

    .line 356
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 357
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->isLastInPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z

    move-result v10

    .line 358
    invoke-direct {p0, v1, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->isLastInTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Z)Z

    move-result v11

    .line 359
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 361
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 362
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdDurationUs(II)J

    move-result-wide v2

    :goto_0
    move-wide v8, v2

    goto :goto_2

    .line 363
    :cond_0
    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v4

    if-eqz v0, :cond_2

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    const-wide/high16 v4, -0x8000000000000000L

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    goto :goto_1

    .line 365
    :cond_1
    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    goto :goto_0

    .line 364
    :cond_2
    :goto_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getDurationUs()J

    move-result-wide v2

    goto :goto_0

    .line 366
    :goto_2
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    iget-wide v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    invoke-direct/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJJZZ)V

    return-object v0
.end method

.method public isLoading(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)Z
    .locals 1

    .line 92
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public reevaluateBuffer(J)V
    .locals 1

    .line 101
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->reevaluateBuffer(J)V

    :cond_0
    return-void
.end method

.method public removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 245
    :goto_0
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 247
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 248
    :goto_1
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 249
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object p1

    .line 250
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-ne p1, v2, :cond_1

    .line 251
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move v0, v1

    .line 254
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->release()V

    .line 255
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    sub-int/2addr v2, v1

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    goto :goto_1

    .line 257
    :cond_2
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->setNext(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)V

    return v0
.end method

.method public resolveMediaPeriodIdForAds(Ljava/lang/Object;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 6

    .line 386
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolvePeriodIndexToWindowSequenceNumber(Ljava/lang/Object;)J

    move-result-wide v4

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    .line 387
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolveMediaPeriodIdForAds(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object p1

    return-object p1
.end method

.method public setTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    return-void
.end method

.method public shouldLoadNextMediaPeriod()Z
    .locals 4

    .line 108
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 110
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isFullyBuffered()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    const/16 v1, 0x64

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public updateQueuedPeriods(JJ)Z
    .locals 8

    .line 300
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    if-eqz v0, :cond_8

    .line 302
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    if-nez v1, :cond_0

    .line 310
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getUpdatedMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v1

    goto :goto_2

    .line 312
    :cond_0
    invoke-direct {p0, v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getFollowingMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v4

    if-nez v4, :cond_1

    .line 315
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    move-result p1

    :goto_1
    xor-int/2addr p1, v2

    return p1

    .line 317
    :cond_1
    invoke-direct {p0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->canKeepMediaPeriodHolder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 319
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    move-result p1

    goto :goto_1

    :cond_2
    move-object v1, v4

    .line 324
    :goto_2
    iget-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    invoke-virtual {v1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->copyWithContentPositionUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v4

    iput-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 326
    iget-wide v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    iget-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    invoke-direct {p0, v3, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->areDurationsCompatible(JJ)Z

    move-result v3

    if-nez v3, :cond_7

    .line 330
    iget-wide p1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, p1, v3

    if-nez p1, :cond_3

    const-wide p1, 0x7fffffffffffffffL

    goto :goto_3

    .line 332
    :cond_3
    iget-wide p1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toRendererTime(J)J

    move-result-wide p1

    .line 333
    :goto_3
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    const/4 v3, 0x0

    if-ne v0, v1, :cond_5

    const-wide/high16 v4, -0x8000000000000000L

    cmp-long v1, p3, v4

    if-eqz v1, :cond_4

    cmp-long p1, p3, p1

    if-ltz p1, :cond_5

    :cond_4
    move p1, v2

    goto :goto_4

    :cond_5
    move p1, v3

    .line 337
    :goto_4
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    move-result p2

    if-nez p2, :cond_6

    if-nez p1, :cond_6

    return v2

    :cond_6
    return v3

    .line 342
    :cond_7
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    goto :goto_0

    :cond_8
    return v2
.end method

.method public updateRepeatMode(I)Z
    .locals 0

    .line 77
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->repeatMode:I

    .line 78
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->updateForPlaybackModeChange()Z

    move-result p1

    return p1
.end method

.method public updateShuffleModeEnabled(Z)Z
    .locals 0

    .line 86
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->shuffleModeEnabled:Z

    .line 87
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->updateForPlaybackModeChange()Z

    move-result p1

    return p1
.end method
