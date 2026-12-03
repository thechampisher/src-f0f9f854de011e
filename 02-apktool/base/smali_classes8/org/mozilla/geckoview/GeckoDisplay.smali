.class public Lorg/mozilla/geckoview/GeckoDisplay;
.super Ljava/lang/Object;
.source "GeckoDisplay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;,
        Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;,
        Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;
    }
.end annotation


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method protected constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    return-void
.end method

.method private static getKeyboardHeight(Landroidx/core/view/WindowInsetsCompat;)I
    .locals 2

    .line 535
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_2

    .line 536
    invoke-virtual {p0}, Landroidx/core/view/WindowInsetsCompat;->toWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 542
    :cond_0
    invoke-static {}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m()I

    move-result v1

    invoke-static {p0, v1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object v1

    invoke-static {v1}, Landroidx/activity/BackEventCompat$$ExternalSyntheticApiModelOutline0;->m$3(Landroid/graphics/Insets;)I

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 546
    :cond_1
    invoke-static {}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$2()I

    move-result v0

    invoke-static {p0, v0}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object p0

    invoke-static {p0}, Landroidx/activity/BackEventCompat$$ExternalSyntheticApiModelOutline0;->m$3(Landroid/graphics/Insets;)I

    move-result p0

    sub-int/2addr v1, p0

    return v1

    .line 549
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_3

    .line 550
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroidx/core/graphics/Insets;->bottom:I

    return p0

    .line 553
    :cond_3
    invoke-virtual {p0}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsets()Landroidx/core/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroidx/core/graphics/Insets;->bottom:I

    return p0
.end method


# virtual methods
.method public capturePixels()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 320
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoDisplay;->screenshot()Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->capture()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public safeAreaInsetsChanged(IIII)V
    .locals 1

    .line 245
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 247
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 248
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession;->onSafeAreaInsetsChanged(IIII)V

    :cond_0
    return-void
.end method

.method public screenOriginChanged(II)V
    .locals 1

    .line 227
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 229
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 230
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->onScreenOriginChanged(II)V

    :cond_0
    return-void
.end method

.method public screenshot()Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 2

    .line 531
    new-instance v0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    return-object v0
.end method

.method public setDynamicToolbarMaxHeight(I)V
    .locals 1

    .line 263
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 265
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 266
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setDynamicToolbarMaxHeight(I)V

    :cond_0
    return-void
.end method

.method public setVerticalClipping(I)V
    .locals 1

    .line 281
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 283
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFixedBottomOffset(I)V

    :cond_0
    return-void
.end method

.method public shouldPinOnScreen()Z
    .locals 1

    .line 300
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 301
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->shouldPinOnScreen()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public surfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V
    .locals 1

    .line 193
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 195
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 196
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    :cond_0
    return-void
.end method

.method public surfaceDestroyed()V
    .locals 1

    .line 209
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 211
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 212
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceDestroyed()V

    :cond_0
    return-void
.end method

.method public windowInsetsChanged(Landroidx/core/view/WindowInsetsCompat;)V
    .locals 1

    .line 563
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 565
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay;->getKeyboardHeight(Landroidx/core/view/WindowInsetsCompat;)I

    move-result p1

    .line 567
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 568
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->onKeyboardHeight(I)V

    :cond_0
    return-void
.end method
