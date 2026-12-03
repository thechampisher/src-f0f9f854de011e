.class public final Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;
.super Ljava/lang/Object;
.source "YouTubePlayerFragment.kt"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/YouTubePlayerFragment;->startPlayerWhenLaidOut(Ljava/lang/String;)V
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
        "com/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1",
        "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;",
        "onGlobalLayout",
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
.field final synthetic $videoId:Ljava/lang/String;

.field final synthetic this$0:Lcom/gunes/tv/YouTubePlayerFragment;


# direct methods
.method public static synthetic $r8$lambda$Z0pV1xqg10OslnCLbr54i7FJIzw(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->onGlobalLayout$lambda$0(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->$videoId:Ljava/lang/String;

    .line 339
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onGlobalLayout$lambda$0(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;)V
    .locals 2

    .line 349
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubePlayerFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$isDirectEmbedReady$p(Lcom/gunes/tv/YouTubePlayerFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$isIframeInitialized$p(Lcom/gunes/tv/YouTubePlayerFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 350
    invoke-static {p0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getYoutubeVideoId$p(Lcom/gunes/tv/YouTubePlayerFragment;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0, v1}, Lcom/gunes/tv/YouTubePlayerFragment;->startDirectEmbedPlayer$default(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;Ljava/lang/Float;ILjava/lang/Object;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 4

    .line 341
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 342
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getRootContainer$p(Lcom/gunes/tv/YouTubePlayerFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    const-string/jumbo v1, "rootContainer"

    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_7

    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getRootContainer$p(Lcom/gunes/tv/YouTubePlayerFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_2
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    if-lez v0, :cond_7

    .line 343
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getRootContainer$p(Lcom/gunes/tv/YouTubePlayerFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_3

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_3
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 344
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getRootContainer$p(Lcom/gunes/tv/YouTubePlayerFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_4
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    move-object v3, p0

    check-cast v3, Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v3}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 346
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0, v2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$setPendingInitLayoutListener$p(Lcom/gunes/tv/YouTubePlayerFragment;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 347
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$applyNativeViewportQuality(Lcom/gunes/tv/YouTubePlayerFragment;)V

    .line 348
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getRootContainer$p(Lcom/gunes/tv/YouTubePlayerFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_6

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    move-object v2, v0

    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1;->$videoId:Ljava/lang/String;

    new-instance v3, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v1}, Lcom/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    :cond_7
    :goto_1
    return-void
.end method
