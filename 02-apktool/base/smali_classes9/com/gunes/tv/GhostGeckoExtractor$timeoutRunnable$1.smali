.class public final Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;
.super Ljava/lang/Object;
.source "GhostGeckoExtractor.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GhostGeckoExtractor;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;)V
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
        "com/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1",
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
.field final synthetic this$0:Lcom/gunes/tv/GhostGeckoExtractor;


# direct methods
.method constructor <init>(Lcom/gunes/tv/GhostGeckoExtractor;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    .line 573
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 575
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$isFinished$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 576
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getPendingChildIframeUrl$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/lang/String;

    move-result-object v0

    .line 577
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "GhostGeckoExtractor"

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getVisitedIframeUrls$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getIframeHopCount$p(Lcom/gunes/tv/GhostGeckoExtractor;)I

    move-result v1

    const/4 v4, 0x2

    if-ge v1, v4, :cond_2

    .line 578
    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getVisitedIframeUrls$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 579
    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getIframeHopCount$p(Lcom/gunes/tv/GhostGeckoExtractor;)I

    move-result v1

    iget-object v4, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    add-int/2addr v1, v3

    invoke-static {v4, v1}, Lcom/gunes/tv/GhostGeckoExtractor;->access$setIframeHopCount$p(Lcom/gunes/tv/GhostGeckoExtractor;I)V

    .line 580
    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcom/gunes/tv/GhostGeckoExtractor;->access$setPendingChildIframeUrl$p(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;)V

    .line 581
    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getIframeHopCount$p(Lcom/gunes/tv/GhostGeckoExtractor;)I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u23f1\ufe0f Ana sayfada s\u00fcre doldu, tespit edilen i\u00e7 player iframe\'ine do\u011frudan ge\u00e7iliyor ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/2): "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getPendingChildIframeHeaders$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/gunes/tv/GhostGeckoExtractor;->access$loadUrlInSession(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/util/Map;)V

    .line 583
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getMainHandler$p(Lcom/gunes/tv/GhostGeckoExtractor;)Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 584
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getMainHandler$p(Lcom/gunes/tv/GhostGeckoExtractor;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x3e80

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 588
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$isFinished$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 589
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getInitialTargetUrl$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getCurrentActiveUrl$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u23f1\ufe0f GhostGeckoExtractor zaman a\u015f\u0131m\u0131: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (aktif: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 590
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$cleanup(Lcom/gunes/tv/GhostGeckoExtractor;)V

    .line 591
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoExtractor$timeoutRunnable$1;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getOnResultCallback$p(Lcom/gunes/tv/GhostGeckoExtractor;)Lkotlin/jvm/functions/Function1;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 592
    new-instance v1, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Error;

    const-string v2, "Video ak\u0131\u015f\u0131 bulunamad\u0131 (Zaman a\u015f\u0131m\u0131)"

    invoke-direct {v1, v2}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Error;-><init>(Ljava/lang/String;)V

    .line 591
    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_1
    return-void
.end method
