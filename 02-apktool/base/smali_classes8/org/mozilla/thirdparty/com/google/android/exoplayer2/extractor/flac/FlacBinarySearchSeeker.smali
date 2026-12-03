.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;
.source "FlacBinarySearchSeeker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;IJJ)V
    .locals 16

    move-object/from16 v0, p1

    .line 50
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;)V

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;

    const/4 v3, 0x0

    move/from16 v4, p2

    invoke-direct {v2, v0, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$1;)V

    .line 52
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getDurationUs()J

    move-result-wide v3

    iget-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    .line 57
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getApproxBytesPerFrame()J

    move-result-wide v13

    const/4 v5, 0x6

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minFrameSize:I

    .line 58
    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v15

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-wide/from16 v9, p3

    move-wide/from16 v11, p5

    .line 49
    invoke-direct/range {v0 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekTimestampConverter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;JJJJJJI)V

    return-void
.end method
