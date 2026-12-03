.class public final Lcom/gunes/tv/SharedSegmentCachingDataSource;
.super Ljava/lang/Object;
.source "SharedPlaybackSegmentCache.kt"

# interfaces
.implements Landroidx/media3/datasource/DataSource;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0007\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0010\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001eH\u0016J\u0010\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\"H\u0016J \u0010#\u001a\u00020\n2\u0006\u0010$\u001a\u00020\u00082\u0006\u0010%\u001a\u00020\n2\u0006\u0010&\u001a\u00020\nH\u0016J\n\u0010\'\u001a\u0004\u0018\u00010\u0011H\u0016J\u001a\u0010(\u001a\u0014\u0012\u0004\u0012\u00020\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000e0\u000f0\rH\u0016J\u0008\u0010)\u001a\u00020\u001cH\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R \u0010\u000c\u001a\u0014\u0012\u0004\u0012\u00020\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000e0\u000f0\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006*"
    }
    d2 = {
        "Lcom/gunes/tv/SharedSegmentCachingDataSource;",
        "Landroidx/media3/datasource/DataSource;",
        "upstream",
        "isPreviewExtractor",
        "",
        "<init>",
        "(Landroidx/media3/datasource/DataSource;Z)V",
        "cachedBytes",
        "",
        "cachedReadOffset",
        "",
        "cachedBytesRemaining",
        "cachedResponseHeaders",
        "",
        "",
        "",
        "activeUri",
        "Landroid/net/Uri;",
        "captureBuffer",
        "Ljava/io/ByteArrayOutputStream;",
        "captureUrl",
        "captureOverflowed",
        "openedNetworkForPreview",
        "markedInFlightUrl",
        "upstreamBytesRead",
        "isRawMpegTsStream",
        "checkedStreamHeader",
        "addTransferListener",
        "",
        "transferListener",
        "Landroidx/media3/datasource/TransferListener;",
        "open",
        "",
        "dataSpec",
        "Landroidx/media3/datasource/DataSpec;",
        "read",
        "buffer",
        "offset",
        "length",
        "getUri",
        "getResponseHeaders",
        "close",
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
.field public static final $stable:I = 0x8


# instance fields
.field private activeUri:Landroid/net/Uri;

.field private cachedBytes:[B

.field private cachedBytesRemaining:I

.field private cachedReadOffset:I

.field private cachedResponseHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private captureBuffer:Ljava/io/ByteArrayOutputStream;

.field private captureOverflowed:Z

.field private captureUrl:Ljava/lang/String;

.field private checkedStreamHeader:Z

.field private final isPreviewExtractor:Z

.field private isRawMpegTsStream:Z

.field private markedInFlightUrl:Ljava/lang/String;

.field private openedNetworkForPreview:Z

.field private final upstream:Landroidx/media3/datasource/DataSource;

.field private upstreamBytesRead:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/media3/datasource/DataSource;Z)V
    .locals 1

    const-string/jumbo v0, "upstream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 371
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 373
    iput-object p1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    .line 374
    iput-boolean p2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->isPreviewExtractor:Z

    .line 380
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedResponseHeaders:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/media3/datasource/DataSource;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 372
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SharedSegmentCachingDataSource;-><init>(Landroidx/media3/datasource/DataSource;Z)V

    return-void
.end method


# virtual methods
.method public addTransferListener(Landroidx/media3/datasource/TransferListener;)V
    .locals 1

    const-string/jumbo v0, "transferListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 393
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0, p1}, Landroidx/media3/datasource/DataSource;->addTransferListener(Landroidx/media3/datasource/TransferListener;)V

    return-void
.end method

