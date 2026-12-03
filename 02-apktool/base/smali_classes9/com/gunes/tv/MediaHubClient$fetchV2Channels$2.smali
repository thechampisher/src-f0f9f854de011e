.class final Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MediaHubClient.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MediaHubClient;->fetchV2Channels(Ljava/lang/String;Lcom/gunes/tv/MediaHubClient$V2Manifest;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nMediaHubClient.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaHubClient.kt\ncom/gunes/tv/MediaHubClient$fetchV2Channels$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,689:1\n1#2:690\n1669#3,8:691\n1878#3,3:699\n*S KotlinDebug\n*F\n+ 1 MediaHubClient.kt\ncom/gunes/tv/MediaHubClient$fetchV2Channels$2\n*L\n510#1:691,8\n516#1:699,3\n*E\n"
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
    c = "com.gunes.tv.MediaHubClient$fetchV2Channels$2"
    f = "MediaHubClient.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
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

.field final synthetic $manifest:Lcom/gunes/tv/MediaHubClient$V2Manifest;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MediaHubClient$V2Manifest;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MediaHubClient$V2Manifest;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->$manifest:Lcom/gunes/tv/MediaHubClient$V2Manifest;

    iput-object p2, p0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->$endpoint:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->$extraHeaders:Ljava/util/Map;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;

    iget-object v1, p0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->$manifest:Lcom/gunes/tv/MediaHubClient$V2Manifest;

    iget-object v2, p0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->$endpoint:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->$extraHeaders:Ljava/util/Map;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;-><init>(Lcom/gunes/tv/MediaHubClient$V2Manifest;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 48

    move-object/from16 v1, p0

    const-string/jumbo v2, "url"

    const-string v3, "ids"

    const-string v4, "User-Agent"

    const-string v5, "optString(...)"

    iget-object v0, v1, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 390
    iget v0, v1, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->label:I

    if-nez v0, :cond_2d

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 391
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v6, v0

    check-cast v6, Ljava/util/List;

    .line 393
    iget-object v0, v1, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->$manifest:Lcom/gunes/tv/MediaHubClient$V2Manifest;

    invoke-virtual {v0}, Lcom/gunes/tv/MediaHubClient$V2Manifest;->getCatalogs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v8, 0x0

    if-eqz v0, :cond_27

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/gunes/tv/MediaHubClient$V2Catalog;

    .line 394
    iget-object v0, v1, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->$endpoint:Ljava/lang/String;

    invoke-virtual {v9}, Lcom/gunes/tv/MediaHubClient$V2Catalog;->getType()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9}, Lcom/gunes/tv/MediaHubClient$V2Catalog;->getId()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/catalog/"

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".json"

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 395
    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    move v11, v8

    :goto_1
    const/16 v12, 0x14

    if-ge v11, v12, :cond_26

    add-int/lit8 v11, v11, 0x1

    .line 401
    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    const/4 v13, 0x0

    if-nez v12, :cond_1

    const-string v12, "0"

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1

    .line 402
    move-object v12, v10

    check-cast v12, Ljava/lang/CharSequence;

    const-string v14, "?"

    check-cast v14, Ljava/lang/CharSequence;

    const/4 v15, 0x2

    invoke-static {v12, v14, v8, v15, v13}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "&cursor="

    goto :goto_2

    :cond_0
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "?cursor="

    :goto_2
    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_3

    :cond_1
    move-object v12, v10

    .line 407
    :goto_3
    iget-object v14, v1, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;->$extraHeaders:Ljava/util/Map;

    :try_start_0
    sget-object v15, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 408
    new-instance v15, Lokhttp3/Request$Builder;

    invoke-direct {v15}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v15, v12}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v12

    .line 409
    invoke-interface {v14, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    if-nez v14, :cond_2

    const-string v14, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36"

    :cond_2
    invoke-virtual {v12, v4, v14}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v12

    .line 410
    const-string v14, "Accept"

    const-string v15, "application/json"

    invoke-virtual {v12, v14, v15}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v12

    .line 411
    invoke-virtual {v12}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v12

    .line 413
    sget-object v14, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    invoke-static {v14}, Lcom/gunes/tv/MediaHubClient;->access$getHttpClient(Lcom/gunes/tv/MediaHubClient;)Lokhttp3/OkHttpClient;

    move-result-object v14

    invoke-virtual {v14, v12}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v12

    invoke-interface {v12}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v12

    check-cast v12, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_d

    :try_start_1
    move-object v14, v12

    check-cast v14, Lokhttp3/Response;

    .line 414
    invoke-virtual {v14}, Lokhttp3/Response;->isSuccessful()Z

    move-result v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    if-nez v15, :cond_3

    :try_start_2
    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v14

    invoke-direct {v0, v14, v13}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 413
    :goto_4
    :try_start_3
    invoke-static {v12, v13}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_d

    move-object/from16 v47, v3

    move-object/from16 v17, v4

    move-object/from16 v20, v7

    move v7, v8

    goto/16 :goto_1a

    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object/from16 v47, v3

    move-object/from16 v17, v4

    move-object/from16 v20, v7

    move v7, v8

    goto/16 :goto_1d

    .line 415
    :cond_3
    :try_start_4
    invoke-virtual {v14}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v14
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    if-eqz v14, :cond_4

    :try_start_5
    invoke-virtual {v14}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_5

    :cond_4
    move-object v14, v13

    :goto_5
    const-string v15, ""

    if-nez v14, :cond_5

    move-object v14, v15

    .line 416
    :cond_5
    :try_start_6
    move-object/from16 v16, v14

    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    if-eqz v16, :cond_6

    :try_start_7
    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v14

    invoke-direct {v0, v14, v13}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_4

    .line 417
    :cond_6
    :try_start_8
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v14}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 418
    const-string v14, "items"

    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    if-nez v14, :cond_7

    :try_start_9
    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v8

    invoke-direct {v0, v8, v13}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 413
    :goto_6
    :try_start_a
    invoke-static {v12, v13}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    move-object/from16 v47, v3

    move-object/from16 v17, v4

    move-object/from16 v20, v7

    const/4 v7, 0x0

    goto/16 :goto_1a

    :catchall_1
    move-exception v0

    move-object/from16 v47, v3

    move-object/from16 v17, v4

    move-object/from16 v20, v7

    const/4 v7, 0x0

    goto/16 :goto_1e

    :catchall_2
    move-exception v0

    move-object v1, v0

    move-object/from16 v47, v3

    move-object/from16 v17, v4

    move-object/from16 v20, v7

    :goto_7
    const/4 v7, 0x0

    goto/16 :goto_1d

    .line 419
    :cond_7
    :try_start_b
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v13
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    if-nez v13, :cond_8

    .line 420
    :try_start_c
    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v8

    const/4 v13, 0x0

    invoke-direct {v0, v8, v13}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    goto :goto_6

    .line 422
    :cond_8
    :try_start_d
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v18, v0

    move-object/from16 v0, v17

    check-cast v0, Ljava/util/List;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v13, :cond_20

    move-object/from16 v17, v4

    .line 424
    :try_start_e
    invoke-virtual {v14, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_9

    move/from16 v19, v1

    move-object/from16 v47, v3

    move-object/from16 v20, v7

    goto/16 :goto_17

    :cond_9
    move/from16 v19, v1

    .line 425
    sget-object v1, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    move-object/from16 v20, v7

    :try_start_f
    const-string v7, "name"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Lcom/gunes/tv/MediaHubClient;->cleanMediaHubChannelName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 426
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    const-string v7, "id"

    if-eqz v1, :cond_b

    :try_start_10
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_b

    move-object/from16 v21, v1

    check-cast v21, Ljava/lang/CharSequence;

    invoke-static/range {v21 .. v21}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v21
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    if-nez v21, :cond_a

    goto :goto_9

    :cond_a
    const/4 v1, 0x0

    :goto_9
    if-nez v1, :cond_d

    goto :goto_a

    :catchall_3
    move-exception v0

    move-object v1, v0

    move-object/from16 v47, v3

    goto :goto_7

    .line 427
    :cond_b
    :goto_a
    :try_start_11
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    if-nez v7, :cond_c

    goto :goto_b

    :cond_c
    const/4 v1, 0x0

    :goto_b
    if-nez v1, :cond_d

    .line 428
    :try_start_12
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v7, "toString(...)"

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    :cond_d
    move-object/from16 v22, v1

    .line 430
    :try_start_13
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    if-eqz v1, :cond_e

    :try_start_14
    const-string/jumbo v7, "tvg"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_e

    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_3

    if-nez v7, :cond_e

    move-object/from16 v34, v1

    goto :goto_c

    :cond_e
    const/16 v34, 0x0

    .line 433
    :goto_c
    :try_start_15
    const-string v1, "images"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_5

    .line 434
    const-string v7, "logo"

    if-eqz v1, :cond_11

    :try_start_16
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    if-eqz v21, :cond_11

    move-object/from16 v24, v21

    check-cast v24, Ljava/lang/CharSequence;

    invoke-static/range {v24 .. v24}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v24
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_3

    if-nez v24, :cond_f

    goto :goto_d

    :cond_f
    const/16 v21, 0x0

    :goto_d
    if-nez v21, :cond_10

    goto :goto_e

    :cond_10
    move-object/from16 v47, v3

    move-object/from16 v27, v21

    goto :goto_12

    :cond_11
    :goto_e
    move-object/from16 v47, v3

    .line 435
    const-string v3, "poster"

    if-eqz v1, :cond_12

    :try_start_17
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_12

    move-object/from16 v21, v1

    check-cast v21, Ljava/lang/CharSequence;

    invoke-static/range {v21 .. v21}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v21

    if-nez v21, :cond_12

    goto :goto_f

    :catchall_4
    move-exception v0

    goto/16 :goto_18

    :cond_12
    const/4 v1, 0x0

    :goto_f
    if-nez v1, :cond_15

    .line 436
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_13

    goto :goto_10

    :cond_13
    const/4 v1, 0x0

    :goto_10
    if-nez v1, :cond_15

    .line 437
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_14

    goto :goto_11

    :cond_14
    const/16 v27, 0x0

    goto :goto_12

    :cond_15
    :goto_11
    move-object/from16 v27, v1

    .line 440
    :goto_12
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 441
    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_16

    const-string v1, "play"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_16
    check-cast v1, Ljava/lang/CharSequence;

    .line 442
    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_17

    const-string v1, "href"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_17
    check-cast v1, Ljava/lang/String;

    .line 443
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 444
    const-string/jumbo v3, "sources"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_19

    .line 445
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lez v7, :cond_19

    const/4 v7, 0x0

    .line 446
    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_18

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_13

    :cond_18
    const/4 v1, 0x0

    :goto_13
    if-nez v1, :cond_19

    move-object v1, v15

    :cond_19
    move-object/from16 v24, v1

    .line 450
    invoke-static/range {v24 .. v24}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v1, v24

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1f

    .line 454
    const-string v1, "countries"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_1a

    .line 455
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_1a

    const/4 v7, 0x0

    .line 456
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_14

    :cond_1a
    move-object v1, v15

    .line 458
    :goto_14
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1b

    .line 459
    const-string v1, "country"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 463
    :cond_1b
    const-string v3, "group"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    .line 464
    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1c

    const-string v3, "category"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_1c
    const-string v4, "ifBlank(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/String;

    .line 465
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 467
    sget-object v4, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    .line 470
    invoke-virtual {v9}, Lcom/gunes/tv/MediaHubClient$V2Catalog;->getName()Ljava/lang/String;

    move-result-object v7

    .line 467
    invoke-static {v4, v3, v1, v7}, Lcom/gunes/tv/MediaHubClient;->access$resolveV2Category(Lcom/gunes/tv/MediaHubClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    .line 472
    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1d

    .line 473
    sget-object v4, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    invoke-virtual {v4, v1}, Lcom/gunes/tv/MediaHubClient;->resolveCountryDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v25, v1

    goto :goto_15

    :cond_1d
    move-object/from16 v25, v28

    .line 482
    :goto_15
    invoke-static/range {v24 .. v24}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 487
    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1e

    sget-object v1, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    invoke-virtual {v1, v3}, Lcom/gunes/tv/MediaHubClient;->translateGenre(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v35, v1

    goto :goto_16

    :cond_1e
    move-object/from16 v35, v28

    .line 479
    :goto_16
    new-instance v21, Lcom/gunes/tv/Channel;

    .line 489
    const-string v32, "live"

    const v45, 0x7fcb80

    const/16 v46, 0x0

    const/16 v26, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    .line 479
    invoke-direct/range {v21 .. v46}, Lcom/gunes/tv/Channel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v1, v21

    .line 478
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_4

    :cond_1f
    :goto_17
    add-int/lit8 v1, v19, 0x1

    move-object/from16 v4, v17

    move-object/from16 v7, v20

    move-object/from16 v3, v47

    goto/16 :goto_8

    :catchall_5
    move-exception v0

    move-object/from16 v47, v3

    goto :goto_18

    :catchall_6
    move-exception v0

    move-object/from16 v47, v3

    move-object/from16 v20, v7

    :goto_18
    move-object v1, v0

    goto/16 :goto_7

    :cond_20
    move-object/from16 v47, v3

    move-object/from16 v17, v4

    move-object/from16 v20, v7

    .line 494
    :try_start_18
    const-string v1, "nextCursor"

    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_21

    .line 495
    sget-object v3, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_8

    if-nez v3, :cond_21

    const/4 v7, 0x0

    :try_start_19
    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_22

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_22

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_22

    goto :goto_19

    :cond_21
    const/4 v7, 0x0

    :cond_22
    const/4 v1, 0x0

    .line 497
    :goto_19
    new-instance v3, Lkotlin/Pair;

    invoke-direct {v3, v0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_7

    const/4 v13, 0x0

    .line 413
    :try_start_1a
    invoke-static {v12, v13}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v0, v3

    .line 407
    :goto_1a
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_c

    goto :goto_1f

    :catchall_7
    move-exception v0

    goto :goto_1c

    :catchall_8
    move-exception v0

    goto :goto_1b

    :catchall_9
    move-exception v0

    move-object/from16 v47, v3

    move-object/from16 v17, v4

    move-object/from16 v20, v7

    :goto_1b
    const/4 v7, 0x0

    goto :goto_1c

    :catchall_a
    move-exception v0

    move-object/from16 v47, v3

    move-object/from16 v17, v4

    move-object/from16 v20, v7

    move v7, v8

    :goto_1c
    move-object v1, v0

    .line 413
    :goto_1d
    :try_start_1b
    throw v1
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_b

    :catchall_b
    move-exception v0

    :try_start_1c
    invoke-static {v12, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_c

    :catchall_c
    move-exception v0

    goto :goto_1e

    :catchall_d
    move-exception v0

    move-object/from16 v47, v3

    move-object/from16 v17, v4

    move-object/from16 v20, v7

    move v7, v8

    .line 407
    :goto_1e
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 499
    :goto_1f
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_23

    goto :goto_20

    :cond_23
    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    const/4 v13, 0x0

    invoke-direct {v0, v1, v13}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_20
    check-cast v0, Lkotlin/Pair;

    .line 501
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v6, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 502
    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_25

    .line 503
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_21

    :cond_24
    move-object v0, v1

    move v8, v7

    move-object/from16 v4, v17

    move-object/from16 v7, v20

    move-object/from16 v3, v47

    move-object/from16 v1, p0

    goto/16 :goto_1

    :cond_25
    :goto_21
    move-object/from16 v1, p0

    move-object/from16 v4, v17

    move-object/from16 v7, v20

    move-object/from16 v3, v47

    goto/16 :goto_0

    :cond_26
    move-object/from16 v1, p0

    goto/16 :goto_0

    :cond_27
    move v7, v8

    .line 510
    check-cast v6, Ljava/lang/Iterable;

    .line 691
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 692
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 693
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_28
    :goto_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 694
    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 510
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_29

    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    :cond_29
    check-cast v5, Ljava/lang/String;

    .line 695
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    .line 696
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_22

    .line 698
    :cond_2a
    check-cast v1, Ljava/util/List;

    .line 511
    check-cast v1, Ljava/lang/Iterable;

    .line 512
    new-instance v0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2$invokeSuspend$$inlined$compareBy$1;

    invoke-direct {v0}, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2$invokeSuspend$$inlined$compareBy$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    .line 514
    new-instance v2, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2$invokeSuspend$$inlined$thenBy$1;

    invoke-direct {v2, v0}, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2$invokeSuspend$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;)V

    check-cast v2, Ljava/util/Comparator;

    new-instance v0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2$invokeSuspend$$inlined$thenBy$2;

    invoke-direct {v0, v2}, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2$invokeSuspend$$inlined$thenBy$2;-><init>(Ljava/util/Comparator;)V

    check-cast v0, Ljava/util/Comparator;

    .line 511
    invoke-static {v1, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 516
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .line 700
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v8, v7

    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v8, 0x1

    if-gez v8, :cond_2b

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_2b
    check-cast v2, Lcom/gunes/tv/Channel;

    .line 516
    invoke-virtual {v2, v3}, Lcom/gunes/tv/Channel;->setP(I)V

    move v8, v3

    goto :goto_23

    :cond_2c
    return-object v0

    .line 390
    :cond_2d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
