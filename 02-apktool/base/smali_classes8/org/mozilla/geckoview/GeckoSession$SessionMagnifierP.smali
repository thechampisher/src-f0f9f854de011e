.class Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;
.super Ljava/lang/Object;
.source "GeckoSession.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SessionMagnifierP"
.end annotation


# instance fields
.field private final mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

.field private mMagnifier:Landroid/widget/Magnifier;

.field private mView:Landroid/view/View;

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/geckoview/GeckoSession-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 242
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 244
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    if-nez v0, :cond_0

    return-void

    .line 248
    :cond_0
    invoke-static {v0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/widget/Magnifier;)V

    const/4 v0, 0x0

    .line 249
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    return-void
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 199
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 201
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    return-object v0
.end method

.method public setView(Landroid/view/View;)V
    .locals 1

    .line 207
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 209
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    if-eqz v0, :cond_0

    .line 210
    invoke-static {v0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/widget/Magnifier;)V

    const/4 v0, 0x0

    .line 211
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 213
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    return-void
.end method

.method public show(Landroid/graphics/PointF;)V
    .locals 2

    .line 219
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 221
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    if-nez v0, :cond_1

    .line 225
    invoke-static {}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m$3()V

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    invoke-static {v0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/View;)Landroid/widget/Magnifier;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 228
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    instance-of v1, v0, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    if-eqz v1, :cond_2

    .line 229
    check-cast v0, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 230
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->getMagnifiableSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->setMagnifierSurface(Landroid/view/Surface;)V

    .line 232
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-static {v0, v1, p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/widget/Magnifier;FF)V

    .line 233
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    instance-of v0, p1, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    if-eqz v0, :cond_3

    .line 234
    check-cast p1, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    const/4 v0, 0x0

    .line 235
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->setMagnifierSurface(Landroid/view/Surface;)V

    :cond_3
    :goto_0
    return-void
.end method