.method public close()V
    .locals 3

    .line 593
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->markedInFlightUrl:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 594
    sget-object v2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    .line 595
    iput-object v1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->markedInFlightUrl:Ljava/lang/String;

    .line 597
    :cond_0
    iget-boolean v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->openedNetworkForPreview:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 598
    iput-boolean v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->openedNetworkForPreview:Z

    .line 599
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->onPreviewNetworkFetchEnded()V

    .line 601
    :cond_1
    iput-object v1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureBuffer:Ljava/io/ByteArrayOutputStream;

    .line 602
    iput-object v1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureUrl:Ljava/lang/String;

    .line 603
    iput-boolean v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureOverflowed:Z

    .line 604
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytes:[B

    if-eqz v0, :cond_2

    .line 605
    iput-object v1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytes:[B

    .line 606
    iput v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedReadOffset:I

    .line 607
    iput v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytesRemaining:I

    .line 608
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedResponseHeaders:Ljava/util/Map;

    .line 609
    iput-object v1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->activeUri:Landroid/net/Uri;

    return-void

    .line 612
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->close()V

    return-void
.end method

.method public getResponseHeaders()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 582
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytes:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedResponseHeaders:Ljava/util/Map;

    return-object v0

    .line 583
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->getResponseHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "getResponseHeaders(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 584
    iget-boolean v1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->isRawMpegTsStream:Z

    if-eqz v1, :cond_1

    .line 585
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 586
    const-string/jumbo v1, "video/mp2t"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "Content-Type"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 577
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytes:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->activeUri:Landroid/net/Uri;

    return-object v0

    .line 578
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->getUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public open(Landroidx/media3/datasource/DataSpec;)J
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "dataSpec"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 397
    iget-object v2, v0, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 398
    iget-object v3, v0, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    iput-object v3, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->activeUri:Landroid/net/Uri;

    const/4 v3, 0x0

    .line 399
    iput-object v3, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytes:[B

    const/4 v4, 0x0

    .line 400
    iput v4, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedReadOffset:I

    .line 401
    iput v4, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytesRemaining:I

    .line 402
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedResponseHeaders:Ljava/util/Map;

    .line 403
    iput-object v3, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureBuffer:Ljava/io/ByteArrayOutputStream;

    .line 404
    iput-object v3, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureUrl:Ljava/lang/String;

    .line 405
    iput-boolean v4, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureOverflowed:Z

    .line 406
    iput-boolean v4, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->openedNetworkForPreview:Z

    .line 407
    iput-object v3, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->markedInFlightUrl:Ljava/lang/String;

    .line 408
    iput v4, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstreamBytesRead:I

    .line 409
    iput-boolean v4, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->isRawMpegTsStream:Z

    .line 410
    iput-boolean v4, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->checkedStreamHeader:Z

    .line 412
    iget-wide v5, v0, Landroidx/media3/datasource/DataSpec;->position:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    const/4 v6, 0x1

    if-ltz v5, :cond_0

    move v5, v6

    goto :goto_0

    :cond_0
    move v5, v4

    .line 413
    :goto_0
    sget-object v9, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v9, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->isCacheableRequest(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    if-eqz v5, :cond_1

    move v5, v6

    goto :goto_1

    :cond_1
    move v5, v4

    .line 414
    :goto_1
    sget-object v9, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v9, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->isLikelyPlaylistUrl(Ljava/lang/String;)Z

    move-result v9

    const-wide/16 v10, -0x1

    if-eqz v5, :cond_b

    .line 417
    sget-object v12, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v12, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->get(Ljava/lang/String;)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    move-result-object v12

    if-nez v12, :cond_5

    if-nez v9, :cond_3

    .line 418
    iget-boolean v12, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->isPreviewExtractor:Z

    if-eqz v12, :cond_2

    goto :goto_2

    :cond_2
    move-object v12, v3

    goto :goto_4

    .line 419
    :cond_3
    :goto_2
    sget-object v12, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    if-eqz v9, :cond_4

    const-wide/16 v13, 0x9c4

    goto :goto_3

    :cond_4
    const-wide/16 v13, 0x4b0

    :goto_3
    invoke-virtual {v12, v2, v13, v14}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->awaitInFlightOrGet(Ljava/lang/String;J)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    move-result-object v12

    :cond_5
    :goto_4
    if-eqz v12, :cond_b

    .line 425
    invoke-virtual {v12}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v13

    array-length v13, v13

    .line 426
    iget-wide v14, v0, Landroidx/media3/datasource/DataSpec;->position:J

    long-to-int v14, v14

    if-ltz v14, :cond_b

    if-ge v14, v13, :cond_b

    move-wide v15, v7

    .line 428
    iget-wide v7, v0, Landroidx/media3/datasource/DataSpec;->length:J

    cmp-long v7, v7, v10

    if-eqz v7, :cond_6

    .line 429
    iget-wide v7, v0, Landroidx/media3/datasource/DataSpec;->length:J

    long-to-int v7, v7

    sub-int/2addr v13, v14

    invoke-static {v7, v13}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v7

    goto :goto_5

    :cond_6
    sub-int v7, v13, v14

    :goto_5
    if-lez v7, :cond_c

    .line 434
    invoke-virtual {v12}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytes:[B

    .line 435
    iput v14, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedReadOffset:I

    .line 436
    iput v7, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytesRemaining:I

    .line 437
    invoke-virtual {v12}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v0

    array-length v0, v0

    const/16 v2, 0xbd

    if-lt v0, v2, :cond_7

    .line 438
    invoke-virtual {v12}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v0

    aget-byte v0, v0, v4

    const/16 v2, 0x47

    if-ne v0, v2, :cond_7

    .line 439
    invoke-virtual {v12}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v0

    const/16 v5, 0xbc

    aget-byte v0, v0, v5

    if-ne v0, v2, :cond_7

    move v4, v6

    .line 440
    :cond_7
    invoke-virtual {v12}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getContentType()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    if-eqz v4, :cond_9

    const-string/jumbo v3, "video/mp2t"

    goto :goto_6

    :cond_8
    move-object v3, v0

    :cond_9
    :goto_6
    if-eqz v3, :cond_a

    .line 442
    const-string v0, "Content-Type"

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    goto :goto_7

    .line 444
    :cond_a
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    .line 441
    :goto_7
    iput-object v0, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedResponseHeaders:Ljava/util/Map;

    int-to-long v2, v7

    return-wide v2

    :cond_b
    move-wide v15, v7

    .line 459
    :cond_c
    iget-boolean v7, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->isPreviewExtractor:Z

    if-nez v7, :cond_d

    .line 460
    sget-object v6, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v6}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->yieldIfPreviewFetchingFromNetwork()V

    goto :goto_9

    .line 462
    :cond_d
    iget-object v7, v0, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    invoke-virtual {v7}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_e

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "toLowerCase(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_8

    :cond_e
    move-object v7, v3

    .line 463
    :goto_8
    const-string v8, "http"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f

    const-string v8, "https"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10

    .line 464
    :cond_f
    iput-boolean v6, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->openedNetworkForPreview:Z

    .line 465
    sget-object v6, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v6}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->onPreviewNetworkFetchStarted()V

    :cond_10
    :goto_9
    if-eqz v5, :cond_11

    .line 469
    iget-wide v6, v0, Landroidx/media3/datasource/DataSpec;->position:J

    cmp-long v6, v6, v15

    if-nez v6, :cond_11

    iget-wide v6, v0, Landroidx/media3/datasource/DataSpec;->length:J

    cmp-long v6, v6, v10

    if-nez v6, :cond_11

    .line 470
    sget-object v6, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v6, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->beginInFlight(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_11

    .line 471
    iput-object v2, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->markedInFlightUrl:Ljava/lang/String;

    .line 476
    :cond_11
    :try_start_0
    iget-object v6, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v6, v0}, Landroidx/media3/datasource/DataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v5, :cond_14

    .line 490
    iget-wide v5, v0, Landroidx/media3/datasource/DataSpec;->position:J

    cmp-long v5, v5, v15

    if-nez v5, :cond_14

    iget-wide v5, v0, Landroidx/media3/datasource/DataSpec;->length:J

    cmp-long v5, v5, v10

    if-nez v5, :cond_14

    .line 491
    sget-object v5, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v5, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->get(Ljava/lang/String;)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    move-result-object v5

    if-nez v5, :cond_14

    cmp-long v5, v3, v10

    if-eqz v5, :cond_12

    const-wide/16 v5, 0x1

    cmp-long v5, v5, v3

    if-gtz v5, :cond_14

    const-wide/32 v5, 0xe00001

    cmp-long v5, v3, v5

    if-gez v5, :cond_14

    :cond_12
    cmp-long v5, v3, v15

    if-lez v5, :cond_13

    long-to-int v5, v3

    const/high16 v6, 0x40000

    .line 494
    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v5

    goto :goto_a

    :cond_13
    const/high16 v5, 0x10000

    .line 495
    :goto_a
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6, v5}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    iput-object v6, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureBuffer:Ljava/io/ByteArrayOutputStream;

    .line 496
    iput-object v2, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureUrl:Ljava/lang/String;

    .line 502
    :cond_14
    iget-boolean v2, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->isPreviewExtractor:Z

    if-eqz v2, :cond_15

    if-nez v9, :cond_15

    iget-wide v5, v0, Landroidx/media3/datasource/DataSpec;->length:J

    cmp-long v0, v5, v10

    if-nez v0, :cond_15

    return-wide v10

    :cond_15
    return-wide v3

    :catch_0
    move-exception v0

    .line 478
    iget-object v2, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->markedInFlightUrl:Ljava/lang/String;

    if-eqz v2, :cond_16

    .line 479
    sget-object v5, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v5, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    .line 480
    iput-object v3, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->markedInFlightUrl:Ljava/lang/String;

    .line 482
    :cond_16
    iget-boolean v2, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->openedNetworkForPreview:Z

    if-eqz v2, :cond_17

    .line 483
    iput-boolean v4, v1, Lcom/gunes/tv/SharedSegmentCachingDataSource;->openedNetworkForPreview:Z

    .line 484
    sget-object v2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->onPreviewNetworkFetchEnded()V

    .line 486
    :cond_17
    throw v0
.end method

.method public read([BII)I
    .locals 5

    const-string v0, "buffer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 510
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytes:[B

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    .line 512
    iget v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytesRemaining:I

    if-gtz v2, :cond_0

    return v1

    .line 513
    :cond_0
    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 514
    iget v1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedReadOffset:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 515
    iget p1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedReadOffset:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedReadOffset:I

    .line 516
    iget p1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytesRemaining:I

    sub-int/2addr p1, p3

    iput p1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->cachedBytesRemaining:I

    return p3

    .line 522
    :cond_1
    iget-boolean v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->isPreviewExtractor:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->isRawMpegTsStream:Z

    if-eqz v0, :cond_5

    .line 523
    iget v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstreamBytesRead:I

    const/high16 v3, 0x40000

    if-lt v0, v3, :cond_2

    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->isPreviewSeekActive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 524
    :cond_2
    iget v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstreamBytesRead:I

    const v3, 0x226c80

    if-lt v0, v3, :cond_5

    .line 527
    :cond_3
    iput-object v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureBuffer:Ljava/io/ByteArrayOutputStream;

    .line 528
    iput-object v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureUrl:Ljava/lang/String;

    .line 529
    iget-object p1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->markedInFlightUrl:Ljava/lang/String;

    if-eqz p1, :cond_4

    .line 530
    sget-object p2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {p2, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    .line 531
    iput-object v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->markedInFlightUrl:Ljava/lang/String;

    :cond_4
    return v1

    .line 537
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/datasource/DataSource;->read([BII)I

    move-result p3

    if-ne p3, v1, :cond_8

    .line 539
    iget-object p1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureBuffer:Ljava/io/ByteArrayOutputStream;

    .line 540
    iget-object p2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureUrl:Ljava/lang/String;

    if-eqz p1, :cond_7

    if-eqz p2, :cond_7

    .line 541
    iget-boolean v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureOverflowed:Z

    if-nez v0, :cond_7

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-lez v0, :cond_7

    .line 542
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 543
    iget-boolean v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->isRawMpegTsStream:Z

    if-eqz v0, :cond_6

    const-string/jumbo v0, "video/mp2t"

    goto :goto_0

    :cond_6
    move-object v0, v2

    .line 544
    :goto_0
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, p2, p1, v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putManifestOrResource(Ljava/lang/String;[BLjava/lang/String;)V

    .line 546
    :cond_7
    iput-object v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureBuffer:Ljava/io/ByteArrayOutputStream;

    .line 547
    iput-object v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureUrl:Ljava/lang/String;

    .line 548
    iget-object p1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->markedInFlightUrl:Ljava/lang/String;

    if-eqz p1, :cond_d

    .line 549
    sget-object p2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {p2, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    .line 550
    iput-object v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->markedInFlightUrl:Ljava/lang/String;

    return p3

    :cond_8
    if-lez p3, :cond_d

    .line 553
    iget-boolean v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->checkedStreamHeader:Z

    const/4 v1, 0x1

    if-nez v0, :cond_b

    .line 554
    iget v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstreamBytesRead:I

    if-nez v0, :cond_a

    if-lt p3, v1, :cond_a

    aget-byte v0, p1, p2

    const/16 v3, 0x47

    if-ne v0, v3, :cond_a

    const/16 v0, 0xbd

    if-lt p3, v0, :cond_9

    add-int/lit16 v0, p2, 0xbc

    .line 555
    aget-byte v0, p1, v0

    if-ne v0, v3, :cond_a

    .line 556
    :cond_9
    iput-boolean v1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->isRawMpegTsStream:Z

    .line 559
    :cond_a
    iput-boolean v1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->checkedStreamHeader:Z

    .line 561
    :cond_b
    iget v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstreamBytesRead:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->upstreamBytesRead:I

    .line 562
    iget-object v0, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureBuffer:Ljava/io/ByteArrayOutputStream;

    if-eqz v0, :cond_d

    .line 563
    iget-boolean v3, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureOverflowed:Z

    if-nez v3, :cond_d

    .line 564
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, p3

    const/high16 v4, 0xe00000

    if-gt v3, v4, :cond_c

    .line 565
    invoke-virtual {v0, p1, p2, p3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    return p3

    .line 567
    :cond_c
    iput-boolean v1, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureOverflowed:Z

    .line 568
    iput-object v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureBuffer:Ljava/io/ByteArrayOutputStream;

    .line 569
    iput-object v2, p0, Lcom/gunes/tv/SharedSegmentCachingDataSource;->captureUrl:Ljava/lang/String;

    :cond_d
    return p3
.end method
