.class final Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HomeFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedWebItems()V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHomeFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HomeFragment.kt\ncom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,2331:1\n1563#2:2332\n1634#2,3:2333\n774#2:2336\n865#2,2:2337\n*S KotlinDebug\n*F\n+ 1 HomeFragment.kt\ncom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1\n*L\n937#1:2332\n937#1:2333,3\n939#1:2336\n939#1:2337,2\n*E\n"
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
    c = "com.gunes.tv.HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1"
    f = "HomeFragment.kt"
    i = {}
    l = {
        0x3a6
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $appContext:Landroid/content/Context;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/HomeFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/HomeFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/HomeFragment;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    iput-object p2, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->$appContext:Landroid/content/Context;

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

    new-instance p1, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;

    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->$appContext:Landroid/content/Context;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 933
    iget v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->label:I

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

    .line 934
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1$rawItems$1;

    iget-object v4, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->$appContext:Landroid/content/Context;

    invoke-direct {v1, v4, v2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1$rawItems$1;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->label:I

    invoke-static {p1, v1, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 933
    :cond_2
    :goto_0
    check-cast p1, Ljava/util/List;

    .line 937
    invoke-static {}, Lcom/gunes/tv/HomeFragment;->access$getCachedMovies$cp()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 2332
    new-instance v1, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 2333
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string/jumbo v5, "toLowerCase(...)"

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 2334
    check-cast v4, Lcom/gunes/tv/VodItemWithProgress;

    .line 937
    invoke-virtual {v4}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2334
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2335
    :cond_3
    check-cast v1, Ljava/util/List;

    .line 2332
    check-cast v1, Ljava/util/Collection;

    .line 937
    invoke-static {}, Lcom/gunes/tv/HomeFragment;->access$getCachedSeries$cp()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 2332
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 2333
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2334
    check-cast v3, Lcom/gunes/tv/VodItemWithProgress;

    .line 937
    invoke-virtual {v3}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2334
    invoke-interface {v4, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 2335
    :cond_4
    check-cast v4, Ljava/util/List;

    .line 2332
    check-cast v4, Ljava/lang/Iterable;

    .line 937
    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    .line 938
    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    .line 939
    check-cast p1, Ljava/lang/Iterable;

    .line 2336
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 2337
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/WebWatchItem;

    .line 940
    invoke-virtual {v4}, Lcom/gunes/tv/WebWatchItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 941
    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 2337
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 2338
    :cond_6
    move-object p1, v1

    check-cast p1, Ljava/util/List;

    .line 944
    :cond_7
    sget-object v0, Lcom/gunes/tv/HomeFragment;->Companion:Lcom/gunes/tv/HomeFragment$Companion;

    invoke-static {p1}, Lcom/gunes/tv/HomeFragment;->access$setCachedWebItems$cp(Ljava/util/List;)V

    .line 946
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    const-string/jumbo v1, "recent_web"

    invoke-static {v0, v1}, Lcom/gunes/tv/HomeFragment;->access$isSectionEnabled(Lcom/gunes/tv/HomeFragment;Ljava/lang/String;)Z

    move-result v0

    .line 947
    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_4

    :cond_8
    const/16 v0, 0x8

    .line 950
    :goto_4
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_9

    sget v3, Lcom/gunes/tv/R$id;->section_container_recent_web:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 951
    :cond_9
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_a

    sget v3, Lcom/gunes/tv/R$id;->web_watched_title:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_a

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 952
    :cond_a
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_b

    sget v3, Lcom/gunes/tv/R$id;->web_watched_recycler:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_b

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 954
    :cond_b
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-static {v0}, Lcom/gunes/tv/HomeFragment;->access$getWebWatchedAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/WebWatchAdapter;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 955
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-static {v0}, Lcom/gunes/tv/HomeFragment;->access$getWebWatchedAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/WebWatchAdapter;

    move-result-object v0

    if-nez v0, :cond_c

    const-string/jumbo v0, "webWatchedAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_5

    :cond_c
    move-object v2, v0

    :goto_5
    invoke-virtual {v2, p1}, Lcom/gunes/tv/WebWatchAdapter;->submitList(Ljava/util/List;)V

    .line 957
    :cond_d
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    invoke-static {v0}, Lcom/gunes/tv/HomeFragment;->access$getWebGridAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/WebWatchAdapter;

    move-result-object v0

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;->this$0:Lcom/gunes/tv/HomeFragment;

    .line 958
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    .line 959
    invoke-static {v1}, Lcom/gunes/tv/HomeFragment;->access$hideGrid(Lcom/gunes/tv/HomeFragment;)V

    goto :goto_6

    .line 961
    :cond_e
    invoke-virtual {v0, p1}, Lcom/gunes/tv/WebWatchAdapter;->submitList(Ljava/util/List;)V

    .line 964
    :cond_f
    :goto_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
