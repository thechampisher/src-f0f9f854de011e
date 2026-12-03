.class final Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TvChannelInitializerReceiver.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/TvChannelInitializerReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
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
    c = "com.gunes.tv.TvChannelInitializerReceiver$onReceive$1"
    f = "TvChannelInitializerReceiver.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x1e,
        0x1f
    }
    m = "invokeSuspend"
    n = {
        "appContext",
        "mgr",
        "db",
        "vodDao",
        "appContext",
        "mgr",
        "db",
        "vodDao",
        "continueItems"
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
        "L$4"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/TvChannelInitializerReceiver;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/gunes/tv/TvChannelInitializerReceiver;Landroid/content/BroadcastReceiver$PendingResult;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/gunes/tv/TvChannelInitializerReceiver;",
            "Landroid/content/BroadcastReceiver$PendingResult;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->this$0:Lcom/gunes/tv/TvChannelInitializerReceiver;

    iput-object p3, p0, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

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

    new-instance p1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;

    iget-object v0, p0, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->this$0:Lcom/gunes/tv/TvChannelInitializerReceiver;

    iget-object v2, p0, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;-><init>(Landroid/content/Context;Lcom/gunes/tv/TvChannelInitializerReceiver;Landroid/content/BroadcastReceiver$PendingResult;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    const-string/jumbo v2, "recently_watched_radios"

    const-string v3, "Son Dinlenen Radyo: "

    const-string v0, "Sonra Izle: "

    const-string v4, "Favori Kanallar: "

    const-string v5, "En Son Izlenen TV: "

    const-string v6, "Izlemeye Devam Et: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    .line 22
    iget v8, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->label:I

    const/4 v9, 0x2

    const/4 v10, 0x1

    const-string v11, " program eklendi"

    const-string v12, "getString(...)"

    const-string v13, "TvChannelInit"

    if-eqz v8, :cond_2

    if-eq v8, v10, :cond_1

    if-ne v8, v9, :cond_0

    iget-object v7, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v8, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$3:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodDao;

    iget-object v8, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$2:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodDatabase;

    iget-object v8, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$1:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/TvHomeScreenManager;

    iget-object v9, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$0:Ljava/lang/Object;

    check-cast v9, Landroid/content/Context;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v10, v9

    move-object v9, v8

    move-object/from16 v8, p1

    goto/16 :goto_2

    :catch_0
    move-exception v0

    move-object/from16 v16, v3

    goto/16 :goto_9

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v8, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$3:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodDao;

    iget-object v10, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$2:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/VodDatabase;

    iget-object v14, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$1:Ljava/lang/Object;

    check-cast v14, Lcom/gunes/tv/TvHomeScreenManager;

    iget-object v15, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$0:Ljava/lang/Object;

    check-cast v15, Landroid/content/Context;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v9, v15

    move-object v15, v10

    move-object/from16 v10, p1

    goto :goto_0

    :catch_1
    move-exception v0

    move-object/from16 v16, v3

    move-object v8, v14

    move-object v9, v15

    goto/16 :goto_9

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 24
    :try_start_2
    iget-object v8, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->$context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    .line 25
    new-instance v14, Lcom/gunes/tv/TvHomeScreenManager;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v14, v8}, Lcom/gunes/tv/TvHomeScreenManager;-><init>(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_a
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 28
    :try_start_3
    sget-object v15, Lcom/gunes/tv/VodDatabase;->Companion:Lcom/gunes/tv/VodDatabase$Companion;

    invoke-virtual {v15, v8}, Lcom/gunes/tv/VodDatabase$Companion;->getDatabase(Landroid/content/Context;)Lcom/gunes/tv/VodDatabase;

    move-result-object v15

    .line 29
    invoke-virtual {v15}, Lcom/gunes/tv/VodDatabase;->vodDao()Lcom/gunes/tv/VodDao;

    move-result-object v9

    .line 30
    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v8, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$0:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$1:Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_7
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object/from16 p1, v14

    :try_start_4
    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$2:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$3:Ljava/lang/Object;

    const/4 v14, 0x1

    iput v14, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->label:I

    invoke-static {v8, v9, v10}, Lcom/gunes/tv/TvHomeRefreshPersistenceKt;->buildVisibleWatchNextItemsForTvHome(Landroid/content/Context;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-ne v10, v7, :cond_3

    goto :goto_1

    :cond_3
    move-object v14, v9

    move-object v9, v8

    move-object v8, v14

    move-object/from16 v14, p1

    .line 22
    :goto_0
    :try_start_5
    check-cast v10, Ljava/util/List;

    .line 32
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 p1, v15

    .line 33
    move-object v15, v1

    check-cast v15, Lkotlin/coroutines/Continuation;

    .line 31
    iput-object v9, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$0:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$1:Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v17, v14

    :try_start_6
    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$2:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$3:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->L$4:Ljava/lang/Object;

    const/4 v14, 0x2

    iput v14, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->label:I

    invoke-static {v9, v8, v15}, Lcom/gunes/tv/TvHomeRefreshPersistenceKt;->buildVisibleWatchlistPreviewItemsForTvHome(Landroid/content/Context;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-ne v8, v7, :cond_4

    :goto_1
    return-object v7

    :cond_4
    move-object v7, v10

    move-object v10, v9

    move-object/from16 v9, v17

    .line 22
    :goto_2
    :try_start_7
    check-cast v8, Ljava/util/List;

    .line 35
    move-object v14, v7

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_6

    move-object v14, v8

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_5

    goto :goto_3

    .line 43
    :cond_5
    const-string v6, "preview_channel_id_continue"

    .line 44
    sget v14, Lcom/gunes/tv/R$string;->tv_preview_channel_continue_title:I

    invoke-virtual {v10, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    sget v15, Lcom/gunes/tv/R$string;->tv_preview_channel_continue_desc:I

    invoke-virtual {v10, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    invoke-virtual {v9, v6, v14, v15}, Lcom/gunes/tv/TvHomeScreenManager;->setupSingleChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    const-string v6, "Izlemeye Devam Et: bos kanal olusturuldu"

    invoke-static {v13, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v16, v3

    goto :goto_4

    .line 36
    :cond_6
    :goto_3
    invoke-virtual {v9, v7, v8}, Lcom/gunes/tv/TvHomeScreenManager;->updateContinueWatchingChannel(Ljava/util/List;Ljava/util/List;)J

    .line 39
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v14

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v15
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-object/from16 v16, v3

    :try_start_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " devam, "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " sonra izle program eklendi"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 37
    invoke-static {v13, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    :goto_4
    move-object v3, v8

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    .line 50
    invoke-virtual {v9, v8}, Lcom/gunes/tv/TvHomeScreenManager;->updateWatchlistChannel(Ljava/util/List;)J

    .line 51
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 54
    :cond_7
    const-string v0, "preview_channel_id_watchlist"

    .line 55
    sget v3, Lcom/gunes/tv/R$string;->tv_preview_channel_watchlist_title:I

    invoke-virtual {v10, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    sget v6, Lcom/gunes/tv/R$string;->tv_preview_channel_watchlist_desc:I

    invoke-virtual {v10, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-virtual {v9, v0, v3, v6}, Lcom/gunes/tv/TvHomeScreenManager;->setupSingleChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const-string v0, "Sonra Izle: bos kanal olusturuldu"

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    :goto_5
    invoke-virtual {v9, v7, v8}, Lcom/gunes/tv/TvHomeScreenManager;->updateWatchNextRow(Ljava/util/List;Ljava/util/List;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_a

    :catch_2
    move-exception v0

    goto :goto_6

    :catch_3
    move-exception v0

    move-object/from16 v16, v3

    :goto_6
    move-object v8, v9

    move-object v9, v10

    goto :goto_9

    :catch_4
    move-exception v0

    move-object/from16 v16, v3

    goto :goto_7

    :catch_5
    move-exception v0

    move-object/from16 v16, v3

    move-object/from16 v17, v14

    :goto_7
    move-object/from16 v8, v17

    goto :goto_9

    :catch_6
    move-exception v0

    move-object/from16 v16, v3

    goto :goto_8

    :catch_7
    move-exception v0

    move-object/from16 v16, v3

    move-object/from16 p1, v14

    :goto_8
    move-object v9, v8

    move-object/from16 v8, p1

    .line 62
    :goto_9
    :try_start_9
    const-string v3, "Database okunamadi, bos kanallar olusturuluyor"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v13, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    invoke-virtual {v8}, Lcom/gunes/tv/TvHomeScreenManager;->setupPreviewChannels()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_a
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    move-object v10, v9

    move-object v9, v8

    .line 67
    :goto_a
    :try_start_a
    const-string v0, "favorites"

    const/4 v3, 0x0

    invoke-virtual {v10, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 68
    const-string v3, "global_tv_favorites"

    const/4 v6, 0x0

    invoke-interface {v0, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 69
    const-string v3, "Favori Kanallar: bos kanal olusturuldu"

    const-string v6, "preview_channel_id_favorites"

    if-eqz v0, :cond_a

    .line 70
    :try_start_b
    new-instance v7, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1$type$1;

    invoke-direct {v7}, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1$type$1;-><init>()V

    invoke-virtual {v7}, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v7

    .line 71
    new-instance v8, Lcom/google/gson/Gson;

    invoke-direct {v8}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v8, v0, v7}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_8

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 72
    :cond_8
    move-object v7, v0

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_9

    .line 73
    invoke-virtual {v9, v0}, Lcom/gunes/tv/TvHomeScreenManager;->updateFavoritesChannel(Ljava/util/List;)J

    .line 74
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    .line 78
    :cond_9
    sget v0, Lcom/gunes/tv/R$string;->tv_preview_channel_favorites_title:I

    invoke-virtual {v10, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    sget v4, Lcom/gunes/tv/R$string;->tv_preview_channel_favorites_desc:I

    invoke-virtual {v10, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    invoke-virtual {v9, v6, v0, v4}, Lcom/gunes/tv/TvHomeScreenManager;->setupSingleChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-static {v13, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    .line 86
    :cond_a
    sget v0, Lcom/gunes/tv/R$string;->tv_preview_channel_favorites_title:I

    invoke-virtual {v10, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    sget v4, Lcom/gunes/tv/R$string;->tv_preview_channel_favorites_desc:I

    invoke-virtual {v10, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    invoke-virtual {v9, v6, v0, v4}, Lcom/gunes/tv/TvHomeScreenManager;->setupSingleChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-static {v13, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_8
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    goto :goto_b

    :catch_8
    move-exception v0

    .line 92
    :try_start_c
    const-string v3, "Favori kanallar okunamadi"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v13, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_a
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 96
    :goto_b
    :try_start_d
    iget-object v0, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->this$0:Lcom/gunes/tv/TvChannelInitializerReceiver;

    .line 97
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 98
    const-string/jumbo v3, "recently_watched"

    .line 99
    const-string/jumbo v4, "recently_watched_channels"

    .line 96
    invoke-static {v0, v10, v3, v4}, Lcom/gunes/tv/TvChannelInitializerReceiver;->access$loadRecentChannels(Lcom/gunes/tv/TvChannelInitializerReceiver;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 101
    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    .line 102
    invoke-virtual {v9, v0}, Lcom/gunes/tv/TvHomeScreenManager;->updateRecentTvChannel(Ljava/util/List;)J

    .line 103
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    goto :goto_c

    .line 106
    :cond_b
    const-string v0, "preview_channel_id_recent_tv"

    .line 107
    sget v3, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_tv_title:I

    invoke-virtual {v10, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    sget v4, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_tv_desc:I

    invoke-virtual {v10, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-virtual {v9, v0, v3, v4}, Lcom/gunes/tv/TvHomeScreenManager;->setupSingleChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    :goto_c
    iget-object v0, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->this$0:Lcom/gunes/tv/TvChannelInitializerReceiver;

    invoke-static {v0, v10, v2, v2}, Lcom/gunes/tv/TvChannelInitializerReceiver;->access$loadRecentChannels(Lcom/gunes/tv/TvChannelInitializerReceiver;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 117
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_c

    .line 118
    invoke-virtual {v9, v0}, Lcom/gunes/tv/TvHomeScreenManager;->updateRecentRadioChannel(Ljava/util/List;)J

    .line 119
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v16

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    goto :goto_d

    .line 122
    :cond_c
    const-string v0, "preview_channel_id_recent_radio"

    .line 123
    sget v2, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_radio_title:I

    invoke-virtual {v10, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 124
    sget v3, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_radio_desc:I

    invoke-virtual {v10, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    invoke-virtual {v9, v0, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->setupSingleChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_9
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    goto :goto_d

    :catch_9
    move-exception v0

    .line 128
    :try_start_e
    const-string v2, "Recent TV/radyo kanallari okunamadi"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v13, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    .line 131
    :goto_d
    invoke-virtual {v9}, Lcom/gunes/tv/TvHomeScreenManager;->ensureOwnChannelsBrowsable()V

    .line 132
    const-string v0, "INITIALIZE_PROGRAMS"

    invoke-virtual {v9, v0}, Lcom/gunes/tv/TvHomeScreenManager;->dumpOwnChannelsState(Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_a
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    goto :goto_e

    :catchall_0
    move-exception v0

    goto :goto_f

    :catch_a
    move-exception v0

    .line 134
    :try_start_f
    const-string v2, "Kanallar olusturulamadi"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v13, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    .line 136
    :goto_e
    iget-object v0, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 138
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 136
    :goto_f
    iget-object v2, v1, Lcom/gunes/tv/TvChannelInitializerReceiver$onReceive$1;->$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    throw v0
.end method
