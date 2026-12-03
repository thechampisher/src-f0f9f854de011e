.class final Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityChannelFetch.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityChannelFetch.kt\ncom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,1164:1\n1#2:1165\n216#3,2:1166\n*S KotlinDebug\n*F\n+ 1 MainActivityChannelFetch.kt\ncom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20\n*L\n377#1:1166,2\n*E\n"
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
    c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$20"
    f = "MainActivityChannelFetch.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7
    }
    l = {
        0x14d,
        0x15b,
        0x160,
        0x16c,
        0x17d,
        0x17f,
        0x185,
        0x189
    }
    m = "invokeSuspend"
    n = {
        "m3u8Data",
        "errorMsg",
        "m3u8Data",
        "errorMsg",
        "contentHeaders",
        "m3u8Data",
        "errorMsg",
        "contentHeaders",
        "source",
        "m3u8Data",
        "errorMsg",
        "contentHeaders",
        "source",
        "detectedFormat",
        "m3u8Data",
        "errorMsg",
        "combinedHeaders",
        "headersToSend",
        "elapsedTime",
        "m3u8Data",
        "errorMsg",
        "combinedHeaders",
        "headersToSend",
        "elapsedTime",
        "m3u8Data",
        "errorMsg",
        "combinedHeaders",
        "headersToSend",
        "elapsedTime",
        "m3u8Data",
        "errorMsg",
        "combinedHeaders",
        "headersToSend",
        "elapsedTime"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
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

.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;JJLkotlin/coroutines/Continuation;)V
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
            ">;JJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$listFragment:Lcom/gunes/tv/IListFragment;

    iput-object p6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$headersToPassToFragment:Ljava/util/HashMap;

    iput-wide p7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$startTime:J

    iput-wide p9, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$MIN_LOADING_TIME:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p11}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 12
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

    new-instance v0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$headersToPassToFragment:Ljava/util/HashMap;

    iget-wide v7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$startTime:J

    iget-wide v9, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$MIN_LOADING_TIME:J

    move-object v11, p2

    invoke-direct/range {v0 .. v11}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;JJLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v1, p0

    const-string v0, "M3U8 provider is a single playable stream: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 329
    iget v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->label:I

    const-string v4, "MainActivity"

    const/4 v5, 0x1

    const/4 v6, 0x0

    packed-switch v3, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_12

    :pswitch_1
    iget-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/HashMap;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_f

    :pswitch_2
    iget-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/HashMap;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_e

    :pswitch_3
    iget-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/HashMap;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_d

    :pswitch_4
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$5:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$4:Ljava/lang/Object;

    check-cast v3, Lcom/gunes/tv/MediaSourceType;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    check-cast v3, Ljava/util/HashMap;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    check-cast v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    move-object v7, v5

    move-object v5, v0

    move-object/from16 v0, p1

    goto/16 :goto_7

    :pswitch_5
    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/HashMap;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v9, v8

    move-object v8, v3

    move-object v3, v7

    move-object v7, v5

    move-object v5, v9

    move-object/from16 v9, p1

    goto/16 :goto_5

    :catch_0
    move-exception v0

    move-object v3, v7

    move-object v5, v8

    goto/16 :goto_9

    :pswitch_6
    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    check-cast v3, Ljava/util/HashMap;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    check-cast v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_4

    :catch_1
    move-exception v0

    move-object v3, v5

    :goto_0
    move-object v5, v7

    goto/16 :goto_9

    :pswitch_7
    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v9, p1

    goto :goto_1

    :pswitch_8
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 330
    new-instance v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 331
    new-instance v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 332
    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v3, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v3, :cond_3

    .line 333
    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 334
    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v10}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v10

    .line 335
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$listFragment:Lcom/gunes/tv/IListFragment;

    .line 336
    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$headersToPassToFragment:Ljava/util/HashMap;

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    .line 333
    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    iput v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->label:I

    invoke-static {v9, v10, v11, v12, v13}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$publishPersistentLiveCacheIfPresent(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v2, :cond_0

    goto/16 :goto_11

    .line 329
    :cond_0
    :goto_1
    check-cast v9, Lcom/gunes/tv/PersistedLiveChannelCache;

    if-eqz v9, :cond_1

    .line 337
    invoke-virtual {v9}, Lcom/gunes/tv/PersistedLiveChannelCache;->getPayload()Lcom/gunes/tv/LiveChannelCachePayload;

    move-result-object v9

    goto :goto_2

    :cond_1
    move-object v9, v6

    .line 333
    :goto_2
    iput-object v9, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 338
    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v9, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v9, :cond_2

    goto :goto_3

    :cond_2
    const/4 v5, 0x0

    :goto_3
    iput-boolean v5, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    :cond_3
    move-object v3, v7

    move-object v5, v8

    .line 341
    :try_start_3
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 342
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v8, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/M3u8Provider;->getUserAgent()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    move-object v9, v7

    check-cast v9, Ljava/util/Map;

    const-string v10, "User-Agent"

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    :cond_4
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v8, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/M3u8Provider;->getReferer()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_5

    move-object v9, v7

    check-cast v9, Ljava/util/Map;

    const-string v10, "Referer"

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 344
    :cond_5
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v8, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/M3u8Provider;->getOrigin()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_6

    move-object v9, v7

    check-cast v9, Ljava/util/Map;

    const-string v10, "Origin"

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    :cond_6
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    check-cast v8, Landroid/content/Context;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v9, Lcom/gunes/tv/Provider$M3u8;

    invoke-static {v8, v9}, Lcom/gunes/tv/UserM3uListManagerKt;->isManagedUserM3uProvider(Landroid/content/Context;Lcom/gunes/tv/Provider$M3u8;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 347
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v9, Lcom/gunes/tv/Provider$M3u8;

    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    const/4 v11, 0x2

    iput v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->label:I

    invoke-static {v8, v9, v10}, Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListFromAvailableSourceCaches(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider$M3u8;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_7

    goto/16 :goto_11

    :cond_7
    move-object/from16 v18, v5

    move-object v5, v3

    move-object v3, v7

    move-object/from16 v7, v18

    :goto_4
    move-object/from16 v18, v7

    move-object v7, v3

    move-object v3, v5

    move-object/from16 v5, v18

    .line 350
    :cond_8
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v8, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/M3u8Provider;->getSource()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 351
    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v9, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v9}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v9

    invoke-virtual {v9}, Lcom/gunes/tv/M3u8Provider;->isFile()Z

    move-result v9

    if-nez v9, :cond_a

    invoke-static {v8}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$isNetworkSource(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 352
    sget-object v9, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    move-object v10, v7

    check-cast v10, Ljava/util/Map;

    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    const/4 v12, 0x3

    iput v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->label:I

    invoke-virtual {v9, v8, v10, v11}, Lcom/gunes/tv/FormatDetector;->detectFormat(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v2, :cond_9

    goto/16 :goto_11

    :cond_9
    :goto_5
    check-cast v9, Lcom/gunes/tv/MediaSourceType;

    goto :goto_6

    .line 354
    :cond_a
    sget-object v9, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    invoke-virtual {v9, v8}, Lcom/gunes/tv/FormatDetector;->guessFormatFromUrlStrict(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object v9

    .line 357
    :goto_6
    invoke-static {v9}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$isSinglePlayableStream(Lcom/gunes/tv/MediaSourceType;)Z

    move-result v10

    if-eqz v10, :cond_b

    .line 360
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v8, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/M3u8Provider;->getName()Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 358
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v0, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v0

    check-cast v7, Ljava/util/Map;

    invoke-static {v0, v7}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$buildSingleStreamM3u8Data(Lcom/gunes/tv/M3u8Provider;Ljava/util/Map;)Lcom/gunes/tv/M3u8Data;

    move-result-object v0

    move-object v7, v5

    goto :goto_8

    .line 364
    :cond_b
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v10, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v10}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v10

    invoke-virtual {v10}, Lcom/gunes/tv/M3u8Provider;->isFile()Z

    move-result v10

    move-object v11, v7

    check-cast v11, Ljava/util/Map;

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$4:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$5:Ljava/lang/Object;

    const/4 v7, 0x4

    iput v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->label:I

    invoke-static {v0, v8, v10, v11, v12}, Lcom/gunes/tv/MainActivityChannelParsersKt;->parseM3u8(Lcom/gunes/tv/MainActivity;Ljava/lang/String;ZLjava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    if-ne v0, v2, :cond_c

    goto/16 :goto_11

    :cond_c
    move-object v7, v5

    .line 329
    :goto_7
    :try_start_4
    check-cast v0, Lcom/gunes/tv/M3u8Data;

    .line 357
    :goto_8
    iput-object v0, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 366
    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/M3u8Data;

    invoke-virtual {v0}, Lcom/gunes/tv/M3u8Data;->getChannels()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 367
    const-string v0, "M3U8 listesi bo\u015f veya bozuk."

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 368
    iput-object v6, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :cond_d
    move-object v8, v7

    goto :goto_a

    :catch_2
    move-exception v0

    goto/16 :goto_0

    :catch_3
    move-exception v0

    .line 371
    :goto_9
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "M3U8 ayr\u0131\u015ft\u0131r\u0131l\u0131rken hata: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object v8, v0

    check-cast v8, Ljava/lang/Throwable;

    invoke-static {v4, v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 372
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "M3U8 ayr\u0131\u015ft\u0131r\u0131lamad\u0131: "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v8, v5

    :goto_a
    move-object v7, v3

    .line 375
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 376
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$headersToPassToFragment:Ljava/util/HashMap;

    if-eqz v0, :cond_e

    check-cast v0, Ljava/util/Map;

    invoke-virtual {v5, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 377
    :cond_e
    iget-object v0, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/M3u8Data;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/gunes/tv/M3u8Data;->getHeaders()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 1166
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 377
    invoke-virtual {v5, v4, v3}, Ljava/util/HashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    .line 378
    :cond_f
    move-object v0, v5

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    move-object v0, v5

    goto :goto_c

    :cond_10
    move-object v0, v6

    .line 380
    :goto_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$startTime:J

    sub-long/2addr v3, v9

    .line 381
    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v9, v9, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v9, :cond_11

    iget-wide v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$MIN_LOADING_TIME:J

    cmp-long v11, v3, v9

    if-gez v11, :cond_11

    sub-long/2addr v9, v3

    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$4:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$5:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->J$0:J

    const/4 v12, 0x5

    iput v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->label:I

    invoke-static {v9, v10, v11}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v2, :cond_11

    goto/16 :goto_11

    :cond_11
    :goto_d
    move-object v12, v0

    .line 382
    iget-object v0, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v0, :cond_14

    .line 383
    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 384
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v10

    .line 385
    iget-object v0, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/M3u8Data;

    invoke-virtual {v0}, Lcom/gunes/tv/M3u8Data;->getChannels()Ljava/util/List;

    move-result-object v11

    .line 383
    move-object v15, v1

    check-cast v15, Lkotlin/coroutines/Continuation;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    iput-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$4:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$5:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->J$0:J

    const/4 v0, 0x6

    iput v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->label:I

    const-wide/16 v13, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x0

    invoke-static/range {v9 .. v17}, Lcom/gunes/tv/MainActivityChannelFetchKt;->persistLiveChannelCache$default(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/List;Ljava/util/HashMap;JLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_12

    goto/16 :goto_11

    :cond_12
    move-object v0, v12

    .line 388
    :goto_e
    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    check-cast v9, Landroid/content/Context;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    check-cast v10, Lcom/gunes/tv/Provider$M3u8;

    invoke-static {v9, v10}, Lcom/gunes/tv/UserM3uListManagerKt;->isManagedUserM3uProvider(Landroid/content/Context;Lcom/gunes/tv/Provider$M3u8;)Z

    move-result v9

    if-nez v9, :cond_13

    .line 389
    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$provider:Lcom/gunes/tv/Provider;

    iget-object v9, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v9, Lcom/gunes/tv/M3u8Data;

    invoke-virtual {v9}, Lcom/gunes/tv/M3u8Data;->getChannels()Ljava/util/List;

    move-result-object v12

    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->J$0:J

    const/4 v9, 0x7

    iput v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->label:I

    const/4 v13, 0x0

    const/4 v15, 0x4

    const/16 v16, 0x0

    invoke-static/range {v10 .. v16}, Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListsForSourceProvider$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/List;Ljava/util/Set;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v2, :cond_13

    goto :goto_11

    :cond_13
    :goto_f
    move-object v11, v0

    move-object v14, v7

    goto :goto_10

    :cond_14
    move-object v14, v7

    move-object v11, v12

    .line 393
    :goto_10
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20$6;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    const/4 v15, 0x0

    invoke-direct/range {v7 .. v15}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20$6;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/HashMap;Lcom/gunes/tv/IListFragment;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$0:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$2:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$3:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$4:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->L$5:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->J$0:J

    const/16 v3, 0x8

    iput v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$20;->label:I

    invoke-static {v0, v7, v9}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_15

    :goto_11
    return-object v2

    .line 411
    :cond_15
    :goto_12
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
