.class final Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentNextEpisode.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1"
    f = "PlayerFragmentNextEpisode.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $loadedNavigation:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/EpisodeNavItem;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/EpisodeNavItem;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$loadedNavigation:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$loadedNavigation:Ljava/util/List;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;-><init>(Lcom/gunes/tv/PlayerFragment;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 48
    iget v0, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->label:I

    if-nez v0, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 49
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/PlayerFragment;->setEpisodeNavigationLoadStarted$app_release(Z)V

    .line 50
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 51
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$loadedNavigation:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 56
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$loadedNavigation:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/PlayerFragment;->setEpisodeNavigation$app_release(Ljava/util/List;)V

    .line 57
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$loadedNavigation:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NextEpisode preload finished with "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " items"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 59
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->maybeHandleEpisodeCompletion(Lcom/gunes/tv/PlayerFragment;Z)V

    .line 61
    :cond_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 52
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1;->$this_preloadEpisodeNavigationIfNeeded:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    const-string v0, "NextEpisode preload finished empty"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 50
    :cond_4
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 48
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
