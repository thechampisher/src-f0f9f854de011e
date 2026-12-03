.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;
.super Ljava/lang/Object;
.source "Sniffer.java"


# static fields
.field private static final COMPATIBLE_BRANDS:[I

.field private static final SEARCH_LENGTH:I = 0x1000


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x1a

    .line 32
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->COMPATIBLE_BRANDS:[I

    return-void

    :array_0
    .array-data 4
        0x69736f6d
        0x69736f32
        0x69736f33
        0x69736f34
        0x69736f35
        0x69736f36
        0x61766331
        0x68766331
        0x68657631
        0x61763031
        0x6d703431
        0x6d703432
        0x33673261
        0x33673262
        0x33677236
        0x33677336
        0x33676536
        0x33676736
        0x4d345620    # 1.8909645E8f
        0x4d344120    # 1.8901043E8f
        0x66347620
        0x6b646469
        0x4d345650
        0x71742020
        0x4d534e56    # 2.215704E8f
        0x64627931
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isCompatibleBrand(I)Z
    .locals 6

    ushr-int/lit8 v0, p0, 0x8

    const v1, 0x336770

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    return v2

    .line 189
    :cond_0
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->COMPATIBLE_BRANDS:[I

    array-length v1, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_2

    aget v5, v0, v4

    if-ne v5, p0, :cond_1

    return v2

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method

.method public static sniffFragmented(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 73
    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->sniffInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z

    move-result p0

    return p0
.end method

.method private static sniffInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 92
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    const-wide/16 v6, 0x1000

    if-eqz v5, :cond_1

    cmp-long v8, v1, v6

    if-lez v8, :cond_0

    goto :goto_0

    :cond_0
    move-wide v6, v1

    :cond_1
    :goto_0
    long-to-int v6, v6

    .line 96
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v8, 0x40

    invoke-direct {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    const/4 v8, 0x0

    move v9, v8

    move v10, v9

    :goto_1
    if-ge v9, v6, :cond_10

    const/16 v12, 0x8

    .line 103
    invoke-virtual {v7, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 104
    iget-object v13, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {v0, v13, v8, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 105
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v13

    .line 106
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v15

    const-wide/16 v16, 0x1

    cmp-long v16, v13, v16

    if-nez v16, :cond_2

    .line 110
    iget-object v13, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {v0, v13, v12, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    const/16 v13, 0x10

    .line 111
    invoke-virtual {v7, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 112
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v16

    move v4, v8

    move/from16 v18, v9

    move v3, v13

    move-wide/from16 v13, v16

    goto :goto_2

    :cond_2
    const-wide/16 v16, 0x0

    cmp-long v16, v13, v16

    if-nez v16, :cond_3

    .line 115
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v16

    cmp-long v18, v16, v3

    if-eqz v18, :cond_3

    .line 117
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v13

    sub-long v16, v16, v13

    int-to-long v13, v12

    add-long v13, v16, v13

    :cond_3
    move v4, v8

    move/from16 v18, v9

    move v3, v12

    :goto_2
    int-to-long v8, v3

    cmp-long v19, v13, v8

    if-gez v19, :cond_4

    return v4

    :cond_4
    add-int v3, v18, v3

    move/from16 v18, v4

    const v4, 0x6d6f6f76

    if-ne v15, v4, :cond_6

    long-to-int v4, v13

    add-int/2addr v6, v4

    if-eqz v5, :cond_5

    int-to-long v8, v6

    cmp-long v4, v8, v1

    if-lez v4, :cond_5

    long-to-int v6, v1

    :cond_5
    move v9, v3

    move/from16 v8, v18

    const-wide/16 v3, -0x1

    goto :goto_1

    :cond_6
    const v4, 0x6d6f6f66

    if-eq v15, v4, :cond_f

    const v4, 0x6d766578

    if-ne v15, v4, :cond_7

    goto :goto_6

    :cond_7
    int-to-long v11, v3

    add-long/2addr v11, v13

    sub-long/2addr v11, v8

    move/from16 v20, v5

    int-to-long v4, v6

    cmp-long v4, v11, v4

    if-ltz v4, :cond_8

    goto :goto_7

    :cond_8
    sub-long/2addr v13, v8

    long-to-int v5, v13

    add-int v9, v3, v5

    const v3, 0x66747970

    if-ne v15, v3, :cond_d

    const/16 v4, 0x8

    if-ge v5, v4, :cond_9

    return v18

    .line 157
    :cond_9
    invoke-virtual {v7, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 158
    iget-object v3, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    move/from16 v4, v18

    invoke-interface {v0, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 159
    div-int/lit8 v5, v5, 0x4

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v5, :cond_c

    const/4 v8, 0x1

    if-ne v3, v8, :cond_a

    const/4 v8, 0x4

    .line 163
    invoke-virtual {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_4

    .line 164
    :cond_a
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v8

    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->isCompatibleBrand(I)Z

    move-result v8

    if-eqz v8, :cond_b

    const/4 v10, 0x1

    goto :goto_5

    :cond_b
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_c
    :goto_5
    if-nez v10, :cond_e

    const/4 v4, 0x0

    return v4

    :cond_d
    if-eqz v5, :cond_e

    .line 175
    invoke-interface {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    :cond_e
    move/from16 v5, v20

    const-wide/16 v3, -0x1

    const/4 v8, 0x0

    goto/16 :goto_1

    :cond_f
    :goto_6
    const/4 v0, 0x1

    goto :goto_8

    :cond_10
    :goto_7
    const/4 v0, 0x0

    :goto_8
    if-eqz v10, :cond_11

    move/from16 v1, p1

    if-ne v1, v0, :cond_11

    const/16 v19, 0x1

    return v19

    :cond_11
    const/4 v4, 0x0

    return v4
.end method

.method public static sniffUnfragmented(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 87
    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->sniffInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z

    move-result p0

    return p0
.end method
