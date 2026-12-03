.class public final Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SmartSeekManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SmartSeekManager;->fadeOutOverlay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1",
        "Landroid/animation/AnimatorListenerAdapter;",
        "onAnimationEnd",
        "",
        "animation",
        "Landroid/animation/Animator;",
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
.field final synthetic $root:Landroid/view/View;

.field final synthetic this$0:Lcom/gunes/tv/SmartSeekManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SmartSeekManager;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    iput-object p2, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->$root:Landroid/view/View;

    .line 714
    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    const-string v0, "animation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 716
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1}, Lcom/gunes/tv/SmartSeekManager;->access$isOverlayHiding$p(Lcom/gunes/tv/SmartSeekManager;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 721
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->$root:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 722
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->$root:Landroid/view/View;

    const v1, 0x3b03126f    # 0.002f

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 723
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1}, Lcom/gunes/tv/SmartSeekManager;->access$getRewindContainer$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x8

    if-eqz p1, :cond_1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 724
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1}, Lcom/gunes/tv/SmartSeekManager;->access$getForwardContainer$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 725
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1}, Lcom/gunes/tv/SmartSeekManager;->access$getTotalInfoContainer$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 726
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1}, Lcom/gunes/tv/SmartSeekManager;->access$getTimelineContainer$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 727
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1}, Lcom/gunes/tv/SmartSeekManager;->access$getThumbnailContainer$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 728
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1}, Lcom/gunes/tv/SmartSeekManager;->access$getThumbnailPill$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 729
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1}, Lcom/gunes/tv/SmartSeekManager;->access$getThumbnailLoading$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/widget/ProgressBar;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 730
    :cond_7
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1}, Lcom/gunes/tv/SmartSeekManager;->access$getThumbnailDelta$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 731
    :cond_8
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1, v0}, Lcom/gunes/tv/SmartSeekManager;->access$setOverlayHiding$p(Lcom/gunes/tv/SmartSeekManager;Z)V

    .line 733
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1, v0}, Lcom/gunes/tv/SmartSeekManager;->access$setSeekDirection$p(Lcom/gunes/tv/SmartSeekManager;I)V

    .line 734
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    const-wide/16 v1, 0x0

    invoke-static {p1, v1, v2}, Lcom/gunes/tv/SmartSeekManager;->access$setAccumulatedSeekMs$p(Lcom/gunes/tv/SmartSeekManager;J)V

    .line 735
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1, v0}, Lcom/gunes/tv/SmartSeekManager;->access$setCurrentSeekStep$p(Lcom/gunes/tv/SmartSeekManager;I)V

    .line 736
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1, v0}, Lcom/gunes/tv/SmartSeekManager;->access$setTapCount$p(Lcom/gunes/tv/SmartSeekManager;I)V

    .line 737
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1, v1, v2}, Lcom/gunes/tv/SmartSeekManager;->access$setSessionStartPosition$p(Lcom/gunes/tv/SmartSeekManager;J)V

    .line 738
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1, v1, v2}, Lcom/gunes/tv/SmartSeekManager;->access$setCurrentTargetPosition$p(Lcom/gunes/tv/SmartSeekManager;J)V

    .line 739
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {p1, v0}, Lcom/gunes/tv/SmartSeekManager;->access$setSeekActive$p(Lcom/gunes/tv/SmartSeekManager;Z)V

    return-void
.end method
