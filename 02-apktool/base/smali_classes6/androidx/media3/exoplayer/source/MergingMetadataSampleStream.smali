.class final Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;
.super Ljava/lang/Object;
.source "MergingMetadataSampleStream.java"

# interfaces
.implements Landroidx/media3/exoplayer/source/SampleStream;


# static fields
.field private static final DEFAULT_MAX_NUM_REORDER_SAMPLES:I = 0x10


# instance fields
.field private activeMetadata:[B

.field private lastMetadataPtsUs:J

.field private final maxCacheSize:I

.field private final metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

.field private final metadataCache:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "[B>;"
        }
    .end annotation
.end field

.field private final metadataFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

.field private final metadataSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

.field private metadataStreamEnded:Z

.field private metadataTrackInvalid:Z

.field private final videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;


# direct methods
.method constructor <init>(Landroidx/media3/exoplayer/source/SampleStream;Landroidx/media3/exoplayer/source/SampleStream;Landroidx/media3/common/Format;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    .line 78
    iput-object p2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    .line 79
    new-instance p1, Landroidx/media3/exoplayer/FormatHolder;

    invoke-direct {p1}, Landroidx/media3/exoplayer/FormatHolder;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    .line 80
    new-instance p1, Landroidx/media3/decoder/DecoderInputBuffer;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroidx/media3/decoder/DecoderInputBuffer;-><init>(I)V

    iput-object p1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    .line 81
    new-instance p1, Landroid/util/LongSparseArray;

    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    .line 82
    invoke-static {p3}, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->getMaxCacheSize(Landroidx/media3/common/Format;)I

    move-result p1

    iput p1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->maxCacheSize:I

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 83
    iput-wide p1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->lastMetadataPtsUs:J

    return-void
.end method

.method private static attachSupplementalData(Landroidx/media3/decoder/DecoderInputBuffer;[B)V
    .locals 1

    .line 239
    array-length v0, p1

    invoke-virtual {p0, v0}, Landroidx/media3/decoder/DecoderInputBuffer;->resetSupplementalData(I)V

    .line 240
    iget-object v0, p0, Landroidx/media3/decoder/DecoderInputBuffer;->supplementalData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/high16 p1, 0x10000000

    .line 241
    invoke-virtual {p0, p1}, Landroidx/media3/decoder/DecoderInputBuffer;->addFlag(I)V

    return-void
.end method

.method private evictCacheIfNeeded()V
    .locals 2

    .line 246
    :goto_0
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    iget v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->maxCacheSize:I

    if-le v0, v1, :cond_0

    .line 247
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/util/LongSparseArray;->removeAt(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private findActiveMetadata(J)[B
    .locals 3

    .line 225
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 226
    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v1, v0}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-gtz v1, :cond_0

    .line 227
    iget-object p1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {p1, v0}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_2

    .line 232
    iput-object p1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->activeMetadata:[B

    .line 234
    :cond_2
    iget-object p1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->activeMetadata:[B

    return-object p1
.end method

.method private static getMaxCacheSize(Landroidx/media3/common/Format;)I
    .locals 2

    .line 257
    iget v0, p0, Landroidx/media3/common/Format;->maxNumReorderSamples:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 258
    iget p0, p0, Landroidx/media3/common/Format;->maxNumReorderSamples:I

    add-int/lit8 p0, p0, 0x2

    return p0

    :cond_0
    const/16 p0, 0x12

    return p0
.end method

.method private populateMetadataCache(J)V
    .locals 10

    .line 155
    iget-boolean v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataStreamEnded:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 159
    :cond_0
    :goto_0
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->clear()V

    .line 161
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    iget-object v2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    const/4 v3, 0x0

    .line 162
    invoke-interface {v0, v1, v2, v3}, Landroidx/media3/exoplayer/source/SampleStream;->readData(Landroidx/media3/exoplayer/FormatHolder;Landroidx/media3/decoder/DecoderInputBuffer;I)I

    move-result v0

    const/4 v1, -0x3

    if-ne v0, v1, :cond_1

    goto/16 :goto_3

    :cond_1
    const/4 v1, -0x5

    if-ne v0, v1, :cond_2

    goto :goto_0

    .line 171
    :cond_2
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 172
    iput-boolean v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataStreamEnded:Z

    return-void

    .line 175
    :cond_3
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    iget-wide v4, v0, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    .line 177
    iget-wide v6, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->lastMetadataPtsUs:J

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v6, v8

    if-eqz v0, :cond_4

    cmp-long v0, v4, v6

    if-gez v0, :cond_4

    .line 178
    iput-boolean v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataTrackInvalid:Z

    .line 179
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->clear()V

    const/4 v0, 0x0

    .line 180
    iput-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->activeMetadata:[B

    .line 182
    :cond_4
    iput-wide v4, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->lastMetadataPtsUs:J

    .line 183
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    iget-object v0, v0, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    .line 184
    iget-boolean v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataTrackInvalid:Z

    if-nez v1, :cond_9

    if-eqz v0, :cond_9

    .line 185
    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v1}, Landroidx/media3/decoder/DecoderInputBuffer;->flip()V

    .line 186
    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    iget-object v1, v1, Landroidx/media3/exoplayer/FormatHolder;->format:Landroidx/media3/common/Format;

    if-eqz v1, :cond_5

    move v2, v3

    move v6, v2

    .line 189
    :goto_1
    iget-object v7, v1, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v2, v7, :cond_6

    .line 190
    iget-object v7, v1, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    array-length v7, v7

    add-int/2addr v6, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    move v6, v3

    .line 193
    :cond_6
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    add-int/2addr v6, v2

    new-array v2, v6, [B

    if-eqz v1, :cond_8

    move v6, v3

    move v7, v6

    .line 196
    :goto_2
    iget-object v8, v1, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_7

    .line 197
    iget-object v8, v1, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    .line 198
    array-length v9, v8

    invoke-static {v8, v3, v2, v7, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 199
    array-length v8, v8

    add-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_7
    move v3, v7

    .line 202
    :cond_8
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-virtual {v0, v2, v3, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 203
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v0, v4, v5, v2}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 204
    invoke-direct {p0}, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->evictCacheIfNeeded()V

    :cond_9
    cmp-long v0, v4, p1

    if-lez v0, :cond_0

    :goto_3
    return-void
.end method


# virtual methods
.method public getFlags()I
    .locals 1

    .line 134
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SampleStream;->getFlags()I

    move-result v0

    return v0
.end method

.method getMetadataStream()Landroidx/media3/exoplayer/source/SampleStream;
    .locals 1

    .line 93
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    return-object v0
.end method

.method getPrimaryStream()Landroidx/media3/exoplayer/source/SampleStream;
    .locals 1

    .line 88
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    return-object v0
.end method

.method public isReady()Z
    .locals 1

    .line 98
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SampleStream;->isReady()Z

    move-result v0

    return v0
.end method

.method public maybeThrowError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SampleStream;->maybeThrowError()V

    .line 104
    iget-boolean v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataTrackInvalid:Z

    if-nez v0, :cond_0

    .line 105
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SampleStream;->maybeThrowError()V

    :cond_0
    return-void
.end method

.method public readData(Landroidx/media3/exoplayer/FormatHolder;Landroidx/media3/decoder/DecoderInputBuffer;I)I
    .locals 2

    .line 112
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/exoplayer/source/SampleStream;->readData(Landroidx/media3/exoplayer/FormatHolder;Landroidx/media3/decoder/DecoderInputBuffer;I)I

    move-result p1

    const/4 v0, -0x4

    if-ne p1, v0, :cond_0

    .line 114
    invoke-virtual {p2}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v0

    if-nez v0, :cond_0

    and-int/lit8 v0, p3, 0x4

    if-nez v0, :cond_0

    and-int/lit8 p3, p3, 0x1

    if-nez p3, :cond_0

    iget-boolean p3, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataTrackInvalid:Z

    if-nez p3, :cond_0

    .line 118
    iget-wide v0, p2, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->populateMetadataCache(J)V

    .line 119
    iget-wide v0, p2, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->findActiveMetadata(J)[B

    move-result-object p3

    if-eqz p3, :cond_0

    .line 121
    invoke-static {p2, p3}, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->attachSupplementalData(Landroidx/media3/decoder/DecoderInputBuffer;[B)V

    :cond_0
    return p1
.end method

.method reset()V
    .locals 2

    .line 142
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->clear()V

    const/4 v0, 0x0

    .line 143
    iput-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->activeMetadata:[B

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 144
    iput-wide v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->lastMetadataPtsUs:J

    const/4 v0, 0x0

    .line 145
    iput-boolean v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataTrackInvalid:Z

    .line 146
    iput-boolean v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataStreamEnded:Z

    .line 147
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->clear()V

    return-void
.end method

.method public skipData(J)I
    .locals 1

    .line 129
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0, p1, p2}, Landroidx/media3/exoplayer/source/SampleStream;->skipData(J)I

    move-result p1

    return p1
.end method
