.class final Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;
.super Landroid/view/View;
.source "AmbilightCinemaController.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/AmbilightCinemaController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AmbilightGlowView"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Lcom/gunes/tv/AmbilightCinemaController;Landroid/content/Context;)V",
        "upscalePaint",
        "Landroid/graphics/Paint;",
        "dstRect",
        "Landroid/graphics/RectF;",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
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


# instance fields
.field private final dstRect:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/gunes/tv/AmbilightCinemaController;

.field private final upscalePaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Lcom/gunes/tv/AmbilightCinemaController;Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 380
    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 381
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x6

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->upscalePaint:Landroid/graphics/Paint;

    .line 382
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->dstRect:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 385
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 386
    invoke-virtual {p0}, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 387
    invoke-virtual {p0}, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_3

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_0

    goto :goto_1

    .line 389
    :cond_0
    iget-object v3, p0, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v3}, Lcom/gunes/tv/AmbilightCinemaController;->access$getGlowBitmap$p(Lcom/gunes/tv/AmbilightCinemaController;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 390
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 394
    :cond_1
    iget-object v4, p0, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->dstRect:Landroid/graphics/RectF;

    invoke-virtual {v4, v2, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 395
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->dstRect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->upscalePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v3, v2, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void

    .line 391
    :cond_2
    :goto_0
    const-string v0, "#04060A"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_3
    :goto_1
    return-void
.end method
