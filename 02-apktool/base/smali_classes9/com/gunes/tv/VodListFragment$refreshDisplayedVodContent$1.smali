.class final Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodListFragment;->refreshDisplayedVodContent()V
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
    c = "com.gunes.tv.VodListFragment$refreshDisplayedVodContent$1"
    f = "VodListFragment.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x2,
        0x2
    }
    l = {
        0x3f2,
        0x3fa,
        0x40b
    }
    m = "invokeSuspend"
    n = {
        "categories",
        "cleanCategories",
        "sortedCategoryNames",
        "categories",
        "cleanCategories"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodListFragment;


# direct methods
.method public static synthetic $r8$lambda$RNTIo2bj-I0WJb8EJgfos8f5owo(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/VodListFragment;)V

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
            "Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/VodListFragment;)V
    .locals 1

    .line 1030
    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->access$restoreScrollPosition(Lcom/gunes/tv/VodListFragment;)V

    .line 1031
    const-string/jumbo v0, "refreshDisplayedVodContent"

    invoke-static {p0, v0}, Lcom/gunes/tv/VodListFragment;->access$forceRefreshProgress(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-direct {p1, v0, p2}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1008
    iget v1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->label:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_4

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    :try_start_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    goto/16 :goto_5

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1010
    :try_start_2
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$getVodDao(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodDao;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v1}, Lcom/gunes/tv/VodListFragment;->access$getSourceId$p(Lcom/gunes/tv/VodListFragment;)I

    move-result v1

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v6}, Lcom/gunes/tv/VodListFragment;->access$getCurrentFilterType$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v7}, Lcom/gunes/tv/VodListFragment;->access$getSelectedPlatformName$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p1, v1, v6, v7}, Lcom/gunes/tv/VodDao;->getDistinctCategories(ILjava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    if-eqz p1, :cond_5

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->label:I

    invoke-static {p1, v1}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    goto/16 :goto_3

    :cond_4
    :goto_0
    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_6

    :cond_5
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 1011
    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v1}, Lcom/gunes/tv/VodListFragment;->access$get_binding$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v1

    if-nez v1, :cond_7

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1012
    :cond_7
    iget-object v1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v1, p1}, Lcom/gunes/tv/VodListFragment;->access$cleanCategoryNames(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 1013
    move-object v6, v1

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_d

    .line 1014
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    const/4 v6, 0x0

    invoke-static {v2, v6}, Lcom/gunes/tv/VodListFragment;->access$showLoading(Lcom/gunes/tv/VodListFragment;Z)V

    .line 1015
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2, v6}, Lcom/gunes/tv/VodListFragment;->access$showError(Lcom/gunes/tv/VodListFragment;Z)V

    .line 1016
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2, v4}, Lcom/gunes/tv/VodListFragment;->access$setDataLoaded$p(Lcom/gunes/tv/VodListFragment;Z)V

    .line 1017
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$getPrefsManager(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v2

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v4}, Lcom/gunes/tv/VodListFragment;->access$getSourceId$p(Lcom/gunes/tv/VodListFragment;)I

    move-result v4

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v6}, Lcom/gunes/tv/VodListFragment;->access$getCurrentFilterType$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v1, v4, v6}, Lcom/gunes/tv/CategoryPreferenceManager;->sortCategories(Ljava/util/List;ILjava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 1018
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;

    iget-object v7, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-direct {v6, v2, v7, v5}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;-><init>(Ljava/util/List;Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->L$0:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->L$1:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->L$2:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->label:I

    invoke-static {v4, v6, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    goto/16 :goto_3

    .line 1008
    :cond_8
    :goto_1
    check-cast p1, Ljava/util/List;

    .line 1026
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodListFragment;->access$get_binding$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    if-nez v0, :cond_9

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1027
    :cond_9
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodListFragment;->access$getVodCategoryAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodCategoryAdapter;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string/jumbo v1, "vodCategoryAdapter"

    if-nez v0, :cond_a

    :try_start_3
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v5

    :cond_a
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$getPrefsManager(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v2

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v3}, Lcom/gunes/tv/VodListFragment;->access$getSourceId$p(Lcom/gunes/tv/VodListFragment;)I

    move-result v3

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v4}, Lcom/gunes/tv/VodListFragment;->access$getCurrentFilterType$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/gunes/tv/CategoryPreferenceManager;->getHiddenCategories(ILjava/lang/String;)Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/gunes/tv/VodCategoryAdapter;->setHiddenCategories(Ljava/util/Set;)V

    .line 1028
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodListFragment;->access$getVodCategoryAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodCategoryAdapter;

    move-result-object v0

    if-nez v0, :cond_b

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v5

    :cond_b
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$getProgressMap$p(Lcom/gunes/tv/VodListFragment;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/gunes/tv/VodCategoryAdapter;->setProgressMap(Ljava/util/Map;)V

    .line 1029
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodListFragment;->access$getVodCategoryAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodCategoryAdapter;

    move-result-object v0

    if-nez v0, :cond_c

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_c
    move-object v5, v0

    :goto_2
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    new-instance v1, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v5, p1, v1}, Lcom/gunes/tv/VodCategoryAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V

    goto/16 :goto_6

    .line 1034
    :cond_d
    iget-object v3, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v3}, Lcom/gunes/tv/VodListFragment;->access$getCurrentFilterType$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "movie"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v3}, Lcom/gunes/tv/VodListFragment;->access$getSelectedCategoryName$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_f

    .line 1035
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$counts$1;

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-direct {v4, v6, v5}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$counts$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->L$0:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->L$1:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->label:I

    invoke-static {v3, v4, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_e

    :goto_3
    return-object v0

    .line 1008
    :cond_e
    :goto_4
    check-cast p1, Lcom/gunes/tv/VodTypeCounts;

    if-eqz p1, :cond_f

    .line 1036
    invoke-virtual {p1}, Lcom/gunes/tv/VodTypeCounts;->getMovieCount()I

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p1}, Lcom/gunes/tv/VodTypeCounts;->getSeriesCount()I

    move-result p1

    if-lez p1, :cond_f

    .line 1037
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    const-string/jumbo v0, "series"

    invoke-static {p1, v0}, Lcom/gunes/tv/VodListFragment;->access$changeFilter(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V

    .line 1038
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1041
    :cond_f
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$observeCategories(Lcom/gunes/tv/VodListFragment;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_6

    .line 1044
    :goto_5
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "refreshDisplayedVodContent error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "VodListFragment"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1046
    :goto_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
