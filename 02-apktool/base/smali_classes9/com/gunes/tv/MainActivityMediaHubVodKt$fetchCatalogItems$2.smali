.class final Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMediaHubVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMediaHubVodKt;->fetchCatalogItems(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/lang/String;JIILkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/VodItem;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityMediaHubVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1233:1\n1#2:1234\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/VodItem;",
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
    c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchCatalogItems$2"
    f = "MainActivityMediaHubVod.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $baseTimestamp:J

.field final synthetic $catalog:Ljava/lang/String;

.field final synthetic $catalogPath:Ljava/lang/String;

.field final synthetic $endpoint:Ljava/lang/String;

.field final synthetic $itemType:Ljava/lang/String;

.field final synthetic $maxPages:I

.field final synthetic $offset:I

.field final synthetic $sig:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;Lcom/gunes/tv/VodSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalogPath:Ljava/lang/String;

    iput p2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$maxPages:I

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$endpoint:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$source:Lcom/gunes/tv/VodSource;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$sig:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalog:Ljava/lang/String;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$itemType:Ljava/lang/String;

    iput-wide p8, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$baseTimestamp:J

    iput p10, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$offset:I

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

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalogPath:Ljava/lang/String;

    iget v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$maxPages:I

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$endpoint:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$sig:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalog:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$itemType:Ljava/lang/String;

    iget-wide v8, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$baseTimestamp:J

    iget v10, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$offset:I

    move-object v11, p2

    invoke-direct/range {v0 .. v11}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/gunes/tv/VodSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/VodItem;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 55

    move-object/from16 v1, p0

    const-string v0, "optString(...)"

    const-string v2, ""

    const-string v3, "): "

    const-string v4, " p"

    const-string v5, "MediaHubVod"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 439
    iget v6, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->label:I

    if-nez v6, :cond_2a

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 440
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/List;

    .line 441
    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v7, Ljava/util/Set;

    const/4 v8, 0x0

    .line 442
    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    .line 444
    iget-object v10, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalogPath:Ljava/lang/String;

    const-string v11, "/"

    const/4 v12, 0x0

    const/4 v13, 0x2

    invoke-static {v10, v11, v12, v13, v12}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    move-object v14, v10

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_0

    goto :goto_0

    :cond_0
    move-object v10, v12

    :goto_0
    if-nez v10, :cond_1

    const-string v10, "popularity"

    :cond_1
    move v14, v8

    .line 445
    :goto_1
    iget v15, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$maxPages:I

    if-ge v14, v15, :cond_29

    add-int/lit8 v14, v14, 0x1

    .line 448
    :try_start_0
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    iget-object v12, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalog:Ljava/lang/String;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalogPath:Ljava/lang/String;

    .line 449
    const-string v8, "language"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object/from16 v16, v3

    :try_start_1
    const-string/jumbo v3, "tr"

    invoke-virtual {v15, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 450
    const-string/jumbo v3, "region"

    const-string v8, "TR"

    invoke-virtual {v15, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 451
    const-string v3, "catalogId"

    invoke-virtual {v15, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 452
    const-string v3, "id"

    invoke-virtual {v15, v3, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 453
    const-string v3, "adult"

    const/4 v8, 0x0

    invoke-virtual {v15, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 454
    const-string/jumbo v3, "search"

    invoke-virtual {v15, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 455
    const-string/jumbo v3, "sort"

    invoke-virtual {v15, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 456
    const-string v3, "filter"

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v15, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 457
    const-string v3, "cursor"

    invoke-virtual {v15, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 458
    const-string v3, "clientVersion"

    const-string v8, "3.1.0"

    invoke-virtual {v15, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 461
    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    .line 462
    iget-object v8, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$endpoint:Ljava/lang/String;

    invoke-virtual {v3, v8}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 463
    sget-object v8, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-virtual {v15}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v12

    const-string/jumbo v13, "toString(...)"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getJSON_MEDIA_TYPE$p()Lokhttp3/MediaType;

    move-result-object v13

    invoke-virtual {v8, v12, v13}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v8

    invoke-virtual {v3, v8}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 464
    const-string v8, "User-Agent"

    iget-object v12, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v12}, Lcom/gunes/tv/VodSource;->getUserAgent()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_3

    move-object v13, v12

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_2

    goto :goto_2

    :cond_2
    const/4 v12, 0x0

    :goto_2
    if-nez v12, :cond_4

    :cond_3
    const-string v12, "okhttp/4.11.0"

    :cond_4
    invoke-virtual {v3, v8, v12}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 465
    const-string v8, "Accept"

    const-string v12, "application/json"

    invoke-virtual {v3, v8, v12}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 467
    iget-object v8, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$sig:Ljava/lang/String;

    check-cast v8, Ljava/lang/CharSequence;

    if-eqz v8, :cond_6

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_3

    .line 468
    :cond_5
    const-string v8, "mediahubmx-signature"

    iget-object v12, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$sig:Ljava/lang/String;

    invoke-virtual {v3, v8, v12}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 470
    :cond_6
    :goto_3
    iget-object v8, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v8}, Lcom/gunes/tv/VodSource;->getReferer()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_8

    move-object v12, v8

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_7

    goto :goto_4

    :cond_7
    const/4 v8, 0x0

    :goto_4
    if-eqz v8, :cond_8

    const-string v12, "Referer"

    invoke-virtual {v3, v12, v8}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 471
    :cond_8
    iget-object v8, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v8}, Lcom/gunes/tv/VodSource;->getOrigin()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_a

    move-object v12, v8

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_9

    goto :goto_5

    :cond_9
    const/4 v8, 0x0

    :goto_5
    if-eqz v8, :cond_a

    const-string v12, "Origin"

    invoke-virtual {v3, v12, v8}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 473
    :cond_a
    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getMediaHubHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v8

    invoke-virtual {v3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v3

    invoke-virtual {v8, v3}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v3

    invoke-interface {v3}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v3

    .line 474
    invoke-virtual {v3}, Lokhttp3/Response;->isSuccessful()Z

    move-result v8

    if-nez v8, :cond_b

    .line 475
    invoke-virtual {v3}, Lokhttp3/Response;->code()I

    move-result v0

    iget-object v2, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalog:Ljava/lang/String;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalogPath:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Katalog iste\u011fi ba\u015far\u0131s\u0131z: HTTP "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    invoke-virtual {v3}, Lokhttp3/Response;->close()V

    return-object v6

    .line 480
    :cond_b
    invoke-virtual {v3}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v3

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    :cond_c
    const/4 v3, 0x0

    :goto_6
    if-nez v3, :cond_d

    move-object v3, v2

    .line 481
    :cond_d
    move-object v8, v3

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_28

    const-string/jumbo v8, "{\"error\""

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-static {v3, v8, v13, v12, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    goto/16 :goto_19

    .line 486
    :cond_e
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 487
    const-string v3, "items"

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-nez v3, :cond_f

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 488
    :cond_f
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-eqz v13, :cond_29

    .line 490
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v13

    const/4 v12, 0x0

    :goto_7
    if-ge v12, v13, :cond_26

    .line 491
    invoke-virtual {v3, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    if-nez v15, :cond_10

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v20, v7

    move-object/from16 v19, v9

    :goto_8
    move-object/from16 v44, v10

    move/from16 v45, v12

    move v15, v13

    goto/16 :goto_18

    :cond_10
    move-object/from16 v17, v2

    .line 492
    const-string v2, "ids"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v18, v3

    .line 493
    const-string/jumbo v3, "tmdb"

    if-eqz v2, :cond_13

    :try_start_2
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    if-eqz v19, :cond_13

    move-object/from16 v20, v19

    check-cast v20, Ljava/lang/CharSequence;

    invoke-static/range {v20 .. v20}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v20

    if-nez v20, :cond_11

    goto :goto_9

    :cond_11
    const/16 v19, 0x0

    :goto_9
    if-nez v19, :cond_12

    goto :goto_a

    :cond_12
    move-object/from16 v2, v19

    move-object/from16 v19, v9

    goto :goto_c

    :cond_13
    :goto_a
    if-eqz v2, :cond_14

    move-object/from16 v19, v9

    .line 494
    const-string/jumbo v9, "tmdb_id"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_15

    move-object v9, v2

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_15

    goto :goto_b

    :cond_14
    move-object/from16 v19, v9

    :cond_15
    const/4 v2, 0x0

    :goto_b
    if-nez v2, :cond_17

    :cond_16
    move-object/from16 v20, v7

    goto :goto_8

    .line 497
    :cond_17
    :goto_c
    invoke-interface {v7, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_16

    .line 499
    const-string v9, "name"

    move-object/from16 v20, v7

    const-string/jumbo v7, "\u0130simsiz"

    invoke-virtual {v15, v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v26

    .line 500
    const-string v7, "images"

    invoke-virtual {v15, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_18

    .line 501
    const-string v9, "poster"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_18

    move-object/from16 v21, v9

    check-cast v21, Ljava/lang/CharSequence;

    invoke-static/range {v21 .. v21}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v21

    if-nez v21, :cond_18

    move-object/from16 v27, v9

    goto :goto_d

    :cond_18
    const/16 v27, 0x0

    :goto_d
    if-eqz v7, :cond_19

    .line 502
    const-string v9, "backdrop"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_19

    move-object v9, v7

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_19

    goto :goto_e

    :cond_19
    const/4 v7, 0x0

    .line 503
    :goto_e
    const-string v9, "description"

    invoke-virtual {v15, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v30

    .line 504
    const-string/jumbo v9, "releaseDate"

    invoke-virtual {v15, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v21, v7

    .line 505
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v7

    move-object/from16 v44, v10

    const/4 v10, 0x4

    if-lt v7, v10, :cond_1a

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v7, 0x0

    invoke-virtual {v9, v7, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v10, "substring(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v35, v9

    goto :goto_f

    :cond_1a
    const/4 v7, 0x0

    const/16 v35, 0x0

    .line 507
    :goto_f
    const-string v9, "genres"

    invoke-virtual {v15, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 508
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/List;

    if-eqz v9, :cond_1c

    .line 510
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v7

    move/from16 v45, v12

    const/4 v12, 0x0

    :goto_10
    if-ge v12, v7, :cond_1d

    move/from16 v22, v7

    .line 511
    invoke-virtual {v9, v12}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 512
    move-object/from16 v23, v7

    check-cast v23, Ljava/lang/CharSequence;

    invoke-interface/range {v23 .. v23}, Ljava/lang/CharSequence;->length()I

    move-result v23

    if-lez v23, :cond_1b

    invoke-interface {v10, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1b
    add-int/lit8 v12, v12, 0x1

    move/from16 v7, v22

    goto :goto_10

    :cond_1c
    move/from16 v45, v12

    .line 515
    :cond_1d
    move-object v7, v10

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const-string v9, "Di\u011fer"

    if-nez v7, :cond_1e

    :try_start_3
    move-object/from16 v46, v10

    check-cast v46, Ljava/lang/Iterable;

    const-string v7, ", "

    move-object/from16 v47, v7

    check-cast v47, Ljava/lang/CharSequence;

    const/16 v53, 0x3e

    const/16 v54, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    invoke-static/range {v46 .. v54}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v29, v7

    goto :goto_11

    :cond_1e
    move-object/from16 v29, v9

    .line 516
    :goto_11
    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_1f

    goto :goto_12

    :cond_1f
    move-object v9, v7

    .line 518
    :goto_12
    const-string/jumbo v7, "ratings"

    invoke-virtual {v15, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_21

    move v10, v13

    const-wide/16 v12, 0x0

    .line 519
    invoke-virtual {v7, v3, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v22

    cmpl-double v7, v22, v12

    if-lez v7, :cond_20

    goto :goto_13

    :cond_20
    const/4 v3, 0x0

    :goto_13
    if-eqz v3, :cond_22

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    sget-object v3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    const-string v3, "%.1f"

    invoke-static {v12, v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const/4 v12, 0x1

    invoke-static {v7, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v7

    invoke-static {v3, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "format(...)"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v36, v3

    goto :goto_14

    :cond_21
    move v10, v13

    :cond_22
    const/16 v36, 0x0

    .line 521
    :goto_14
    iget-object v3, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$itemType:Ljava/lang/String;

    invoke-static {v3, v2, v9}, Lcom/gunes/tv/VodStreamIdsKt;->buildMediaHubVodStreamId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    .line 522
    invoke-static {v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_23

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_15

    :cond_23
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    :goto_15
    move/from16 v25, v3

    move-object/from16 v7, v21

    .line 524
    new-instance v21, Lcom/gunes/tv/VodItem;

    .line 525
    iget-object v3, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v23

    .line 530
    iget-object v3, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$itemType:Ljava/lang/String;

    .line 534
    const-string v32, "m3u8"

    .line 535
    iget-wide v12, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$baseTimestamp:J

    iget v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$offset:I

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v15

    add-int/2addr v9, v15

    move v15, v10

    int-to-long v9, v9

    sub-long v33, v12, v9

    .line 538
    const-string v37, "MediaHub"

    if-nez v7, :cond_24

    move-object/from16 v39, v27

    goto :goto_16

    :cond_24
    move-object/from16 v39, v7

    .line 541
    :goto_16
    iget-object v7, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$itemType:Ljava/lang/String;

    const-string/jumbo v9, "series"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_25

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "tmdb_tv_"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_17

    :cond_25
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "tmdb_movie_"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_17
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v40, v2

    const v42, 0x40001

    const/16 v43, 0x0

    const/16 v22, 0x0

    const/16 v31, 0x0

    const/16 v38, 0x0

    const/16 v41, 0x0

    move-object/from16 v28, v3

    .line 524
    invoke-direct/range {v21 .. v43}, Lcom/gunes/tv/VodItem;-><init>(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v2, v21

    .line 543
    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_18
    add-int/lit8 v12, v45, 0x1

    move v13, v15

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v9, v19

    move-object/from16 v7, v20

    move-object/from16 v10, v44

    const/4 v15, 0x0

    goto/16 :goto_7

    :cond_26
    move-object/from16 v17, v2

    move-object/from16 v20, v7

    move-object/from16 v19, v9

    move-object/from16 v44, v10

    .line 546
    const-string v2, "nextCursor"

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_29

    .line 547
    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-static {v9, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_29

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    goto :goto_1b

    :cond_27
    move-object/from16 v3, v16

    move-object/from16 v2, v17

    move-object/from16 v7, v20

    move-object/from16 v10, v44

    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x2

    goto/16 :goto_1

    .line 482
    :cond_28
    :goto_19
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalog:Ljava/lang/String;

    iget-object v2, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalogPath:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Katalog yan\u0131t hatas\u0131 ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move-object/from16 v2, v16

    :try_start_4
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-object v6

    :catch_0
    move-exception v0

    goto :goto_1a

    :catch_1
    move-exception v0

    move-object/from16 v2, v16

    goto :goto_1a

    :catch_2
    move-exception v0

    move-object v2, v3

    .line 552
    :goto_1a
    iget-object v3, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalog:Ljava/lang/String;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchCatalogItems$2;->$catalogPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Katalog sayfas\u0131 hatas\u0131 ("

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v5, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_29
    :goto_1b
    return-object v6

    .line 439
    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
