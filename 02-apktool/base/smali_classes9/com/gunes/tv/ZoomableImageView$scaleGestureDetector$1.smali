.class public final Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "ZoomableImageView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ZoomableImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/gunes/tv/ZoomableImageView$scaleGestureDetector$1",
        "Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;",
        "onScale",
        "",
        "detector",
        "Landroid/view/ScaleGestureDetector;",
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
.field final synthetic this$0:Lcom/gunes/tv/ZoomableImageView;


# direct methods
.method constructor <init>(Lcom/gunes/tv/ZoomableImageView;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    .line 41
    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 4

    const-string v0, "detector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v0

    .line 44
    iget-object v1, p0, Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-virtual {v1}, Lcom/gunes/tv/ZoomableImageView;->getCurrentScale()F

    move-result v1

    mul-float/2addr v1, v0

    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-virtual {v0}, Lcom/gunes/tv/ZoomableImageView;->getMinScale()F

    move-result v0

    iget-object v2, p0, Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-virtual {v2}, Lcom/gunes/tv/ZoomableImageView;->getMaxScale()F

    move-result v2

    invoke-static {v1, v0, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 45
    iget-object v1, p0, Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-virtual {v1}, Lcom/gunes/tv/ZoomableImageView;->getCurrentScale()F

    move-result v1

    div-float v1, v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v1, v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 48
    :cond_0
    iget-object v2, p0, Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-static {v2}, Lcom/gunes/tv/ZoomableImageView;->access$getCurrentMatrix$p(Lcom/gunes/tv/ZoomableImageView;)Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    invoke-virtual {v2, v1, v1, v3, p1}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 49
    iget-object p1, p0, Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-static {p1, v0}, Lcom/gunes/tv/ZoomableImageView;->access$setCurrentScale$p(Lcom/gunes/tv/ZoomableImageView;F)V

    .line 50
    iget-object p1, p0, Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-static {p1}, Lcom/gunes/tv/ZoomableImageView;->access$checkAndApplyMatrix(Lcom/gunes/tv/ZoomableImageView;)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method
