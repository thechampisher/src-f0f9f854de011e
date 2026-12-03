.class public final Landroidx/media3/exoplayer/video/Av1ObuUtil;
.super Ljava/lang/Object;
.source "Av1ObuUtil.java"


# static fields
.field private static final expectedAv1Hdr10PlusPayloadPrefix:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    .line 30
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Landroidx/media3/exoplayer/video/Av1ObuUtil;->expectedAv1Hdr10PlusPayloadPrefix:[B

    return-void

    nop

    :array_0
    .array-data 1
        -0x4bt
        0x0t
        0x3ct
        0x0t
        0x1t
        0x4t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isHdr10PlusMetadata(Ljava/nio/ByteBuffer;)Z
    .locals 5

    .line 99
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    sget-object v1, Landroidx/media3/exoplayer/video/Av1ObuUtil;->expectedAv1Hdr10PlusPayloadPrefix:[B

    array-length v1, v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 102
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    move v1, v2

    .line 103
    :goto_0
    sget-object v3, Landroidx/media3/exoplayer/video/Av1ObuUtil;->expectedAv1Hdr10PlusPayloadPrefix:[B

    array-length v4, v3

    if-ge v1, v4, :cond_2

    add-int v4, v0, v1

    .line 104
    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    aget-byte v3, v3, v1

    if-eq v4, v3, :cond_1

    return v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static stripAllT35Metadata(Ljava/nio/ByteBuffer;)V
    .locals 1

    const/4 v0, 0x0

    .line 54
    invoke-static {p0, v0}, Landroidx/media3/exoplayer/video/Av1ObuUtil;->stripT35Metadata(Ljava/nio/ByteBuffer;Z)V

    return-void
.end method

.method public static stripNonHdr10PlusT35Metadata(Ljava/nio/ByteBuffer;)V
    .locals 1

    const/4 v0, 0x1

    .line 67
    invoke-static {p0, v0}, Landroidx/media3/exoplayer/video/Av1ObuUtil;->stripT35Metadata(Ljava/nio/ByteBuffer;Z)V

    return-void
.end method

.method private static stripT35Metadata(Ljava/nio/ByteBuffer;Z)V
    .locals 5

    .line 71
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Landroidx/media3/container/ObuParser;->split(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v0

    .line 72
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/container/ObuParser$Obu;

    .line 73
    iget v2, v1, Landroidx/media3/container/ObuParser$Obu;->type:I

    const/4 v3, 0x5

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 78
    :cond_1
    :try_start_0
    invoke-static {v1}, Landroidx/media3/container/ObuParser$Metadata;->parse(Landroidx/media3/container/ObuParser$Obu;)Landroidx/media3/container/ObuParser$Metadata;

    move-result-object v2
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    iget v3, v2, Landroidx/media3/container/ObuParser$Metadata;->type:I

    const/4 v4, 0x4

    if-eq v3, v4, :cond_2

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_3

    .line 87
    iget-object v2, v2, Landroidx/media3/container/ObuParser$Metadata;->payload:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Landroidx/media3/exoplayer/video/Av1ObuUtil;->isHdr10PlusMetadata(Ljava/nio/ByteBuffer;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 93
    :cond_3
    iget-object v1, v1, Landroidx/media3/container/ObuParser$Obu;->payload:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    const/16 v2, 0x1f

    invoke-virtual {p0, v1, v2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_4
    return-void
.end method
