.class public final Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "YouTubePlayerFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/YouTubePlayerFragment;->setupListeners(Landroid/view/View;)V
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
        "com/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1",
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
.field final synthetic $rootView:Landroid/view/View;

.field final synthetic this$0:Lcom/gunes/tv/YouTubePlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/YouTubePlayerFragment;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->$rootView:Landroid/view/View;

    .line 708
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 3

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 719
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->isMiniPlayerMode()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$isInPipMode$p(Lcom/gunes/tv/YouTubePlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 720
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->$rootView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 721
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    int-to-float v0, v0

    const v2, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v0

    cmpg-float v2, p1, v2

    if-gez v2, :cond_1

    .line 723
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/high16 v0, -0x3ee00000    # -10.0f

    invoke-static {p1, v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$seekRelative(Lcom/gunes/tv/YouTubePlayerFragment;F)V

    return v1

    :cond_1
    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v2

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    .line 726
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p1, v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$seekRelative(Lcom/gunes/tv/YouTubePlayerFragment;F)V

    return v1

    .line 729
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$togglePlayPause(Lcom/gunes/tv/YouTubePlayerFragment;)V

    return v1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 1

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 710
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->isMiniPlayerMode()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 711
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/YouTubePlayerFragment;->setMiniPlayerMode(Z)V

    goto :goto_0

    .line 712
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$isInPipMode$p(Lcom/gunes/tv/YouTubePlayerFragment;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 713
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$gestureDetector$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$toggleControls(Lcom/gunes/tv/YouTubePlayerFragment;)V

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
