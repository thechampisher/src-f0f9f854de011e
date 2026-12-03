.class public final Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;
.super Ljava/lang/Object;
.source "PlayerFragmentUI.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentUIKt;->initializeViews$startCountdown(Lcom/gunes/tv/PlayerFragment;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/os/Handler;ZLandroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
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
.field final synthetic $buttonView:Landroid/view/View;

.field final synthetic $count:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $isLocking:Z

.field final synthetic $lockHandler:Landroid/os/Handler;

.field final synthetic $this_initializeViews:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/PlayerFragment;Landroid/os/Handler;Landroid/view/View;Z)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$count:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$this_initializeViews:Lcom/gunes/tv/PlayerFragment;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$lockHandler:Landroid/os/Handler;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$buttonView:Landroid/view/View;

    iput-boolean p5, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$isLocking:Z

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 221
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$count:Lkotlin/jvm/internal/Ref$IntRef;

    iget v0, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$count:Lkotlin/jvm/internal/Ref$IntRef;

    add-int/lit8 v0, v0, -0x1

    iput v0, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 223
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$count:Lkotlin/jvm/internal/Ref$IntRef;

    iget v0, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-lez v0, :cond_1

    .line 225
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$this_initializeViews:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getTvLockCountdown$app_release()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$count:Lkotlin/jvm/internal/Ref$IntRef;

    iget v1, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$lockHandler:Landroid/os/Handler;

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 231
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$this_initializeViews:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getTvLockCountdown$app_release()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 233
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$buttonView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 235
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$this_initializeViews:Lcom/gunes/tv/PlayerFragment;

    iget-boolean v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$isLocking:Z

    invoke-virtual {v0, v1}, Lcom/gunes/tv/PlayerFragment;->setScreenLocked$app_release(Z)V

    .line 237
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$this_initializeViews:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateLockStateUI(Lcom/gunes/tv/PlayerFragment;)V

    .line 239
    iget-boolean v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$isLocking:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$this_initializeViews:Lcom/gunes/tv/PlayerFragment;

    sget v1, Lcom/gunes/tv/R$string;->player_screen_locked_toast:I

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$this_initializeViews:Lcom/gunes/tv/PlayerFragment;

    sget v1, Lcom/gunes/tv/R$string;->player_screen_unlocked_toast:I

    :goto_0
    invoke-virtual {v0, v1}, Lcom/gunes/tv/PlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 241
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$initializeViews$startCountdown$1;->$this_initializeViews:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
