.class final Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;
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
    c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$22"
    f = "MainActivityChannelFetch.kt"
    i = {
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
        0x3,
        0x3,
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
        0x4,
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
        0x7,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8
    }
    l = {
        0x1e8,
        0x1ff,
        0x202,
        0x205,
        0x210,
        0x230,
        0x232,
        0x237,
        0x23a
    }
    m = "invokeSuspend"
    n = {
        "finalChannels",
        "errorMsg",
        "combinedCategoryMap",
        "finalChannels",
        "errorMsg",
        "combinedCategoryMap",
        "username",
        "password",
        "serverUrl",
        "liveCatUrl",
        "finalChannels",
        "errorMsg",
        "combinedCategoryMap",
        "username",
        "password",
        "serverUrl",
        "liveCategoriesJson",
        "liveCatUrl",
        "vodCatUrl",
        "finalChannels",
        "errorMsg",
        "combinedCategoryMap",
        "username",
        "password",
        "serverUrl",
        "liveCategoriesJson",
        "vodCategoriesJson",
        "liveCatUrl",
        "vodCatUrl",
        "seriesCatUrl",
        "finalChannels",
        "errorMsg",
        "combinedCategoryMap",
        "username",
        "password",
        "serverUrl",
        "liveCategoriesJson",
        "vodCategoriesJson",
        "seriesCategoriesJson",
        "liveStreamsUrl",
        "liveStreamsSuccessful",
        "finalChannels",
        "errorMsg",
        "combinedCategoryMap",
        "liveStreamsJson",
        "elapsedTime",
        "finalChannels",
        "errorMsg",
        "combinedCategoryMap",
        "liveStreamsJson",
        "elapsedTime",
        "finalChannels",
        "errorMsg",
        "combinedCategoryMap",
        "liveStreamsJson",
        "elapsedTime",
        "finalChannels",
        "errorMsg",
        "combinedCategoryMap",
        "liveStreamsJson",
        "elapsedTime"
    }
    s = {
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
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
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
        "L$10",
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
        "I$0",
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

.field I$0:I

.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$10:Ljava/lang/Object;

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
            "Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$provider:Lcom/gunes/tv/Provider;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$listFragment:Lcom/gunes/tv/IListFragment;

    iput-object p6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$headersToPassToFragment:Ljava/util/HashMap;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$userEnteredHeaders:Ljava/util/Map;

    iput-wide p8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$startTime:J

    iput-wide p10, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$MIN_LOADING_TIME:J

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

    new-instance v0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$provider:Lcom/gunes/tv/Provider;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$headersToPassToFragment:Ljava/util/HashMap;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$userEnteredHeaders:Ljava/util/Map;

    iget-wide v8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$startTime:J

    iget-wide v10, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$MIN_LOADING_TIME:J

    move-object v12, p2

    invoke-direct/range {v0 .. v12}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Ljava/util/Map;JJLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28

    move-object/from16 v1, p0

    const-string v2, "Xtream yay\u0131nlar\u0131 getirilirken hata: "

    const-string v3, "Xtream kategorileri getirilirken hata: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 483
    iget v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->label:I

    const-string v6, "Xtream listesi al\u0131namad\u0131."

    const-string v7, "MainActivity"

    const-string v9, "&password="

    const-string v10, "/player_api.php?username="

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_23

    :pswitch_1
    iget-wide v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide v8, v2

    const/4 v3, 0x0

    goto/16 :goto_21

    :pswitch_2
    iget-wide v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide v8, v2

    const/4 v3, 0x0

    goto/16 :goto_20

    :pswitch_3
    iget-wide v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide v8, v2

    const/4 v3, 0x0

    goto/16 :goto_1f

    :pswitch_4
    iget v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->I$0:I

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$9:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$8:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$7:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Ljava/util/Map;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    move-object v10, v0

    check-cast v10, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    move-object v12, v0

    check-cast v12, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v0, p1

    move-object/from16 v21, v2

    move-object/from16 v20, v6

    goto/16 :goto_13

    :catch_0
    move-exception v0

    move-object/from16 v21, v2

    move v11, v3

    move-object/from16 v20, v6

    :goto_0
    const/4 v2, 0x0

    goto/16 :goto_17

    :pswitch_5
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$10:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$9:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$8:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$7:Ljava/lang/Object;

    move-object v12, v0

    check-cast v12, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;

    move-object v14, v0

    check-cast v14, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;

    move-object v15, v0

    check-cast v15, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    move-object/from16 v16, v0

    check-cast v16, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    move-object/from16 v18, v0

    check-cast v18, Ljava/util/Map;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    move-object/from16 v19, v0

    check-cast v19, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    move-object/from16 v20, v0

    check-cast v20, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v0, p1

    move-object/from16 v21, v2

    move-object/from16 v22, v7

    move-object/from16 v24, v9

    move-object/from16 v11, v16

    move-object/from16 v8, v17

    move-object/from16 v5, v18

    move-object/from16 v13, v20

    move-object/from16 v20, v6

    move-object/from16 v6, v19

    goto/16 :goto_a

    :catch_1
    move-exception v0

    move-object/from16 v21, v2

    move-object/from16 v22, v7

    move-object/from16 v24, v9

    move-object/from16 v11, v16

    move-object/from16 v8, v17

    move-object/from16 v5, v18

    move-object/from16 v13, v20

    const/4 v2, 0x0

    move-object/from16 v20, v6

    move-object/from16 v6, v19

    goto/16 :goto_11

    :pswitch_6
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$8:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$7:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    iget-object v15, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;

    check-cast v15, Ljava/lang/String;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object/from16 v20, v0

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    move-object/from16 v21, v0

    check-cast v21, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object/from16 v22, v7

    move-object/from16 v0, v20

    move-object/from16 v20, v6

    move-object v6, v8

    move-object v8, v13

    move-object/from16 v13, v21

    move-object/from16 v21, v2

    move-object/from16 v2, p1

    goto/16 :goto_9

    :catch_2
    move-exception v0

    move-object/from16 v20, v6

    move-object/from16 v22, v7

    move-object v6, v8

    move-object/from16 v24, v9

    move-object v8, v13

    move-object/from16 v13, v21

    const/4 v12, 0x0

    move-object/from16 v21, v2

    :goto_1
    const/4 v2, 0x0

    goto/16 :goto_11

    :pswitch_7
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;

    move-object v15, v5

    check-cast v15, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    check-cast v11, Ljava/util/Map;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    check-cast v12, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    move-object/from16 v20, v13

    check-cast v20, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    move-object/from16 v21, v2

    move-object/from16 v13, v20

    move-object/from16 v2, p1

    move-object/from16 v20, v6

    move-object v6, v12

    :goto_2
    move-object v12, v0

    goto/16 :goto_8

    :catch_3
    move-exception v0

    move-object v13, v11

    move-object v11, v5

    move-object v5, v13

    move-object/from16 v21, v2

    move-object/from16 v22, v7

    move-object/from16 v24, v9

    move-object/from16 v13, v20

    const/4 v2, 0x0

    const/4 v14, 0x0

    move-object/from16 v20, v6

    move-object v6, v12

    :goto_3
    const/4 v12, 0x0

    goto/16 :goto_11

    :pswitch_8
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    check-cast v11, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v20, v6

    move-object v12, v11

    move-object/from16 v6, p1

    move-object v11, v8

    move-object v8, v5

    const/4 v5, 0x1

    goto :goto_4

    :pswitch_9
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 484
    new-instance v11, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v11}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 485
    new-instance v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iput-object v6, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 486
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    .line 487
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v0, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_3

    .line 488
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 489
    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v13}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v13

    .line 490
    iget-object v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$listFragment:Lcom/gunes/tv/IListFragment;

    .line 491
    iget-object v15, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$headersToPassToFragment:Ljava/util/HashMap;

    move-object/from16 v20, v6

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    .line 488
    iput-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    move-object/from16 p1, v5

    const/4 v5, 0x1

    iput v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->label:I

    invoke-static {v12, v13, v14, v15, v6}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$publishPersistentLiveCacheIfPresent(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v4, :cond_0

    goto/16 :goto_22

    :cond_0
    move-object v12, v11

    move-object v11, v8

    move-object/from16 v8, p1

    .line 483
    :goto_4
    check-cast v6, Lcom/gunes/tv/PersistedLiveChannelCache;

    if-eqz v6, :cond_1

    .line 492
    invoke-virtual {v6}, Lcom/gunes/tv/PersistedLiveChannelCache;->getPayload()Lcom/gunes/tv/LiveChannelCachePayload;

    move-result-object v6

    goto :goto_5

    :cond_1
    const/4 v6, 0x0

    .line 488
    :goto_5
    iput-object v6, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 493
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v6, :cond_2

    move v6, v5

    goto :goto_6

    :cond_2
    const/4 v6, 0x0

    :goto_6
    iput-boolean v6, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    goto :goto_7

    :cond_3
    move-object/from16 p1, v5

    move-object/from16 v20, v6

    const/4 v5, 0x1

    move-object v12, v11

    move-object v11, v8

    move-object/from16 v8, p1

    .line 501
    :goto_7
    :try_start_4
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$provider:Lcom/gunes/tv/Provider;

    check-cast v0, Lcom/gunes/tv/Provider$Xtream;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/XtreamProvider;->getUsername()Ljava/lang/String;

    move-result-object v6

    .line 502
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$provider:Lcom/gunes/tv/Provider;

    check-cast v0, Lcom/gunes/tv/Provider$Xtream;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/XtreamProvider;->getPassword()Ljava/lang/String;

    move-result-object v13

    .line 503
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$provider:Lcom/gunes/tv/Provider;

    check-cast v0, Lcom/gunes/tv/Provider$Xtream;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/XtreamProvider;->getServerUrl()Ljava/lang/String;

    move-result-object v15
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1b

    .line 510
    :try_start_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "&action=get_live_categories"

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 511
    iget-object v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    check-cast v14, Landroid/content/Context;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$userEnteredHeaders:Ljava/util/Map;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_10

    move-object/from16 v21, v2

    :try_start_6
    move-object v2, v1

    check-cast v2, Lkotlin/coroutines/Continuation;

    iput-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    iput-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_f

    move-object/from16 p1, v6

    :try_start_7
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->label:I

    invoke-static {v14, v0, v5, v2}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_e

    if-ne v2, v4, :cond_4

    goto/16 :goto_22

    :cond_4
    move-object v6, v11

    move-object v5, v13

    move-object v11, v8

    move-object v13, v12

    move-object/from16 v8, p1

    goto/16 :goto_2

    .line 483
    :goto_8
    :try_start_8
    move-object v14, v2

    check-cast v14, Ljava/lang/String;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_d

    .line 513
    :try_start_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&action=get_vod_categories"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 514
    iget-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    check-cast v2, Landroid/content/Context;

    move-object/from16 p1, v12

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$userEnteredHeaders:Ljava/util/Map;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_c

    move-object/from16 v22, v7

    :try_start_a
    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_b

    move-object/from16 v23, v5

    :try_start_b
    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$7:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$8:Ljava/lang/Object;

    const/4 v5, 0x3

    iput v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->label:I

    invoke-static {v2, v0, v12, v7}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_a

    if-ne v2, v4, :cond_5

    goto/16 :goto_22

    :cond_5
    move-object/from16 v12, p1

    move-object v5, v11

    move-object/from16 v11, v23

    .line 483
    :goto_9
    :try_start_c
    check-cast v2, Ljava/lang/String;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_9

    .line 516
    :try_start_d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 p1, v0

    const-string v0, "&action=get_series_categories"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 517
    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    check-cast v7, Landroid/content/Context;

    move-object/from16 v23, v12

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$userEnteredHeaders:Ljava/util/Map;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_8

    move-object/from16 v24, v9

    :try_start_e
    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;

    iput-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$7:Ljava/lang/Object;
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_7

    move-object/from16 v25, v2

    :try_start_f
    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$8:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$9:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$10:Ljava/lang/Object;

    const/4 v2, 0x4

    iput v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->label:I

    invoke-static {v7, v0, v12, v9}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_6

    if-ne v0, v4, :cond_6

    goto/16 :goto_22

    :cond_6
    move-object/from16 v12, v25

    .line 483
    :goto_a
    :try_start_10
    move-object v2, v0

    check-cast v2, Ljava/lang/String;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_5

    .line 519
    :try_start_11
    invoke-static {v14, v12, v2}, Lcom/gunes/tv/MainActivityXtreamParserKt;->parseXtreamCategories(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_4

    move-object v9, v0

    move-object/from16 v7, v22

    :goto_b
    move-object v0, v12

    move-object v12, v13

    goto/16 :goto_12

    :catch_4
    move-exception v0

    goto/16 :goto_11

    :catch_5
    move-exception v0

    goto/16 :goto_1

    :catch_6
    move-exception v0

    goto :goto_c

    :catch_7
    move-exception v0

    move-object/from16 v25, v2

    goto :goto_c

    :catch_8
    move-exception v0

    move-object/from16 v25, v2

    move-object/from16 v24, v9

    :goto_c
    move-object/from16 v12, v25

    goto/16 :goto_1

    :catch_9
    move-exception v0

    move-object/from16 v24, v9

    :goto_d
    const/4 v2, 0x0

    goto/16 :goto_3

    :catch_a
    move-exception v0

    goto :goto_e

    :catch_b
    move-exception v0

    move-object/from16 v23, v5

    goto :goto_e

    :catch_c
    move-exception v0

    move-object/from16 v23, v5

    move-object/from16 v22, v7

    :goto_e
    move-object/from16 v24, v9

    move-object v5, v11

    move-object/from16 v11, v23

    goto :goto_d

    :catch_d
    move-exception v0

    move-object/from16 v23, v5

    move-object/from16 v22, v7

    move-object/from16 v24, v9

    move-object v5, v11

    move-object/from16 v11, v23

    const/4 v2, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    goto :goto_11

    :catch_e
    move-exception v0

    goto :goto_10

    :catch_f
    move-exception v0

    goto :goto_f

    :catch_10
    move-exception v0

    move-object/from16 v21, v2

    :goto_f
    move-object/from16 p1, v6

    :goto_10
    move-object/from16 v22, v7

    move-object/from16 v24, v9

    move-object v5, v8

    move-object v6, v11

    move-object v11, v13

    const/4 v2, 0x0

    const/4 v14, 0x0

    move-object/from16 v8, p1

    move-object v13, v12

    goto/16 :goto_3

    .line 521
    :goto_11
    :try_start_12
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v0, Ljava/lang/Throwable;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_1a

    move-object/from16 v7, v22

    :try_start_13
    invoke-static {v7, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_19

    move-object v9, v5

    goto :goto_b

    .line 527
    :goto_12
    :try_start_14
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v24

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "&action=get_live_streams"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 528
    iget-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    check-cast v5, Landroid/content/Context;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$userEnteredHeaders:Ljava/util/Map;

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$7:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$8:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$9:Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$10:Ljava/lang/Object;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_14

    const/4 v2, 0x0

    :try_start_15
    iput v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->I$0:I
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_13

    const/4 v0, 0x5

    :try_start_16
    iput v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->label:I

    invoke-static {v5, v3, v10, v13}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_14

    if-ne v0, v4, :cond_7

    goto/16 :goto_22

    :cond_7
    move-object v10, v6

    const/4 v3, 0x0

    .line 483
    :goto_13
    :try_start_17
    move-object v2, v0

    check-cast v2, Ljava/lang/String;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_12

    if-eqz v2, :cond_8

    .line 529
    :try_start_18
    move-object v0, v2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "["

    const/4 v6, 0x2

    const/4 v8, 0x0

    const/4 v13, 0x0

    invoke-static {v0, v5, v8, v6, v13}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_11

    if-eqz v0, :cond_9

    const/4 v8, 0x1

    goto :goto_14

    :catch_11
    move-exception v0

    move v11, v3

    goto :goto_17

    :cond_8
    const/4 v8, 0x0

    :cond_9
    :goto_14
    move-object v11, v12

    move-object v12, v2

    move-object v2, v11

    :goto_15
    move-object/from16 v16, v9

    move-object v11, v10

    goto :goto_18

    :catch_12
    move-exception v0

    move v11, v3

    goto/16 :goto_0

    :catch_13
    move-exception v0

    move v8, v2

    goto :goto_16

    :catch_14
    move-exception v0

    const/4 v8, 0x0

    :goto_16
    move-object v10, v6

    move v11, v8

    goto/16 :goto_0

    .line 531
    :goto_17
    :try_start_19
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v6, v21

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v7, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_18

    move-object v8, v12

    move-object v12, v2

    move-object v2, v8

    move v8, v11

    goto :goto_15

    :goto_18
    if-eqz v8, :cond_a

    .line 539
    :try_start_1a
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$provider:Lcom/gunes/tv/Provider;

    check-cast v0, Lcom/gunes/tv/Provider$Xtream;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object v15

    .line 541
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$userEnteredHeaders:Ljava/util/Map;
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_16

    const/16 v17, 0x0

    move-object/from16 v14, v17

    move-object/from16 v13, v17

    move-object/from16 v17, v0

    .line 535
    :try_start_1b
    invoke-static/range {v12 .. v17}, Lcom/gunes/tv/MainActivityXtreamParserKt;->parseXtreamAllStreams(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/XtreamProvider;Ljava/util/Map;Ljava/util/Map;)Ljava/util/List;

    move-result-object v0
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_15

    move-object v3, v13

    :try_start_1c
    iput-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 543
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 544
    const-string v0, "Xtream listesi (canl\u0131) bo\u015f veya ayr\u0131\u015ft\u0131r\u0131lamad\u0131."

    iput-object v0, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 545
    iput-object v3, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    goto :goto_19

    :catch_15
    move-exception v0

    move-object v3, v13

    goto :goto_1a

    :catch_16
    move-exception v0

    const/4 v3, 0x0

    goto :goto_1a

    :cond_a
    const/4 v3, 0x0

    .line 548
    iget-object v0, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v5, v20

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 549
    const-string v0, "Xtream sunucusuna ba\u011flan\u0131lamad\u0131 veya yay\u0131nlar al\u0131namad\u0131. Giri\u015f bilgilerini kontrol edin."

    iput-object v0, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_17

    :cond_b
    :goto_19
    move-object v7, v2

    move-object v0, v12

    move-object/from16 v5, v16

    goto :goto_1e

    :catch_17
    move-exception v0

    :goto_1a
    move-object v13, v12

    move-object/from16 v8, v16

    move-object v12, v2

    goto :goto_1d

    :catch_18
    move-exception v0

    const/4 v3, 0x0

    move-object v13, v2

    move-object v8, v9

    move-object v11, v10

    goto :goto_1d

    :catch_19
    move-exception v0

    goto :goto_1b

    :catch_1a
    move-exception v0

    move-object/from16 v7, v22

    :goto_1b
    const/4 v3, 0x0

    move-object v8, v5

    move-object v11, v6

    move-object v12, v13

    goto :goto_1c

    :catch_1b
    move-exception v0

    const/4 v3, 0x0

    :goto_1c
    move-object v13, v3

    .line 554
    :goto_1d
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Xtream verileri \u00e7ekilemedi: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v5, v0

    check-cast v5, Ljava/lang/Throwable;

    invoke-static {v7, v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 555
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Xtream listesi al\u0131namad\u0131: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 556
    iput-object v3, v12, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v5, v8

    move-object v7, v12

    move-object v0, v13

    :goto_1e
    move-object v6, v11

    .line 559
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iget-wide v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$startTime:J

    sub-long/2addr v8, v10

    .line 560
    iget-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v2, v2, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v2, :cond_c

    iget-wide v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$MIN_LOADING_TIME:J

    cmp-long v2, v8, v10

    if-gez v2, :cond_c

    sub-long/2addr v10, v8

    move-object v2, v1

    check-cast v2, Lkotlin/coroutines/Continuation;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$7:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$8:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$9:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$10:Ljava/lang/Object;

    iput-wide v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->J$0:J

    const/4 v12, 0x6

    iput v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->label:I

    invoke-static {v10, v11, v2}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_c

    goto/16 :goto_22

    .line 561
    :cond_c
    :goto_1f
    iget-object v2, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v2, :cond_e

    .line 562
    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 563
    iget-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v2}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v11

    .line 564
    iget-object v2, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v12, v2

    check-cast v12, Ljava/util/List;

    .line 565
    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$headersToPassToFragment:Ljava/util/HashMap;

    .line 562
    move-object/from16 v16, v1

    check-cast v16, Lkotlin/coroutines/Continuation;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$7:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$8:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$9:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$10:Ljava/lang/Object;

    iput-wide v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->J$0:J

    const/4 v2, 0x7

    iput v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->label:I

    const-wide/16 v14, 0x0

    const/16 v17, 0x8

    const/16 v18, 0x0

    invoke-static/range {v10 .. v18}, Lcom/gunes/tv/MainActivityChannelFetchKt;->persistLiveChannelCache$default(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/List;Ljava/util/HashMap;JLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_d

    goto/16 :goto_22

    .line 567
    :cond_d
    :goto_20
    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$provider:Lcom/gunes/tv/Provider;

    iget-object v2, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v12, v2

    check-cast v12, Ljava/util/List;

    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    iput-wide v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->J$0:J

    const/16 v2, 0x8

    iput v2, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->label:I

    const/4 v13, 0x0

    const/4 v15, 0x4

    const/16 v16, 0x0

    invoke-static/range {v10 .. v16}, Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListsForSourceProvider$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/List;Ljava/util/Set;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_e

    goto :goto_22

    :cond_e
    :goto_21
    move-object v13, v6

    .line 570
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22$1;

    move-wide v9, v8

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    move-wide v10, v9

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-wide v11, v10

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$headersToPassToFragment:Ljava/util/HashMap;

    move-wide v14, v11

    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    move-wide v15, v14

    const/4 v14, 0x0

    move-wide/from16 v26, v15

    invoke-direct/range {v6 .. v14}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22$1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/HashMap;Lcom/gunes/tv/IListFragment;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$0:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$2:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$3:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$4:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$5:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$6:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$7:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$8:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$9:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->L$10:Ljava/lang/Object;

    move-wide/from16 v14, v26

    iput-wide v14, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->J$0:J

    const/16 v0, 0x9

    iput v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$22;->label:I

    invoke-static {v2, v6, v8}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_f

    :goto_22
    return-object v4

    .line 588
    :cond_f
    :goto_23
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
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
