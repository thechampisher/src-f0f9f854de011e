.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/SinglePeriodAdTimeline;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;
.source "SinglePeriodAdTimeline.java"


# instance fields
.field private final adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;)V
    .locals 3

    .line 38
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 39
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 40
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result p1

    if-ne p1, v2, :cond_1

    move v1, v2

    :cond_1
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 41
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/SinglePeriodAdTimeline;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    return-void
.end method


# virtual methods
.method public getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .locals 10

    .line 46
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/SinglePeriodAdTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 47
    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->id:Ljava/lang/Object;

    iget-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->uid:Ljava/lang/Object;

    iget v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    iget-wide v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->durationUs:J

    .line 52
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getPositionInWindowUs()J

    move-result-wide v7

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/SinglePeriodAdTimeline;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    move-object v1, p2

    .line 47
    invoke-virtual/range {v1 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->set(Ljava/lang/Object;Ljava/lang/Object;IJJLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    return-object v1
.end method

.method public getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 2

    .line 59
    invoke-super {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object p1

    .line 60
    iget-wide p2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p2, p2, v0

    if-nez p2, :cond_0

    .line 61
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/SinglePeriodAdTimeline;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-wide p2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    iput-wide p2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    :cond_0
    return-object p1
.end method
