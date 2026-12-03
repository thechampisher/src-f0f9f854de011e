.class final Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HomeFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HomeFragment;->loadAndDisplayWatchlistItems()V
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
    c = "com.gunes.tv.HomeFragment$loadAndDisplayWatchlistItems$1"
    f = "HomeFragment.kt"
    i = {}
    l = {
        0x338
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $dao:Lcom/gunes/tv/VodDao;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/HomeFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/HomeFragment;",
            "Lcom/gunes/tv/VodDao;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    iput-object p2, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->$dao:Lcom/gunes/tv/VodDao;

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

    new-instance p1, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;

    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->$dao:Lcom/gunes/tv/VodDao;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 823
    iget v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 824
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1$items$1;

    iget-object v4, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->$dao:Lcom/gunes/tv/VodDao;

    invoke-direct {v1, v4, v2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1$items$1;-><init>(Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->label:I

    invoke-static {p1, v1, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 823
    :cond_2
    :goto_0
    check-cast p1, Ljava/util/List;

    .line 827
    sget-object v0, Lcom/gunes/tv/HomeFragment;->Companion:Lcom/gunes/tv/HomeFragment$Companion;

    invoke-static {p1}, Lcom/gunes/tv/HomeFragment;->access$setCachedWatchlistItems$cp(Ljava/util/List;)V

    .line 829
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    const-string/jumbo v1, "watchlist"

    invoke-static {v0, v1}, Lcom/gunes/tv/HomeFragment;->access$isSectionEnabled(Lcom/gunes/tv/HomeFragment;Ljava/lang/String;)Z

    move-result v0

    .line 830
    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    const/16 v0, 0x8

    .line 833
    :goto_1
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4

    sget v3, Lcom/gunes/tv/R$id;->section_container_watchlist:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 834
    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_5

    sget v3, Lcom/gunes/tv/R$id;->watchlist_title:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_5

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 835
    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_6

    sget v3, Lcom/gunes/tv/R$id;->watchlist_recycler:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_6

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 837
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-static {v0}, Lcom/gunes/tv/HomeFragment;->access$getWatchlistAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/HomeWatchlistAdapter;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 838
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-static {v0}, Lcom/gunes/tv/HomeFragment;->access$getWatchlistAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/HomeWatchlistAdapter;

    move-result-object v0

    if-nez v0, :cond_7

    const-string/jumbo v0, "watchlistAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    move-object v2, v0

    :goto_2
    invoke-virtual {v2, p1}, Lcom/gunes/tv/HomeWatchlistAdapter;->submitList(Ljava/util/List;)V

    .line 840
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-static {v0}, Lcom/gunes/tv/HomeFragment;->access$getWatchlistGridAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/HomeWatchlistAdapter;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    .line 841
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 842
    invoke-static {v1}, Lcom/gunes/tv/HomeFragment;->access$hideGrid(Lcom/gunes/tv/HomeFragment;)V

    goto :goto_3

    .line 844
    :cond_9
    invoke-virtual {v0, p1}, Lcom/gunes/tv/HomeWatchlistAdapter;->submitList(Ljava/util/List;)V

    .line 847
    :cond_a
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
