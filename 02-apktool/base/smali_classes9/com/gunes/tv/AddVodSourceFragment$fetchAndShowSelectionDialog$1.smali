.class final Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddVodSourceFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddVodSourceFragment;->fetchAndShowSelectionDialog(Ljava/lang/String;)V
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
    c = "com.gunes.tv.AddVodSourceFragment$fetchAndShowSelectionDialog$1"
    f = "AddVodSourceFragment.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x4
    }
    l = {
        0x359,
        0x35e,
        0x35f,
        0x363,
        0x368
    }
    m = "invokeSuspend"
    n = {
        "jsonBody",
        "gson",
        "type",
        "githubLists",
        "jsonBody",
        "gson",
        "type",
        "githubLists",
        "existingSources",
        "jsonBody",
        "e"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$0",
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $listUrl:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AddVodSourceFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/AddVodSourceFragment;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    iput-object p2, p0, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->$listUrl:Ljava/lang/String;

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

    new-instance p1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    iget-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->$listUrl:Ljava/lang/String;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 855
    iget v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->label:I

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v0, :cond_5

    if-eq v0, v7, :cond_4

    if-eq v0, v6, :cond_3

    if-eq v0, v5, :cond_2

    if-eq v0, v4, :cond_1

    if-ne v0, v3, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    iget-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_5

    :cond_2
    iget-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/reflect/Type;

    iget-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/google/gson/Gson;

    goto :goto_0

    :cond_3
    iget-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$2:Ljava/lang/Object;

    check-cast v4, Ljava/lang/reflect/Type;

    iget-object v6, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    check-cast v6, Lcom/google/gson/Gson;

    iget-object v7, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v7

    move-object v7, v6

    move-object/from16 v6, p1

    goto/16 :goto_2

    :cond_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v0, p1

    goto :goto_1

    :catch_0
    move-exception v0

    goto/16 :goto_3

    :cond_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 857
    :try_start_2
    iget-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->requireContext()Landroid/content/Context;

    move-result-object v9

    const-string/jumbo v0, "requireContext(...)"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v10, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->$listUrl:Ljava/lang/String;

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput v7, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->label:I

    const/4 v11, 0x0

    const/4 v13, 0x4

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest$default(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_6

    goto/16 :goto_4

    .line 855
    :cond_6
    :goto_1
    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    .line 858
    move-object v0, v7

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 859
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 860
    new-instance v4, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1$type$1;

    invoke-direct {v4}, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1$type$1;-><init>()V

    invoke-virtual {v4}, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v4

    .line 861
    invoke-virtual {v0, v7, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v9

    const-string v10, "fromJson(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Ljava/util/List;

    .line 862
    iget-object v10, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v10}, Lcom/gunes/tv/AddVodSourceFragment;->access$getVodDao(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;

    move-result-object v10

    if-eqz v10, :cond_8

    invoke-interface {v10}, Lcom/gunes/tv/VodDao;->getAllSources()Lkotlinx/coroutines/flow/Flow;

    move-result-object v10

    if-eqz v10, :cond_8

    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/Continuation;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$2:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$3:Ljava/lang/Object;

    iput v6, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->label:I

    invoke-static {v10, v11}, Lkotlinx/coroutines/flow/FlowKt;->firstOrNull(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v2, :cond_7

    goto/16 :goto_4

    :cond_7
    move-object v15, v7

    move-object v7, v0

    move-object v0, v9

    move-object v9, v15

    :goto_2
    check-cast v6, Ljava/util/List;

    if-nez v6, :cond_9

    move-object v15, v9

    move-object v9, v0

    move-object v0, v7

    move-object v7, v15

    :cond_8
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    move-object v15, v7

    move-object v7, v0

    move-object v0, v9

    move-object v9, v15

    .line 863
    :cond_9
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v10

    check-cast v10, Lkotlin/coroutines/CoroutineContext;

    new-instance v11, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1$1;

    iget-object v12, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-direct {v11, v12, v0, v6, v8}, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1$1;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/jvm/functions/Function2;

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$2:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$3:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$4:Ljava/lang/Object;

    iput v5, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->label:I

    invoke-static {v10, v11, v12}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_b

    goto :goto_4

    .line 867
    :cond_a
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1$2;

    iget-object v6, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-direct {v5, v6, v8}, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1$2;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    iput v4, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->label:I

    invoke-static {v0, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    if-ne v0, v2, :cond_b

    goto :goto_4

    .line 872
    :goto_3
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1$3;

    iget-object v6, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-direct {v5, v6, v0, v8}, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1$3;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$2:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$3:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->L$4:Ljava/lang/Object;

    iput v3, v1, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;->label:I

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_b

    :goto_4
    return-object v2

    .line 880
    :cond_b
    :goto_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
