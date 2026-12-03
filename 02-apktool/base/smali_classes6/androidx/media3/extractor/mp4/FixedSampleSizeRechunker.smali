.class final Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker;
.super Ljava/lang/Object;
.source "FixedSampleSizeRechunker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;
    }
.end annotation


# static fields
.field private static final MAX_SAMPLE_SIZE:I = 0x2000


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static rechunk(I[J[IJ)Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;
    .locals 18

    move-object/from16 v0, p2

    const/16 v1, 0x2000

    .line 76
    div-int v1, v1, p0

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 80
    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_0
    if-ge v5, v3, :cond_0

    aget v7, v0, v5

    .line 81
    invoke-static {v7, v1}, Landroidx/media3/common/util/Util;->ceilDivide(II)I

    move-result v7

    add-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 84
    :cond_0
    new-array v8, v6, [J

    .line 85
    new-array v9, v6, [I

    .line 87
    new-array v11, v6, [J

    .line 88
    new-array v12, v6, [I

    move v3, v4

    move v5, v3

    move v6, v5

    move v10, v6

    .line 93
    :goto_1
    array-length v7, v0

    if-ge v4, v7, :cond_2

    .line 94
    aget v7, v0, v4

    .line 95
    aget-wide v13, p1, v4

    :goto_2
    if-lez v7, :cond_1

    .line 98
    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v15

    .line 100
    aput-wide v13, v8, v6

    move/from16 v16, v2

    mul-int v2, p0, v15

    .line 101
    aput v2, v9, v6

    add-int/2addr v5, v2

    .line 103
    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v10

    move v2, v1

    int-to-long v0, v3

    mul-long v0, v0, p3

    .line 104
    aput-wide v0, v11, v6

    .line 105
    aput v16, v12, v6

    .line 107
    aget v0, v9, v6

    int-to-long v0, v0

    add-long/2addr v13, v0

    add-int/2addr v3, v15

    sub-int/2addr v7, v15

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p2

    move v1, v2

    move/from16 v2, v16

    goto :goto_2

    :cond_1
    move/from16 v16, v2

    move v2, v1

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p2

    move/from16 v2, v16

    goto :goto_1

    :cond_2
    int-to-long v0, v3

    mul-long v13, p3, v0

    .line 116
    new-instance v7, Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;

    int-to-long v0, v5

    const/16 v17, 0x0

    move-wide v15, v0

    invoke-direct/range {v7 .. v17}, Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;-><init>([J[II[J[IJJLandroidx/media3/extractor/mp4/FixedSampleSizeRechunker$1;)V

    return-object v7
.end method
