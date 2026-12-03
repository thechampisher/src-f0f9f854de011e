.class final Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment;->toggleWatchlist()V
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
    c = "com.gunes.tv.VodDetailFragment$toggleWatchlist$1"
    f = "VodDetailFragment.kt"
    i = {
        0x1,
        0x2,
        0x2,
        0x3
    }
    l = {
        0x1c1,
        0x1c3,
        0x1cc,
        0x1ce
    }
    m = "invokeSuspend"
    n = {
        "inList",
        "watchlistItem",
        "inList",
        "inList"
    }
    s = {
        "Z$0",
        "L$0",
        "Z$0",
        "Z$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $dao:Lcom/gunes/tv/VodDao;

.field final synthetic $item:Lcom/gunes/tv/VodItem;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field L$0:Ljava/lang/Object;

.field Z$0:Z

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDao;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/VodItem;",
            "Lcom/gunes/tv/VodDetailFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$dao:Lcom/gunes/tv/VodDao;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$item:Lcom/gunes/tv/VodItem;

    iput-object p4, p0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$source:Lcom/gunes/tv/VodSource;

    iget-object v3, p0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$item:Lcom/gunes/tv/VodItem;

    iget-object v4, p0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;-><init>(Lcom/gunes/tv/VodDao;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 448
    iget v2, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->label:I

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-boolean v2, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->Z$0:Z

    iget-object v4, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/WatchlistItem;

    goto :goto_0

    :cond_2
    iget-boolean v2, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->Z$0:Z

    :goto_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_1

    :cond_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 449
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v7, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v7

    iget-object v8, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$item:Lcom/gunes/tv/VodItem;

    invoke-virtual {v8}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v8

    move-object v9, v0

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput v6, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->label:I

    invoke-static {v2, v7, v8, v9}, Lcom/gunes/tv/VodPlaybackResolverKt;->isInWatchlistForStream(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    goto/16 :goto_3

    :cond_5
    :goto_1
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 451
    iget-object v4, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v6

    iget-object v7, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$item:Lcom/gunes/tv/VodItem;

    invoke-virtual {v7}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v7

    move-object v8, v0

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-boolean v2, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->Z$0:Z

    iput v5, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->label:I

    invoke-interface {v4, v6, v7, v8}, Lcom/gunes/tv/VodDao;->removeWatchlistItem(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_8

    goto :goto_3

    .line 453
    :cond_6
    new-instance v5, Lcom/gunes/tv/WatchlistItem;

    .line 454
    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v7

    .line 455
    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$item:Lcom/gunes/tv/VodItem;

    invoke-virtual {v6}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v8

    .line 456
    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$item:Lcom/gunes/tv/VodItem;

    invoke-virtual {v6}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v9

    .line 457
    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v6}, Lcom/gunes/tv/VodDetailFragment;->access$getCurrentPosterUrl$p(Lcom/gunes/tv/VodDetailFragment;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_7

    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$item:Lcom/gunes/tv/VodItem;

    invoke-virtual {v6}, Lcom/gunes/tv/VodItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v6

    :cond_7
    move-object v10, v6

    .line 458
    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$item:Lcom/gunes/tv/VodItem;

    invoke-virtual {v6}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v11

    const/16 v14, 0x41

    const/4 v15, 0x0

    const/4 v6, 0x0

    const-wide/16 v12, 0x0

    .line 453
    invoke-direct/range {v5 .. v15}, Lcom/gunes/tv/WatchlistItem;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 460
    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->$dao:Lcom/gunes/tv/VodDao;

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/Continuation;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->L$0:Ljava/lang/Object;

    iput-boolean v2, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->Z$0:Z

    iput v4, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->label:I

    invoke-interface {v6, v5, v7}, Lcom/gunes/tv/VodDao;->insertWatchlistItem(Lcom/gunes/tv/WatchlistItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_8

    goto :goto_3

    .line 462
    :cond_8
    :goto_2
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1$1;

    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    const/4 v7, 0x0

    invoke-direct {v5, v6, v2, v7}, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1$1;-><init>(Lcom/gunes/tv/VodDetailFragment;ZLkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v7, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->L$0:Ljava/lang/Object;

    iput-boolean v2, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->Z$0:Z

    iput v3, v0, Lcom/gunes/tv/VodDetailFragment$toggleWatchlist$1;->label:I

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_9

    :goto_3
    return-object v1

    .line 467
    :cond_9
    :goto_4
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
