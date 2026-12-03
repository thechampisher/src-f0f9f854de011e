.class public final Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;
.super Ljava/lang/Object;
.source "YouTubePlayerFragment.kt"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/gunes/tv/YouTubePlayerFragment$setupListeners$15",
        "Landroid/widget/SeekBar$OnSeekBarChangeListener;",
        "onProgressChanged",
        "",
        "sb",
        "Landroid/widget/SeekBar;",
        "progress",
        "",
        "fromUser",
        "",
        "onStartTrackingTouch",
        "onStopTrackingTouch",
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
.field final synthetic this$0:Lcom/gunes/tv/YouTubePlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/YouTubePlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    .line 665
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    if-eqz p3, :cond_1

    .line 667
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getVideoDurationSeconds$p(Lcom/gunes/tv/YouTubePlayerFragment;)F

    move-result p1

    const/high16 p3, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p3

    if-lez p1, :cond_1

    int-to-float p1, p2

    const/high16 p2, 0x447a0000    # 1000.0f

    div-float/2addr p1, p2

    .line 668
    iget-object p2, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getVideoDurationSeconds$p(Lcom/gunes/tv/YouTubePlayerFragment;)F

    move-result p2

    mul-float/2addr p1, p2

    .line 669
    iget-object p2, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getTvCurrentTime$p(Lcom/gunes/tv/YouTubePlayerFragment;)Landroid/widget/TextView;

    move-result-object p2

    if-nez p2, :cond_0

    const-string/jumbo p2, "tvCurrentTime"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p2, 0x0

    :cond_0
    iget-object p3, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p3, p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$formatTimeSec(Lcom/gunes/tv/YouTubePlayerFragment;F)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 674
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$setUserSeeking$p(Lcom/gunes/tv/YouTubePlayerFragment;Z)V

    .line 675
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getMainHandler$p(Lcom/gunes/tv/YouTubePlayerFragment;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getHideControlsRunnable$p(Lcom/gunes/tv/YouTubePlayerFragment;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 679
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$setUserSeeking$p(Lcom/gunes/tv/YouTubePlayerFragment;Z)V

    .line 680
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getVideoDurationSeconds$p(Lcom/gunes/tv/YouTubePlayerFragment;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    if-eqz p1, :cond_0

    .line 681
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x447a0000    # 1000.0f

    div-float/2addr p1, v0

    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getVideoDurationSeconds$p(Lcom/gunes/tv/YouTubePlayerFragment;)F

    move-result v0

    mul-float/2addr p1, v0

    .line 682
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$seekToAbsolute(Lcom/gunes/tv/YouTubePlayerFragment;F)V

    .line 684
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$setupListeners$15;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$resetControlsTimer(Lcom/gunes/tv/YouTubePlayerFragment;)V

    return-void
.end method
