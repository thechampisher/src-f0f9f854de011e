.class final Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1"
    f = "ChannelStreamHealthManager.kt"
    i = {}
    l = {
        0x2bd
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $allowDeepResolve:Z

.field final synthetic $candidate:Lcom/gunes/tv/ChannelStreamSource;

.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $measureSegmentSpeed:Z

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

.field final synthetic $raceParentJob:Lkotlinx/coroutines/CompletableJob;

.field final synthetic $remainingProbes:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic $winnerDeferred:Lkotlinx/coroutines/CompletableDeferred;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/CompletableDeferred<",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlinx/coroutines/CompletableDeferred;Lkotlinx/coroutines/CompletableJob;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelStreamSource;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            "Z",
            "Lkotlinx/coroutines/CompletableDeferred<",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;",
            "Lkotlinx/coroutines/CompletableJob;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$candidate:Lcom/gunes/tv/ChannelStreamSource;

    iput-object p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$channel:Lcom/gunes/tv/Channel;

    iput-object p3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$providerHeaders:Ljava/util/Map;

    iput-boolean p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$measureSegmentSpeed:Z

    iput-object p5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$providerId:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$allowDeepResolve:Z

    iput-object p7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$winnerDeferred:Lkotlinx/coroutines/CompletableDeferred;

    iput-object p8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$raceParentJob:Lkotlinx/coroutines/CompletableJob;

    iput-object p9, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$remainingProbes:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$candidate:Lcom/gunes/tv/ChannelStreamSource;

    iget-object v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$channel:Lcom/gunes/tv/Channel;

    iget-object v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$providerHeaders:Ljava/util/Map;

    iget-boolean v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$measureSegmentSpeed:Z

    iget-object v5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$providerId:Ljava/lang/String;

    iget-boolean v6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$allowDeepResolve:Z

    iget-object v7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$winnerDeferred:Lkotlinx/coroutines/CompletableDeferred;

    iget-object v8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$raceParentJob:Lkotlinx/coroutines/CompletableJob;

    iget-object v9, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$remainingProbes:Ljava/util/concurrent/atomic/AtomicInteger;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;-><init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlinx/coroutines/CompletableDeferred;Lkotlinx/coroutines/CompletableJob;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    const-string/jumbo v0, "\u2705 ["

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 699
    iget v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->label:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 701
    :try_start_1
    sget-object v5, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 702
    iget-object v6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$candidate:Lcom/gunes/tv/ChannelStreamSource;

    .line 703
    iget-object v7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$channel:Lcom/gunes/tv/Channel;

    .line 704
    iget-object v8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$providerHeaders:Ljava/util/Map;

    .line 705
    iget-boolean v9, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$measureSegmentSpeed:Z

    .line 706
    iget-object v10, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$providerId:Ljava/lang/String;

    .line 707
    iget-boolean v11, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$allowDeepResolve:Z

    move-object v12, p0

    check-cast v12, Lkotlin/coroutines/Continuation;

    .line 701
    iput v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->label:I

    invoke-virtual/range {v5 .. v12}, Lcom/gunes/tv/ChannelStreamHealthManager;->performHttpProbe$app_release(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    .line 699
    :cond_2
    :goto_0
    move-object v7, p1

    check-cast v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 709
    sget-object v5, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$candidate:Lcom/gunes/tv/ChannelStreamSource;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lcom/gunes/tv/ChannelStreamHealthManager;->storeProbeResult$app_release$default(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Lcom/gunes/tv/StreamHealthRecord;ZILjava/lang/Object;)V

    .line 710
    invoke-virtual {v7}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object p1

    sget-object v1, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-ne p1, v1, :cond_3

    .line 711
    iget-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$winnerDeferred:Lkotlinx/coroutines/CompletableDeferred;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$candidate:Lcom/gunes/tv/ChannelStreamSource;

    invoke-interface {p1, v1}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 713
    const-string p1, "StreamHealthMgr"

    .line 714
    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    .line 715
    invoke-virtual {v7}, Lcom/gunes/tv/StreamHealthRecord;->getLatencyMs()J

    move-result-wide v5

    invoke-virtual {v7}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v2

    iget-object v7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$candidate:Lcom/gunes/tv/ChannelStreamSource;

    invoke-virtual {v7}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] Arka planda test edilip OK al\u0131nan \u00e7al\u0131\u015fan yedek bulundu ("

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms, "

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " kbps): "

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 712
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 717
    iget-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$raceParentJob:Lkotlinx/coroutines/CompletableJob;

    check-cast p1, Lkotlinx/coroutines/Job;

    invoke-static {p1, v4, v3, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 722
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$remainingProbes:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result p1

    if-nez p1, :cond_5

    .line 723
    :goto_1
    iget-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$winnerDeferred:Lkotlinx/coroutines/CompletableDeferred;

    invoke-interface {p1, v4}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z

    goto :goto_3

    .line 722
    :goto_2
    iget-object v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$remainingProbes:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-nez v0, :cond_4

    .line 723
    iget-object v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$winnerDeferred:Lkotlinx/coroutines/CompletableDeferred;

    invoke-interface {v0, v4}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z

    :cond_4
    throw p1

    .line 722
    :catch_0
    iget-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;->$remainingProbes:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    .line 726
    :cond_5
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
