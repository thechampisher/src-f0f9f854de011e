.class final Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->resolveFastestSourcePreFlight(Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/ChannelStreamSource;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelStreamHealthManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1953:1\n1869#2,2:1954\n295#2,2:1956\n*S KotlinDebug\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2\n*L\n599#1:1954,2\n630#1:1956,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/ChannelStreamSource;",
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
    c = "com.gunes.tv.ChannelStreamHealthManager$resolveFastestSourcePreFlight$2"
    f = "ChannelStreamHealthManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x272
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope",
        "sources",
        "winnerDeferred",
        "remainingProbes",
        "raceParentJob"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $providerHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $providerId:Ljava/lang/String;

.field final synthetic $timeoutMs:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/Channel;JLjava/util/Map;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/Channel;",
            "J",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$channel:Lcom/gunes/tv/Channel;

    iput-wide p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$timeoutMs:J

    iput-object p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$providerHeaders:Ljava/util/Map;

    iput-object p5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$providerId:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$channel:Lcom/gunes/tv/Channel;

    iget-wide v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$timeoutMs:J

    iget-object v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$providerHeaders:Ljava/util/Map;

    iget-object v5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$providerId:Ljava/lang/String;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;-><init>(Lcom/gunes/tv/Channel;JLjava/util/Map;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$0:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 591
    iget v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->label:I

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v3, :cond_1

    if-ne v3, v8, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$4:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CompletableJob;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$3:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$2:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CompletableDeferred;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v2

    move-object/from16 v2, p1

    goto/16 :goto_1

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 592
    iget-object v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$channel:Lcom/gunes/tv/Channel;

    invoke-static {v3}, Lcom/gunes/tv/MainActivityKt;->allStreamSources(Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object v10

    .line 593
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v3

    if-gt v3, v8, :cond_3

    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/ChannelStreamSource;

    if-nez v1, :cond_2

    new-instance v2, Lcom/gunes/tv/ChannelStreamSource;

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v3

    const/16 v9, 0x3e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v10}, Lcom/gunes/tv/ChannelStreamSource;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v2

    :cond_2
    return-object v1

    .line 595
    :cond_3
    invoke-static {v9, v8, v9}, Lkotlinx/coroutines/CompletableDeferredKt;->CompletableDeferred$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableDeferred;

    move-result-object v16

    .line 596
    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 597
    invoke-static {v9, v8, v9}, Lkotlinx/coroutines/JobKt;->Job$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v17

    .line 599
    move-object v4, v10

    check-cast v4, Ljava/lang/Iterable;

    iget-object v13, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$channel:Lcom/gunes/tv/Channel;

    iget-object v14, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$providerHeaders:Ljava/util/Map;

    iget-object v15, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$providerId:Ljava/lang/String;

    .line 1954
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_0
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Lcom/gunes/tv/ChannelStreamSource;

    .line 600
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    move-object/from16 v5, v17

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    invoke-virtual {v4, v5}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v4

    new-instance v11, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2$1$1;

    const/16 v19, 0x0

    move-object/from16 v18, v3

    invoke-direct/range {v11 .. v19}, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2$1$1;-><init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;Lkotlinx/coroutines/CompletableDeferred;Lkotlinx/coroutines/CompletableJob;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/coroutines/Continuation;)V

    move-object v3, v11

    move-object/from16 v12, v16

    move-object/from16 v11, v17

    move-object v5, v3

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    move-object v3, v4

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-object/from16 v3, v18

    goto :goto_0

    :cond_4
    move-object/from16 v18, v3

    move-object/from16 v12, v16

    move-object/from16 v11, v17

    .line 626
    iget-wide v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->$timeoutMs:J

    new-instance v5, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2$winner$1;

    invoke-direct {v5, v12, v9}, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2$winner$1;-><init>(Lkotlinx/coroutines/CompletableDeferred;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$0:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$1:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$2:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$3:Ljava/lang/Object;

    iput-object v11, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->L$4:Ljava/lang/Object;

    iput v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;->label:I

    invoke-static {v3, v4, v5, v6}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull(JLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    return-object v1

    :cond_5
    move-object v1, v11

    .line 591
    :goto_1
    check-cast v2, Lcom/gunes/tv/ChannelStreamSource;

    .line 629
    check-cast v1, Lkotlinx/coroutines/Job;

    invoke-static {v1, v9, v8, v9}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    if-nez v2, :cond_a

    .line 630
    move-object v1, v10

    check-cast v1, Ljava/lang/Iterable;

    .line 1956
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/ChannelStreamSource;

    .line 631
    sget-object v4, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v3

    goto :goto_2

    :cond_7
    move-object v3, v9

    .line 632
    :goto_2
    sget-object v4, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v3, v4, :cond_6

    sget-object v4, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v3, v4, :cond_6

    move-object v9, v2

    .line 630
    :cond_8
    check-cast v9, Lcom/gunes/tv/ChannelStreamSource;

    if-nez v9, :cond_9

    .line 633
    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/ChannelStreamSource;

    return-object v1

    :cond_9
    return-object v9

    :cond_a
    return-object v2
.end method
