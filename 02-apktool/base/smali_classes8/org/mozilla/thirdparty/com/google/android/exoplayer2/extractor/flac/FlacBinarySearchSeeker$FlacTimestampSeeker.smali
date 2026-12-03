.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;
.super Ljava/lang/Object;
.source "FlacBinarySearchSeeker.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FlacTimestampSeeker"
.end annotation


# instance fields
.field private final flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

.field private final frameStartMarker:I

.field private final sampleNumberHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;


# direct methods
.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;I)V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 70
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->frameStartMarker:I

    .line 71
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    invoke-direct {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->sampleNumberHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$1;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;I)V

    return-void
.end method

.method private findNextFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 117
    :goto_0
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v0

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v2

    const-wide/16 v4, 0x6

    sub-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->frameStartMarker:I

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->sampleNumberHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    .line 118
    invoke-static {p1, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkFrameHeaderFromPeek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 120
    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    goto :goto_0

    .line 123
    :cond_0
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v0

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v2

    sub-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    .line 124
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v0

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int v0, v0

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 125
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    return-wide v0

    .line 128
    :cond_1
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->sampleNumberHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;->sampleNumber:J

    return-wide v0
.end method


# virtual methods
.method public searchForTimestamp(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 77
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v0

    .line 80
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->findNextFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J

    move-result-wide v2

    .line 81
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v4

    .line 83
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minFrameSize:I

    const/4 v7, 0x6

    .line 84
    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 83
    invoke-interface {p1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 87
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;->findNextFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J

    move-result-wide v6

    .line 88
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v8

    cmp-long p1, v2, p2

    if-gtz p1, :cond_0

    cmp-long p1, v6, p2

    if-lez p1, :cond_0

    .line 92
    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->targetFoundResult(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;

    move-result-object p1

    return-object p1

    :cond_0
    cmp-long p1, v6, p2

    if-gtz p1, :cond_1

    .line 94
    invoke-static {v6, v7, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->underestimatedResult(JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;

    move-result-object p1

    return-object p1

    .line 97
    :cond_1
    invoke-static {v2, v3, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->overestimatedResult(JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;

    move-result-object p1

    return-object p1
.end method
