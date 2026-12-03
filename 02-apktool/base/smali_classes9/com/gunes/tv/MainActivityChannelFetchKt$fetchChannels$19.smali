.class final Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;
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
    value = "SMAP\nMainActivityChannelFetch.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityChannelFetch.kt\ncom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1164:1\n295#2,2:1165\n1#3:1167\n*S KotlinDebug\n*F\n+ 1 MainActivityChannelFetch.kt\ncom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19\n*L\n245#1:1165,2\n*E\n"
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
    c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$19"
    f = "MainActivityChannelFetch.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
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
        0x6
    }
    l = {
        0xe9,
        0xf1,
        0x103,
        0x122,
        0x124,
        0x129,
        0x12c
    }
    m = "invokeSuspend"
    n = {
        "channels",
        "errorMsg",
        "extractedEpgUrl",
        "channels",
        "errorMsg",
        "extractedEpgUrl",
        "channels",
        "errorMsg",
        "extractedEpgUrl",
        "json",
        "iptvEntries",
        "stalkerEntry",
        "tempMacProvider",
        "channels",
        "errorMsg",
        "extractedEpgUrl",
        "elapsedTime",
        "channels",
        "errorMsg",
        "extractedEpgUrl",
        "elapsedTime",
        "channels",
        "errorMsg",
        "extractedEpgUrl",
        "elapsedTime",
        "channels",
        "errorMsg",
        "extractedEpgUrl",
        "elapsedTime"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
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

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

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
            "Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$listFragment:Lcom/gunes/tv/IListFragment;

    iput-object p6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$headersToPassToFragment:Ljava/util/HashMap;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$userEnteredHeaders:Ljava/util/Map;

    iput-wide p8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$startTime:J

    iput-wide p10, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$MIN_LOADING_TIME:J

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

    new-instance v0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$headersToPassToFragment:Ljava/util/HashMap;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$userEnteredHeaders:Ljava/util/Map;

    iget-wide v8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$startTime:J

    iget-wide v10, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$MIN_LOADING_TIME:J

    move-object v12, p2

    invoke-direct/range {v0 .. v12}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Ljava/util/Map;JJLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 228
    iget v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->label:I

    const-string v3, "MainActivity"

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_f

    :pswitch_1
    iget-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_d

    :pswitch_2
    iget-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_c

    :pswitch_3
    iget-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_b

    :pswitch_4
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$6:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MacProvider;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$5:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lcom/gunes/tv/IptvnatorPlaylistEntry;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$3:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    move-object v10, v0

    check-cast v10, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v0, p1

    goto/16 :goto_5

    :catch_0
    move-exception v0

    goto/16 :goto_7

    :pswitch_5
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    move-object/from16 v0, p1

    :cond_0
    move-object v9, v7

    move-object v10, v8

    move-object v8, v6

    goto/16 :goto_3

    :pswitch_6
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$3:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v9, p1

    goto :goto_0

    :pswitch_7
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 229
    new-instance v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 230
    new-instance v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 231
    new-instance v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 232
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v0, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_4

    .line 233
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 234
    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v10}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v10

    .line 235
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$listFragment:Lcom/gunes/tv/IListFragment;

    .line 236
    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$headersToPassToFragment:Ljava/util/HashMap;

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    .line 233
    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$3:Ljava/lang/Object;

    iput v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->label:I

    invoke-static {v9, v10, v11, v12, v13}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$publishPersistentLiveCacheIfPresent(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v2, :cond_1

    goto/16 :goto_e

    .line 228
    :cond_1
    :goto_0
    check-cast v9, Lcom/gunes/tv/PersistedLiveChannelCache;

    if-eqz v9, :cond_2

    .line 237
    invoke-virtual {v9}, Lcom/gunes/tv/PersistedLiveChannelCache;->getPayload()Lcom/gunes/tv/LiveChannelCachePayload;

    move-result-object v9

    goto :goto_1

    :cond_2
    move-object v9, v5

    .line 233
    :goto_1
    iput-object v9, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 238
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v9, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v9, :cond_3

    move v9, v4

    goto :goto_2

    :cond_3
    const/4 v9, 0x0

    :goto_2
    iput-boolean v9, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 241
    :cond_4
    :try_start_2
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    check-cast v9, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v9}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v9

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$userEnteredHeaders:Ljava/util/Map;

    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$3:Ljava/lang/Object;

    const/4 v12, 0x2

    iput v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->label:I

    invoke-static {v0, v9, v10, v11}, Lcom/gunes/tv/MainActivityChannelFetchKt;->readServiceProviderJson(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ServiceProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    if-ne v0, v2, :cond_0

    goto/16 :goto_e

    .line 228
    :goto_3
    :try_start_3
    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    .line 242
    move-object v0, v7

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 243
    invoke-static {v7}, Lcom/gunes/tv/IptvnatorParserKt;->isIptvnatorBackup(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 244
    invoke-static {v7}, Lcom/gunes/tv/IptvnatorParserKt;->parseIptvnatorBackup(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 245
    move-object v6, v0

    check-cast v6, Ljava/lang/Iterable;

    .line 1165
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5
    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lcom/gunes/tv/IptvnatorPlaylistEntry;

    .line 245
    invoke-virtual {v12}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getPortalType()Ljava/lang/String;

    move-result-object v13

    const-string/jumbo v14, "stalker"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-virtual {v12}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getPortalUrl()Ljava/lang/String;

    move-result-object v13

    check-cast v13, Ljava/lang/CharSequence;

    if-eqz v13, :cond_5

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {v12}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getMacAddress()Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    if-eqz v12, :cond_5

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_8

    goto :goto_4

    :cond_7
    move-object v11, v5

    :cond_8
    move-object v6, v11

    check-cast v6, Lcom/gunes/tv/IptvnatorPlaylistEntry;

    if-eqz v6, :cond_b

    .line 247
    invoke-virtual {v6}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getTitle()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getPortalUrl()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "IPTVnator Stalker portal\u0131 tespit edildi: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " -> "

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    invoke-virtual {v6}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getTitle()Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_9

    check-cast v12, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v12}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v11

    invoke-virtual {v11}, Lcom/gunes/tv/ServiceProvider;->getName()Ljava/lang/String;

    move-result-object v11

    :cond_9
    move-object v13, v11

    check-cast v13, Ljava/lang/String;

    .line 250
    invoke-virtual {v6}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getPortalUrl()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 251
    invoke-virtual {v6}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getMacAddress()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 252
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    check-cast v11, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v11}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v11

    invoke-virtual {v11}, Lcom/gunes/tv/ServiceProvider;->getUserAgent()Ljava/lang/String;

    move-result-object v18

    .line 253
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    check-cast v11, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v11}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v11

    invoke-virtual {v11}, Lcom/gunes/tv/ServiceProvider;->getReferer()Ljava/lang/String;

    move-result-object v19

    .line 254
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    check-cast v11, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v11}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v11

    invoke-virtual {v11}, Lcom/gunes/tv/ServiceProvider;->getOrigin()Ljava/lang/String;

    move-result-object v20

    .line 255
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    check-cast v11, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v11}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v11

    invoke-virtual {v11}, Lcom/gunes/tv/ServiceProvider;->getStableId()Ljava/lang/String;

    move-result-object v21

    .line 256
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    check-cast v11, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v11}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v11

    invoke-virtual {v11}, Lcom/gunes/tv/ServiceProvider;->getPosterUrl()Ljava/lang/String;

    move-result-object v22

    .line 248
    new-instance v12, Lcom/gunes/tv/MacProvider;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x418

    const/16 v25, 0x0

    invoke-direct/range {v12 .. v25}, Lcom/gunes/tv/MacProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 259
    :try_start_4
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$3:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$4:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$5:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$6:Ljava/lang/Object;

    const/4 v0, 0x3

    iput v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->label:I

    invoke-static {v11, v12, v13}, Lcom/gunes/tv/MainActivityMacStbKt;->fetchMacStbChannels(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/MacProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_a

    goto/16 :goto_e

    .line 228
    :cond_a
    :goto_5
    check-cast v0, Ljava/util/List;

    .line 260
    move-object v11, v0

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_b

    .line 261
    iput-object v0, v10, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :cond_b
    :goto_6
    move-object v6, v8

    move-object v8, v10

    goto :goto_8

    .line 264
    :goto_7
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "IPTVnator Stalker portal\u0131ndan kanal \u00e7ekme ba\u015far\u0131s\u0131z: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    invoke-virtual {v6}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getFallbackChannels()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 266
    invoke-virtual {v6}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getFallbackChannels()Ljava/util/List;

    move-result-object v0

    iput-object v0, v10, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_6

    .line 272
    :goto_8
    :try_start_6
    iget-object v0, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez v0, :cond_c

    .line 273
    invoke-static {v7}, Lcom/gunes/tv/MainActivityChannelParsersKt;->extractEpgUrlFromJsonPayload(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 274
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    check-cast v0, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/ServiceProvider;->getUrl()Ljava/lang/String;

    move-result-object v0

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$userEnteredHeaders:Ljava/util/Map;

    invoke-static {v7, v0, v10}, Lcom/gunes/tv/MainActivityChannelParsersKt;->parseChannels(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 277
    :cond_c
    iget-object v0, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-ne v0, v4, :cond_d

    .line 278
    const-string v0, "Kanal listesi bo\u015f."

    iput-object v0, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 279
    iput-object v5, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :cond_d
    move-object v0, v6

    move-object v7, v8

    move-object v6, v9

    goto :goto_a

    :catch_1
    move-exception v0

    move-object v7, v9

    goto :goto_9

    .line 282
    :cond_e
    :try_start_7
    const-string v0, "Sunucudan bo\u015f yan\u0131t al\u0131nd\u0131."

    iput-object v0, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    move-object v0, v8

    move-object v6, v9

    move-object v7, v10

    goto :goto_a

    :catch_2
    move-exception v0

    move-object v6, v8

    move-object v7, v9

    move-object v8, v10

    goto :goto_9

    :catch_3
    move-exception v0

    .line 285
    :goto_9
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Service kanallar\u0131 getirilirken hata: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v9, v0

    check-cast v9, Ljava/lang/Throwable;

    invoke-static {v3, v4, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 286
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Kanallar y\u00fcklenemedi: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v0, v6

    move-object v6, v7

    move-object v7, v8

    .line 289
    :goto_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$startTime:J

    sub-long/2addr v3, v8

    .line 290
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v8, v8, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v8, :cond_f

    iget-wide v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$MIN_LOADING_TIME:J

    cmp-long v10, v3, v8

    if-gez v10, :cond_f

    sub-long/2addr v8, v3

    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$3:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$4:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$5:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$6:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->J$0:J

    const/4 v11, 0x4

    iput v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->label:I

    invoke-static {v8, v9, v10}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_f

    goto/16 :goto_e

    .line 291
    :cond_f
    :goto_b
    iget-object v8, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v8, :cond_11

    .line 292
    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 293
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v10

    .line 294
    iget-object v8, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v8

    check-cast v11, Ljava/util/List;

    .line 295
    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$headersToPassToFragment:Ljava/util/HashMap;

    .line 292
    move-object v15, v1

    check-cast v15, Lkotlin/coroutines/Continuation;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$3:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$4:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$5:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$6:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->J$0:J

    const/4 v8, 0x5

    iput v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->label:I

    const-wide/16 v13, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x0

    invoke-static/range {v9 .. v17}, Lcom/gunes/tv/MainActivityChannelFetchKt;->persistLiveChannelCache$default(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/List;Ljava/util/HashMap;JLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_10

    goto :goto_e

    .line 297
    :cond_10
    :goto_c
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$provider:Lcom/gunes/tv/Provider;

    iget-object v10, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v10, Ljava/util/List;

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->J$0:J

    const/4 v11, 0x6

    iput v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->label:I

    const/4 v11, 0x0

    const/4 v13, 0x4

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListsForSourceProvider$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/List;Ljava/util/Set;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_11

    goto :goto_e

    :cond_11
    :goto_d
    move-object v10, v0

    move-object/from16 v16, v6

    move-object v11, v7

    .line 300
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v8, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$headersToPassToFragment:Ljava/util/HashMap;

    iget-object v15, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    const/16 v17, 0x0

    invoke-direct/range {v8 .. v17}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;-><init>(Lcom/gunes/tv/IListFragment;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/HashMap;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$0:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$1:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$2:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$3:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$4:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$5:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->L$6:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->J$0:J

    const/4 v3, 0x7

    iput v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->label:I

    invoke-static {v0, v8, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_12

    :goto_e
    return-object v2

    .line 325
    :cond_12
    :goto_f
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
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
