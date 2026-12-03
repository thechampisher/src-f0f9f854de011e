.class final Lcom/gunes/tv/VodListFragment$observeCategories$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodListFragment$observeCategories$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/util/List<",
        "+",
        "Ljava/lang/String;",
        ">;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodListFragment.kt\ncom/gunes/tv/VodListFragment$observeCategories$2$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1566:1\n1563#2:1567\n1634#2,3:1568\n*S KotlinDebug\n*F\n+ 1 VodListFragment.kt\ncom/gunes/tv/VodListFragment$observeCategories$2$1\n*L\n620#1:1567\n620#1:1568,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "categories",
        "",
        ""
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
    c = "com.gunes.tv.VodListFragment$observeCategories$2$1"
    f = "VodListFragment.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x281
    }
    m = "invokeSuspend"
    n = {
        "categories",
        "cleanCategories"
    }
    s = {
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodListFragment;


# direct methods
.method public static synthetic $r8$lambda$Cukf1uk25HDDerHRUGn7xbfV8fs(Lcom/gunes/tv/VodListFragment;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->invokeSuspend$lambda$1(Lcom/gunes/tv/VodListFragment;Z)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodListFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodListFragment$observeCategories$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$1(Lcom/gunes/tv/VodListFragment;Z)V
    .locals 0

    .line 631
    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->access$restoreScrollPosition(Lcom/gunes/tv/VodListFragment;)V

    if-eqz p1, :cond_0

    .line 633
    const-string p1, "observeCategories"

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->access$forceRefreshProgress(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V

    :cond_0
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

    new-instance v0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-direct {v0, v1, p2}, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/List;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->invoke(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 608
    iget v2, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 609
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$get_binding$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    if-nez p1, :cond_2

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 611
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1, v0}, Lcom/gunes/tv/VodListFragment;->access$cleanCategoryNames(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 613
    move-object v2, p1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const-string/jumbo v4, "vodCategoryAdapter"

    const/4 v5, 0x0

    if-nez v2, :cond_8

    .line 614
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gunes/tv/VodListFragment;->access$showLoading(Lcom/gunes/tv/VodListFragment;Z)V

    .line 615
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v0, v1}, Lcom/gunes/tv/VodListFragment;->access$showError(Lcom/gunes/tv/VodListFragment;Z)V

    .line 616
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v0, v3}, Lcom/gunes/tv/VodListFragment;->access$setDataLoaded$p(Lcom/gunes/tv/VodListFragment;Z)V

    .line 618
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodListFragment;->access$getPrefsManager(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v1}, Lcom/gunes/tv/VodListFragment;->access$getSourceId$p(Lcom/gunes/tv/VodListFragment;)I

    move-result v1

    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$getCurrentFilterType$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/gunes/tv/CategoryPreferenceManager;->sortCategories(Ljava/util/List;ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 620
    check-cast p1, Ljava/lang/Iterable;

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    .line 1567
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p1, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1568
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1569
    check-cast v2, Ljava/lang/String;

    .line 622
    invoke-static {v0, v2}, Lcom/gunes/tv/VodListFragment;->access$buildCategoryCacheKey(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 623
    invoke-static {v0}, Lcom/gunes/tv/VodListFragment;->access$getCategoryDataCache$p(Lcom/gunes/tv/VodListFragment;)Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    if-nez v7, :cond_3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    .line 624
    :cond_3
    new-instance v8, Lcom/gunes/tv/VodCategory;

    invoke-static {v0}, Lcom/gunes/tv/VodListFragment;->access$getCurrentFilterType$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v2, v9, v6, v7}, Lcom/gunes/tv/VodCategory;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 1569
    invoke-interface {v1, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1570
    :cond_4
    check-cast v1, Ljava/util/List;

    .line 627
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$getVodCategoryAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodCategoryAdapter;

    move-result-object p1

    if-nez p1, :cond_5

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v5

    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodListFragment;->access$getPrefsManager(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v0

    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$getSourceId$p(Lcom/gunes/tv/VodListFragment;)I

    move-result v2

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v6}, Lcom/gunes/tv/VodListFragment;->access$getCurrentFilterType$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v2, v6}, Lcom/gunes/tv/CategoryPreferenceManager;->getHiddenCategories(ILjava/lang/String;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/VodCategoryAdapter;->setHiddenCategories(Ljava/util/Set;)V

    .line 628
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$getVodCategoryAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodCategoryAdapter;

    move-result-object p1

    if-nez p1, :cond_6

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v5

    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodListFragment;->access$getProgressMap$p(Lcom/gunes/tv/VodListFragment;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/VodCategoryAdapter;->setProgressMap(Ljava/util/Map;)V

    .line 629
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$isBackgroundRefreshing$p(Lcom/gunes/tv/VodListFragment;)Z

    move-result p1

    xor-int/2addr p1, v3

    .line 630
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodListFragment;->access$getVodCategoryAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodCategoryAdapter;

    move-result-object v0

    if-nez v0, :cond_7

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    move-object v5, v0

    :goto_1
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    new-instance v2, Lcom/gunes/tv/VodListFragment$observeCategories$2$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, p1}, Lcom/gunes/tv/VodListFragment$observeCategories$2$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodListFragment;Z)V

    invoke-virtual {v5, v1, v2}, Lcom/gunes/tv/VodCategoryAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V

    goto/16 :goto_3

    .line 637
    :cond_8
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$isBackgroundRefreshing$p(Lcom/gunes/tv/VodListFragment;)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$isDataLoaded$p(Lcom/gunes/tv/VodListFragment;)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$getVodCategoryAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodCategoryAdapter;

    move-result-object v2

    if-nez v2, :cond_9

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v5

    :cond_9
    invoke-virtual {v2}, Lcom/gunes/tv/VodCategoryAdapter;->getItemCount()I

    move-result v2

    if-gtz v2, :cond_c

    .line 638
    :cond_a
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$getVodCategoryAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodCategoryAdapter;

    move-result-object v2

    if-nez v2, :cond_b

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v5

    :cond_b
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/gunes/tv/VodCategoryAdapter;->submitList(Ljava/util/List;)V

    .line 640
    :cond_c
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$getCurrentFilterType$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "movie"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$getSelectedCategoryName$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_e

    .line 641
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/VodListFragment$observeCategories$2$1$counts$1;

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-direct {v4, v6, v5}, Lcom/gunes/tv/VodListFragment$observeCategories$2$1$counts$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->L$1:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->label:I

    invoke-static {v2, v4, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_d

    return-object v1

    .line 608
    :cond_d
    :goto_2
    check-cast p1, Lcom/gunes/tv/VodTypeCounts;

    if-eqz p1, :cond_e

    .line 642
    invoke-virtual {p1}, Lcom/gunes/tv/VodTypeCounts;->getMovieCount()I

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p1}, Lcom/gunes/tv/VodTypeCounts;->getSeriesCount()I

    move-result p1

    if-lez p1, :cond_e

    .line 643
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->this$0:Lcom/gunes/tv/VodListFragment;

    const-string/jumbo v0, "series"

    invoke-static {p1, v0}, Lcom/gunes/tv/VodListFragment;->access$changeFilter(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V

    .line 644
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 648
    :cond_e
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
