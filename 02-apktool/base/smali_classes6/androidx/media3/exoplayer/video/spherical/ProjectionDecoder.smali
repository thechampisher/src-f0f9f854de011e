.class final Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;
.super Ljava/lang/Object;
.source "ProjectionDecoder.java"


# static fields
.field private static final LOG2:D

.field private static final MAX_COORDINATE_COUNT:I = 0x2710

.field private static final MAX_TRIANGLE_INDICES:I = 0x1f400

.field private static final MAX_VERTEX_COUNT:I = 0x7d00

.field private static final TYPE_DFL8:I = 0x64666c38

.field private static final TYPE_MESH:I = 0x6d657368

.field private static final TYPE_MSHP:I = 0x6d736870

.field private static final TYPE_PROJ:I = 0x70726f6a

.field private static final TYPE_RAW:I = 0x72617720

.field private static final TYPE_YTMP:I = 0x79746d70


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    .line 51
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    sput-wide v0, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->LOG2:D

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode([BI)Landroidx/media3/exoplayer/video/spherical/Projection;
    .locals 5

    .line 64
    new-instance v0, Landroidx/media3/common/util/ParsableByteArray;

    invoke-direct {v0, p0}, Landroidx/media3/common/util/ParsableByteArray;-><init>([B)V

    const/4 p0, 0x0

    .line 69
    :try_start_0
    invoke-static {v0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->isProj(Landroidx/media3/common/util/ParsableByteArray;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->parseProj(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->parseMshp(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v0, p0

    :goto_0
    if-nez v0, :cond_1

    return-object p0

    .line 76
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_3

    const/4 v4, 0x2

    if-eq v1, v4, :cond_2

    return-object p0

    .line 80
    :cond_2
    new-instance p0, Landroidx/media3/exoplayer/video/spherical/Projection;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;

    invoke-direct {p0, v1, v0, p1}, Landroidx/media3/exoplayer/video/spherical/Projection;-><init>(Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;I)V

    return-object p0

    .line 78
    :cond_3
    new-instance p0, Landroidx/media3/exoplayer/video/spherical/Projection;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;

    invoke-direct {p0, v0, p1}, Landroidx/media3/exoplayer/video/spherical/Projection;-><init>(Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;I)V

    return-object p0
.end method

.method private static decodeZigZag(I)I
    .locals 1

    shr-int/lit8 v0, p0, 0x1

    and-int/lit8 p0, p0, 0x1

    neg-int p0, p0

    xor-int/2addr p0, v0

    return p0
.end method

.method private static isProj(Landroidx/media3/common/util/ParsableByteArray;)Z
    .locals 2

    const/4 v0, 0x4

    .line 90
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 91
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v0

    const/4 v1, 0x0

    .line 92
    invoke-virtual {p0, v1}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    const p0, 0x70726f6a

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method private static parseMesh(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;
    .locals 21

    .line 171
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v0

    if-lez v0, :cond_f

    const/16 v2, 0x2710

    if-le v0, v2, :cond_0

    goto/16 :goto_9

    .line 175
    :cond_0
    new-array v2, v0, [F

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_1

    .line 177
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->readFloat()F

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 180
    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v4

    if-lez v4, :cond_e

    const/16 v5, 0x7d00

    if-le v4, v5, :cond_2

    goto/16 :goto_8

    :cond_2
    int-to-double v5, v0

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    mul-double/2addr v5, v7

    .line 185
    invoke-static {v5, v6}, Ljava/lang/Math;->log(D)D

    move-result-wide v5

    sget-wide v9, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->LOG2:D

    div-double/2addr v5, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    .line 187
    new-instance v6, Landroidx/media3/common/util/ParsableBitArray;

    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v9

    invoke-direct {v6, v9}, Landroidx/media3/common/util/ParsableBitArray;-><init>([B)V

    .line 188
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v9

    const/16 v10, 0x8

    mul-int/2addr v9, v10

    invoke-virtual {v6, v9}, Landroidx/media3/common/util/ParsableBitArray;->setPosition(I)V

    mul-int/lit8 v9, v4, 0x5

    .line 189
    new-array v9, v9, [F

    const/4 v11, 0x5

    .line 190
    new-array v12, v11, [I

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_1
    if-ge v13, v4, :cond_6

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v11, :cond_5

    .line 194
    aget v16, v12, v15

    .line 195
    invoke-virtual {v6, v5}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v17

    invoke-static/range {v17 .. v17}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->decodeZigZag(I)I

    move-result v17

    const/16 v18, 0x0

    add-int v1, v16, v17

    if-ge v1, v0, :cond_4

    if-gez v1, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit8 v16, v14, 0x1

    .line 199
    aget v17, v2, v1

    aput v17, v9, v14

    .line 200
    aput v1, v12, v15

    add-int/lit8 v15, v15, 0x1

    move/from16 v14, v16

    goto :goto_2

    :cond_4
    :goto_3
    return-object v18

    :cond_5
    const/16 v18, 0x0

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_6
    const/16 v18, 0x0

    .line 205
    invoke-virtual {v6}, Landroidx/media3/common/util/ParsableBitArray;->getPosition()I

    move-result v0

    add-int/lit8 v0, v0, 0x7

    and-int/lit8 v0, v0, -0x8

    invoke-virtual {v6, v0}, Landroidx/media3/common/util/ParsableBitArray;->setPosition(I)V

    const/16 v0, 0x20

    .line 207
    invoke-virtual {v6, v0}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v1

    if-gtz v1, :cond_7

    return-object v18

    .line 211
    :cond_7
    new-array v2, v1, [Landroidx/media3/exoplayer/video/spherical/Projection$SubMesh;

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v1, :cond_d

    .line 213
    invoke-virtual {v6, v10}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v11

    .line 214
    invoke-virtual {v6, v10}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v12

    .line 215
    invoke-virtual {v6, v0}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v13

    if-lez v13, :cond_c

    const v14, 0x1f400

    if-le v13, v14, :cond_8

    goto :goto_7

    :cond_8
    int-to-double v14, v4

    mul-double/2addr v14, v7

    .line 219
    invoke-static {v14, v15}, Ljava/lang/Math;->log(D)D

    move-result-wide v14

    sget-wide v16, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->LOG2:D

    div-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v14

    double-to-int v14, v14

    mul-int/lit8 v15, v13, 0x3

    .line 221
    new-array v15, v15, [F

    mul-int/lit8 v0, v13, 0x2

    .line 222
    new-array v0, v0, [F

    const/4 v3, 0x0

    const/16 v17, 0x0

    :goto_5
    if-ge v3, v13, :cond_b

    .line 224
    invoke-virtual {v6, v14}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v19

    invoke-static/range {v19 .. v19}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->decodeZigZag(I)I

    move-result v19

    add-int v7, v17, v19

    if-ltz v7, :cond_a

    if-lt v7, v4, :cond_9

    goto :goto_6

    :cond_9
    mul-int/lit8 v8, v3, 0x3

    mul-int/lit8 v17, v7, 0x5

    .line 228
    aget v19, v9, v17

    aput v19, v15, v8

    add-int/lit8 v19, v8, 0x1

    add-int/lit8 v20, v17, 0x1

    .line 229
    aget v20, v9, v20

    aput v20, v15, v19

    add-int/lit8 v8, v8, 0x2

    add-int/lit8 v19, v17, 0x2

    .line 230
    aget v19, v9, v19

    aput v19, v15, v8

    mul-int/lit8 v8, v3, 0x2

    add-int/lit8 v19, v17, 0x3

    .line 231
    aget v19, v9, v19

    aput v19, v0, v8

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v17, v17, 0x4

    .line 232
    aget v17, v9, v17

    aput v17, v0, v8

    add-int/lit8 v3, v3, 0x1

    move/from16 v17, v7

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    goto :goto_5

    :cond_a
    :goto_6
    return-object v18

    .line 234
    :cond_b
    new-instance v3, Landroidx/media3/exoplayer/video/spherical/Projection$SubMesh;

    invoke-direct {v3, v11, v15, v0, v12}, Landroidx/media3/exoplayer/video/spherical/Projection$SubMesh;-><init>(I[F[FI)V

    aput-object v3, v2, v5

    add-int/lit8 v5, v5, 0x1

    const/16 v0, 0x20

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    goto :goto_4

    :cond_c
    :goto_7
    return-object v18

    .line 236
    :cond_d
    new-instance v0, Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;

    invoke-direct {v0, v2}, Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;-><init>([Landroidx/media3/exoplayer/video/spherical/Projection$SubMesh;)V

    return-object v0

    :cond_e
    :goto_8
    const/16 v18, 0x0

    return-object v18

    :cond_f
    :goto_9
    const/16 v18, 0x0

    return-object v18
.end method

.method private static parseMshp(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/ParsableByteArray;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;",
            ">;"
        }
    .end annotation

    .line 120
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x7

    .line 124
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 125
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v0

    const v2, 0x64666c38

    if-ne v0, v2, :cond_2

    .line 127
    new-instance v0, Landroidx/media3/common/util/ParsableByteArray;

    invoke-direct {v0}, Landroidx/media3/common/util/ParsableByteArray;-><init>()V

    .line 128
    new-instance v2, Ljava/util/zip/Inflater;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 130
    :try_start_0
    invoke-static {p0, v0, v2}, Landroidx/media3/common/util/Util;->inflate(Landroidx/media3/common/util/ParsableByteArray;Landroidx/media3/common/util/ParsableByteArray;Ljava/util/zip/Inflater;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    .line 134
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->end()V

    return-object v1

    :cond_1
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->end()V

    move-object p0, v0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {v2}, Ljava/util/zip/Inflater;->end()V

    .line 135
    throw p0

    :cond_2
    const v2, 0x72617720

    if-eq v0, v2, :cond_3

    return-object v1

    .line 140
    :cond_3
    :goto_0
    invoke-static {p0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->parseRawMshpData(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method private static parseProj(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/ParsableByteArray;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;",
            ">;"
        }
    .end annotation

    const/16 v0, 0x8

    .line 98
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 99
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 100
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->limit()I

    move-result v1

    :goto_0
    const/4 v2, 0x0

    if-ge v0, v1, :cond_3

    .line 102
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v3

    add-int/2addr v3, v0

    if-le v3, v0, :cond_3

    if-le v3, v1, :cond_0

    goto :goto_2

    .line 106
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v0

    const v2, 0x79746d70

    if-eq v0, v2, :cond_2

    const v2, 0x6d736870

    if-ne v0, v2, :cond_1

    goto :goto_1

    .line 113
    :cond_1
    invoke-virtual {p0, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    move v0, v3

    goto :goto_0

    .line 109
    :cond_2
    :goto_1
    invoke-virtual {p0, v3}, Landroidx/media3/common/util/ParsableByteArray;->setLimit(I)V

    .line 110
    invoke-static {p0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->parseMshp(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_2
    return-object v2
.end method

.method private static parseRawMshpData(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/ParsableByteArray;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;",
            ">;"
        }
    .end annotation

    .line 146
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 147
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 148
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->limit()I

    move-result v2

    :goto_0
    if-ge v1, v2, :cond_4

    .line 150
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v3

    add-int/2addr v3, v1

    const/4 v4, 0x0

    if-le v3, v1, :cond_3

    if-le v3, v2, :cond_0

    goto :goto_1

    .line 154
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    const v5, 0x6d657368

    if-ne v1, v5, :cond_2

    .line 156
    invoke-static {p0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->parseMesh(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v4

    .line 160
    :cond_1
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    :cond_2
    invoke-virtual {p0, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    move v1, v3

    goto :goto_0

    :cond_3
    :goto_1
    return-object v4

    :cond_4
    return-object v0
.end method
