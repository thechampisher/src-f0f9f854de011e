.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;
.super Ljava/lang/Object;
.source "HlsSampleStream.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;


# instance fields
.field private sampleQueueIndex:I

.field private final sampleStreamWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

.field private final trackGroupIndex:I


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;I)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleStreamWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 36
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->trackGroupIndex:I

    const/4 p1, -0x1

    .line 37
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    return-void
.end method

.method private hasValidSampleQueueIndex()Z
    .locals 2

    .line 93
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v1, -0x3

    if-eq v0, v1, :cond_0

    const/4 v1, -0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public bindSampleQueue()V
    .locals 2

    .line 41
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 42
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleStreamWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->trackGroupIndex:I

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->bindSampleQueueToSampleStream(I)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    return-void
.end method

.method public isReady()Z
    .locals 2

    .line 56
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    const/4 v1, -0x3

    if-eq v0, v1, :cond_1

    .line 57
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->hasValidSampleQueueIndex()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleStreamWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isReady(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public maybeThrowError()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    const/4 v1, -0x2

    if-eq v0, v1, :cond_2

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 66
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleStreamWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->maybeThrowError()V

    return-void

    :cond_0
    const/4 v1, -0x3

    if-eq v0, v1, :cond_1

    .line 68
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleStreamWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->maybeThrowError(I)V

    :cond_1
    return-void

    .line 63
    :cond_2
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/SampleQueueMappingException;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleStreamWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 64
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->trackGroupIndex:I

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/SampleQueueMappingException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I
    .locals 2

    .line 74
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    const/4 v1, -0x3

    if-ne v0, v1, :cond_0

    const/4 p1, 0x4

    .line 75
    invoke-virtual {p2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->addFlag(I)V

    const/4 p1, -0x4

    return p1

    .line 78
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->hasValidSampleQueueIndex()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 79
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleStreamWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    invoke-virtual {v0, v1, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->readData(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result p1

    return p1

    :cond_1
    return v1
.end method

.method public skipData(J)I
    .locals 2

    .line 85
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->hasValidSampleQueueIndex()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 86
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleStreamWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->skipData(IJ)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public unbindSampleQueue()V
    .locals 3

    .line 46
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 47
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleStreamWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->trackGroupIndex:I

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->unbindSampleQueue(I)V

    .line 48
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->sampleQueueIndex:I

    :cond_0
    return-void
.end method
