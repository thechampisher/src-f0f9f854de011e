.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
.super Ljava/lang/Object;
.source "MediaPeriodInfo.java"


# instance fields
.field public final contentPositionUs:J

.field public final durationUs:J

.field public final endPositionUs:J

.field public final id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

.field public final isFinal:Z

.field public final isLastInTimelinePeriod:Z

.field public final startPositionUs:J


# direct methods
.method constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJJZZ)V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 69
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    .line 70
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    .line 71
    iput-wide p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    .line 72
    iput-wide p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    .line 73
    iput-boolean p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    .line 74
    iput-boolean p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    return-void
.end method


# virtual methods
.method public copyWithContentPositionUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 13

    .line 99
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    return-object p0

    .line 101
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    iget-wide v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    iget-boolean v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    iget-boolean v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    move-wide v5, p1

    invoke-direct/range {v1 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJJZZ)V

    return-object v1
.end method

.method public copyWithStartPositionUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 13

    .line 82
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    return-object p0

    .line 84
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    iget-wide v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    iget-boolean v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    iget-boolean v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    move-wide v3, p1

    invoke-direct/range {v1 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJJZZ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 116
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 119
    :cond_1
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 120
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    iget-boolean v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    iget-boolean v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 126
    invoke-static {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public hashCode()I
    .locals 4

    .line 132
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->hashCode()I

    move-result v0

    const/16 v1, 0x20f

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 133
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    long-to-int v0, v2

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 134
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    long-to-int v0, v2

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 135
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    long-to-int v0, v2

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 136
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    long-to-int v0, v2

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 137
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 138
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    add-int/2addr v1, v0

    return v1
.end method
