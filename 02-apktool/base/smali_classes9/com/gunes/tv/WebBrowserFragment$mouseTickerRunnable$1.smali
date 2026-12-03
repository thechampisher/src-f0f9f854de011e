.class public final Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;
.super Ljava/lang/Object;
.source "WebBrowserFragment.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;-><init>()V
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
        "com/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1",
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
.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 473
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 475
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->isMouseModeActive$app_release()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 476
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$isUpPressed$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$isDownPressed$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$isLeftPressed$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$isRightPressed$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 477
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$setPressStartTime$p(Lcom/gunes/tv/WebBrowserFragment;J)V

    .line 478
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getMIN_MOUSE_SPEED$p(Lcom/gunes/tv/WebBrowserFragment;)F

    move-result v1

    invoke-static {v0, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$setMouseSpeed$p(Lcom/gunes/tv/WebBrowserFragment;F)V

    return-void

    .line 482
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getPressStartTime$p(Lcom/gunes/tv/WebBrowserFragment;)J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_2

    .line 483
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$setPressStartTime$p(Lcom/gunes/tv/WebBrowserFragment;J)V

    .line 485
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getPressStartTime$p(Lcom/gunes/tv/WebBrowserFragment;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 487
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    const-wide/16 v3, 0x8c

    cmp-long v5, v0, v3

    if-gez v5, :cond_3

    .line 488
    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getMIN_MOUSE_SPEED$p(Lcom/gunes/tv/WebBrowserFragment;)F

    move-result v0

    goto :goto_0

    :cond_3
    const-wide/16 v5, 0x1a4

    cmp-long v7, v0, v5

    const/high16 v8, 0x41000000    # 8.0f

    if-gez v7, :cond_4

    sub-long/2addr v0, v3

    long-to-float v0, v0

    const/high16 v1, 0x438c0000    # 280.0f

    div-float/2addr v0, v1

    .line 491
    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getMIN_MOUSE_SPEED$p(Lcom/gunes/tv/WebBrowserFragment;)F

    move-result v1

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getMIN_MOUSE_SPEED$p(Lcom/gunes/tv/WebBrowserFragment;)F

    move-result v3

    sub-float/2addr v8, v3

    mul-float/2addr v0, v8

    add-float/2addr v0, v1

    goto :goto_0

    :cond_4
    const-wide/16 v3, 0x384

    cmp-long v3, v0, v3

    if-gez v3, :cond_5

    sub-long/2addr v0, v5

    long-to-float v0, v0

    const/high16 v1, 0x43f00000    # 480.0f

    div-float/2addr v0, v1

    .line 495
    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getMAX_MOUSE_SPEED$p(Lcom/gunes/tv/WebBrowserFragment;)F

    move-result v1

    sub-float/2addr v1, v8

    mul-float/2addr v0, v1

    add-float/2addr v0, v8

    goto :goto_0

    .line 497
    :cond_5
    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getMAX_MOUSE_SPEED$p(Lcom/gunes/tv/WebBrowserFragment;)F

    move-result v0

    .line 487
    :goto_0
    invoke-static {v2, v0}, Lcom/gunes/tv/WebBrowserFragment;->access$setMouseSpeed$p(Lcom/gunes/tv/WebBrowserFragment;F)V

    .line 502
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$isUpPressed$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getMouseSpeed$p(Lcom/gunes/tv/WebBrowserFragment;)F

    move-result v0

    sub-float v0, v1, v0

    goto :goto_1

    :cond_6
    move v0, v1

    .line 503
    :goto_1
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$isDownPressed$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getMouseSpeed$p(Lcom/gunes/tv/WebBrowserFragment;)F

    move-result v2

    add-float/2addr v0, v2

    .line 504
    :cond_7
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$isLeftPressed$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getMouseSpeed$p(Lcom/gunes/tv/WebBrowserFragment;)F

    move-result v2

    sub-float v2, v1, v2

    goto :goto_2

    :cond_8
    move v2, v1

    .line 505
    :goto_2
    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$isRightPressed$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getMouseSpeed$p(Lcom/gunes/tv/WebBrowserFragment;)F

    move-result v3

    add-float/2addr v2, v3

    :cond_9
    cmpg-float v3, v2, v1

    if-nez v3, :cond_a

    goto :goto_3

    :cond_a
    cmpg-float v1, v0, v1

    if-nez v1, :cond_b

    goto :goto_3

    :cond_b
    const v1, 0x3f350481    # 0.7071f

    mul-float/2addr v2, v1

    mul-float/2addr v0, v1

    .line 512
    :goto_3
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1, v2, v0}, Lcom/gunes/tv/WebBrowserFragment;->access$updateCursorPosition(Lcom/gunes/tv/WebBrowserFragment;FF)V

    .line 513
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$mouseTickerRunnable$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getMouseTickerHandler$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
