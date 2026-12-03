.class Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;
.super Landroid/view/View$DragShadowBuilder;
.source "GeckoDragAndDrop.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoDragAndDrop;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DrawDragImage"
.end annotation


# instance fields
.field private final mBitmap:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Landroid/view/View$DragShadowBuilder;-><init>()V

    if-eqz p1, :cond_0

    .line 45
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-lez v0, :cond_0

    .line 46
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public onDrawShadow(Landroid/graphics/Canvas;)V
    .locals 3

    .line 63
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 64
    invoke-super {p0, p1}, Landroid/view/View$DragShadowBuilder;->onDrawShadow(Landroid/graphics/Canvas;)V

    return-void

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 67
    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 1

    .line 54
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 55
    invoke-super {p0, p1, p2}, Landroid/view/View$DragShadowBuilder;->onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V

    return-void

    .line 58
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Point;->set(II)V

    return-void
.end method
