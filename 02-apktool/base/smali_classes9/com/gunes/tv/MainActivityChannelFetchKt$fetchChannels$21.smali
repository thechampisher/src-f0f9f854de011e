.class final Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;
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
    value = "SMAP\nMainActivityChannelFetch.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityChannelFetch.kt\ncom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1164:1\n1#2:1165\n*E\n"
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
    c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$21"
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
        0x1a3,
        0x1b2,
        0x1c3,
        0x1c5,
        0x1ca,
        0x1cd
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
            "Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$listFragment:Lcom/gunes/tv/IListFragment;

    iput-object p6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$headersToPassToFragment:Ljava/util/HashMap;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$userEnteredHeaders:Ljava/util/Map;

    iput-wide p8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$startTime:J

    iput-wide p10, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$MIN_LOADING_TIME:J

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

    new-instance v0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$headersToPassToFragment:Ljava/util/HashMap;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$userEnteredHeaders:Ljava/util/Map;

    iget-wide v8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$startTime:J

    iget-wide v10, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$MIN_LOADING_TIME:J

    move-object v12, p2

    invoke-direct/range {v0 .. v12}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Ljava/util/Map;JJLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 415
    iget v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_e

    :pswitch_1
    iget-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_c

    :pswitch_2
    iget-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_b

    :pswitch_3
    iget-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a

    :pswitch_4
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v0, p1

    goto/16 :goto_5

    :catch_0
    move-exception v0

    goto/16 :goto_8

    :pswitch_5
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$2:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v8, p1

    goto :goto_0

    :pswitch_6
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 416
    new-instance v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 417
    new-instance v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 418
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v0, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_3

    .line 419
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 420
    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v9}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v9

    .line 421
    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$listFragment:Lcom/gunes/tv/IListFragment;

    .line 422
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$headersToPassToFragment:Ljava/util/HashMap;

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    .line 419
    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$2:Ljava/lang/Object;

    iput v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->label:I

    invoke-static {v8, v9, v10, v11, v12}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$publishPersistentLiveCacheIfPresent(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_0

    goto/16 :goto_d

    .line 415
    :cond_0
    :goto_0
    check-cast v8, Lcom/gunes/tv/PersistedLiveChannelCache;

    if-eqz v8, :cond_1

    .line 423
    invoke-virtual {v8}, Lcom/gunes/tv/PersistedLiveChannelCache;->getPayload()Lcom/gunes/tv/LiveChannelCachePayload;

    move-result-object v8

    goto :goto_1

    :cond_1
    move-object v8, v5

    .line 419
    :goto_1
    iput-object v8, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 424
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v8, :cond_2

    move v8, v4

    goto :goto_2

    :cond_2
    move v8, v3

    :goto_2
    iput-boolean v8, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 427
    :cond_3
    :try_start_1
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    check-cast v0, Lcom/gunes/tv/Provider$Html;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider$Html;->getHtmlProvider()Lcom/gunes/tv/HtmlProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/HtmlProvider;->isFile()Z

    move-result v0

    const/4 v8, 0x2

    if-eqz v0, :cond_7

    .line 428
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    check-cast v0, Lcom/gunes/tv/Provider$Html;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider$Html;->getHtmlProvider()Lcom/gunes/tv/HtmlProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/HtmlProvider;->getSource()Ljava/lang/String;

    move-result-object v0

    const-string v9, "content://"

    invoke-static {v0, v9, v3, v8, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 429
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    check-cast v3, Lcom/gunes/tv/Provider$Html;

    invoke-virtual {v3}, Lcom/gunes/tv/Provider$Html;->getHtmlProvider()Lcom/gunes/tv/HtmlProvider;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/HtmlProvider;->getSource()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_5

    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v4, Ljava/io/Reader;

    instance-of v0, v4, Ljava/io/BufferedReader;

    if-eqz v0, :cond_4

    check-cast v4, Ljava/io/BufferedReader;

    goto :goto_3

    :cond_4
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v3, 0x2000

    invoke-direct {v0, v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v4, v0

    :goto_3
    check-cast v4, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    move-object v0, v4

    check-cast v0, Ljava/io/BufferedReader;

    check-cast v0, Ljava/io/Reader;

    invoke-static {v0}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-static {v4, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_4
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-static {v4, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_5
    move-object v0, v5

    goto :goto_4

    .line 431
    :cond_6
    new-instance v0, Ljava/io/File;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    check-cast v3, Lcom/gunes/tv/Provider$Html;

    invoke-virtual {v3}, Lcom/gunes/tv/Provider$Html;->getHtmlProvider()Lcom/gunes/tv/HtmlProvider;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/HtmlProvider;->getSource()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v5, v4, v5}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_4
    move-object v3, v6

    move-object v4, v7

    goto :goto_6

    .line 434
    :cond_7
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    check-cast v0, Landroid/content/Context;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    check-cast v3, Lcom/gunes/tv/Provider$Html;

    invoke-virtual {v3}, Lcom/gunes/tv/Provider$Html;->getHtmlProvider()Lcom/gunes/tv/HtmlProvider;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/HtmlProvider;->getSource()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$userEnteredHeaders:Ljava/util/Map;

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$2:Ljava/lang/Object;

    iput v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->label:I

    invoke-static {v0, v3, v4, v9}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    if-ne v0, v2, :cond_8

    goto/16 :goto_d

    :cond_8
    move-object v3, v6

    move-object v4, v7

    .line 415
    :goto_5
    :try_start_6
    check-cast v0, Ljava/lang/String;

    :goto_6
    if-eqz v0, :cond_9

    .line 436
    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$userEnteredHeaders:Ljava/util/Map;

    check-cast v6, Lcom/gunes/tv/Provider$Html;

    invoke-virtual {v6}, Lcom/gunes/tv/Provider$Html;->getHtmlProvider()Lcom/gunes/tv/HtmlProvider;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/HtmlProvider;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v7}, Lcom/gunes/tv/MainActivityChannelParsersKt;->parseHtmlChannels(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;

    move-result-object v6

    if-nez v6, :cond_a

    :cond_9
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    :cond_a
    iput-object v6, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 437
    iget-object v6, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_b

    if-eqz v0, :cond_b

    .line 438
    const-string v0, "HTML listesi bo\u015f veya bozuk."

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 439
    iput-object v5, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    goto :goto_9

    :cond_b
    if-nez v0, :cond_d

    .line 441
    iget-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    check-cast v0, Lcom/gunes/tv/Provider$Html;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider$Html;->getHtmlProvider()Lcom/gunes/tv/HtmlProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/HtmlProvider;->isFile()Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "HTML dosyas\u0131 okunamad\u0131."

    goto :goto_7

    :cond_c
    const-string v0, "HTML kayna\u011f\u0131na ula\u015f\u0131lamad\u0131."

    :goto_7
    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 442
    iput-object v5, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_9

    :catch_1
    move-exception v0

    move-object v3, v6

    move-object v4, v7

    .line 445
    :goto_8
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "HTML getirilirken/ayr\u0131\u015ft\u0131r\u0131l\u0131rken hata: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v7, v0

    check-cast v7, Ljava/lang/Throwable;

    const-string v8, "MainActivity"

    invoke-static {v8, v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 446
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "HTML listesi al\u0131namad\u0131: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 447
    iput-object v5, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    :cond_d
    :goto_9
    move-object v0, v3

    move-object v6, v4

    .line 450
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$startTime:J

    sub-long/2addr v3, v7

    .line 451
    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v7, v7, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v7, :cond_e

    iget-wide v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$MIN_LOADING_TIME:J

    cmp-long v9, v3, v7

    if-gez v9, :cond_e

    sub-long/2addr v7, v3

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$2:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->J$0:J

    const/4 v10, 0x3

    iput v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->label:I

    invoke-static {v7, v8, v9}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_e

    goto/16 :goto_d

    .line 452
    :cond_e
    :goto_a
    iget-object v7, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v7, :cond_10

    .line 453
    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    .line 454
    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    invoke-virtual {v7}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v9

    .line 455
    iget-object v7, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v7

    check-cast v10, Ljava/util/List;

    .line 456
    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$headersToPassToFragment:Ljava/util/HashMap;

    .line 453
    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$2:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->J$0:J

    const/4 v7, 0x4

    iput v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->label:I

    const-wide/16 v12, 0x0

    const/16 v15, 0x8

    const/16 v16, 0x0

    invoke-static/range {v8 .. v16}, Lcom/gunes/tv/MainActivityChannelFetchKt;->persistLiveChannelCache$default(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/List;Ljava/util/HashMap;JLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_f

    goto :goto_d

    .line 458
    :cond_f
    :goto_b
    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$provider:Lcom/gunes/tv/Provider;

    iget-object v9, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v9, Ljava/util/List;

    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v6, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->J$0:J

    const/4 v10, 0x5

    iput v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->label:I

    const/4 v10, 0x0

    const/4 v12, 0x4

    const/4 v13, 0x0

    invoke-static/range {v7 .. v13}, Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListsForSourceProvider$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/List;Ljava/util/Set;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_10

    goto :goto_d

    :cond_10
    :goto_c
    move-object v14, v0

    move-object v8, v6

    .line 461
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21$2;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$headersToPassToFragment:Ljava/util/HashMap;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    const/4 v15, 0x0

    invoke-direct/range {v7 .. v15}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21$2;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/HashMap;Lcom/gunes/tv/IListFragment;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$0:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$1:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->L$2:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->J$0:J

    const/4 v3, 0x6

    iput v3, v1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$21;->label:I

    invoke-static {v0, v7, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_11

    :goto_d
    return-object v2

    .line 479
    :cond_11
    :goto_e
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
