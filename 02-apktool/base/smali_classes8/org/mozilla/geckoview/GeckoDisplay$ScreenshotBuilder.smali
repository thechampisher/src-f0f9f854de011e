.class public final Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
.super Ljava/lang/Object;
.source "GeckoDisplay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoDisplay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScreenshotBuilder"
.end annotation


# static fields
.field private static final ASPECT:I = 0x2

.field private static final FULL:I = 0x3

.field private static final NONE:I = 0x0

.field private static final RECYCLE:I = 0x4

.field private static final SCALE:I = 0x1


# instance fields
.field private mAspectPreservingWidth:I

.field private mOffsetX:I

.field private mOffsetY:I

.field private mOutHeight:I

.field private mOutWidth:I

.field private mRecycle:Landroid/graphics/Bitmap;

.field private mScale:F

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mSizeType:I

.field private mSrcHeight:I

.field private mSrcWidth:I


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 343
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 344
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    .line 345
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    return-void
.end method

.method private checkAndSetSizeType(I)V
    .locals 1

    .line 383
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    if-nez v0, :cond_0

    .line 386
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    return-void

    .line 384
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Size has already been set."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public aspectPreservingSize(I)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    const/4 v0, 0x2

    .line 400
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 401
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    return-object p0
.end method

.method public bitmap(Landroid/graphics/Bitmap;)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    const/4 v0, 0x4

    .line 447
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 448
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public capture()Lorg/mozilla/geckoview/GeckoResult;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 464
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 465
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isCompositorReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 466
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Compositor must be ready before pixels can be captured"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 470
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 472
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 474
    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    if-eqz v1, :cond_1

    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    if-nez v1, :cond_2

    .line 476
    :cond_1
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 477
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 478
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    .line 481
    :cond_2
    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    if-eqz v1, :cond_6

    const/4 v3, 0x1

    if-eq v1, v3, :cond_5

    const/4 v3, 0x2

    if-eq v1, v3, :cond_4

    const/4 v0, 0x4

    if-eq v1, v0, :cond_3

    goto :goto_0

    .line 497
    :cond_3
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 498
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    goto :goto_0

    .line 492
    :cond_4
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 493
    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    iput v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 494
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-double v3, v1

    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    int-to-double v5, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-double v0, v0

    div-double/2addr v5, v0

    mul-double/2addr v3, v5

    double-to-int v0, v3

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    goto :goto_0

    .line 487
    :cond_5
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 488
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget v3, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    mul-float/2addr v1, v3

    float-to-int v1, v1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 489
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    goto :goto_0

    .line 483
    :cond_6
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 484
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 503
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    if-nez v0, :cond_9

    .line 505
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 507
    instance-of v1, v0, Ljava/lang/NullPointerException;

    if-nez v1, :cond_8

    instance-of v1, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v1, :cond_7

    goto :goto_1

    .line 511
    :cond_7
    new-instance v1, Ljava/lang/Throwable;

    const-string v2, "Failed to create bitmap"

    invoke-direct {v1, v2, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 508
    :cond_8
    :goto_1
    new-instance v0, Ljava/lang/OutOfMemoryError;

    const-string v1, "Not enough memory to allocate for bitmap"

    invoke-direct {v0, v1}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    :cond_9
    :goto_2
    move-object v3, v0

    .line 517
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v4, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetX:I

    iget v5, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetY:I

    iget v6, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    iget v7, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    iget v8, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    iget v9, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    invoke-virtual/range {v1 .. v9}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->requestScreenPixels(Lorg/mozilla/geckoview/GeckoResult;Landroid/graphics/Bitmap;IIIIII)V

    return-object v2
.end method

.method public scale(F)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    const/4 v0, 0x1

    .line 416
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 417
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    return-object p0
.end method

.method public size(II)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    const/4 v0, 0x3

    .line 432
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 433
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 434
    iput p2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    return-object p0
.end method

.method public source(IIII)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 0

    .line 360
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetX:I

    .line 361
    iput p2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetY:I

    .line 362
    iput p3, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 363
    iput p4, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    return-object p0
.end method

.method public source(Landroid/graphics/Rect;)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 375
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetX:I

    .line 376
    iget v0, p1, Landroid/graphics/Rect;->top:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetY:I

    .line 377
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 378
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    return-object p0
.end method
