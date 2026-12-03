.class final Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityTvHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityTvHomeKt;->requestPreviewChannelApprovalIfNeeded(Lcom/gunes/tv/MainActivity;)V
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
    c = "com.gunes.tv.MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1"
    f = "MainActivityTvHome.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x92,
        0x96,
        0xb6
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "mgr",
        "prefs",
        "vodDao",
        "needsReset",
        "$this$launch",
        "mgr",
        "prefs",
        "vodDao",
        "continueItems",
        "needsReset",
        "$this$launch",
        "mgr",
        "prefs",
        "vodDao",
        "continueItems",
        "watchPreviewItems",
        "sharedPrefs",
        "favJson",
        "channels",
        "recentTv",
        "recentRadio",
        "needsReset",
        "continueChannelId",
        "favChannelId",
        "watchChannelId",
        "recentTvChannelId",
        "recentRadioChannelId"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "I$0",
        "J$0",
        "J$1",
        "J$2",
        "J$3",
        "J$4"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

.field I$0:I

.field J$0:J

.field J$1:J

.field J$2:J

.field J$3:J

.field J$4:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$10:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    invoke-direct {v0, v1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;-><init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 35

    move-object/from16 v1, p0

    const-string/jumbo v0, "recently_watched_radios"

    const-string v2, "Preview channels guncellendi: continue="

    iget-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 133
    iget v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->label:I

    const-string v7, "channel_setup_version"

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, 0x1

    const-string v11, "TvHome"

    const/4 v12, 0x0

    if-eqz v5, :cond_3

    if-eq v5, v10, :cond_2

    if-eq v5, v9, :cond_1

    if-ne v5, v8, :cond_0

    iget-wide v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->J$4:J

    iget-wide v8, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->J$3:J

    iget-wide v13, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->J$2:J

    move-object v15, v7

    iget-wide v6, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->J$1:J

    move-wide/from16 v16, v6

    iget-wide v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->J$0:J

    iget v0, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->I$0:I

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$10:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$9:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$8:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$7:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$6:Ljava/lang/Object;

    check-cast v7, Landroid/content/SharedPreferences;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$5:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$3:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodDao;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$2:Ljava/lang/Object;

    check-cast v7, Landroid/content/SharedPreferences;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$1:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/TvHomeScreenManager;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v12, v10

    move-object/from16 v23, v11

    move-object/from16 v18, v15

    move-wide v10, v8

    move-wide/from16 v8, v16

    goto/16 :goto_5

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    move-object v15, v7

    iget v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->I$0:I

    iget-object v6, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$4:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$3:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodDao;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$2:Ljava/lang/Object;

    check-cast v9, Landroid/content/SharedPreferences;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$1:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/TvHomeScreenManager;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v8, v9

    move-object v9, v7

    move-object v7, v8

    move-object/from16 v8, p1

    goto/16 :goto_2

    :cond_2
    move-object v15, v7

    iget v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->I$0:I

    iget-object v6, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$3:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/VodDao;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$2:Ljava/lang/Object;

    check-cast v7, Landroid/content/SharedPreferences;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$1:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/TvHomeScreenManager;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v13, v7

    move-object v7, v6

    move-object v6, v13

    move v13, v5

    move-object/from16 v5, p1

    goto :goto_1

    :catchall_0
    move-exception v0

    move/from16 v17, v12

    goto/16 :goto_9

    :cond_3
    move-object v15, v7

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 135
    :try_start_3
    iget-object v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    invoke-static {v5}, Lcom/gunes/tv/MainActivityTvHomeKt;->getTvHomeScreenManager(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/TvHomeScreenManager;

    move-result-object v6

    .line 136
    iget-object v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    const-string/jumbo v7, "tv_home_screen"

    invoke-virtual {v5, v7, v12}, Lcom/gunes/tv/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 137
    invoke-interface {v7, v15, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/16 v13, 0x9

    if-ge v5, v13, :cond_4

    move v13, v10

    goto :goto_0

    :cond_4
    move v13, v12

    :goto_0
    if-eqz v13, :cond_5

    .line 139
    :try_start_4
    const-string v14, "Kanal versiyonu guncellendi, eski kanallar temizleniyor"

    invoke-static {v11, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    invoke-virtual {v6}, Lcom/gunes/tv/TvHomeScreenManager;->resetAllChannels()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 143
    :cond_5
    :try_start_5
    invoke-virtual {v6}, Lcom/gunes/tv/TvHomeScreenManager;->setupPreviewChannels()V

    .line 145
    iget-object v14, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v14}, Lcom/gunes/tv/MainActivity;->getVodDatabase$app_release()Lcom/gunes/tv/VodDatabase;

    move-result-object v14

    invoke-virtual {v14}, Lcom/gunes/tv/VodDatabase;->vodDao()Lcom/gunes/tv/VodDao;

    move-result-object v14

    .line 147
    iget-object v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    check-cast v5, Landroid/content/Context;

    .line 148
    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    .line 146
    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$1:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$2:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$3:Ljava/lang/Object;

    iput v13, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->I$0:I

    iput v10, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->label:I

    invoke-static {v5, v14, v8}, Lcom/gunes/tv/TvHomeRefreshPersistenceKt;->buildVisibleWatchNextItemsForTvHome(Landroid/content/Context;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_6

    goto/16 :goto_4

    :cond_6
    move-object v10, v6

    move-object v6, v7

    move-object v7, v14

    .line 133
    :goto_1
    check-cast v5, Ljava/util/List;

    .line 151
    iget-object v8, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    check-cast v8, Landroid/content/Context;

    .line 152
    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    .line 150
    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$0:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$1:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$2:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$3:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$4:Ljava/lang/Object;

    iput v13, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->I$0:I

    iput v9, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->label:I

    invoke-static {v8, v7, v14}, Lcom/gunes/tv/TvHomeRefreshPersistenceKt;->buildVisibleWatchlistPreviewItemsForTvHome(Landroid/content/Context;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v4, :cond_7

    goto/16 :goto_4

    :cond_7
    move-object v9, v7

    move-object v7, v6

    move-object v6, v5

    move v5, v13

    .line 133
    :goto_2
    check-cast v8, Ljava/util/List;

    .line 154
    invoke-virtual {v10, v6, v8}, Lcom/gunes/tv/TvHomeScreenManager;->updateContinueWatchingChannel(Ljava/util/List;Ljava/util/List;)J

    move-result-wide v19

    .line 159
    iget-object v12, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    const-string v13, "favorites"

    const/4 v14, 0x0

    invoke-virtual {v12, v13, v14}, Lcom/gunes/tv/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v12

    .line 160
    const-string v13, "global_tv_favorites"

    const/4 v14, 0x0

    invoke-interface {v12, v13, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v13, :cond_8

    .line 163
    :try_start_6
    new-instance v14, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1$channels$type$1;

    invoke-direct {v14}, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1$channels$type$1;-><init>()V

    invoke-virtual {v14}, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1$channels$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v14
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move-object/from16 p1, v9

    .line 164
    :try_start_7
    iget-object v9, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v9}, Lcom/gunes/tv/MainActivity;->getGson$app_release()Lcom/google/gson/Gson;

    move-result-object v9

    invoke-virtual {v9, v13, v14}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    if-nez v9, :cond_9

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v9
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_3

    :catch_0
    move-object/from16 p1, v9

    .line 166
    :catch_1
    :try_start_8
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v9

    goto :goto_3

    :cond_8
    move-object/from16 p1, v9

    .line 169
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v9

    .line 171
    :cond_9
    :goto_3
    invoke-virtual {v10, v9}, Lcom/gunes/tv/TvHomeScreenManager;->updateFavoritesChannel(Ljava/util/List;)J

    move-result-wide v22

    .line 173
    invoke-virtual {v10, v8}, Lcom/gunes/tv/TvHomeScreenManager;->updateWatchlistChannel(Ljava/util/List;)J

    move-result-wide v24

    .line 174
    invoke-virtual {v10, v6, v8}, Lcom/gunes/tv/TvHomeScreenManager;->updateWatchNextRow(Ljava/util/List;Ljava/util/List;)V

    const/16 v17, 0x0

    .line 175
    invoke-static/range {v17 .. v17}, Lcom/gunes/tv/MainActivityTvHomeKt;->access$setRefreshingWatchNext$p(Z)V

    .line 177
    iget-object v14, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    move-object/from16 v31, v6

    const-string/jumbo v6, "recently_watched"

    move-object/from16 v32, v8

    const-string/jumbo v8, "recently_watched_channels"

    invoke-static {v14, v6, v8}, Lcom/gunes/tv/MainActivityTvHomeKt;->access$loadRecentChannels(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    .line 178
    iget-object v8, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    invoke-static {v8, v0, v0}, Lcom/gunes/tv/MainActivityTvHomeKt;->access$loadRecentChannels(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 179
    invoke-virtual {v10, v6}, Lcom/gunes/tv/TvHomeScreenManager;->updateRecentTvChannel(Ljava/util/List;)J

    move-result-wide v26

    .line 180
    invoke-virtual {v10, v0}, Lcom/gunes/tv/TvHomeScreenManager;->updateRecentRadioChannel(Ljava/util/List;)J

    move-result-wide v28

    .line 182
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v8

    check-cast v8, Lkotlin/coroutines/CoroutineContext;

    new-instance v18, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1$1;

    iget-object v14, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;

    const/16 v30, 0x0

    move-object/from16 v21, v14

    invoke-direct/range {v18 .. v30}, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1$1;-><init>(JLcom/gunes/tv/MainActivity;JJJJLkotlin/coroutines/Continuation;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    move-object/from16 v21, v13

    move-object/from16 v13, v18

    move-object/from16 v18, v15

    move-wide/from16 v14, v19

    move-object/from16 v20, v9

    move-object/from16 v19, v12

    move-wide/from16 v33, v22

    move-object/from16 v22, v8

    move-object/from16 v23, v11

    move-wide/from16 v8, v33

    move-wide/from16 v11, v24

    :try_start_9
    check-cast v13, Lkotlin/jvm/functions/Function2;

    move-object/from16 v24, v0

    move-object v0, v1

    check-cast v0, Lkotlin/coroutines/Continuation;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$0:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$1:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$2:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v31 .. v31}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$4:Ljava/lang/Object;

    invoke-static/range {v32 .. v32}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$7:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$8:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$9:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->L$10:Ljava/lang/Object;

    iput v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->I$0:I

    iput-wide v14, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->J$0:J

    iput-wide v8, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->J$1:J

    iput-wide v11, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->J$2:J

    move v3, v5

    move-wide/from16 v5, v26

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->J$3:J

    move-wide/from16 v26, v5

    move-wide/from16 v5, v28

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->J$4:J

    move/from16 p1, v3

    const/4 v3, 0x3

    iput v3, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->label:I

    move-object/from16 v3, v22

    invoke-static {v3, v13, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_a

    :goto_4
    return-object v4

    :cond_a
    move/from16 v0, p1

    move-wide v3, v5

    move-wide v5, v14

    move-wide v13, v11

    move-object v12, v10

    move-wide/from16 v10, v26

    .line 190
    :goto_5
    invoke-virtual {v12}, Lcom/gunes/tv/TvHomeScreenManager;->ensureOwnChannelsBrowsable()V

    if-eqz v0, :cond_b

    .line 192
    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move-object/from16 v15, v18

    const/16 v7, 0x9

    invoke-interface {v0, v15, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 195
    :cond_b
    const-string/jumbo v0, "requestPreviewChannelApprovalIfNeeded"

    invoke-virtual {v12, v0}, Lcom/gunes/tv/TvHomeScreenManager;->dumpOwnChannelsState(Ljava/lang/String;)V

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", fav="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", watch="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", recentTv="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", recentRadio="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    move-object/from16 v2, v23

    .line 196
    :try_start_a
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast v0, Ljava/io/Serializable;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    const/16 v17, 0x0

    goto :goto_8

    :catch_2
    move-exception v0

    goto :goto_6

    :catch_3
    move-exception v0

    move-object/from16 v2, v23

    goto :goto_6

    :catchall_1
    move-exception v0

    const/16 v17, 0x0

    goto :goto_9

    :catch_4
    move-exception v0

    move-object v2, v11

    .line 201
    :goto_6
    :try_start_b
    const-string v3, "Preview channel kurulumu yapilamadi"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 202
    iget-object v0, v1, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;->$this_requestPreviewChannelApprovalIfNeeded:Lcom/gunes/tv/MainActivity;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    :try_start_c
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 203
    invoke-static {v0}, Lcom/gunes/tv/MainActivityTvHomeKt;->getTvHomeScreenManager(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/TvHomeScreenManager;

    move-result-object v0

    .line 204
    invoke-virtual {v0}, Lcom/gunes/tv/TvHomeScreenManager;->setupPreviewChannels()V

    .line 205
    invoke-virtual {v0}, Lcom/gunes/tv/TvHomeScreenManager;->ensureOwnChannelsBrowsable()V

    .line 206
    const-string/jumbo v3, "requestPreviewChannelApprovalIfNeeded_recovery"

    invoke-virtual {v0, v3}, Lcom/gunes/tv/TvHomeScreenManager;->dumpOwnChannelsState(Ljava/lang/String;)V

    .line 207
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 202
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v0

    :try_start_d
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 207
    :goto_7
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v3

    if-eqz v3, :cond_c

    .line 208
    const-string v4, "Preview channel recovery basarisiz"

    invoke-static {v2, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 207
    :cond_c
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    const/16 v17, 0x0

    .line 211
    :goto_8
    invoke-static/range {v17 .. v17}, Lcom/gunes/tv/MainActivityTvHomeKt;->access$setRefreshingPreviewChannels$p(Z)V

    .line 213
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 211
    :goto_9
    invoke-static/range {v17 .. v17}, Lcom/gunes/tv/MainActivityTvHomeKt;->access$setRefreshingPreviewChannels$p(Z)V

    throw v0
.end method
