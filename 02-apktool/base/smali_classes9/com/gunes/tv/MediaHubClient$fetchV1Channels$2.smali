.class final Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MediaHubClient.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MediaHubClient;->fetchV1Channels(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lcom/gunes/tv/Channel;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaHubClient.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaHubClient.kt\ncom/gunes/tv/MediaHubClient$fetchV1Channels$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,689:1\n1563#2:690\n1634#2,3:691\n1669#2,4:694\n1673#2,4:699\n1878#2,3:703\n1#3:698\n*S KotlinDebug\n*F\n+ 1 MediaHubClient.kt\ncom/gunes/tv/MediaHubClient$fetchV1Channels$2\n*L\n124#1:690\n124#1:691,3\n143#1:694,4\n143#1:699,4\n149#1:703,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/Channel;",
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
    c = "com.gunes.tv.MediaHubClient$fetchV1Channels$2"
    f = "MediaHubClient.kt"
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
        0x1
    }
    l = {
        0x82,
        0x8a
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope",
        "signature",
        "catalogApiUrl",
        "resolvedChannels",
        "groupJobs",
        "$this$coroutineScope",
        "signature",
        "catalogApiUrl",
        "resolvedChannels",
        "groupJobs",
        "results"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $endpoint:Ljava/lang/String;

.field final synthetic $extraHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->$endpoint:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->$extraHeaders:Ljava/util/Map;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;

    iget-object v1, p0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->$endpoint:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->$extraHeaders:Ljava/util/Map;

    invoke-direct {v0, v1, v2, p2}, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$0:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 114
    iget v3, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->label:I

    const-string v8, "MediaHubClient"

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v11, :cond_1

    if-ne v3, v9, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$5:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v1, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$4:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v1, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$3:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v3, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$4:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v4, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$3:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    move-object/from16 v4, p1

    goto/16 :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 v3, 0x7

    const/4 v4, 0x0

    .line 115
    invoke-static {v10, v4, v10, v3, v4}, Lcom/gunes/tv/KoolResolverKt;->getMediaHubAuthSignature$default(ZLokhttp3/OkHttpClient;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    .line 116
    move-object v3, v15

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_3

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 117
    :cond_3
    const-string v3, "MediaHub imzas\u0131 (signature) al\u0131namad\u0131, imzas\u0131z deneniyor..."

    invoke-static {v8, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    :cond_4
    iget-object v3, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->$endpoint:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/mediahubmx-catalog.json"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 121
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 124
    invoke-static {}, Lcom/gunes/tv/MediaHubClient;->access$getDEFAULT_V1_GROUPS$p()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    iget-object v5, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->$extraHeaders:Ljava/util/Map;

    .line 690
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .line 691
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_0
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 692
    move-object v14, v4

    check-cast v14, Ljava/lang/String;

    .line 125
    new-instance v12, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2$groupJobs$1$1;

    const/16 v17, 0x0

    move-object/from16 v16, v5

    invoke-direct/range {v12 .. v17}, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2$groupJobs$1$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    move-object v5, v12

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v4, v6

    const/4 v6, 0x3

    const/4 v7, 0x0

    move-object v12, v3

    const/4 v3, 0x0

    move-object v14, v4

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v3

    .line 692
    invoke-interface {v14, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v3, v12

    move-object v6, v14

    move-object/from16 v5, v16

    goto :goto_0

    :cond_5
    move-object v12, v3

    move-object v14, v6

    .line 693
    move-object v3, v14

    check-cast v3, Ljava/util/List;

    .line 130
    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$0:Ljava/lang/Object;

    iput-object v15, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$1:Ljava/lang/Object;

    iput-object v13, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$2:Ljava/lang/Object;

    iput-object v12, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$3:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$4:Ljava/lang/Object;

    iput v11, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->label:I

    invoke-static {v4, v5}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_6

    goto :goto_3

    :cond_6
    move-object v5, v13

    move-object v6, v15

    .line 114
    :goto_1
    check-cast v4, Ljava/util/List;

    .line 131
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 132
    check-cast v11, Ljava/util/Collection;

    invoke-interface {v12, v11}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 136
    :cond_7
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_9

    .line 137
    const-string v7, "Gruplardan kanal gelmedi, filtresiz genel katalog \u00e7ekiliyor..."

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    sget-object v7, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    iget-object v8, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->$extraHeaders:Ljava/util/Map;

    move-object v11, v0

    check-cast v11, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$0:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$2:Ljava/lang/Object;

    iput-object v12, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$3:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$4:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->L$5:Ljava/lang/Object;

    iput v9, v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;->label:I

    invoke-static {v7, v5, v6, v8, v11}, Lcom/gunes/tv/MediaHubClient;->access$fetchV1GenericCatalog(Lcom/gunes/tv/MediaHubClient;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_8

    :goto_3
    return-object v1

    :cond_8
    move-object v1, v12

    .line 114
    :goto_4
    check-cast v2, Ljava/util/List;

    .line 139
    check-cast v2, Ljava/util/Collection;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move-object v12, v1

    .line 143
    :cond_9
    check-cast v12, Ljava/lang/Iterable;

    .line 694
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 695
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 696
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 697
    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/Channel;

    .line 143
    invoke-virtual {v5}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-virtual {v5}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v6

    :cond_b
    check-cast v6, Ljava/lang/String;

    .line 699
    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 700
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 702
    :cond_c
    check-cast v2, Ljava/util/List;

    .line 144
    check-cast v2, Ljava/lang/Iterable;

    .line 145
    new-instance v1, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$compareBy$1;

    invoke-direct {v1}, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$compareBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    .line 147
    new-instance v3, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$thenBy$1;

    invoke-direct {v3, v1}, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;)V

    check-cast v3, Ljava/util/Comparator;

    new-instance v1, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$thenBy$2;

    invoke-direct {v1, v3}, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$thenBy$2;-><init>(Ljava/util/Comparator;)V

    check-cast v1, Ljava/util/Comparator;

    .line 144
    invoke-static {v2, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 149
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 704
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v10, 0x1

    if-gez v10, :cond_d

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_d
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 149
    invoke-virtual {v3, v4}, Lcom/gunes/tv/Channel;->setP(I)V

    move v10, v4

    goto :goto_6

    :cond_e
    return-object v1
.end method
