.class final Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddChannelListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddChannelListFragment;->fetchAndShowSelectionDialog(Ljava/lang/String;)V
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
    value = "SMAP\nAddChannelListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddChannelListFragment.kt\ncom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1452:1\n1878#2,3:1453\n*S KotlinDebug\n*F\n+ 1 AddChannelListFragment.kt\ncom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1\n*L\n1042#1:1453,3\n*E\n"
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
    c = "com.gunes.tv.AddChannelListFragment$fetchAndShowSelectionDialog$1"
    f = "AddChannelListFragment.kt"
    i = {
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x4
    }
    l = {
        0x408,
        0x40b,
        0x416,
        0x41a,
        0x41f
    }
    m = "invokeSuspend"
    n = {
        "jsonBody",
        "fallbackUrl",
        "jsonBody",
        "gson",
        "type",
        "githubLists",
        "jsonBody",
        "e"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $listUrl:Ljava/lang/String;

.field final synthetic $username:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AddChannelListFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/AddChannelListFragment;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    iput-object p2, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->$listUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->$username:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance p1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;

    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    iget-object v1, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->$listUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->$username:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;-><init>(Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    const-string v0, "https://raw.githubusercontent.com/"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 1030
    iget v3, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->label:I

    const-string/jumbo v4, "requireContext(...)"

    const/4 v5, 0x5

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_5

    if-eq v3, v9, :cond_4

    if-eq v3, v8, :cond_3

    if-eq v3, v7, :cond_2

    if-eq v3, v6, :cond_1

    if-ne v3, v5, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    iget-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_6

    :cond_2
    iget-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/reflect/Type;

    iget-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/google/gson/Gson;

    goto :goto_0

    :cond_3
    iget-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto/16 :goto_2

    :cond_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v3, p1

    goto :goto_1

    :catch_0
    move-exception v0

    goto/16 :goto_4

    :cond_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1032
    :try_start_2
    iget-object v3, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v12, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->$listUrl:Ljava/lang/String;

    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput v9, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->label:I

    const/4 v13, 0x0

    const/4 v15, 0x4

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest$default(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_6

    goto/16 :goto_5

    .line 1030
    :cond_6
    :goto_1
    check-cast v3, Ljava/lang/String;

    .line 1033
    move-object v9, v3

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_8

    iget-object v9, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    invoke-virtual {v9}, Lcom/gunes/tv/AddChannelListFragment;->isRadioMode()Z

    move-result v9

    if-eqz v9, :cond_8

    .line 1034
    iget-object v9, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->$username:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/gunestv/refs/heads/main/live2.json"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1035
    iget-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v15, v1

    check-cast v15, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    iput v8, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->label:I

    const/4 v14, 0x0

    const/16 v16, 0x4

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest$default(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_7

    goto/16 :goto_5

    .line 1030
    :cond_7
    :goto_2
    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 1037
    :cond_8
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 1038
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 1039
    new-instance v4, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$type$1;

    invoke-direct {v4}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$type$1;-><init>()V

    invoke-virtual {v4}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v4

    .line 1040
    invoke-virtual {v0, v3, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v6

    const-string v8, "fromJson(...)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/util/List;

    .line 1042
    move-object v8, v6

    check-cast v8, Ljava/lang/Iterable;

    .line 1454
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v9, 0x0

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v12, v9, 0x1

    if-gez v9, :cond_9

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_9
    check-cast v11, Lcom/gunes/tv/GithubListInfo;

    .line 1043
    const-string v13, "HEADER_DEBUG"

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v11

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p1, v0

    const-string v0, "GithubListInfo["

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]: name="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " kaynak="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ua="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ref="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " org="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v0, p1

    move v9, v12

    const/4 v5, 0x5

    const/4 v7, 0x3

    goto :goto_3

    :cond_a
    move-object/from16 p1, v0

    .line 1046
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$2;

    iget-object v7, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    const/4 v8, 0x0

    invoke-direct {v5, v7, v6, v8}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$2;-><init>(Lcom/gunes/tv/AddChannelListFragment;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$2:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$3:Ljava/lang/Object;

    const/4 v3, 0x3

    iput v3, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->label:I

    invoke-static {v0, v5, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_c

    goto :goto_5

    .line 1050
    :cond_b
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$3;

    iget-object v5, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    const/4 v8, 0x0

    invoke-direct {v4, v5, v8}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$3;-><init>(Lcom/gunes/tv/AddChannelListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    iput v6, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->label:I

    invoke-static {v0, v4, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    if-ne v0, v2, :cond_c

    goto :goto_5

    .line 1055
    :goto_4
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;

    iget-object v5, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    const/4 v8, 0x0

    invoke-direct {v4, v5, v0, v8}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;-><init>(Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$0:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$1:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$2:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->L$3:Ljava/lang/Object;

    const/4 v6, 0x5

    iput v6, v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->label:I

    invoke-static {v3, v4, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_c

    :goto_5
    return-object v2

    .line 1064
    :cond_c
    :goto_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
