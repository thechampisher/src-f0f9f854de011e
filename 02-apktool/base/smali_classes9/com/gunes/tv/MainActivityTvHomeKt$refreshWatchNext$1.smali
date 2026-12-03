.class final Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityTvHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityTvHomeKt;->refreshWatchNext(Lcom/gunes/tv/MainActivity;)V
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
    c = "com.gunes.tv.MainActivityTvHomeKt$refreshWatchNext$1"
    f = "MainActivityTvHome.kt"
    i = {
        0x0,
        0x1,
        0x1
    }
    l = {
        0x2e,
        0x2f
    }
    m = "invokeSuspend"
    n = {
        "vodDao",
        "vodDao",
        "items"
    }
    s = {
        "L$0",
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $this_refreshWatchNext:Lcom/gunes/tv/MainActivity;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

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
            "Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->$this_refreshWatchNext:Lcom/gunes/tv/MainActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->$this_refreshWatchNext:Lcom/gunes/tv/MainActivity;

    invoke-direct {p1, v0, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;-><init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 43
    iget v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/VodDao;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/VodDao;

    :try_start_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 45
    :try_start_2
    iget-object p1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->$this_refreshWatchNext:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getVodDatabase$app_release()Lcom/gunes/tv/VodDatabase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/VodDatabase;->vodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    .line 46
    iget-object p1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->$this_refreshWatchNext:Lcom/gunes/tv/MainActivity;

    check-cast p1, Landroid/content/Context;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->L$0:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->label:I

    invoke-static {p1, v1, v5}, Lcom/gunes/tv/TvHomeRefreshPersistenceKt;->buildVisibleWatchNextItemsForTvHome(Landroid/content/Context;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 43
    :cond_3
    :goto_0
    check-cast p1, Ljava/util/List;

    .line 48
    iget-object v3, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->$this_refreshWatchNext:Lcom/gunes/tv/MainActivity;

    check-cast v3, Landroid/content/Context;

    .line 49
    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    .line 47
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->L$0:Ljava/lang/Object;

    iput-object p1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->L$1:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->label:I

    invoke-static {v3, v1, v5}, Lcom/gunes/tv/TvHomeRefreshPersistenceKt;->buildVisibleWatchlistPreviewItemsForTvHome(Landroid/content/Context;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    :goto_1
    return-object v0

    :cond_4
    move-object v0, p1

    move-object p1, v1

    .line 43
    :goto_2
    check-cast p1, Ljava/util/List;

    .line 51
    iget-object v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->$this_refreshWatchNext:Lcom/gunes/tv/MainActivity;

    invoke-static {v1}, Lcom/gunes/tv/MainActivityTvHomeKt;->getTvHomeScreenManager(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/TvHomeScreenManager;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->updateWatchNextRow(Ljava/util/List;Ljava/util/List;)V

    .line 52
    iget-object v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;->$this_refreshWatchNext:Lcom/gunes/tv/MainActivity;

    invoke-static {v1}, Lcom/gunes/tv/MainActivityTvHomeKt;->getTvHomeScreenManager(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/TvHomeScreenManager;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->updateContinueWatchingChannel(Ljava/util/List;Ljava/util/List;)J
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception p1

    .line 54
    :try_start_3
    const-string v0, "TvHome"

    const-string v1, "Watch Next guncellenemedi"

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 56
    :goto_3
    invoke-static {v4}, Lcom/gunes/tv/MainActivityTvHomeKt;->access$setRefreshingWatchNext$p(Z)V

    .line 58
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 56
    :goto_4
    invoke-static {v4}, Lcom/gunes/tv/MainActivityTvHomeKt;->access$setRefreshingWatchNext$p(Z)V

    throw p1
.end method
