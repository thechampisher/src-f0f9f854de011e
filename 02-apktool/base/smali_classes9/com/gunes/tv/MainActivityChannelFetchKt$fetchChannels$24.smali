.class final Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityChannelFetch.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityChannelFetchKt;->fetchChannels(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;)V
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
    c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$24"
    f = "MainActivityChannelFetch.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x5,
        0x5,
        0x5
    }
    l = {
        0x2a5,
        0x2ae,
        0x2ba,
        0x2bc,
        0x2c1,
        0x2c4
    }
    m = "invokeSuspend"
    n = {
        "channels",
        "errorMsg",
        "channels",
        "errorMsg",
        "channels",
        "errorMsg",
        "elapsedTime",
        "channels",
        "errorMsg",
        "elapsedTime",
        "channels",
        "errorMsg",
        "elapsedTime",
        "channels",
        "errorMsg",
        "elapsedTime"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "J$0",
        "L$0",
        "L$1",
        "J$0",
        "L$0",
        "L$1",
        "J$0",
        "L$0",
        "L$1",
        "J$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $MIN_LOADING_TIME:J

.field final synthetic $hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic $headersToPassToFragment:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $listFragment:Lcom/gunes/tv/IListFragment;

.field final synthetic $provider:Lcom/gunes/tv/Provider;

.field final synthetic $shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/LiveChannelCachePayload;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $startTime:J

.field final synthetic $this_fetchChannels:Lcom/gunes/tv/MainActivity;

.field final synthetic $userEnteredHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Ljava/util/Map;JJLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/LiveChannelCachePayload;",
            ">;",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/Provider;",
            "Lcom/gunes/tv/IListFragment;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;JJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$provider:Lcom/gunes/tv/Provider;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$listFragment:Lcom/gunes/tv/IListFragment;

    iput-object p6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$headersToPassToFragment:Ljava/util/HashMap;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$userEnteredHeaders:Ljava/util/Map;

    iput-wide p8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$startTime:J

    iput-wide p10, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$MIN_LOADING_TIME:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p12}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 13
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

    new-instance v0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$provider:Lcom/gunes/tv/Provider;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$headersToPassToFragment:Ljava/util/HashMap;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$userEnteredHeaders:Ljava/util/Map;

    iget-wide v8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$startTime:J

    iget-wide v10, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$MIN_LOADING_TIME:J

    move-object v12, p2

    invoke-direct/range {v0 .. v12}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Ljava/util/Map;JJLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 673
    iget v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->label:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_1
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_7

    :pswitch_2
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_3
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_4
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v0, p1

    goto/16 :goto_3

    :pswitch_5
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$2:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    check-cast v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v7, p1

    goto :goto_0

    :pswitch_6
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 674
    new-instance v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 675
    new-instance v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 676
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v0, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_3

    .line 677
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 678
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v8

    .line 679
    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$listFragment:Lcom/gunes/tv/IListFragment;

    .line 680
    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$headersToPassToFragment:Ljava/util/HashMap;

    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/Continuation;

    .line 677
    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$2:Ljava/lang/Object;

    iput v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->label:I

    invoke-static {v7, v8, v9, v10, v11}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$publishPersistentLiveCacheIfPresent(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_0

    goto/16 :goto_8

    .line 673
    :cond_0
    :goto_0
    check-cast v7, Lcom/gunes/tv/PersistedLiveChannelCache;

    if-eqz v7, :cond_1

    .line 681
    invoke-virtual {v7}, Lcom/gunes/tv/PersistedLiveChannelCache;->getPayload()Lcom/gunes/tv/LiveChannelCachePayload;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v4

    .line 677
    :goto_1
    iput-object v7, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 682
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v7, :cond_2

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    iput-boolean v3, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    :cond_3
    move-object v3, v5

    move-object v5, v6

    .line 686
    :try_start_1
    sget-object v0, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$provider:Lcom/gunes/tv/Provider;

    check-cast v6, Lcom/gunes/tv/Provider$MediaHub;

    invoke-virtual {v6}, Lcom/gunes/tv/Provider$MediaHub;->getMediaHubProvider()Lcom/gunes/tv/MediaHubProvider;

    move-result-object v6

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$userEnteredHeaders:Ljava/util/Map;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$2:Ljava/lang/Object;

    const/4 v9, 0x2

    iput v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->label:I

    invoke-virtual {v0, v6, v7, v8}, Lcom/gunes/tv/MediaHubClient;->fetchChannels(Lcom/gunes/tv/MediaHubProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_4

    goto/16 :goto_8

    .line 673
    :cond_4
    :goto_3
    check-cast v0, Ljava/util/List;

    .line 687
    move-object v6, v0

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    .line 688
    iput-object v0, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    goto :goto_4

    .line 690
    :cond_5
    const-string v0, "MediaHub kanal listesi bo\u015f."

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    .line 693
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "MediaHub verileri \u00e7ekilemedi: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v7, v0

    check-cast v7, Ljava/lang/Throwable;

    const-string v8, "MainActivity"

    invoke-static {v8, v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 694
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "MediaHub hatas\u0131: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    :goto_4
    move-object v0, v3

    move-object v3, v5

    .line 697
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$startTime:J

    sub-long/2addr v5, v7

    .line 698
    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v7, v7, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v7, :cond_6

    iget-wide v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$MIN_LOADING_TIME:J

    cmp-long v9, v5, v7

    if-gez v9, :cond_6

    sub-long/2addr v7, v5

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$2:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->J$0:J

    const/4 v10, 0x3

    iput v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->label:I

    invoke-static {v7, v8, v9}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_6

    goto/16 :goto_8

    .line 699
    :cond_6
    :goto_5
    iget-object v7, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v7, :cond_8

    .line 700
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 701
    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v7}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v9

    .line 702
    iget-object v7, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v7

    check-cast v10, Ljava/util/List;

    .line 703
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$headersToPassToFragment:Ljava/util/HashMap;

    .line 700
    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$2:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->J$0:J

    const/4 v7, 0x4

    iput v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->label:I

    const-wide/16 v12, 0x0

    const/16 v15, 0x8

    const/16 v16, 0x0

    invoke-static/range {v8 .. v16}, Lcom/gunes/tv/MainActivityChannelFetchKt;->persistLiveChannelCache$default(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/List;Ljava/util/HashMap;JLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_7

    goto :goto_8

    .line 705
    :cond_7
    :goto_6
    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$provider:Lcom/gunes/tv/Provider;

    iget-object v9, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v9, Ljava/util/List;

    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->J$0:J

    const/4 v10, 0x5

    iput v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->label:I

    const/4 v10, 0x0

    const/4 v12, 0x4

    const/4 v13, 0x0

    invoke-static/range {v7 .. v13}, Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListsForSourceProvider$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/List;Ljava/util/Set;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_8

    goto :goto_8

    :cond_8
    :goto_7
    move-object v14, v0

    move-object v8, v3

    .line 708
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24$1;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$headersToPassToFragment:Ljava/util/HashMap;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    const/4 v15, 0x0

    invoke-direct/range {v7 .. v15}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24$1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/HashMap;Lcom/gunes/tv/IListFragment;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$0:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$1:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->L$2:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->J$0:J

    const/4 v4, 0x6

    iput v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$24;->label:I

    invoke-static {v0, v7, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_9

    :goto_8
    return-object v2

    .line 726
    :cond_9
    :goto_9
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
