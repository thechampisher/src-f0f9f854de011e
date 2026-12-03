.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;
.source "SubtitleOutputBuffer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;


# instance fields
.field private subsampleOffsetUs:J

.field private subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 73
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;->clear()V

    const/4 v0, 0x0

    .line 74
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    return-void
.end method

.method public getCues(J)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->subsampleOffsetUs:J

    sub-long/2addr p1, v1

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;->getCues(J)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getEventTime(I)J
    .locals 4

    .line 55
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;->getEventTime(I)J

    move-result-wide v0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->subsampleOffsetUs:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getEventTimeCount()I
    .locals 1

    .line 50
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;->getEventTimeCount()I

    move-result v0

    return v0
.end method

.method public getNextEventTimeIndex(J)I
    .locals 3

    .line 60
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->subsampleOffsetUs:J

    sub-long/2addr p1, v1

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;->getNextEventTimeIndex(J)I

    move-result p1

    return p1
.end method

.method public abstract release()V
.end method

.method public setContent(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;J)V
    .locals 0

    .line 42
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->timeUs:J

    .line 43
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    const-wide p1, 0x7fffffffffffffffL

    cmp-long p1, p4, p1

    if-nez p1, :cond_0

    .line 44
    iget-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->timeUs:J

    .line 45
    :cond_0
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->subsampleOffsetUs:J

    return-void
.end method
