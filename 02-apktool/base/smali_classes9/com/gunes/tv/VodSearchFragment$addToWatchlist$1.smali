.class final Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodSearchFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodSearchFragment;->addToWatchlist(Lcom/gunes/tv/VodListSummary;)V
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
    c = "com.gunes.tv.VodSearchFragment$addToWatchlist$1"
    f = "VodSearchFragment.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x2,
        0x2,
        0x3,
        0x3
    }
    l = {
        0x44e,
        0x450,
        0x455,
        0x45e
    }
    m = "invokeSuspend"
    n = {
        "dao",
        "dao",
        "alreadyExists",
        "dao",
        "alreadyExists",
        "dao",
        "alreadyExists"
    }
    s = {
        "L$0",
        "L$0",
        "Z$0",
        "L$0",
        "Z$0",
        "L$0",
        "Z$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $item:Lcom/gunes/tv/VodListSummary;

.field L$0:Ljava/lang/Object;

.field Z$0:Z

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodSearchFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodSearchFragment;",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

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

    new-instance p1, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;

    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;-><init>(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1100
    iget v2, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v7, :cond_3

    if-eq v2, v6, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/VodDao;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-boolean v2, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->Z$0:Z

    iget-object v5, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/VodDao;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    iget-object v1, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/VodDao;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/VodDao;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v7, p1

    goto :goto_0

    :cond_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1101
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodSearchFragment;->access$getMainActivity(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Lcom/gunes/tv/MainActivity;->getVodDatabase$app_release()Lcom/gunes/tv/VodDatabase;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Lcom/gunes/tv/VodDatabase;->vodDao()Lcom/gunes/tv/VodDao;

    move-result-object v2

    if-nez v2, :cond_5

    goto/16 :goto_5

    .line 1102
    :cond_5
    iget-object v8, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-virtual {v8}, Lcom/gunes/tv/VodListSummary;->getSourceId()I

    move-result v8

    iget-object v9, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-virtual {v9}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v9

    move-object v10, v0

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->L$0:Ljava/lang/Object;

    iput v7, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->label:I

    invoke-static {v2, v8, v9, v10}, Lcom/gunes/tv/VodPlaybackResolverKt;->isInWatchlistForStream(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_6

    goto/16 :goto_3

    :cond_6
    :goto_0
    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_8

    .line 1104
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$1;

    iget-object v8, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    iget-object v9, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-direct {v5, v8, v9, v3}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$1;-><init>(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->L$0:Ljava/lang/Object;

    iput-boolean v7, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->Z$0:Z

    iput v6, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->label:I

    invoke-static {v4, v5, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_7

    goto :goto_3

    .line 1107
    :cond_7
    :goto_1
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1110
    :cond_8
    new-instance v8, Lcom/gunes/tv/WatchlistItem;

    .line 1111
    iget-object v6, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-virtual {v6}, Lcom/gunes/tv/VodListSummary;->getSourceId()I

    move-result v10

    .line 1112
    iget-object v6, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-virtual {v6}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v11

    .line 1113
    iget-object v6, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-virtual {v6}, Lcom/gunes/tv/VodListSummary;->getName()Ljava/lang/String;

    move-result-object v12

    .line 1114
    iget-object v6, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-virtual {v6}, Lcom/gunes/tv/VodListSummary;->getPosterUrl()Ljava/lang/String;

    move-result-object v13

    .line 1115
    iget-object v6, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-virtual {v6}, Lcom/gunes/tv/VodListSummary;->getType()Ljava/lang/String;

    move-result-object v14

    const/16 v17, 0x41

    const/16 v18, 0x0

    const/4 v9, 0x0

    const-wide/16 v15, 0x0

    .line 1110
    invoke-direct/range {v8 .. v18}, Lcom/gunes/tv/WatchlistItem;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    .line 1109
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->L$0:Ljava/lang/Object;

    iput-boolean v7, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->Z$0:Z

    iput v5, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->label:I

    invoke-interface {v2, v8, v6}, Lcom/gunes/tv/VodDao;->insertWatchlistItem(Lcom/gunes/tv/WatchlistItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_9

    goto :goto_3

    :cond_9
    move-object v5, v2

    move v2, v7

    .line 1118
    :goto_2
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v6

    check-cast v6, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;

    iget-object v8, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    iget-object v9, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-direct {v7, v8, v9, v3}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;-><init>(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->L$0:Ljava/lang/Object;

    iput-boolean v2, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->Z$0:Z

    iput v4, v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->label:I

    invoke-static {v6, v7, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_a

    :goto_3
    return-object v1

    .line 1123
    :cond_a
    :goto_4
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1101
    :cond_b
    :goto_5
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
