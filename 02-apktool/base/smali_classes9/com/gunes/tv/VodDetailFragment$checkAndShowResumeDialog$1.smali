.class final Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment;->checkAndShowResumeDialog(Lcom/gunes/tv/Episode;)V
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
    c = "com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1"
    f = "VodDetailFragment.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x70a,
        0x711
    }
    m = "invokeSuspend"
    n = {
        "playbackState",
        "startPositionMs",
        "durationMs",
        "canResume"
    }
    s = {
        "L$0",
        "J$0",
        "J$1",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $episode:Lcom/gunes/tv/Episode;

.field final synthetic $episodeStreamId:Ljava/lang/String;

.field I$0:I

.field J$0:J

.field J$1:J

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;Lcom/gunes/tv/Episode;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDetailFragment;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/Episode;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->$episodeStreamId:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->$episode:Lcom/gunes/tv/Episode;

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

    new-instance p1, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->$episodeStreamId:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->$episode:Lcom/gunes/tv/Episode;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;-><init>(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;Lcom/gunes/tv/Episode;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1801
    iget v2, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/PlaybackState;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1802
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodDetailFragment;->access$getVodDao(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/VodDao;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v5, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->$episodeStreamId:Ljava/lang/String;

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v4, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->label:I

    invoke-static {v2, v5, v6}, Lcom/gunes/tv/VodPlaybackResolverKt;->resolvePlaybackStateForStream(Lcom/gunes/tv/VodDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_3

    goto :goto_5

    :cond_3
    :goto_0
    check-cast v2, Lcom/gunes/tv/PlaybackState;

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    const-wide/16 v5, 0x0

    if-eqz v2, :cond_5

    .line 1803
    invoke-virtual {v2}, Lcom/gunes/tv/PlaybackState;->getLastPositionMs()J

    move-result-wide v7

    move-wide v12, v7

    goto :goto_2

    :cond_5
    move-wide v12, v5

    :goto_2
    if-eqz v2, :cond_6

    .line 1804
    invoke-virtual {v2}, Lcom/gunes/tv/PlaybackState;->getDurationMs()J

    move-result-wide v7

    goto :goto_3

    :cond_6
    move-wide v7, v5

    :goto_3
    const-wide/16 v9, 0x2710

    cmp-long v9, v12, v9

    if-lez v9, :cond_7

    cmp-long v5, v7, v5

    if-lez v5, :cond_7

    const/16 v5, 0x64

    int-to-long v5, v5

    mul-long/2addr v5, v12

    .line 1807
    div-long/2addr v5, v7

    const-wide/16 v9, 0x62

    cmp-long v5, v5, v9

    if-gez v5, :cond_7

    goto :goto_4

    :cond_7
    const/4 v4, 0x0

    :goto_4
    move v11, v4

    .line 1809
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v9, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;

    iget-object v10, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v14, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->$episode:Lcom/gunes/tv/Episode;

    const/4 v15, 0x0

    invoke-direct/range {v9 .. v15}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;-><init>(Lcom/gunes/tv/VodDetailFragment;ZJLcom/gunes/tv/Episode;Lkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->L$0:Ljava/lang/Object;

    iput-wide v12, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->J$0:J

    iput-wide v7, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->J$1:J

    iput v11, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->I$0:I

    iput v3, v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->label:I

    invoke-static {v4, v9, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_8

    :goto_5
    return-object v1

    .line 1831
    :cond_8
    :goto_6
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
