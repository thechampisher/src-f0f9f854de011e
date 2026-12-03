.class final Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lcom/gunes/tv/VodCategory;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodListFragment.kt\ncom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1566:1\n1563#2:1567\n1634#2,3:1568\n*S KotlinDebug\n*F\n+ 1 VodListFragment.kt\ncom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1\n*L\n1019#1:1567\n1019#1:1568,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/VodCategory;",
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
    c = "com.gunes.tv.VodListFragment$refreshDisplayedVodContent$1$vodCategories$1"
    f = "VodListFragment.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x3fd
    }
    m = "invokeSuspend"
    n = {
        "$this$map$iv",
        "$this$mapTo$iv$iv",
        "destination$iv$iv",
        "item$iv$iv",
        "categoryName",
        "cacheKey",
        "$i$f$map",
        "$i$f$mapTo",
        "$i$a$-map-VodListFragment$refreshDisplayedVodContent$1$vodCategories$1$1"
    }
    s = {
        "L$0",
        "L$2",
        "L$3",
        "L$5",
        "L$6",
        "L$7",
        "I$0",
        "I$1",
        "I$2"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $sortedCategoryNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field I$0:I

.field I$1:I

.field I$2:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodListFragment;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/VodListFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->$sortedCategoryNames:Ljava/util/List;

    iput-object p2, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->this$0:Lcom/gunes/tv/VodListFragment;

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

    new-instance p1, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->$sortedCategoryNames:Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;-><init>(Ljava/util/List;Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodCategory;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1018
    iget v2, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->label:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget v2, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->I$1:I

    iget v5, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->I$0:I

    iget-object v6, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$8:Ljava/lang/Object;

    check-cast v6, Ljava/util/Collection;

    iget-object v7, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$7:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$6:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$4:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    iget-object v10, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$3:Ljava/lang/Object;

    check-cast v10, Ljava/util/Collection;

    iget-object v11, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$2:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Iterable;

    iget-object v12, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$1:Ljava/lang/Object;

    check-cast v12, Lcom/gunes/tv/VodListFragment;

    iget-object v13, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$0:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Iterable;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move-object v11, v9

    move-object v9, v8

    move-object v8, v7

    move-object/from16 v7, p1

    goto/16 :goto_1

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1019
    iget-object v2, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->$sortedCategoryNames:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    iget-object v5, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->this$0:Lcom/gunes/tv/VodListFragment;

    .line 1567
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v2, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .line 1568
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object v11, v2

    move-object v13, v11

    move v2, v4

    move-object v12, v5

    move-object v9, v7

    move v5, v2

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1569
    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    .line 1020
    invoke-static {v12, v8}, Lcom/gunes/tv/VodListFragment;->access$buildCategoryCacheKey(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1021
    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$0:Ljava/lang/Object;

    iput-object v12, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$1:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$2:Ljava/lang/Object;

    iput-object v6, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$3:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$4:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$5:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$6:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$7:Ljava/lang/Object;

    iput-object v6, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->L$8:Ljava/lang/Object;

    iput v5, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->I$0:I

    iput v2, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->I$1:I

    iput v4, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->I$2:I

    iput v3, v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1$vodCategories$1;->label:I

    const/16 v7, 0x3c

    invoke-static {v12, v8, v7, v0}, Lcom/gunes/tv/VodListFragment;->access$fetchItemsForCategoryPreview(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_2

    return-object v1

    :cond_2
    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move-object v11, v9

    move-object v9, v8

    move-object v8, v10

    move-object v10, v6

    .line 1018
    :goto_1
    check-cast v7, Ljava/util/List;

    .line 1022
    invoke-static {v13}, Lcom/gunes/tv/VodListFragment;->access$getCategoryDataCache$p(Lcom/gunes/tv/VodListFragment;)Ljava/util/Map;

    move-result-object v15

    invoke-interface {v15, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1023
    new-instance v15, Lcom/gunes/tv/VodCategory;

    invoke-static {v13}, Lcom/gunes/tv/VodListFragment;->access$getCurrentFilterType$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v15, v9, v3, v8, v7}, Lcom/gunes/tv/VodCategory;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 1569
    invoke-interface {v6, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v6, v10

    move-object v9, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    const/4 v3, 0x1

    goto :goto_0

    .line 1570
    :cond_3
    check-cast v6, Ljava/util/List;

    return-object v6
.end method
