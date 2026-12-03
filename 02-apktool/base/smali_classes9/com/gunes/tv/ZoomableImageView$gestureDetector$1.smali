.class public final Lcom/gunes/tv/ZoomableImageView$gestureDetector$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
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
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "com/gunes/tv/ZoomableImageView$gestureDetector$1",
        "Landroid/view/GestureDetector$SimpleOnGestureListener;",
        "onSingleTapConfirmed",
        "",
        "e",
        "Landroid/view/MotionEvent;",
        "onDoubleTap",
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

    iput-object p1, p0, Lcom/gunes/tv/ZoomableImageView$gestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    .line 59
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 3

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView$gestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-virtual {v0}, Lcom/gunes/tv/ZoomableImageView;->getCurrentScale()F

    move-result v0

    const/high16 v1, 0x3fc00000    # 1.5f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView$gestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-virtual {v0}, Lcom/gunes/tv/ZoomableImageView;->getMinScale()F

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40400000    # 3.0f

    .line 67
    :goto_0
    iget-object v1, p0, Lcom/gunes/tv/ZoomableImageView$gestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v1, v0, v2, p1}, Lcom/gunes/tv/ZoomableImageView;->access$animateZoom(Lcom/gunes/tv/ZoomableImageView;FFF)V

    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 1

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    iget-object p1, p0, Lcom/gunes/tv/ZoomableImageView$gestureDetector$1;->this$0:Lcom/gunes/tv/ZoomableImageView;

    invoke-virtual {p1}, Lcom/gunes/tv/ZoomableImageView;->getOnSingleTapListener()Lkotlin/jvm/functions/Function0;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
