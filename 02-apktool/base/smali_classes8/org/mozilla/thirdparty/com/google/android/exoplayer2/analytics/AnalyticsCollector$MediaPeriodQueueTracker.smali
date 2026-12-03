.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;
.super Ljava/lang/Object;
.source "AnalyticsCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MediaPeriodQueueTracker"
.end annotation


# instance fields
.field private isSeeking:Z

.field private lastPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

.field private lastReportedPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

.field private final mediaPeriodIdToInfo:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mediaPeriodInfoQueue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

.field private readingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

.field private timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 687
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 688
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    .line 689
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodIdToInfo:Ljava/util/HashMap;

    .line 690
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 691
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;)Ljava/util/ArrayList;
    .locals 0

    .line 672
    iget-object p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    return-object p0
.end method

.method private updateMediaPeriodInfoToNewTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    .locals 2

    .line 849
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-object p1

    .line 854
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 855
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-direct {v1, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;I)V

    return-object v1
.end method


# virtual methods
.method public getLastReportedPlayingMediaPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    .locals 1

    .line 717
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastReportedPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    return-object v0
.end method

.method public getLoadingMediaPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    .locals 2

    .line 736
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 738
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    return-object v0
.end method

.method public getMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    .locals 1

    .line 744
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodIdToInfo:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    return-object p1
.end method

.method public getPlayingMediaPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    .locals 2

    .line 703
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->isSeeking:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 705
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getReadingMediaPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    .locals 1

    .line 726
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->readingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    return-object v0
.end method

.method public isSeeking()Z
    .locals 1

    .line 749
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->isSeeking:Z

    return v0
.end method

.method public onMediaPeriodCreated(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V
    .locals 6

    .line 807
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    .line 809
    :goto_0
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    if-eqz v1, :cond_1

    .line 812
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    goto :goto_1

    :cond_1
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    :goto_1
    if-eqz v1, :cond_2

    .line 813
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object p1

    iget p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    :cond_2
    invoke-direct {v4, p2, v5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;I)V

    .line 814
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 815
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodIdToInfo:Ljava/util/HashMap;

    invoke-virtual {p1, p2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 816
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    .line 817
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ne p1, v2, :cond_3

    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 818
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastReportedPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    :cond_3
    return-void
.end method

.method public onMediaPeriodReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z
    .locals 3

    .line 827
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodIdToInfo:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 832
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 833
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->readingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 834
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    :goto_0
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->readingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    .line 836
    :cond_2
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 837
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method public onPositionDiscontinuity(I)V
    .locals 0

    .line 776
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastReportedPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    return-void
.end method

.method public onReadingStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V
    .locals 1

    .line 844
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodIdToInfo:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->readingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    return-void
.end method

.method public onSeekProcessed()V
    .locals 1

    const/4 v0, 0x0

    .line 801
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->isSeeking:Z

    .line 802
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastReportedPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    return-void
.end method

.method public onSeekStarted()V
    .locals 1

    const/4 v0, 0x1

    .line 796
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->isSeeking:Z

    return-void
.end method

.method public onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 4

    const/4 v0, 0x0

    .line 781
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 782
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    .line 783
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    invoke-direct {p0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->updateMediaPeriodInfoToNewTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    move-result-object v1

    .line 784
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v2, v0, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 785
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodIdToInfo:Ljava/util/HashMap;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 787
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->readingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    if-eqz v0, :cond_1

    .line 788
    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->updateMediaPeriodInfoToNewTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->readingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    .line 790
    :cond_1
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 791
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->lastReportedPlayingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    return-void
.end method

.method public tryResolveWindowIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, v0

    .line 759
    :goto_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 760
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->mediaPeriodInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    .line 761
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    .line 762
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 763
    invoke-virtual {v5, v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v4

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    if-ne v4, p1, :cond_1

    if-eqz v2, :cond_0

    return-object v0

    :cond_0
    move-object v2, v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v2
.end method
