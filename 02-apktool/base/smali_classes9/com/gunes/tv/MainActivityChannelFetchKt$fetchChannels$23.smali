.class final Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;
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
    c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23"
    f = "MainActivityChannelFetch.kt"
    i = {
        0x0,
        0x1,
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
        0x4,
        0x5,
        0x5,
        0x5,
        0x5,
        0x6,
        0x6,
        0x6,
        0x6,
        0x7,
        0x7,
        0x7,
        0x7,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x9,
        0x9,
        0x9,
        0x9,
        0x9,
        0xa,
        0xa,
        0xa,
        0xa,
        0xa,
        0xb,
        0xb,
        0xb,
        0xb,
        0xb,
        0xb,
        0xc,
        0xc,
        0xc,
        0xc,
        0xc,
        0xc
    }
    l = {
        0x253,
        0x257,
        0x25e,
        0x262,
        0x264,
        0x269,
        0x26a,
        0x278,
        0x280,
        0x285,
        0x28a,
        0x293,
        0x295
    }
    m = "invokeSuspend"
    n = {
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "fresh",
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "fresh",
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "fresh",
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "e",
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "finalChannels",
        "errorMsg",
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "finalChannels",
        "errorMsg",
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "finalChannels",
        "errorMsg",
        "cacheMaxAgeMs",
        "persistedCache",
        "cachedChannels",
        "finalChannels",
        "errorMsg",
        "cacheMaxAgeMs",
        "elapsedTime",
        "persistedCache",
        "cachedChannels",
        "finalChannels",
        "errorMsg",
        "cacheMaxAgeMs",
        "elapsedTime"
    }
    s = {
        "J$0",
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
        "L$2",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "J$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "J$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $MIN_LOADING_TIME:J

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

.field final synthetic $startTime:J

.field final synthetic $this_fetchChannels:Lcom/gunes/tv/MainActivity;

.field J$0:J

.field J$1:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/HashMap;JJLcom/gunes/tv/IListFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/Provider;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;JJ",
            "Lcom/gunes/tv/IListFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$provider:Lcom/gunes/tv/Provider;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$headersToPassToFragment:Ljava/util/HashMap;

    iput-wide p4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$startTime:J

    iput-wide p6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$MIN_LOADING_TIME:J

    iput-object p8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$listFragment:Lcom/gunes/tv/IListFragment;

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

    new-instance v0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$provider:Lcom/gunes/tv/Provider;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$headersToPassToFragment:Ljava/util/HashMap;

    iget-wide v4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$startTime:J

    iget-wide v6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$MIN_LOADING_TIME:J

    iget-object v8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$listFragment:Lcom/gunes/tv/IListFragment;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/HashMap;JJLcom/gunes/tv/IListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 592
    iget v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    const-string v3, "MAC_STB"

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$3:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/PersistedLiveChannelCache;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_13

    :pswitch_1
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$1:J

    iget-wide v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$3:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/PersistedLiveChannelCache;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_11

    :pswitch_2
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$3:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Lcom/gunes/tv/PersistedLiveChannelCache;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_f

    :pswitch_3
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$3:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Lcom/gunes/tv/PersistedLiveChannelCache;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_c

    :pswitch_4
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$4:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$3:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    check-cast v9, Lcom/gunes/tv/PersistedLiveChannelCache;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object v11, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v0

    move-object/from16 v0, p1

    goto/16 :goto_b

    :catch_0
    move-exception v0

    goto/16 :goto_e

    :pswitch_5
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/PersistedLiveChannelCache;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_6
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lcom/gunes/tv/PersistedLiveChannelCache;

    :try_start_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto/16 :goto_9

    :pswitch_7
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/PersistedLiveChannelCache;

    :try_start_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    move-object/from16 v17, v0

    :goto_0
    move-object/from16 v18, v7

    goto/16 :goto_7

    :pswitch_8
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/PersistedLiveChannelCache;

    :try_start_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    move-object v14, v0

    goto/16 :goto_6

    :pswitch_9
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lcom/gunes/tv/PersistedLiveChannelCache;

    :try_start_6
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    move-object/from16 v0, p1

    goto/16 :goto_5

    :catch_1
    move-exception v0

    goto/16 :goto_8

    :pswitch_a
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/PersistedLiveChannelCache;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_b
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/PersistedLiveChannelCache;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v7

    move-object v7, v0

    goto/16 :goto_3

    :pswitch_c
    iget-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto :goto_1

    :pswitch_d
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 595
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v5}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v5

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    const-wide/32 v7, 0x1499700

    iput-wide v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/4 v9, 0x1

    iput v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    invoke-static {v0, v5, v6}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$loadPersistedLiveChannelCache(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_0

    goto/16 :goto_12

    :cond_0
    move-wide v5, v7

    .line 592
    :goto_1
    move-object v11, v0

    check-cast v11, Lcom/gunes/tv/PersistedLiveChannelCache;

    if-eqz v11, :cond_1

    .line 596
    invoke-virtual {v11}, Lcom/gunes/tv/PersistedLiveChannelCache;->getPayload()Lcom/gunes/tv/LiveChannelCachePayload;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/LiveChannelCachePayload;->getChannels()Ljava/util/List;

    move-result-object v0

    move-object v9, v0

    goto :goto_2

    :cond_1
    move-object v9, v4

    .line 597
    :goto_2
    move-object v0, v9

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_a

    .line 598
    :cond_2
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Kalici cache\'den "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " kanal y\u00fcklendi, arka planda g\u00fcncelleniyor..."

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$headersToPassToFragment:Ljava/util/HashMap;

    const/4 v13, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/util/List;Lcom/gunes/tv/IListFragment;Lcom/gunes/tv/PersistedLiveChannelCache;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/4 v10, 0x2

    iput v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    invoke-static {v0, v7, v8}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_3

    goto/16 :goto_12

    :cond_3
    move-object v7, v9

    move-object v8, v11

    .line 604
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v8}, Lcom/gunes/tv/PersistedLiveChannelCache;->getUpdatedAt()J

    move-result-wide v11

    sub-long/2addr v9, v11

    cmp-long v0, v9, v5

    if-gez v0, :cond_5

    .line 605
    const-string v0, "Cache taze, arka plan g\u00fcncellemesi atland\u0131."

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$2;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$listFragment:Lcom/gunes/tv/IListFragment;

    invoke-direct {v3, v9, v4}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$2;-><init>(Lcom/gunes/tv/IListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/4 v5, 0x3

    iput v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    invoke-static {v0, v3, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_4

    goto/16 :goto_12

    .line 607
    :cond_4
    :goto_4
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 610
    :cond_5
    :try_start_7
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$provider:Lcom/gunes/tv/Provider;

    check-cast v9, Lcom/gunes/tv/Provider$Mac;

    invoke-virtual {v9}, Lcom/gunes/tv/Provider$Mac;->getMacProvider()Lcom/gunes/tv/MacProvider;

    move-result-object v9

    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/4 v11, 0x4

    iput v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    invoke-static {v0, v9, v10}, Lcom/gunes/tv/MainActivityMacStbKt;->fetchMacStbChannels(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/MacProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_6

    goto/16 :goto_12

    .line 592
    :cond_6
    :goto_5
    move-object v11, v0

    check-cast v11, Ljava/util/List;

    .line 611
    move-object v0, v11

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 612
    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 613
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v10

    .line 615
    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$headersToPassToFragment:Ljava/util/HashMap;

    .line 612
    move-object v15, v1

    check-cast v15, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/4 v0, 0x5

    iput v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    const-wide/16 v13, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x0

    invoke-static/range {v9 .. v17}, Lcom/gunes/tv/MainActivityChannelFetchKt;->persistLiveChannelCache$default(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/List;Ljava/util/HashMap;JLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_7

    goto/16 :goto_12

    :cond_7
    move-object v14, v11

    .line 617
    :goto_6
    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$provider:Lcom/gunes/tv/Provider;

    move-object/from16 v16, v1

    check-cast v16, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/4 v0, 0x6

    iput v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    const/4 v15, 0x0

    const/16 v17, 0x4

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListsForSourceProvider$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/List;Ljava/util/Set;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    if-ne v0, v2, :cond_8

    goto/16 :goto_12

    :cond_8
    move-object/from16 v17, v14

    goto/16 :goto_0

    .line 618
    :goto_7
    :try_start_8
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v15, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$headersToPassToFragment:Ljava/util/HashMap;

    const/16 v21, 0x0

    move-object/from16 v16, v7

    move-object/from16 v19, v9

    move-object/from16 v20, v10

    invoke-direct/range {v15 .. v21}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;-><init>(Lcom/gunes/tv/MainActivity;Ljava/util/List;Ljava/util/List;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)V

    check-cast v15, Lkotlin/jvm/functions/Function2;

    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/4 v9, 0x7

    iput v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    invoke-static {v0, v15, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    if-ne v0, v2, :cond_9

    goto/16 :goto_12

    :catch_2
    move-exception v0

    move-object/from16 v7, v18

    .line 631
    :goto_8
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Arka plan g\u00fcncelleme ba\u015far\u0131s\u0131z (cache kullan\u0131l\u0131yor): "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 632
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v9, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$4;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$listFragment:Lcom/gunes/tv/IListFragment;

    invoke-direct {v9, v10, v4}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$4;-><init>(Lcom/gunes/tv/IListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/16 v0, 0x8

    iput v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    invoke-static {v3, v9, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_9

    goto/16 :goto_12

    .line 634
    :cond_9
    :goto_9
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 637
    :cond_a
    :goto_a
    new-instance v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 638
    new-instance v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    const-string v0, "STB portal listesi al\u0131namad\u0131."

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 640
    :try_start_9
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$provider:Lcom/gunes/tv/Provider;

    check-cast v8, Lcom/gunes/tv/Provider$Mac;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider$Mac;->getMacProvider()Lcom/gunes/tv/MacProvider;

    move-result-object v8

    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/Continuation;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$3:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$4:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/16 v12, 0x9

    iput v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    invoke-static {v0, v8, v10}, Lcom/gunes/tv/MainActivityMacStbKt;->fetchMacStbChannels(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/MacProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    if-ne v0, v2, :cond_b

    goto/16 :goto_12

    :cond_b
    move-object v8, v7

    .line 592
    :goto_b
    :try_start_a
    iput-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 641
    iget-object v0, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 642
    const-string v0, "STB portal kanal listesi bo\u015f."

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 643
    iput-object v4, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v0, v3

    move-object v3, v8

    move-object v10, v11

    goto/16 :goto_10

    .line 645
    :cond_c
    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 646
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v13

    .line 647
    iget-object v0, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v14, v0

    check-cast v14, Ljava/util/List;

    .line 648
    iget-object v15, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$headersToPassToFragment:Ljava/util/HashMap;

    .line 645
    move-object/from16 v18, v1

    check-cast v18, Lkotlin/coroutines/Continuation;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$3:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$4:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/16 v0, 0xa

    iput v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    const-wide/16 v16, 0x0

    const/16 v19, 0x8

    const/16 v20, 0x0

    invoke-static/range {v12 .. v20}, Lcom/gunes/tv/MainActivityChannelFetchKt;->persistLiveChannelCache$default(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/List;Ljava/util/HashMap;JLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3

    if-ne v0, v2, :cond_d

    goto/16 :goto_12

    :cond_d
    move-object v7, v8

    move-object v8, v9

    move-object v9, v11

    .line 650
    :goto_c
    :try_start_b
    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$provider:Lcom/gunes/tv/Provider;

    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v12, v0

    check-cast v12, Ljava/util/List;

    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$3:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    const/16 v0, 0xb

    iput v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    const/4 v13, 0x0

    const/4 v15, 0x4

    const/16 v16, 0x0

    invoke-static/range {v10 .. v16}, Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListsForSourceProvider$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/List;Ljava/util/Set;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    if-ne v0, v2, :cond_e

    goto/16 :goto_12

    :catch_3
    move-exception v0

    move-object v7, v8

    :goto_d
    move-object v8, v9

    move-object v9, v11

    goto :goto_e

    :catch_4
    move-exception v0

    goto :goto_d

    .line 653
    :goto_e
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "MAC STB verileri \u00e7ekilemedi: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move-object v11, v0

    check-cast v11, Ljava/lang/Throwable;

    const-string v12, "MainActivity"

    invoke-static {v12, v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 654
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "STB portal hatas\u0131: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 655
    iput-object v4, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    :cond_e
    :goto_f
    move-object v0, v3

    move-object v3, v7

    move-object v10, v9

    move-object v9, v8

    :goto_10
    move-wide v7, v5

    .line 658
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$startTime:J

    sub-long/2addr v5, v11

    .line 659
    iget-wide v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$MIN_LOADING_TIME:J

    cmp-long v13, v5, v11

    if-gez v13, :cond_f

    sub-long/2addr v11, v5

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$3:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$4:Ljava/lang/Object;

    iput-wide v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$1:J

    const/16 v14, 0xc

    iput v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    invoke-static {v11, v12, v13}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v2, :cond_f

    goto :goto_12

    :cond_f
    :goto_11
    move-object/from16 v16, v0

    move-object v12, v3

    .line 661
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v11, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$5;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v15, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->$headersToPassToFragment:Ljava/util/HashMap;

    const/16 v17, 0x0

    invoke-direct/range {v11 .. v17}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$5;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/jvm/functions/Function2;

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$1:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$2:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$3:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->L$4:Ljava/lang/Object;

    iput-wide v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$0:J

    iput-wide v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->J$1:J

    const/16 v4, 0xd

    iput v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->label:I

    invoke-static {v0, v11, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_10

    :goto_12
    return-object v2

    .line 669
    :cond_10
    :goto_13
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
