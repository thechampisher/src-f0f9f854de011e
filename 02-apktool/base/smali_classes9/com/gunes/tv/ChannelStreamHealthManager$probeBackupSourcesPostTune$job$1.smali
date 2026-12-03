.class final Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->probeBackupSourcesPostTune(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/util/Map;ZZLkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelStreamHealthManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1953:1\n1491#2:1954\n1516#2,3:1955\n1519#2,3:1965\n774#2:1969\n865#2,2:1970\n1999#2,14:1972\n382#3,7:1958\n1#4:1968\n*S KotlinDebug\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1\n*L\n770#1:1954\n770#1:1955,3\n770#1:1965,3\n807#1:1969\n807#1:1970,2\n808#1:1972,14\n770#1:1958,7\n*E\n"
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
    c = "com.gunes.tv.ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1"
    f = "ChannelStreamHealthManager.kt"
    i = {
        0x0,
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
        0x1,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x312,
        0x31c,
        0x330
    }
    m = "invokeSuspend"
    n = {
        "hostGroups",
        "results",
        "groupSources",
        "source",
        "cleanCand",
        "existing",
        "hostGroups",
        "results",
        "groupSources",
        "source",
        "cleanCand",
        "existing",
        "record",
        "hostGroups",
        "results",
        "currentPref",
        "currentPrefHealth"
    }
    s = {
        "L$0",
        "L$1",
        "L$3",
        "L$5",
        "L$6",
        "L$7",
        "L$0",
        "L$1",
        "L$3",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$0",
        "L$1",
        "L$2",
        "L$3"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $appContext:Landroid/content/Context;

.field final synthetic $backupCandidates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $channelKey:Ljava/lang/String;

.field final synthetic $forceRefresh:Z

.field final synthetic $measureSegmentSpeed:Z

.field final synthetic $onComplete:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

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

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/util/List;ZZLcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;ZZ",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$backupCandidates:Ljava/util/List;

    iput-boolean p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$forceRefresh:Z

    iput-boolean p3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$measureSegmentSpeed:Z

    iput-object p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$channel:Lcom/gunes/tv/Channel;

    iput-object p5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$providerHeaders:Ljava/util/Map;

    iput-object p6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$providerId:Ljava/lang/String;

    iput-object p7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$channelKey:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$appContext:Landroid/content/Context;

    iput-object p9, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$onComplete:Lkotlin/jvm/functions/Function1;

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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$backupCandidates:Ljava/util/List;

    iget-boolean v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$forceRefresh:Z

    iget-boolean v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$measureSegmentSpeed:Z

    iget-object v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$channel:Lcom/gunes/tv/Channel;

    iget-object v5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$providerHeaders:Ljava/util/Map;

    iget-object v6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$providerId:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$channelKey:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$appContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$onComplete:Lkotlin/jvm/functions/Function1;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;-><init>(Ljava/util/List;ZZLcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 769
    iget v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->label:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$3:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/StreamHealthStatus;

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$2:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$8:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/StreamHealthRecord;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$7:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/StreamHealthRecord;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$6:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$5:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/ChannelStreamSource;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$4:Ljava/lang/Object;

    check-cast v2, Ljava/util/Iterator;

    iget-object v7, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$3:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$2:Ljava/lang/Object;

    check-cast v8, Ljava/util/Iterator;

    iget-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$1:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$0:Ljava/lang/Object;

    check-cast v10, Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v10

    move-object v10, v2

    move-object v2, v9

    move-object v9, v7

    move-object v7, v3

    move v3, v4

    move v6, v5

    goto/16 :goto_5

    :cond_2
    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$7:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/StreamHealthRecord;

    iget-object v7, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$6:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$5:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/ChannelStreamSource;

    iget-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$4:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    iget-object v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$3:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$2:Ljava/lang/Object;

    check-cast v11, Ljava/util/Iterator;

    iget-object v12, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$1:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    iget-object v13, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$0:Ljava/lang/Object;

    check-cast v13, Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v11

    move-object v11, v7

    move-object v7, v10

    move-object v10, v13

    move-object v13, v8

    move-object v8, v3

    move-object/from16 v4, p1

    move-object v3, v2

    move v6, v5

    move-object v2, v9

    move-object v9, v12

    goto/16 :goto_4

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 770
    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$backupCandidates:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .line 1954
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v7, Ljava/util/Map;

    .line 1955
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1956
    move-object v9, v8

    check-cast v9, Lcom/gunes/tv/ChannelStreamSource;

    .line 770
    sget-object v10, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v9}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1958
    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_4

    .line 1957
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/List;

    .line 1961
    invoke-interface {v7, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1957
    :cond_4
    check-cast v10, Ljava/util/List;

    .line 1965
    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 771
    :cond_5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 773
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 774
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v13, v11

    check-cast v13, Lcom/gunes/tv/ChannelStreamSource;

    .line 775
    invoke-virtual {v13}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    .line 776
    iget-boolean v12, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$forceRefresh:Z

    if-nez v12, :cond_6

    sget-object v12, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v12, v11}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v12

    goto :goto_3

    :cond_6
    const/4 v12, 0x0

    :goto_3
    if-eqz v12, :cond_9

    .line 778
    invoke-virtual {v12}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v14

    sget-object v15, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v14, v15, :cond_7

    iget-boolean v14, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$measureSegmentSpeed:Z

    if-eqz v14, :cond_8

    invoke-virtual {v12}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v14

    if-gtz v14, :cond_8

    .line 779
    :cond_7
    invoke-virtual {v12}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v14

    sget-object v15, Lcom/gunes/tv/StreamHealthStatus;->WEB_IFRAME:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v14, v15, :cond_9

    invoke-virtual {v12}, Lcom/gunes/tv/StreamHealthRecord;->getErrorDetail()Ljava/lang/String;

    move-result-object v14

    const-string v15, "Web/Iframe"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_9

    .line 782
    :cond_8
    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    move-object v14, v12

    .line 786
    sget-object v12, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    move-object v15, v14

    .line 788
    iget-object v14, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$channel:Lcom/gunes/tv/Channel;

    move-object/from16 v16, v15

    .line 789
    iget-object v15, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$providerHeaders:Ljava/util/Map;

    .line 790
    iget-boolean v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$forceRefresh:Z

    .line 791
    iget-boolean v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$measureSegmentSpeed:Z

    .line 792
    iget-object v5, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$providerId:Ljava/lang/String;

    .line 793
    move-object/from16 v20, v0

    check-cast v20, Lkotlin/coroutines/Continuation;

    .line 786
    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$0:Ljava/lang/Object;

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$1:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$2:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$3:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$4:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$5:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$7:Ljava/lang/Object;

    const/4 v6, 0x0

    iput-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$8:Ljava/lang/Object;

    const/4 v6, 0x1

    iput v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->label:I

    const/16 v19, 0x1

    move-object/from16 v17, v16

    move/from16 v16, v3

    move-object/from16 v3, v17

    move/from16 v17, v4

    move-object/from16 v18, v5

    invoke-static/range {v12 .. v20}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$probeSourceWithPermit(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_a

    goto/16 :goto_9

    :cond_a
    move-object/from16 v21, v9

    move-object v9, v2

    move-object v2, v10

    move-object v10, v7

    move-object/from16 v7, v21

    .line 769
    :goto_4
    check-cast v4, Lcom/gunes/tv/StreamHealthRecord;

    .line 795
    invoke-interface {v9, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 796
    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$0:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$1:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$2:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$3:Ljava/lang/Object;

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$4:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$5:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$6:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$7:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$8:Ljava/lang/Object;

    const/4 v3, 0x2

    iput v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->label:I

    const-wide/16 v11, 0x78

    invoke-static {v11, v12, v5}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_b

    goto/16 :goto_9

    :cond_b
    move-object/from16 v21, v10

    move-object v10, v2

    move-object v2, v9

    move-object v9, v7

    move-object/from16 v7, v21

    :goto_5
    move v4, v3

    move v5, v6

    const/4 v3, 0x3

    goto/16 :goto_2

    :cond_c
    const/4 v3, 0x3

    goto/16 :goto_1

    .line 800
    :cond_d
    invoke-static {}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$getPreferredUrlMap$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v3

    iget-object v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$channelKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_e

    .line 801
    sget-object v4, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v4, v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v4

    if-eqz v4, :cond_e

    invoke-virtual {v4}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v4

    move-object v6, v4

    goto :goto_6

    :cond_e
    const/4 v6, 0x0

    :goto_6
    if-eqz v3, :cond_f

    .line 803
    sget-object v4, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v6, v4, :cond_f

    .line 804
    sget-object v4, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v6, v4, :cond_16

    .line 806
    :cond_f
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .line 1969
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 1970
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_10
    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lcom/gunes/tv/StreamHealthRecord;

    .line 807
    invoke-virtual {v9}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v9

    sget-object v10, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v9, v10, :cond_10

    .line 1970
    invoke-interface {v5, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 1971
    :cond_11
    check-cast v5, Ljava/util/List;

    .line 1969
    check-cast v5, Ljava/lang/Iterable;

    .line 1972
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 1973
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_12

    const/4 v5, 0x0

    goto :goto_8

    .line 1974
    :cond_12
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1975
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_13

    goto :goto_8

    .line 1976
    :cond_13
    move-object v8, v5

    check-cast v8, Lcom/gunes/tv/StreamHealthRecord;

    .line 808
    sget-object v9, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v9, v8}, Lcom/gunes/tv/ChannelStreamHealthManager;->computeHealthScore(Lcom/gunes/tv/StreamHealthRecord;)I

    move-result v8

    .line 1978
    :cond_14
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 1979
    move-object v10, v9

    check-cast v10, Lcom/gunes/tv/StreamHealthRecord;

    .line 808
    sget-object v11, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v11, v10}, Lcom/gunes/tv/ChannelStreamHealthManager;->computeHealthScore(Lcom/gunes/tv/StreamHealthRecord;)I

    move-result v10

    if-ge v8, v10, :cond_15

    move-object v5, v9

    move v8, v10

    .line 1984
    :cond_15
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_14

    .line 808
    :goto_8
    check-cast v5, Lcom/gunes/tv/StreamHealthRecord;

    if-eqz v5, :cond_16

    .line 810
    invoke-static {}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$getPreferredUrlMap$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    iget-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$channelKey:Ljava/lang/String;

    invoke-virtual {v5}, Lcom/gunes/tv/StreamHealthRecord;->getUrl()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v4, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 811
    sget-object v4, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$appContext:Landroid/content/Context;

    iget-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$channelKey:Ljava/lang/String;

    invoke-virtual {v5}, Lcom/gunes/tv/StreamHealthRecord;->getUrl()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v8, v9, v5}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$persistPreferredUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 815
    :cond_16
    iget-object v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$onComplete:Lkotlin/jvm/functions/Function1;

    if-eqz v4, :cond_17

    .line 816
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1$1;

    iget-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->$onComplete:Lkotlin/jvm/functions/Function1;

    const/4 v9, 0x0

    invoke-direct {v5, v8, v2, v9}, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1$1;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v8, v0

    check-cast v8, Lkotlin/coroutines/Continuation;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$1:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$2:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$3:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$4:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$5:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$6:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$7:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->L$8:Ljava/lang/Object;

    const/4 v10, 0x3

    iput v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;->label:I

    invoke-static {v4, v5, v8}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_17

    :goto_9
    return-object v1

    .line 820
    :cond_17
    :goto_a
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
