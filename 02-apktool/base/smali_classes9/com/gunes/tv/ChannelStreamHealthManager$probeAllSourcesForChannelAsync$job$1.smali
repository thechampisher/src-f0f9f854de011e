.class final Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->probeAllSourcesForChannelAsync(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;)V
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
    value = "SMAP\nChannelStreamHealthManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1953:1\n1491#2:1954\n1516#2,3:1955\n1519#2,3:1965\n774#2:1969\n865#2,2:1970\n1999#2,14:1972\n382#3,7:1958\n1#4:1968\n*S KotlinDebug\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1\n*L\n845#1:1954\n845#1:1955,3\n845#1:1965,3\n872#1:1969\n872#1:1970,2\n873#1:1972,14\n845#1:1958,7\n*E\n"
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
    c = "com.gunes.tv.ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1"
    f = "ChannelStreamHealthManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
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
        0x352,
        0x35c,
        0x371
    }
    m = "invokeSuspend"
    n = {
        "hostGroups",
        "results",
        "groupSources",
        "source",
        "hostGroups",
        "results",
        "groupSources",
        "source",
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
        "L$0",
        "L$1",
        "L$3",
        "L$5",
        "L$6",
        "L$0",
        "L$1",
        "L$2",
        "L$3"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $appContext:Landroid/content/Context;

.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $channelKey:Ljava/lang/String;

.field final synthetic $forceRefresh:Z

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

.field final synthetic $sources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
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
            "Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$sources:Ljava/util/List;

    iput-object p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$channel:Lcom/gunes/tv/Channel;

    iput-object p3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$providerHeaders:Ljava/util/Map;

    iput-boolean p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$forceRefresh:Z

    iput-object p5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$providerId:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$channelKey:Ljava/lang/String;

    iput-object p7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$appContext:Landroid/content/Context;

    iput-object p8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$onComplete:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$sources:Ljava/util/List;

    iget-object v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$channel:Lcom/gunes/tv/Channel;

    iget-object v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$providerHeaders:Ljava/util/Map;

    iget-boolean v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$forceRefresh:Z

    iget-object v5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$providerId:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$channelKey:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$appContext:Landroid/content/Context;

    iget-object v8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$onComplete:Lkotlin/jvm/functions/Function1;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;-><init>(Ljava/util/List;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 844
    iget v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->label:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$3:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/StreamHealthStatus;

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$2:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_9

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$6:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/StreamHealthRecord;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$5:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/ChannelStreamSource;

    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$4:Ljava/lang/Object;

    check-cast v2, Ljava/util/Iterator;

    iget-object v7, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$3:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$2:Ljava/lang/Object;

    check-cast v8, Ljava/util/Iterator;

    iget-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$1:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$0:Ljava/lang/Object;

    check-cast v10, Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v10

    move-object v10, v2

    move-object v2, v9

    move-object v9, v7

    move-object v7, v3

    move v3, v4

    goto/16 :goto_4

    :cond_2
    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$5:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/ChannelStreamSource;

    iget-object v7, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/util/Iterator;

    iget-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    iget-object v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$0:Ljava/lang/Object;

    check-cast v11, Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    move-object v13, v2

    move-object v2, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v11

    goto/16 :goto_3

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 845
    iget-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$sources:Ljava/util/List;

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

    .line 845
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

    .line 846
    :cond_5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 848
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 849
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v13, v11

    check-cast v13, Lcom/gunes/tv/ChannelStreamSource;

    .line 850
    sget-object v12, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 852
    iget-object v14, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$channel:Lcom/gunes/tv/Channel;

    .line 853
    iget-object v15, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$providerHeaders:Ljava/util/Map;

    .line 854
    iget-boolean v11, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$forceRefresh:Z

    .line 856
    iget-object v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$providerId:Ljava/lang/String;

    .line 857
    move-object/from16 v20, v0

    check-cast v20, Lkotlin/coroutines/Continuation;

    .line 850
    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$0:Ljava/lang/Object;

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$1:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$2:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$3:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$4:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$5:Ljava/lang/Object;

    iput-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$6:Ljava/lang/Object;

    iput v5, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->label:I

    const/16 v19, 0x1

    move/from16 v17, v11

    move-object/from16 v18, v3

    move/from16 v16, v11

    invoke-static/range {v12 .. v20}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$probeSourceWithPermit(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_6

    goto/16 :goto_8

    :cond_6
    move-object/from16 v21, v9

    move-object v9, v2

    move-object v2, v10

    move-object v10, v7

    move-object/from16 v7, v21

    .line 844
    :goto_3
    check-cast v3, Lcom/gunes/tv/StreamHealthRecord;

    .line 859
    invoke-interface {v9, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 860
    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$0:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$1:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$2:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$3:Ljava/lang/Object;

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$4:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$5:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$6:Ljava/lang/Object;

    const/4 v3, 0x2

    iput v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->label:I

    const-wide/16 v11, 0x3c

    invoke-static {v11, v12, v4}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_7

    goto/16 :goto_8

    :cond_7
    move-object/from16 v21, v10

    move-object v10, v2

    move-object v2, v9

    move-object v9, v7

    move-object/from16 v7, v21

    :goto_4
    move v4, v3

    const/4 v3, 0x3

    goto/16 :goto_2

    :cond_8
    const/4 v3, 0x3

    goto/16 :goto_1

    .line 865
    :cond_9
    invoke-static {}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$getPreferredUrlMap$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v3

    iget-object v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$channelKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_a

    .line 866
    sget-object v4, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v4, v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v4

    goto :goto_5

    :cond_a
    move-object v4, v6

    :goto_5
    if-eqz v3, :cond_b

    .line 868
    sget-object v5, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v4, v5, :cond_b

    .line 869
    sget-object v5, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v4, v5, :cond_12

    .line 871
    :cond_b
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .line 1969
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .line 1970
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_c
    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lcom/gunes/tv/StreamHealthRecord;

    .line 872
    invoke-virtual {v10}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v10

    sget-object v11, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v10, v11, :cond_c

    .line 1970
    invoke-interface {v8, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1971
    :cond_d
    check-cast v8, Ljava/util/List;

    .line 1969
    check-cast v8, Ljava/lang/Iterable;

    .line 1972
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 1973
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_e

    move-object v8, v6

    goto :goto_7

    .line 1974
    :cond_e
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1975
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_f

    goto :goto_7

    .line 1976
    :cond_f
    move-object v9, v8

    check-cast v9, Lcom/gunes/tv/StreamHealthRecord;

    .line 873
    sget-object v10, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v10, v9}, Lcom/gunes/tv/ChannelStreamHealthManager;->computeHealthScore(Lcom/gunes/tv/StreamHealthRecord;)I

    move-result v9

    .line 1978
    :cond_10
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 1979
    move-object v11, v10

    check-cast v11, Lcom/gunes/tv/StreamHealthRecord;

    .line 873
    sget-object v12, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v12, v11}, Lcom/gunes/tv/ChannelStreamHealthManager;->computeHealthScore(Lcom/gunes/tv/StreamHealthRecord;)I

    move-result v11

    if-ge v9, v11, :cond_11

    move-object v8, v10

    move v9, v11

    .line 1984
    :cond_11
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_10

    .line 873
    :goto_7
    check-cast v8, Lcom/gunes/tv/StreamHealthRecord;

    if-eqz v8, :cond_12

    .line 875
    invoke-static {}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$getPreferredUrlMap$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    iget-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$channelKey:Ljava/lang/String;

    invoke-virtual {v8}, Lcom/gunes/tv/StreamHealthRecord;->getUrl()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v5, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 876
    sget-object v5, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$appContext:Landroid/content/Context;

    iget-object v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$channelKey:Ljava/lang/String;

    invoke-virtual {v8}, Lcom/gunes/tv/StreamHealthRecord;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v9, v10, v8}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$persistPreferredUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 880
    :cond_12
    iget-object v5, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$onComplete:Lkotlin/jvm/functions/Function1;

    if-eqz v5, :cond_13

    .line 881
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v5

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    new-instance v8, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1$1;

    iget-object v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->$onComplete:Lkotlin/jvm/functions/Function1;

    invoke-direct {v8, v9, v2, v6}, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1$1;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object v9, v0

    check-cast v9, Lkotlin/coroutines/Continuation;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$1:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$2:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$3:Ljava/lang/Object;

    iput-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$4:Ljava/lang/Object;

    iput-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$5:Ljava/lang/Object;

    iput-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->L$6:Ljava/lang/Object;

    const/4 v10, 0x3

    iput v10, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;->label:I

    invoke-static {v5, v8, v9}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_13

    :goto_8
    return-object v1

    .line 885
    :cond_13
    :goto_9
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
