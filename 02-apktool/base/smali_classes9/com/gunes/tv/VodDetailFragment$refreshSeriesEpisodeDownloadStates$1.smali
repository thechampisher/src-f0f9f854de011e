.class final Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment;->refreshSeriesEpisodeDownloadStates()V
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
    c = "com.gunes.tv.VodDetailFragment$refreshSeriesEpisodeDownloadStates$1"
    f = "VodDetailFragment.kt"
    i = {
        0x0
    }
    l = {
        0x585
    }
    m = "invokeSuspend"
    n = {
        "foundMap"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $seasonsSnapshot:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Season;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/gunes/tv/VodDetailFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Season;",
            ">;",
            "Lcom/gunes/tv/VodDetailFragment;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->$seasonsSnapshot:Ljava/util/List;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iput-object p3, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->$ctx:Landroid/content/Context;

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

    new-instance p1, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->$seasonsSnapshot:Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->$ctx:Landroid/content/Context;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;-><init>(Ljava/util/List;Lcom/gunes/tv/VodDetailFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1403
    iget v1, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1404
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p1, Ljava/util/Map;

    .line 1405
    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->$seasonsSnapshot:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/Season;

    .line 1406
    invoke-virtual {v3}, Lcom/gunes/tv/Season;->getEpisodes()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/Episode;

    .line 1407
    iget-object v5, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v6, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->$ctx:Landroid/content/Context;

    invoke-static {v5, v6, v4}, Lcom/gunes/tv/VodDetailFragment;->access$findEpisodeDownloadedStatus(Lcom/gunes/tv/VodDetailFragment;Landroid/content/Context;Lcom/gunes/tv/Episode;)Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 1409
    invoke-virtual {v4}, Lcom/gunes/tv/Episode;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1413
    :cond_4
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1$1;

    iget-object v4, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    const/4 v5, 0x0

    invoke-direct {v3, v4, p1, v5}, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1$1;-><init>(Lcom/gunes/tv/VodDetailFragment;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/VodDetailFragment$refreshSeriesEpisodeDownloadStates$1;->label:I

    invoke-static {v1, v3, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    .line 1419
    :cond_5
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
