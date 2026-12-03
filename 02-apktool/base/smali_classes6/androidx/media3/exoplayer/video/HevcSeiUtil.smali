.class public final Landroidx/media3/exoplayer/video/HevcSeiUtil;
.super Ljava/lang/Object;
.source "HevcSeiUtil.java"


# static fields
.field private static final SEI_PAYLOAD_TYPE_ITU_T_T35:I = 0x4

.field static final SEI_PAYLOAD_TYPE_UNSPECIFIED:I = 0xfe


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static findNalUnit(Ljava/nio/ByteBuffer;II)I
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge p1, p2, :cond_2

    .line 153
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x2

    if-lt v1, v3, :cond_0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    sub-int/2addr p1, v3

    return p1

    :cond_0
    if-nez v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return p2
.end method

.method public static stripAllT35Metadata(Ljava/nio/ByteBuffer;)V
    .locals 12

    .line 42
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 43
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    sub-int v2, v1, v0

    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    goto/16 :goto_a

    :cond_0
    :goto_0
    if-ge v0, v1, :cond_13

    .line 51
    invoke-static {p0, v0, v1}, Landroidx/media3/exoplayer/video/HevcSeiUtil;->findNalUnit(Ljava/nio/ByteBuffer;II)I

    move-result v0

    if-ne v0, v1, :cond_1

    goto/16 :goto_a

    :cond_1
    add-int/lit8 v2, v0, 0x3

    if-lt v2, v1, :cond_2

    goto/16 :goto_a

    .line 60
    :cond_2
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    and-int/lit8 v4, v4, 0x7e

    shr-int/lit8 v4, v4, 0x1

    if-ltz v4, :cond_3

    const/16 v5, 0x1f

    if-gt v4, v5, :cond_3

    goto/16 :goto_a

    :cond_3
    const/16 v5, 0x27

    if-ne v4, v5, :cond_12

    add-int/lit8 v0, v0, 0x5

    .line 72
    invoke-static {p0, v0, v1}, Landroidx/media3/exoplayer/video/HevcSeiUtil;->findNalUnit(Ljava/nio/ByteBuffer;II)I

    move-result v2

    const/4 v4, 0x0

    move v5, v4

    :cond_4
    :goto_1
    if-ge v0, v2, :cond_12

    move v6, v4

    :goto_2
    const/4 v7, 0x2

    const/4 v8, 0x3

    const/16 v9, 0xff

    if-ge v0, v2, :cond_9

    .line 81
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v10

    and-int/2addr v10, v9

    if-ne v10, v8, :cond_5

    if-lt v5, v7, :cond_5

    add-int/lit8 v0, v0, 0x1

    move v5, v4

    goto :goto_2

    :cond_5
    if-nez v10, :cond_6

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_6
    move v5, v4

    :goto_3
    add-int/lit8 v11, v0, 0x1

    add-int/2addr v6, v10

    if-eq v10, v9, :cond_8

    if-ne v6, v3, :cond_7

    const/4 v6, -0x2

    .line 94
    invoke-virtual {p0, v0, v6}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    :cond_7
    move v0, v11

    goto :goto_4

    :cond_8
    move v0, v11

    goto :goto_2

    :cond_9
    :goto_4
    if-lt v0, v2, :cond_a

    goto :goto_9

    :cond_a
    move v6, v4

    :cond_b
    :goto_5
    if-ge v0, v2, :cond_e

    .line 107
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v10

    and-int/2addr v10, v9

    if-ne v10, v8, :cond_c

    if-lt v5, v7, :cond_c

    add-int/lit8 v0, v0, 0x1

    move v5, v4

    goto :goto_5

    :cond_c
    if-nez v10, :cond_d

    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    :cond_d
    move v5, v4

    :goto_6
    add-int/lit8 v0, v0, 0x1

    add-int/2addr v6, v10

    if-eq v10, v9, :cond_b

    :cond_e
    move v10, v4

    :goto_7
    if-ge v10, v6, :cond_4

    if-lt v0, v2, :cond_f

    goto :goto_1

    :cond_f
    add-int/lit8 v11, v0, 0x1

    .line 128
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/2addr v0, v9

    if-ne v0, v8, :cond_11

    if-lt v5, v7, :cond_11

    add-int/lit8 v10, v10, -0x1

    :cond_10
    move v5, v4

    goto :goto_8

    :cond_11
    if-nez v0, :cond_10

    add-int/lit8 v5, v5, 0x1

    :goto_8
    add-int/lit8 v10, v10, 0x1

    move v0, v11

    goto :goto_7

    :cond_12
    :goto_9
    move v0, v2

    goto/16 :goto_0

    :cond_13
    :goto_a
    return-void
.end method
