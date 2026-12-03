.class final Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelListFragmentEpg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelListFragmentEpgKt;->startEpgFlow(Lcom/gunes/tv/ChannelListFragment;ZLjava/lang/String;)V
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
    c = "com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1"
    f = "ChannelListFragmentEpg.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4
    }
    l = {
        0x26,
        0x34,
        0x43,
        0x4c,
        0x50
    }
    m = "invokeSuspend"
    n = {
        "resolvedUrl",
        "now",
        "cacheValid",
        "resolvedUrl",
        "xmlText",
        "now",
        "cacheValid",
        "resolvedUrl",
        "xmlText",
        "result",
        "now",
        "cacheValid",
        "firstEpgPaint",
        "resolvedUrl",
        "xmlText",
        "result",
        "epgUpdates",
        "now",
        "cacheValid",
        "firstEpgPaint"
    }
    s = {
        "L$0",
        "J$0",
        "I$0",
        "L$0",
        "L$1",
        "J$0",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "J$0",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "I$0",
        "I$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $forceNetwork:Z

.field final synthetic $this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

.field I$0:I

.field I$1:I

.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$cWEXdiQECPaRy9qe4ecYU5PlFdk(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/ChannelListFragment;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    iput-boolean p2, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$forceNetwork:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V
    .locals 2

    .line 107
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "queued_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->startEpgFlow(Lcom/gunes/tv/ChannelListFragment;ZLjava/lang/String;)V

    :cond_1
    :goto_0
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

    new-instance p1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    iget-boolean v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$forceNetwork:Z

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;-><init>(Lcom/gunes/tv/ChannelListFragment;ZLkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 24

    move-object/from16 v1, p0

    const-string v0, "epgNowNext size="

    const-string/jumbo v2, "resolved epgUrl="

    const-string v3, "EPG ak\u0131\u015f\u0131 hatas\u0131: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 36
    iget v5, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->label:I

    const/4 v6, 0x5

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x2

    const-string v10, "EPG"

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-eqz v5, :cond_5

    if-eq v5, v11, :cond_4

    if-eq v5, v9, :cond_3

    if-eq v5, v8, :cond_2

    if-eq v5, v7, :cond_1

    if-ne v5, v6, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/EpgUpdateResult;

    iget-object v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$2:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/EpgParser$EpgResult;

    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$0:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_d

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->I$1:I

    iget v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->I$0:I

    iget-wide v7, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->J$0:J

    iget-object v5, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$2:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/EpgParser$EpgResult;

    iget-object v9, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$1:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v14, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$0:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v6, v14

    move-wide v14, v7

    move-object/from16 v7, p1

    goto/16 :goto_b

    :cond_2
    iget v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->I$0:I

    iget-wide v8, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->J$0:J

    iget-object v5, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$1:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v14, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$0:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-wide/from16 v22, v8

    move-object v9, v5

    move-object v5, v14

    move-wide/from16 v14, v22

    move-object/from16 v6, p1

    goto/16 :goto_9

    :cond_3
    iget v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->I$0:I

    iget-wide v14, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->J$0:J

    iget-object v5, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$0:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    :try_start_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v6, p1

    goto/16 :goto_3

    :cond_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object/from16 v5, p1

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_13

    :catch_0
    move-exception v0

    goto/16 :goto_11

    :cond_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 38
    :try_start_4
    iget-object v5, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput v11, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->label:I

    invoke-static {v5, v14}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->ensureEpgUrlResolved(Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_6

    goto/16 :goto_c

    .line 36
    :cond_6
    :goto_0
    check-cast v5, Ljava/lang/String;

    .line 39
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    move-object v2, v5

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_1c

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    goto/16 :goto_f

    .line 41
    :cond_7
    sget-object v2, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    iget-object v14, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v14}, Lcom/gunes/tv/ChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v14

    iget-object v15, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v15}, Lcom/gunes/tv/ChannelListFragment;->getProviderId$app_release()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v2, v14, v15, v5}, Lcom/gunes/tv/EpgDataStore;->rememberProviderEpgUrl(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 44
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->getEpgCache$app_release()Lcom/gunes/tv/EpgCache;

    move-result-object v2

    if-eqz v2, :cond_9

    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->getEpgCache$app_release()Lcom/gunes/tv/EpgCache;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/gunes/tv/EpgCache;->getFetchedAt()J

    move-result-wide v16

    goto :goto_1

    :cond_8
    const-wide/16 v16, 0x0

    :goto_1
    sub-long v16, v14, v16

    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->getEpgCacheTtlMs$app_release()J

    move-result-wide v18

    cmp-long v2, v16, v18

    if-gtz v2, :cond_9

    move v2, v11

    goto :goto_2

    :cond_9
    move v2, v12

    .line 46
    :goto_2
    iget-boolean v11, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$forceNetwork:Z

    if-nez v11, :cond_a

    if-eqz v2, :cond_a

    .line 47
    iget-object v9, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v9}, Lcom/gunes/tv/ChannelListFragment;->getEpgCache$app_release()Lcom/gunes/tv/EpgCache;

    move-result-object v9

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v9}, Lcom/gunes/tv/EpgCache;->getXmlText()Ljava/lang/String;

    move-result-object v9

    goto/16 :goto_6

    :cond_a
    if-nez v11, :cond_b

    .line 49
    iget-object v11, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v11}, Lcom/gunes/tv/ChannelListFragment;->getLastEpgNetworkFetchAt$app_release()J

    move-result-wide v17

    sub-long v17, v14, v17

    iget-object v11, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v11}, Lcom/gunes/tv/ChannelListFragment;->getEpgMinNetworkIntervalMs$app_release()J

    move-result-wide v19

    cmp-long v11, v17, v19

    if-gez v11, :cond_b

    iget-object v11, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v11}, Lcom/gunes/tv/ChannelListFragment;->getEpgCache$app_release()Lcom/gunes/tv/EpgCache;

    move-result-object v11

    if-eqz v11, :cond_b

    .line 50
    iget-object v9, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v9}, Lcom/gunes/tv/ChannelListFragment;->getEpgCache$app_release()Lcom/gunes/tv/EpgCache;

    move-result-object v9

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v9}, Lcom/gunes/tv/EpgCache;->getXmlText()Ljava/lang/String;

    move-result-object v9

    goto :goto_6

    .line 52
    :cond_b
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$xmlText$fetched$1;

    iget-object v7, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-direct {v6, v5, v7, v13}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$xmlText$fetched$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$0:Ljava/lang/Object;

    iput-wide v14, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->J$0:J

    iput v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->I$0:I

    iput v9, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->label:I

    invoke-static {v11, v6, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v4, :cond_c

    goto/16 :goto_c

    .line 36
    :cond_c
    :goto_3
    move-object v9, v6

    check-cast v9, Ljava/lang/String;

    .line 55
    move-object v6, v9

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_e

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_d

    goto :goto_4

    .line 58
    :cond_d
    iget-object v6, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Lcom/gunes/tv/ChannelListFragment;->setLastEpgNetworkFetchAt$app_release(J)V

    .line 59
    iget-object v6, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    new-instance v7, Lcom/gunes/tv/EpgCache;

    move-wide/from16 v20, v14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-direct {v7, v9, v13, v14}, Lcom/gunes/tv/EpgCache;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v6, v7}, Lcom/gunes/tv/ChannelListFragment;->setEpgCache$app_release(Lcom/gunes/tv/EpgCache;)V

    goto :goto_5

    :cond_e
    :goto_4
    move-wide/from16 v20, v14

    .line 56
    iget-object v6, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v6}, Lcom/gunes/tv/ChannelListFragment;->getEpgCache$app_release()Lcom/gunes/tv/EpgCache;

    move-result-object v6

    if-eqz v6, :cond_f

    invoke-virtual {v6}, Lcom/gunes/tv/EpgCache;->getXmlText()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_10

    :cond_f
    const-string v9, ""

    :cond_10
    :goto_5
    move-wide/from16 v14, v20

    .line 65
    :goto_6
    move-object v6, v9

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_14

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 102
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2, v12}, Lcom/gunes/tv/ChannelListFragment;->setEpgLoading$app_release(Z)V

    .line 103
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->getPendingEpgRefreshReason$app_release()Ljava/lang/String;

    move-result-object v2

    .line 104
    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Lcom/gunes/tv/ChannelListFragment;->setPendingEpgRefreshReason$app_release(Ljava/lang/String;)V

    .line 105
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_13

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_11

    goto :goto_8

    :cond_11
    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->getEpgUrl$app_release()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_13

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_12

    goto :goto_8

    :cond_12
    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v3

    if-eqz v3, :cond_13

    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v3

    if-eqz v3, :cond_13

    .line 106
    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v3

    if-eqz v3, :cond_13

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_13

    iget-object v4, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    new-instance v5, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4, v2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    :goto_7
    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_13
    :goto_8
    return-object v0

    .line 67
    :cond_14
    :try_start_5
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v6

    check-cast v6, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$result$1;

    const/4 v8, 0x0

    invoke-direct {v7, v9, v8}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$result$1;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/Continuation;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$1:Ljava/lang/Object;

    iput-wide v14, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->J$0:J

    iput v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->I$0:I

    const/4 v13, 0x3

    iput v13, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->label:I

    invoke-static {v6, v7, v11}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v4, :cond_15

    goto/16 :goto_c

    .line 36
    :cond_15
    :goto_9
    check-cast v6, Lcom/gunes/tv/EpgParser$EpgResult;

    .line 71
    iget-object v7, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v7, v6}, Lcom/gunes/tv/ChannelListFragment;->setLastEpgResult$app_release(Lcom/gunes/tv/EpgParser$EpgResult;)V

    .line 72
    sget-object v7, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    invoke-virtual {v7, v6}, Lcom/gunes/tv/EpgDataStore;->putXmltvResult(Lcom/gunes/tv/EpgParser$EpgResult;)V

    .line 73
    invoke-virtual {v6}, Lcom/gunes/tv/EpgParser$EpgResult;->getNowNextByChannelId()Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v7

    invoke-virtual {v6}, Lcom/gunes/tv/EpgParser$EpgResult;->getDisplayNameToChannelIdNormalized()Ljava/util/Map;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Map;->size()I

    move-result v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " displayNames="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    iget-object v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getChannelEpgCache$app_release()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getChannelEpgFullCache$app_release()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_a

    :cond_16
    move v0, v12

    .line 76
    :goto_a
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v7

    check-cast v7, Lkotlin/coroutines/CoroutineContext;

    new-instance v11, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1;

    iget-object v13, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    const/4 v8, 0x0

    invoke-direct {v11, v13, v6, v8}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgParser$EpgResult;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/jvm/functions/Function2;

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$1:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$2:Ljava/lang/Object;

    iput-wide v14, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->J$0:J

    iput v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->I$0:I

    iput v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->I$1:I

    const/4 v8, 0x4

    iput v8, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->label:I

    invoke-static {v7, v11, v13}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v4, :cond_17

    goto :goto_c

    :cond_17
    move-object/from16 v22, v6

    move-object v6, v5

    move-object/from16 v5, v22

    .line 36
    :goto_b
    check-cast v7, Lcom/gunes/tv/EpgUpdateResult;

    .line 80
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v13, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;

    iget-object v8, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    if-eqz v0, :cond_18

    const/4 v12, 0x1

    :cond_18
    move-object/from16 p1, v6

    const/4 v6, 0x0

    invoke-direct {v13, v8, v7, v12, v6}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;ZLkotlin/coroutines/Continuation;)V

    check-cast v13, Lkotlin/jvm/functions/Function2;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$1:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$2:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->L$3:Ljava/lang/Object;

    iput-wide v14, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->J$0:J

    iput v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->I$0:I

    iput v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->I$1:I

    const/4 v0, 0x5

    iput v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->label:I

    invoke-static {v11, v13, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_19

    :goto_c
    return-object v4

    :cond_19
    move-object v0, v5

    .line 97
    :goto_d
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/EpgParser$EpgResult;->getEarliestNowEndMillis()Ljava/lang/Long;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->scheduleNextEpgRefresh(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/Long;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 102
    iget-object v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/gunes/tv/ChannelListFragment;->setEpgLoading$app_release(Z)V

    .line 103
    iget-object v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getPendingEpgRefreshReason$app_release()Ljava/lang/String;

    move-result-object v0

    .line 104
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Lcom/gunes/tv/ChannelListFragment;->setPendingEpgRefreshReason$app_release(Ljava/lang/String;)V

    .line 105
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_22

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1a

    goto/16 :goto_12

    :cond_1a
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->getEpgUrl$app_release()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_22

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1b

    goto/16 :goto_12

    :cond_1b
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v2

    if-eqz v2, :cond_22

    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v2

    if-eqz v2, :cond_22

    .line 106
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v2

    if-eqz v2, :cond_22

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_22

    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    new-instance v4, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3, v0}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    :goto_e
    invoke-virtual {v2, v4}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto/16 :goto_12

    .line 40
    :cond_1c
    :goto_f
    :try_start_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 102
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/gunes/tv/ChannelListFragment;->setEpgLoading$app_release(Z)V

    .line 103
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->getPendingEpgRefreshReason$app_release()Ljava/lang/String;

    move-result-object v2

    .line 104
    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Lcom/gunes/tv/ChannelListFragment;->setPendingEpgRefreshReason$app_release(Ljava/lang/String;)V

    .line 105
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_1f

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1d

    goto :goto_10

    :cond_1d
    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->getEpgUrl$app_release()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_1f

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_10

    :cond_1e
    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v3

    if-eqz v3, :cond_1f

    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 106
    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v3

    if-eqz v3, :cond_1f

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_1f

    iget-object v4, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    new-instance v5, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4, v2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_1f
    :goto_10
    return-object v0

    .line 100
    :goto_11
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v10, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 102
    iget-object v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/gunes/tv/ChannelListFragment;->setEpgLoading$app_release(Z)V

    .line 103
    iget-object v0, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getPendingEpgRefreshReason$app_release()Ljava/lang/String;

    move-result-object v0

    .line 104
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Lcom/gunes/tv/ChannelListFragment;->setPendingEpgRefreshReason$app_release(Ljava/lang/String;)V

    .line 105
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_22

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_12

    :cond_20
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->getEpgUrl$app_release()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_22

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_21

    goto :goto_12

    :cond_21
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v2

    if-eqz v2, :cond_22

    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v2

    if-eqz v2, :cond_22

    .line 106
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v2

    if-eqz v2, :cond_22

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_22

    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    new-instance v4, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3, v0}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    goto/16 :goto_e

    .line 112
    :cond_22
    :goto_12
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 102
    :goto_13
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/gunes/tv/ChannelListFragment;->setEpgLoading$app_release(Z)V

    .line 103
    iget-object v2, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->getPendingEpgRefreshReason$app_release()Ljava/lang/String;

    move-result-object v2

    .line 104
    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Lcom/gunes/tv/ChannelListFragment;->setPendingEpgRefreshReason$app_release(Ljava/lang/String;)V

    .line 105
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_23

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_23

    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->getEpgUrl$app_release()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_23

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_23

    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v3

    if-eqz v3, :cond_23

    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v3

    if-eqz v3, :cond_23

    .line 106
    iget-object v3, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v3

    if-eqz v3, :cond_23

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_23

    iget-object v4, v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    new-instance v5, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4, v2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_23
    throw v0
.end method
