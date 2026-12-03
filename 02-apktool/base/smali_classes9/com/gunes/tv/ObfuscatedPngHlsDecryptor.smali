.class public final Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;
.super Ljava/lang/Object;
.source "ObfuscatedPngHlsDecryptor.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nObfuscatedPngHlsDecryptor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ObfuscatedPngHlsDecryptor.kt\ncom/gunes/tv/ObfuscatedPngHlsDecryptor\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,491:1\n1011#2,2:492\n*S KotlinDebug\n*F\n+ 1 ObfuscatedPngHlsDecryptor.kt\ncom/gunes/tv/ObfuscatedPngHlsDecryptor\n*L\n219#1:492,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0017\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001&B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\t2\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u0007J\u000e\u0010\u0013\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\tJ\u0010\u0010\u0014\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\tJ\u0010\u0010\u0015\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\tJ*\u0010\u0016\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0017\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u0019\u001a\u00020\u00072\u0006\u0010\u001a\u001a\u00020\u0007H\u0002J \u0010\u001b\u001a\u00020\u00072\u0006\u0010\u001c\u001a\u00020\u00072\u0006\u0010\u001d\u001a\u00020\u00072\u0006\u0010\u001e\u001a\u00020\u0007H\u0002J\u0012\u0010\u001f\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\tH\u0002J\u0012\u0010 \u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\tH\u0002J\u0010\u0010!\u001a\u00020\u00072\u0006\u0010\u0011\u001a\u00020\tH\u0002J\u0012\u0010\"\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\tH\u0002J \u0010#\u001a\u00020\t2\u0006\u0010$\u001a\u00020\t2\u0006\u0010\u0012\u001a\u00020\u00072\u0006\u0010%\u001a\u00020\u0007H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\'"
    }
    d2 = {
        "Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "XORSHIFT32_SEED",
        "",
        "PNG_SIGNATURE",
        "",
        "TIKTIKPX_MAGIC",
        "CHUNK_TYPE_IHDR",
        "CHUNK_TYPE_IDAT",
        "CHUNK_TYPE_PRIV",
        "CHUNK_TYPE_IEND",
        "isPngSignature",
        "",
        "data",
        "offset",
        "isWebpSignature",
        "tryDecryptMediaSegment",
        "tryDecryptPngSegment",
        "unwrapPngPixels",
        "raw",
        "width",
        "height",
        "colorType",
        "paeth",
        "a",
        "b",
        "c",
        "inflateZlib",
        "decompressGzip",
        "findGzipMagic",
        "tryDecryptWebpSegment",
        "decryptXorshift32",
        "source",
        "length",
        "DecryptedChunk",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field private static final CHUNK_TYPE_IDAT:I = 0x49444154

.field private static final CHUNK_TYPE_IEND:I = 0x49454e44

.field private static final CHUNK_TYPE_IHDR:I = 0x49484452

.field private static final CHUNK_TYPE_PRIV:I = 0x70724976

.field public static final INSTANCE:Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;

.field private static final PNG_SIGNATURE:[B

.field private static final TAG:Ljava/lang/String; = "PngHlsDecryptor"

.field private static final TIKTIKPX_MAGIC:[B

.field private static final XORSHIFT32_SEED:I = -0x21524111


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;

    invoke-direct {v0}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;-><init>()V

    sput-object v0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->INSTANCE:Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;

    const/16 v0, 0x8

    .line 36
    new-array v1, v0, [B

    fill-array-data v1, :array_0

    .line 28
    sput-object v1, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->PNG_SIGNATURE:[B

    .line 47
    new-array v1, v0, [B

    fill-array-data v1, :array_1

    .line 39
    sput-object v1, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->TIKTIKPX_MAGIC:[B

    sput v0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->$stable:I

    return-void

    :array_0
    .array-data 1
        -0x77t
        0x50t
        0x4et
        0x47t
        0xdt
        0xat
        0x1at
        0xat
    .end array-data

    :array_1
    .array-data 1
        0x54t
        0x49t
        0x4bt
        0x54t
        0x49t
        0x4bt
        0x50t
        0x58t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final decompressGzip([B)[B
    .locals 3

    const/4 v0, 0x0

    .line 428
    :try_start_0
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v2, Ljava/io/InputStream;

    invoke-direct {v1, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v1, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object p1, v1

    check-cast p1, Ljava/util/zip/GZIPInputStream;

    .line 429
    check-cast p1, Ljava/io/InputStream;

    invoke-static {p1}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 428
    :try_start_2
    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-static {v1, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-object v0
.end method

.method private final decryptXorshift32([BII)[B
    .locals 5

    .line 478
    new-array v0, p3, [B

    const v1, -0x21524111

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p3, :cond_0

    shl-int/lit8 v3, v1, 0xd

    xor-int/2addr v1, v3

    ushr-int/lit8 v3, v1, 0x11

    xor-int/2addr v1, v3

    shl-int/lit8 v3, v1, 0x5

    xor-int/2addr v1, v3

    add-int v3, p2, v2

    .line 485
    aget-byte v3, p1, v3

    and-int/lit16 v4, v1, 0xff

    xor-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private final findGzipMagic([B)I
    .locals 4

    .line 437
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 438
    aget-byte v2, p1, v1

    const/16 v3, 0x1f

    if-ne v2, v3, :cond_0

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p1, v2

    const/16 v3, -0x75

    if-ne v2, v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private final inflateZlib([B)[B
    .locals 4

    .line 408
    :try_start_0
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    .line 409
    invoke-virtual {v0, p1}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 410
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x2

    invoke-direct {v1, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 p1, 0x4000

    .line 411
    new-array p1, p1, [B

    .line 412
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_1

    .line 413
    invoke-virtual {v0, p1}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    if-nez v2, :cond_0

    .line 415
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 417
    invoke-virtual {v1, p1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 419
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 420
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic isPngSignature$default(Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;[BIILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 58
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->isPngSignature([BI)Z

    move-result p0

    return p0
.end method

.method private final paeth(III)I
    .locals 3

    add-int v0, p1, p2

    sub-int/2addr v0, p3

    sub-int v1, v0, p1

    .line 400
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sub-int v2, v0, p2

    .line 401
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    sub-int/2addr v0, p3

    .line 402
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v1, v2, :cond_0

    if-gt v1, v0, :cond_0

    return p1

    :cond_0
    if-gt v2, v0, :cond_1

    return p2

    :cond_1
    return p3
.end method

.method private final tryDecryptWebpSegment([B)[B
    .locals 9

    .line 449
    array-length v0, p1

    const/4 v1, 0x0

    const/16 v2, 0x10

    if-ge v0, v2, :cond_0

    return-object v1

    .line 450
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->isWebpSignature([B)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    const/16 v0, 0xc

    :goto_0
    add-int/lit8 v3, v0, 0x8

    .line 453
    array-length v4, p1

    if-gt v3, v4, :cond_6

    new-instance v4, Ljava/lang/String;

    .line 454
    sget-object v5, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/4 v6, 0x4

    invoke-direct {v4, p1, v0, v6, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    add-int/lit8 v5, v0, 0x4

    .line 455
    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v6, v0, 0x5

    .line 456
    aget-byte v6, p1, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v5, v6

    add-int/lit8 v6, v0, 0x6

    .line 457
    aget-byte v6, p1, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v2

    or-int/2addr v5, v6

    add-int/lit8 v6, v0, 0x7

    .line 458
    aget-byte v6, p1, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x18

    or-int/2addr v5, v6

    if-ltz v5, :cond_6

    add-int v6, v3, v5

    .line 460
    array-length v7, p1

    if-le v6, v7, :cond_2

    goto :goto_1

    .line 461
    :cond_2
    const-string v7, "EXIF"

    const/4 v8, 0x1

    invoke-static {v4, v7, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_5

    const/16 v2, 0xbc

    if-lt v5, v2, :cond_4

    .line 462
    aget-byte v2, p1, v3

    const/16 v4, 0x47

    if-ne v2, v4, :cond_4

    const/16 v2, 0x178

    if-lt v5, v2, :cond_3

    add-int/lit16 v0, v0, 0xc4

    aget-byte v0, p1, v0

    if-ne v0, v4, :cond_4

    .line 463
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u2705 WebP EXIF segmenti MPEG-TS\'e d\u00f6n\u00fc\u015ft\u00fcr\u00fcld\u00fc ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " byte)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PngHlsDecryptor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    invoke-static {p1, v3, v6}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object p1

    return-object p1

    :cond_4
    return-object v1

    :cond_5
    and-int/lit8 v0, v5, 0x1

    add-int/2addr v5, v0

    add-int v0, v3, v5

    goto :goto_0

    :cond_6
    :goto_1
    return-object v1
.end method

.method private final unwrapPngPixels([BIII)[B
    .locals 25

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p3

    move/from16 v3, p4

    .line 285
    const-string v4, "PngHlsDecryptor"

    const/4 v5, 0x6

    const/4 v7, 0x3

    if-ne v3, v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    move v5, v7

    :goto_0
    mul-int v8, p2, v5

    mul-int v9, p2, v2

    mul-int/2addr v9, v7

    .line 288
    :try_start_0
    new-array v11, v9, [B

    .line 292
    new-array v12, v8, [B

    .line 293
    new-array v13, v8, [B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 p2, 0x0

    const/4 v10, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, -0x1

    :goto_1
    if-ge v10, v2, :cond_17

    .line 297
    :try_start_1
    array-length v7, v0

    if-ge v14, v7, :cond_17

    add-int/lit8 v7, v14, 0x1

    .line 298
    aget-byte v14, v0, v14

    and-int/lit16 v14, v14, 0xff

    add-int v15, v7, v8

    .line 299
    array-length v6, v0

    if-gt v15, v6, :cond_17

    if-eqz v14, :cond_b

    const/4 v6, 0x1

    if-eq v14, v6, :cond_9

    const/4 v6, 0x2

    if-eq v14, v6, :cond_8

    const/4 v6, 0x3

    if-eq v14, v6, :cond_6

    const/4 v6, 0x4

    if-eq v14, v6, :cond_3

    const/4 v6, 0x0

    .line 340
    invoke-static {v0, v7, v13, v6, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    move/from16 v24, v10

    :cond_2
    const/4 v2, 0x2

    const/4 v6, 0x0

    goto/16 :goto_a

    :cond_3
    const/4 v6, 0x0

    :goto_2
    if-ge v6, v8, :cond_1

    if-lt v6, v5, :cond_4

    sub-int v14, v6, v5

    .line 332
    aget-byte v14, v13, v14

    and-int/lit16 v14, v14, 0xff

    goto :goto_3

    :cond_4
    const/4 v14, 0x0

    .line 333
    :goto_3
    aget-byte v2, v12, v6

    and-int/lit16 v2, v2, 0xff

    if-lt v6, v5, :cond_5

    sub-int v22, v6, v5

    move/from16 v23, v6

    .line 334
    aget-byte v6, v12, v22

    and-int/lit16 v6, v6, 0xff

    goto :goto_4

    :cond_5
    move/from16 v23, v6

    const/4 v6, 0x0

    :goto_4
    add-int v22, v7, v23

    move/from16 v24, v10

    .line 335
    aget-byte v10, v0, v22

    and-int/lit16 v10, v10, 0xff

    .line 336
    invoke-direct {v1, v14, v2, v6}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->paeth(III)I

    move-result v2

    add-int/2addr v10, v2

    and-int/lit16 v2, v10, 0xff

    int-to-byte v2, v2

    aput-byte v2, v13, v23

    add-int/lit8 v6, v23, 0x1

    move/from16 v2, p3

    move/from16 v10, v24

    goto :goto_2

    :cond_6
    move/from16 v24, v10

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v8, :cond_2

    if-lt v2, v5, :cond_7

    sub-int v6, v2, v5

    .line 324
    aget-byte v6, v13, v6

    and-int/lit16 v6, v6, 0xff

    goto :goto_6

    :cond_7
    const/4 v6, 0x0

    .line 325
    :goto_6
    aget-byte v10, v12, v2

    and-int/lit16 v10, v10, 0xff

    add-int v14, v7, v2

    .line 326
    aget-byte v14, v0, v14

    and-int/lit16 v14, v14, 0xff

    add-int/2addr v6, v10

    const/16 v21, 0x1

    shr-int/lit8 v6, v6, 0x1

    add-int/2addr v14, v6

    and-int/lit16 v6, v14, 0xff

    int-to-byte v6, v6

    .line 327
    aput-byte v6, v13, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_8
    move/from16 v24, v10

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v8, :cond_2

    .line 317
    aget-byte v6, v12, v2

    and-int/lit16 v6, v6, 0xff

    add-int v10, v7, v2

    .line 318
    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    add-int/2addr v10, v6

    and-int/lit16 v6, v10, 0xff

    int-to-byte v6, v6

    .line 319
    aput-byte v6, v13, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_9
    move/from16 v24, v10

    .line 306
    invoke-static {v5, v8}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v6, 0x0

    :goto_8
    if-ge v6, v2, :cond_a

    add-int v10, v7, v6

    .line 307
    aget-byte v10, v0, v10

    aput-byte v10, v13, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_a
    move v2, v5

    :goto_9
    if-ge v2, v8, :cond_2

    sub-int v6, v2, v5

    .line 310
    aget-byte v6, v13, v6

    and-int/lit16 v6, v6, 0xff

    add-int v10, v7, v2

    .line 311
    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    add-int/2addr v10, v6

    and-int/lit16 v6, v10, 0xff

    int-to-byte v6, v6

    .line 312
    aput-byte v6, v13, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_b
    move/from16 v24, v10

    const/4 v6, 0x0

    .line 303
    invoke-static {v0, v7, v13, v6, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v2, 0x2

    :goto_a
    if-ne v3, v2, :cond_c

    move/from16 v2, v17

    .line 346
    invoke-static {v13, v6, v11, v2, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v17, v2, v8

    move v7, v6

    move/from16 v2, v17

    const/4 v6, 0x4

    goto :goto_c

    :cond_c
    move/from16 v2, v17

    .line 349
    invoke-static {v6, v8}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v7

    check-cast v7, Lkotlin/ranges/IntProgression;

    const/4 v6, 0x4

    invoke-static {v7, v6}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v7

    invoke-virtual {v7}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v10

    invoke-virtual {v7}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v14

    invoke-virtual {v7}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v7

    if-lez v7, :cond_d

    if-le v10, v14, :cond_e

    :cond_d
    if-gez v7, :cond_10

    if-gt v14, v10, :cond_10

    :cond_e
    move/from16 v17, v2

    :goto_b
    add-int/lit8 v2, v17, 0x1

    .line 350
    aget-byte v20, v13, v10

    aput-byte v20, v11, v17

    add-int/lit8 v20, v17, 0x2

    add-int/lit8 v22, v10, 0x1

    .line 351
    aget-byte v22, v13, v22

    aput-byte v22, v11, v2

    add-int/lit8 v17, v17, 0x3

    add-int/lit8 v2, v10, 0x2

    .line 352
    aget-byte v2, v13, v2

    aput-byte v2, v11, v20

    if-eq v10, v14, :cond_f

    add-int/2addr v10, v7

    goto :goto_b

    :cond_f
    move/from16 v2, v17

    :cond_10
    const/4 v7, 0x0

    .line 355
    :goto_c
    invoke-static {v13, v7, v12, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v14, v18

    const/4 v7, -0x1

    if-ne v14, v7, :cond_15

    const/16 v10, 0xc

    if-lt v2, v10, :cond_15

    .line 360
    sget-object v10, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->TIKTIKPX_MAGIC:[B

    array-length v10, v10

    const/4 v14, 0x0

    :goto_d
    if-ge v14, v10, :cond_12

    .line 361
    aget-byte v6, v11, v14

    sget-object v16, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->TIKTIKPX_MAGIC:[B

    aget-byte v7, v16, v14

    if-eq v6, v7, :cond_11

    return-object p2

    :cond_11
    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x4

    const/4 v7, -0x1

    goto :goto_d

    :cond_12
    const/16 v6, 0x8

    .line 368
    aget-byte v7, v11, v6

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x18

    const/16 v10, 0x9

    .line 369
    aget-byte v10, v11, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x10

    or-int/2addr v7, v10

    const/16 v10, 0xa

    .line 370
    aget-byte v10, v11, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v6, v10, 0x8

    or-int/2addr v6, v7

    const/16 v7, 0xb

    .line 371
    aget-byte v7, v11, v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v6, v7

    if-lez v6, :cond_14

    add-int/lit8 v7, v6, 0xc

    if-le v7, v9, :cond_13

    goto :goto_e

    :cond_13
    move/from16 v18, v6

    goto :goto_f

    :cond_14
    :goto_e
    return-object p2

    :cond_15
    move/from16 v18, v14

    :goto_f
    if-lez v18, :cond_16

    add-int/lit8 v6, v18, 0xc

    if-lt v2, v6, :cond_16

    goto :goto_10

    :cond_16
    add-int/lit8 v10, v24, 0x1

    move/from16 v17, v2

    move v14, v15

    const/4 v7, 0x3

    move/from16 v2, p3

    goto/16 :goto_1

    :catch_0
    move-exception v0

    goto :goto_13

    :cond_17
    move/from16 v2, v17

    move/from16 v14, v18

    move/from16 v18, v14

    :goto_10
    if-lez v18, :cond_1c

    const/16 v10, 0xc

    add-int/lit8 v0, v18, 0xc

    if-ge v2, v0, :cond_18

    goto :goto_12

    .line 384
    :cond_18
    invoke-static {v11, v10, v0}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v0

    .line 385
    array-length v2, v0

    const/4 v6, 0x2

    if-lt v2, v6, :cond_1c

    const/16 v19, 0x0

    aget-byte v2, v0, v19

    const/16 v3, 0x1f

    if-ne v2, v3, :cond_1c

    const/16 v21, 0x1

    aget-byte v2, v0, v21

    const/16 v3, -0x75

    if-eq v2, v3, :cond_19

    goto :goto_12

    .line 387
    :cond_19
    invoke-direct {v1, v0}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->decompressGzip([B)[B

    move-result-object v0

    if-nez v0, :cond_1a

    return-object p2

    .line 388
    :cond_1a
    array-length v2, v0

    if-nez v2, :cond_1b

    move/from16 v6, v21

    goto :goto_11

    :cond_1b
    const/4 v6, 0x0

    :goto_11
    if-nez v6, :cond_1d

    const/16 v19, 0x0

    aget-byte v2, v0, v19

    const/16 v3, 0x47

    if-ne v2, v3, :cond_1d

    .line 389
    array-length v2, v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\u2705 TikTok CDN TIKTIKPX PNG segmenti ba\u015far\u0131yla \u00e7\u00f6z\u00fcld\u00fc ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " byte)"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :cond_1c
    :goto_12
    return-object p2

    :catch_1
    move-exception v0

    const/16 p2, 0x0

    .line 393
    :goto_13
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "unwrapPngPixels hatas\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1d
    return-object p2
.end method


# virtual methods
.method public final isPngSignature([BI)Z
    .locals 5

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    array-length v0, p1

    sub-int/2addr v0, p2

    sget-object v1, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->PNG_SIGNATURE:[B

    array-length v2, v1

    const/4 v3, 0x0

    if-ge v0, v2, :cond_0

    return v3

    .line 60
    :cond_0
    array-length v0, v1

    move v1, v3

    :goto_0
    if-ge v1, v0, :cond_2

    add-int v2, p2, v1

    .line 61
    aget-byte v2, p1, v2

    sget-object v4, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->PNG_SIGNATURE:[B

    aget-byte v4, v4, v1

    if-eq v2, v4, :cond_1

    return v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public final isWebpSignature([B)Z
    .locals 4

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    array-length v0, p1

    const/16 v1, 0xc

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 71
    :cond_0
    aget-byte v0, p1, v2

    const/16 v1, 0x52

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    aget-byte v1, p1, v0

    const/16 v3, 0x49

    if-ne v1, v3, :cond_1

    const/4 v1, 0x2

    .line 72
    aget-byte v1, p1, v1

    const/16 v3, 0x46

    if-ne v1, v3, :cond_1

    const/4 v1, 0x3

    aget-byte v1, p1, v1

    if-ne v1, v3, :cond_1

    const/16 v1, 0x8

    .line 73
    aget-byte v1, p1, v1

    const/16 v3, 0x57

    if-ne v1, v3, :cond_1

    const/16 v1, 0x9

    aget-byte v1, p1, v1

    const/16 v3, 0x45

    if-ne v1, v3, :cond_1

    const/16 v1, 0xa

    .line 74
    aget-byte v1, p1, v1

    const/16 v3, 0x42

    if-ne v1, v3, :cond_1

    const/16 v1, 0xb

    aget-byte p1, p1, v1

    const/16 v1, 0x50

    if-ne p1, v1, :cond_1

    return v0

    :cond_1
    return v2
.end method

.method public final tryDecryptMediaSegment([B)[B
    .locals 6

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 91
    :cond_0
    array-length v0, p1

    const/16 v2, 0x178

    const/4 v3, 0x0

    const/16 v4, 0xbc

    const/16 v5, 0x47

    if-lt v0, v4, :cond_2

    aget-byte v0, p1, v3

    if-ne v0, v5, :cond_2

    .line 92
    array-length v0, p1

    if-lt v0, v2, :cond_1

    aget-byte v0, p1, v4

    if-ne v0, v5, :cond_2

    :cond_1
    return-object p1

    :cond_2
    const/4 v0, 0x2

    .line 98
    invoke-static {p0, p1, v3, v0, v1}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->isPngSignature$default(Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;[BIILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 99
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->tryDecryptPngSegment([B)[B

    move-result-object v0

    if-eqz v0, :cond_3

    return-object v0

    .line 104
    :cond_3
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->isWebpSignature([B)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 105
    invoke-direct {p0, p1}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->tryDecryptWebpSegment([B)[B

    move-result-object v0

    if-eqz v0, :cond_4

    return-object v0

    .line 110
    :cond_4
    array-length v0, p1

    sub-int/2addr v0, v2

    const/16 v2, 0x200

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_0
    if-ge v3, v0, :cond_7

    .line 112
    aget-byte v2, p1, v3

    if-ne v2, v5, :cond_6

    add-int/lit16 v2, v3, 0xbc

    aget-byte v2, p1, v2

    if-ne v2, v5, :cond_6

    .line 113
    array-length v2, p1

    add-int/lit16 v4, v3, 0x178

    if-lt v2, v4, :cond_5

    aget-byte v2, p1, v4

    if-ne v2, v5, :cond_6

    .line 114
    :cond_5
    array-length v0, p1

    invoke-static {p1, v3, v0}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object p1

    return-object p1

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_7
    return-object v1
.end method

.method public final tryDecryptPngSegment([B)[B
    .locals 26

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "PngHlsDecryptor"

    const-string v3, "data"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    .line 127
    invoke-static {v1, v0, v3, v4, v5}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->isPngSignature$default(Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;[BIILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    return-object v5

    .line 133
    :cond_0
    :try_start_0
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 141
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move v10, v3

    move v11, v10

    move v12, v11

    move v13, v12

    move v14, v13

    move v15, v14

    move/from16 v16, v15

    const/16 v9, 0x8

    :goto_0
    move-object/from16 v17, v5

    add-int/lit8 v5, v9, 0x8

    move/from16 v18, v4

    .line 147
    :try_start_1
    array-length v4, v0

    const/16 v19, 0x8

    if-gt v5, v4, :cond_5

    .line 148
    aget-byte v4, v0, v9

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    add-int/lit8 v20, v9, 0x1

    move/from16 v21, v3

    .line 149
    aget-byte v3, v0, v20

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v3, v4

    add-int/lit8 v4, v9, 0x2

    .line 150
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v4, v9, 0x3

    .line 151
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    add-int/lit8 v4, v9, 0x4

    .line 153
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    add-int/lit8 v20, v9, 0x5

    const/16 v22, 0x1

    .line 154
    aget-byte v8, v0, v20

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x10

    or-int/2addr v4, v8

    add-int/lit8 v8, v9, 0x6

    .line 155
    aget-byte v8, v0, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x8

    or-int/2addr v4, v8

    add-int/lit8 v8, v9, 0x7

    .line 156
    aget-byte v8, v0, v8

    and-int/lit16 v8, v8, 0xff

    or-int/2addr v4, v8

    if-ltz v3, :cond_4

    add-int v8, v5, v3

    move/from16 v20, v4

    .line 159
    array-length v4, v0

    if-le v8, v4, :cond_1

    goto/16 :goto_3

    :cond_1
    const/4 v4, 0x4

    sparse-switch v20, :sswitch_data_0

    :cond_2
    move/from16 v23, v12

    goto/16 :goto_1

    :sswitch_0
    if-lt v3, v4, :cond_2

    .line 181
    invoke-direct {v1, v0, v5, v3}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->decryptXorshift32([BII)[B

    move-result-object v5

    .line 182
    aget-byte v9, v5, v21

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x18

    .line 183
    aget-byte v4, v5, v22

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v4, v9

    .line 184
    aget-byte v9, v5, v18

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v4, v9

    const/4 v9, 0x3

    .line 185
    aget-byte v9, v5, v9

    and-int/lit16 v9, v9, 0xff

    or-int/2addr v4, v9

    add-int/lit8 v3, v3, -0x4

    .line 188
    new-instance v9, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;

    move/from16 v23, v12

    const/4 v12, 0x4

    invoke-direct {v9, v4, v5, v12, v3}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;-><init>(I[BII)V

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v10, v3

    goto :goto_1

    :sswitch_1
    move/from16 v23, v12

    const/16 v4, 0xd

    if-lt v3, v4, :cond_3

    .line 166
    aget-byte v3, v0, v5

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    add-int/lit8 v4, v9, 0x9

    .line 167
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    add-int/lit8 v4, v9, 0xa

    .line 168
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v4, v9, 0xb

    .line 169
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    or-int v12, v3, v4

    add-int/lit8 v3, v9, 0xc

    .line 170
    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    add-int/lit8 v4, v9, 0xd

    .line 171
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    add-int/lit8 v4, v9, 0xe

    .line 172
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v4, v9, 0xf

    .line 173
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    or-int v13, v3, v4

    add-int/lit8 v3, v9, 0x10

    .line 174
    aget-byte v3, v0, v3

    and-int/lit16 v14, v3, 0xff

    add-int/lit8 v3, v9, 0x11

    .line 175
    aget-byte v3, v0, v3

    and-int/lit16 v15, v3, 0xff

    add-int/lit8 v9, v9, 0x14

    .line 176
    aget-byte v3, v0, v9

    and-int/lit16 v3, v3, 0xff

    move/from16 v16, v3

    goto :goto_2

    :sswitch_2
    move/from16 v20, v4

    move/from16 v23, v12

    add-int/lit8 v8, v8, 0x4

    move/from16 v3, v22

    goto :goto_5

    :sswitch_3
    move/from16 v23, v12

    .line 193
    invoke-static {v0, v5, v8}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v4

    .line 194
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    add-int/2addr v11, v3

    :cond_3
    :goto_1
    move/from16 v12, v23

    :goto_2
    add-int/lit8 v9, v8, 0x4

    move-object/from16 v5, v17

    move/from16 v4, v18

    move/from16 v3, v21

    goto/16 :goto_0

    :cond_4
    :goto_3
    move/from16 v23, v12

    goto :goto_4

    :cond_5
    move/from16 v21, v3

    move/from16 v23, v12

    const/16 v22, 0x1

    :goto_4
    const/4 v8, -0x1

    move/from16 v3, v21

    .line 208
    :goto_5
    const-string v4, " byte)"

    const/16 v5, 0x47

    if-eqz v3, :cond_7

    if-ltz v8, :cond_7

    :try_start_2
    array-length v3, v0

    if-ge v8, v3, :cond_7

    .line 209
    aget-byte v3, v0, v8

    if-ne v3, v5, :cond_7

    add-int/lit16 v3, v8, 0xbc

    .line 210
    array-length v9, v0

    if-ge v3, v9, :cond_6

    aget-byte v3, v0, v3

    if-ne v3, v5, :cond_7

    .line 211
    :cond_6
    array-length v3, v0

    sub-int/2addr v3, v8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\u2705 PNG IEND arkas\u0131ndan TS ak\u0131\u015f\u0131 \u00e7\u0131kar\u0131ld\u0131 ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    array-length v3, v0

    invoke-static {v0, v8, v3}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v0

    return-object v0

    .line 218
    :cond_7
    move-object v0, v6

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v3, "next(...)"

    const-string v8, "iterator(...)"

    if-nez v0, :cond_b

    if-lez v10, :cond_b

    .line 219
    :try_start_3
    move-object v0, v6

    check-cast v0, Ljava/util/List;

    .line 492
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    move/from16 v12, v22

    if-le v9, v12, :cond_8

    new-instance v9, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$tryDecryptPngSegment$$inlined$sortBy$1;

    invoke-direct {v9}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$tryDecryptPngSegment$$inlined$sortBy$1;-><init>()V

    check-cast v9, Ljava/util/Comparator;

    invoke-static {v0, v9}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    .line 220
    :cond_8
    new-array v0, v10, [B

    .line 222
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    invoke-static {v9, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move/from16 v12, v21

    :goto_6
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;

    move-object/from16 p1, v5

    .line 223
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->getPayload()[B

    move-result-object v5

    move-object/from16 v24, v6

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->getPayloadOffset()I

    move-result v6

    move-object/from16 v25, v7

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->getPayloadLength()I

    move-result v7

    invoke-static {v5, v6, v0, v12, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 224
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->getPayloadLength()I

    move-result v5

    add-int/2addr v12, v5

    move-object/from16 v6, v24

    move-object/from16 v7, v25

    const/16 v5, 0x47

    goto :goto_6

    :cond_9
    move-object/from16 v24, v6

    move-object/from16 v25, v7

    if-nez v10, :cond_a

    const/4 v5, 0x1

    goto :goto_7

    :cond_a
    move/from16 v5, v21

    :goto_7
    if-nez v5, :cond_c

    .line 227
    aget-byte v5, v0, v21

    const/16 v6, 0x47

    if-ne v5, v6, :cond_c

    .line 228
    invoke-virtual/range {v24 .. v24}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\u2705 prIv PNG segmenti MPEG-TS\'e d\u00f6n\u00fc\u015ft\u00fcr\u00fcld\u00fc ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " chunk, "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_b
    move-object/from16 v25, v7

    .line 234
    :cond_c
    move-object/from16 v7, v25

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    if-lez v11, :cond_15

    .line 235
    new-array v0, v11, [B

    .line 237
    invoke-virtual/range {v25 .. v25}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move/from16 v6, v21

    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, [B

    .line 238
    array-length v8, v7

    move/from16 v9, v21

    invoke-static {v7, v9, v0, v6, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 239
    array-length v7, v7

    add-int/2addr v6, v7

    const/16 v21, 0x0

    goto :goto_8

    .line 242
    :cond_d
    invoke-direct {v1, v0}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->inflateZlib([B)[B

    move-result-object v0

    if-eqz v0, :cond_15

    .line 243
    array-length v3, v0

    if-nez v3, :cond_e

    const/4 v9, 0x1

    goto :goto_9

    :cond_e
    const/4 v9, 0x0

    :goto_9
    if-nez v9, :cond_15

    if-lez v23, :cond_10

    if-lez v13, :cond_10

    move/from16 v3, v19

    if-ne v14, v3, :cond_10

    move/from16 v3, v18

    if-eq v15, v3, :cond_f

    const/4 v3, 0x6

    if-ne v15, v3, :cond_10

    :cond_f
    if-nez v16, :cond_10

    move/from16 v3, v23

    .line 246
    invoke-direct {v1, v0, v3, v13, v15}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->unwrapPngPixels([BIII)[B

    move-result-object v3

    if-eqz v3, :cond_10

    return-object v3

    .line 253
    :cond_10
    invoke-direct {v1, v0}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->findGzipMagic([B)I

    move-result v3

    if-ltz v3, :cond_12

    .line 255
    array-length v5, v0

    invoke-static {v0, v3, v5}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->decompressGzip([B)[B

    move-result-object v3

    if-eqz v3, :cond_12

    .line 256
    array-length v5, v3

    if-nez v5, :cond_11

    const/4 v8, 0x1

    goto :goto_a

    :cond_11
    const/4 v8, 0x0

    :goto_a
    if-nez v8, :cond_12

    const/16 v21, 0x0

    aget-byte v5, v3, v21

    const/16 v6, 0x47

    if-ne v5, v6, :cond_13

    .line 257
    array-length v0, v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\u2705 IDAT i\u00e7inden do\u011frudan GZIP TS \u00e7\u0131kar\u0131ld\u0131 ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    :cond_12
    const/16 v21, 0x0

    .line 263
    :cond_13
    array-length v3, v0

    const/16 v5, 0xbc

    if-lt v3, v5, :cond_15

    .line 264
    array-length v3, v0

    add-int/lit16 v3, v3, -0x178

    const/16 v5, 0x100

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    move/from16 v5, v21

    :goto_b
    if-ge v5, v3, :cond_15

    .line 265
    aget-byte v6, v0, v5

    const/16 v7, 0x47

    if-ne v6, v7, :cond_14

    add-int/lit16 v6, v5, 0xbc

    aget-byte v6, v0, v6

    if-ne v6, v7, :cond_14

    .line 266
    array-length v3, v0

    sub-int/2addr v3, v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "\u2705 IDAT i\u00e7inden do\u011frudan TS ak\u0131\u015f\u0131 \u00e7\u0131kar\u0131ld\u0131 ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    array-length v3, v0

    invoke-static {v0, v5, v3}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-object v0

    :cond_14
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    :cond_15
    return-object v17

    :catch_0
    move-exception v0

    goto :goto_c

    :catch_1
    move-exception v0

    move-object/from16 v17, v5

    .line 276
    :goto_c
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "PNG segment decrypt hatas\u0131: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v17

    nop

    :sswitch_data_0
    .sparse-switch
        0x49444154 -> :sswitch_3
        0x49454e44 -> :sswitch_2
        0x49484452 -> :sswitch_1
        0x70724976 -> :sswitch_0
    .end sparse-switch
.end method
