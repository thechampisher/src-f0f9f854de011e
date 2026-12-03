.class final Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->findFirstHealthyBackupSource(Lcom/gunes/tv/Channel;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;ZJLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nChannelStreamHealthManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1953:1\n774#2:1954\n865#2,2:1955\n774#2:1958\n865#2,2:1959\n1617#2,9:1961\n1869#2:1970\n1870#2:1972\n1626#2:1973\n1999#2,14:1974\n1761#2,3:1988\n1869#2,2:1991\n1#3:1957\n1#3:1971\n*S KotlinDebug\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2\n*L\n656#1:1954\n656#1:1955,2\n660#1:1958\n660#1:1959,2\n670#1:1961,9\n670#1:1970\n670#1:1972\n670#1:1973\n678#1:1974,14\n687#1:1988,3\n698#1:1991,2\n670#1:1971\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.ChannelStreamHealthManager$findFirstHealthyBackupSource$2"
    f = "ChannelStreamHealthManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x2d9
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope",
        "allSources",
        "cleanActive",
        "nonActiveSources",
        "pool",
        "candidates",
        "instantCachedWinner",
        "winnerDeferred",
        "remainingProbes",
        "raceParentJob",
        "effectiveTimeoutMs"
    }
    s = {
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
        "J$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $activeUrl:Ljava/lang/String;

.field final synthetic $allowDeepResolve:Z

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

.field final synthetic $timeoutMs:J

.field final synthetic $triedUrls:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field J$0:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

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
.method constructor <init>(Lcom/gunes/tv/Channel;Ljava/lang/String;ZJLjava/util/Set;Ljava/util/Map;ZLjava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/Channel;",
            "Ljava/lang/String;",
            "ZJ",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$channel:Lcom/gunes/tv/Channel;

    iput-object p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$activeUrl:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$allowDeepResolve:Z

    iput-wide p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$timeoutMs:J

    iput-object p6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$triedUrls:Ljava/util/Set;

    iput-object p7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$providerHeaders:Ljava/util/Map;

    iput-boolean p8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$measureSegmentSpeed:Z

    iput-object p9, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$providerId:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$channel:Lcom/gunes/tv/Channel;

    iget-object v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$activeUrl:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$allowDeepResolve:Z

    iget-wide v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$timeoutMs:J

    iget-object v6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$triedUrls:Ljava/util/Set;

    iget-object v7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$providerHeaders:Ljava/util/Map;

    iget-boolean v8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$measureSegmentSpeed:Z

    iget-object v9, p0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$providerId:Ljava/lang/String;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;-><init>(Lcom/gunes/tv/Channel;Ljava/lang/String;ZJLjava/util/Set;Ljava/util/Map;ZLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$0:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 651
    iget v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->label:I

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v3, :cond_1

    if-ne v3, v8, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$9:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CompletableJob;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$8:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$7:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CompletableDeferred;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$6:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/ChannelStreamSource;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$5:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$4:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$3:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_b

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 652
    iget-object v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$channel:Lcom/gunes/tv/Channel;

    invoke-static {v3}, Lcom/gunes/tv/MainActivityKt;->allStreamSources(Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object v10

    .line 653
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v3

    if-gt v3, v8, :cond_2

    return-object v9

    .line 655
    :cond_2
    iget-object v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$activeUrl:Ljava/lang/String;

    if-eqz v3, :cond_3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_3
    move-object v3, v9

    :goto_0
    if-nez v3, :cond_4

    const-string v3, ""

    :cond_4
    move-object v11, v3

    .line 656
    move-object v3, v10

    check-cast v3, Ljava/lang/Iterable;

    .line 1954
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 1955
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/gunes/tv/ChannelStreamSource;

    .line 656
    invoke-virtual {v6}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 1955
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1956
    :cond_6
    move-object v12, v4

    check-cast v12, Ljava/util/List;

    .line 657
    move-object v3, v12

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7

    move-object v3, v10

    :cond_7
    move-object v13, v3

    check-cast v13, Ljava/util/List;

    .line 660
    move-object v3, v13

    check-cast v3, Ljava/lang/Iterable;

    iget-object v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$triedUrls:Ljava/util/Set;

    .line 1958
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 1959
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/gunes/tv/ChannelStreamSource;

    .line 660
    invoke-virtual {v7}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    .line 1959
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1960
    :cond_9
    check-cast v5, Ljava/util/List;

    .line 663
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const-string v4, "StreamHealthMgr"

    if-eqz v3, :cond_a

    .line 664
    iget-object v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\ud83d\udd04 ["

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] T\u00fcm yedek kaynaklar denendi. D\u00f6ng\u00fc ba\u015fa sar\u0131l\u0131yor."

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v14, v13

    goto :goto_3

    :cond_a
    move-object v14, v5

    .line 669
    :goto_3
    move-object v3, v14

    check-cast v3, Ljava/lang/Iterable;

    .line 1961
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 1970
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1969
    check-cast v7, Lcom/gunes/tv/ChannelStreamSource;

    .line 671
    sget-object v15, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v7}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v15, v8}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v8

    if-eqz v8, :cond_b

    .line 672
    invoke-virtual {v8}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v15

    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v15, v9, :cond_b

    sget-object v9, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v9, v8}, Lcom/gunes/tv/ChannelStreamHealthManager;->computeHealthScore(Lcom/gunes/tv/StreamHealthRecord;)I

    move-result v9

    const/16 v15, 0x3c

    if-lt v9, v15, :cond_b

    .line 673
    sget-object v9, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v9, v8}, Lcom/gunes/tv/ChannelStreamHealthManager;->computeHealthScore(Lcom/gunes/tv/StreamHealthRecord;)I

    move-result v8

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    goto :goto_5

    :cond_b
    const/4 v7, 0x0

    :goto_5
    if-eqz v7, :cond_c

    .line 1969
    invoke-interface {v5, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_c
    const/4 v8, 0x1

    const/4 v9, 0x0

    goto :goto_4

    .line 1973
    :cond_d
    check-cast v5, Ljava/util/List;

    .line 670
    check-cast v5, Ljava/lang/Iterable;

    .line 1974
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 1975
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_e

    const/4 v6, 0x0

    goto :goto_6

    .line 1976
    :cond_e
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1977
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_f

    goto :goto_6

    .line 1978
    :cond_f
    move-object v7, v6

    check-cast v7, Lkotlin/Pair;

    .line 678
    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 1980
    :cond_10
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1981
    move-object v9, v8

    check-cast v9, Lkotlin/Pair;

    .line 678
    invoke-virtual {v9}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    if-ge v7, v9, :cond_11

    move-object v6, v8

    move v7, v9

    .line 1986
    :cond_11
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_10

    .line 678
    :goto_6
    check-cast v6, Lkotlin/Pair;

    if-eqz v6, :cond_12

    .line 679
    invoke-virtual {v6}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/ChannelStreamSource;

    move-object v8, v5

    goto :goto_7

    :cond_12
    const/4 v8, 0x0

    :goto_7
    if-eqz v8, :cond_13

    .line 682
    sget-object v1, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v8}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->computeHealthScore(Lcom/gunes/tv/StreamHealthRecord;)I

    move-result v1

    .line 683
    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u26a1 ["

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] \u00d6nceden do\u011frulanm\u0131\u015f yedek kaynak an\u0131nda se\u00e7ildi (skor="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "): "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v8

    .line 687
    :cond_13
    iget-boolean v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$allowDeepResolve:Z

    if-eqz v4, :cond_16

    .line 1988
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_14

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_14

    goto :goto_8

    .line 1989
    :cond_14
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_15
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/ChannelStreamSource;

    .line 687
    sget-object v6, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v5}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/gunes/tv/ChannelStreamHealthManager;->needsDeepResolveBudget$app_release(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_15

    .line 688
    iget-wide v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$timeoutMs:J

    const-wide/16 v6, 0x1d4c

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    goto :goto_9

    .line 690
    :cond_16
    :goto_8
    iget-wide v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$timeoutMs:J

    :goto_9
    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 694
    invoke-static {v7, v6, v7}, Lkotlinx/coroutines/CompletableDeferredKt;->CompletableDeferred$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableDeferred;

    move-result-object v23

    .line 695
    new-instance v9, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v15

    invoke-direct {v9, v15}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 696
    invoke-static {v7, v6, v7}, Lkotlinx/coroutines/JobKt;->Job$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v24

    .line 698
    iget-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$channel:Lcom/gunes/tv/Channel;

    iget-object v7, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$providerHeaders:Ljava/util/Map;

    iget-boolean v15, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$measureSegmentSpeed:Z

    move-object/from16 v27, v2

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$providerId:Ljava/lang/String;

    move-object/from16 v21, v2

    iget-boolean v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->$allowDeepResolve:Z

    .line 1991
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v28

    :goto_a
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/gunes/tv/ChannelStreamSource;

    .line 699
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    move/from16 v22, v2

    move-object/from16 v2, v24

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    invoke-virtual {v3, v2}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v3

    new-instance v16, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;

    const/16 v26, 0x0

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v25, v9

    move/from16 v20, v15

    invoke-direct/range {v16 .. v26}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1;-><init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlinx/coroutines/CompletableDeferred;Lkotlinx/coroutines/CompletableJob;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v15, v23

    move-object/from16 v9, v24

    check-cast v16, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    move-wide/from16 v23, v4

    const/4 v4, 0x0

    move-object/from16 p1, v10

    move-object/from16 v17, v11

    move-object/from16 v5, v16

    move-wide/from16 v10, v23

    move-object/from16 v2, v27

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-object/from16 v24, v9

    move-wide v4, v10

    move-object/from16 v23, v15

    move-object/from16 v11, v17

    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move/from16 v15, v20

    move/from16 v2, v22

    move-object/from16 v9, v25

    move-object/from16 v10, p1

    goto :goto_a

    :cond_17
    move-object/from16 v25, v9

    move-object/from16 p1, v10

    move-object/from16 v17, v11

    move-object/from16 v15, v23

    move-object/from16 v9, v24

    move-object/from16 v2, v27

    move-wide v10, v4

    .line 729
    new-instance v3, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$winner$1;

    const/4 v7, 0x0

    invoke-direct {v3, v15, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2$winner$1;-><init>(Lkotlinx/coroutines/CompletableDeferred;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$0:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$1:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$2:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$3:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$4:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$5:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$6:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$7:Ljava/lang/Object;

    invoke-static/range {v25 .. v25}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$8:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->L$9:Ljava/lang/Object;

    iput-wide v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->J$0:J

    const/4 v8, 0x1

    iput v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;->label:I

    invoke-static {v10, v11, v3, v4}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull(JLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_18

    return-object v1

    :cond_18
    move-object v1, v9

    .line 651
    :goto_b
    check-cast v2, Lcom/gunes/tv/ChannelStreamSource;

    .line 732
    check-cast v1, Lkotlinx/coroutines/Job;

    const/4 v9, 0x0

    invoke-static {v1, v9, v8, v9}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v2
.end method
