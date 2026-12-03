.class final Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMediaHubVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMediaHubVodKt;->fetchMediaHubMovieInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/MovieInfo;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityMediaHubVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1233:1\n1#2:1234\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/MovieInfo;",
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
    c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2"
    f = "MainActivityMediaHubVod.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x27c
    }
    m = "invokeSuspend"
    n = {
        "$this$withContext",
        "tmdbId",
        "serverUrl",
        "v2Result"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $movieName:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $streamId:Ljava/lang/String;

.field final synthetic $this_fetchMediaHubMovieInfo:Lcom/gunes/tv/MainActivity;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MainActivity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$streamId:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$movieName:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$this_fetchMediaHubMovieInfo:Lcom/gunes/tv/MainActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$streamId:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$movieName:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$this_fetchMediaHubMovieInfo:Lcom/gunes/tv/MainActivity;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/MovieInfo;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 49

    move-object/from16 v1, p0

    const-string v2, "MediaHubVod"

    const-string v0, "https://www.mhub.mx/tmdb/item/video/tmdb:"

    iget-object v3, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->L$0:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 566
    iget v5, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->label:I

    const-string v6, "format(...)"

    const-string/jumbo v7, "videos"

    const-string v8, "%.1f"

    const-string v9, "director"

    const-string v10, "cast"

    const-string/jumbo v11, "ratings"

    const-string v12, "description"

    const-string v13, "backdrop"

    const-string v14, "poster"

    const-string v15, "images"

    move-object/from16 v16, v3

    const-string/jumbo v3, "{\"error\""

    move-object/from16 v18, v2

    const-string v2, "User-Agent"

    const-string v19, ""

    move-object/from16 v20, v9

    move-object/from16 v21, v10

    const-string v9, "name"

    const-string/jumbo v10, "tmdb"

    move-object/from16 v24, v4

    if-eqz v5, :cond_1

    const/4 v4, 0x1

    const/16 v25, 0x0

    if-ne v5, v4, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MovieInfo;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v27, v2

    move-object/from16 v26, v7

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v5, v20

    move-object/from16 v7, v21

    move-object v2, v0

    move-object/from16 v0, p1

    goto/16 :goto_1f

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/16 v25, 0x0

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 567
    iget-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$streamId:Ljava/lang/String;

    invoke-static {v4}, Lcom/gunes/tv/VodStreamIdsKt;->parseMediaHubTmdbId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    return-object v25

    .line 568
    :cond_2
    sget-object v5, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    move-object/from16 v26, v7

    iget-object v7, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/gunes/tv/MediaHubClient;->normalizeEndpointUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 571
    :try_start_0
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 572
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".json"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 573
    new-instance v7, Lokhttp3/Request$Builder;

    invoke-direct {v7}, Lokhttp3/Request$Builder;-><init>()V

    .line 574
    invoke-virtual {v7, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 575
    const-string v7, "Mozilla/5.0"

    invoke-virtual {v0, v2, v7}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 576
    const-string v7, "Accept"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    move-object/from16 v27, v2

    :try_start_1
    const-string v2, "application/json"

    invoke-virtual {v0, v7, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 577
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 579
    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getMediaHubHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v2

    invoke-virtual {v2, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    :try_start_2
    move-object v0, v2

    check-cast v0, Lokhttp3/Response;

    .line 580
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v7

    if-nez v7, :cond_3

    move-object/from16 v28, v4

    move-object/from16 p1, v5

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v5, v20

    move-object/from16 v7, v21

    move-object/from16 v4, v25

    move-object/from16 v32, v4

    move-object/from16 v11, v26

    goto/16 :goto_15

    .line 581
    :cond_3
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    move-object/from16 v0, v25

    :goto_0
    if-nez v0, :cond_5

    move-object/from16 v0, v19

    .line 582
    :cond_5
    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    if-nez v7, :cond_1f

    move-object/from16 v28, v4

    move-object/from16 p1, v5

    move-object/from16 v4, v25

    const/4 v5, 0x0

    const/4 v7, 0x2

    :try_start_3
    invoke-static {v0, v3, v5, v7, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v29

    if-eqz v29, :cond_6

    goto/16 :goto_14

    .line 584
    :cond_6
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 585
    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    if-eqz v0, :cond_7

    .line 586
    :try_start_4
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v4, v0

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    :goto_1
    move-object/from16 v5, v20

    move-object/from16 v7, v21

    :goto_2
    move-object/from16 v11, v26

    goto/16 :goto_19

    :cond_7
    const/4 v5, 0x0

    :goto_3
    if-eqz v0, :cond_9

    .line 587
    const-string v7, "backdrops"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    if-eqz v7, :cond_9

    move-object/from16 v29, v5

    const/4 v5, 0x0

    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_8

    goto :goto_4

    :cond_8
    move-object v0, v7

    goto :goto_5

    :cond_9
    move-object/from16 v29, v5

    :goto_4
    if-eqz v0, :cond_a

    .line 588
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_5

    :cond_a
    const/4 v0, 0x0

    .line 589
    :goto_5
    :try_start_5
    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 591
    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    if-eqz v7, :cond_c

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    const-wide/16 v11, 0x0

    .line 592
    :try_start_6
    invoke-virtual {v7, v10, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v7

    move-object/from16 v22, v7

    check-cast v22, Ljava/lang/Number;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v22

    cmpl-double v32, v22, v11

    if-lez v32, :cond_b

    goto :goto_6

    :cond_b
    const/4 v7, 0x0

    :goto_6
    if-eqz v7, :cond_d

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    sget-object v7, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-static {v11, v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const/4 v11, 0x1

    invoke-static {v7, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v7

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move-object/from16 v37, v7

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v4, v0

    goto :goto_1

    :cond_c
    move-object/from16 v30, v11

    move-object/from16 v31, v12

    :cond_d
    const/16 v37, 0x0

    :goto_7
    move-object/from16 v7, v21

    .line 594
    :try_start_7
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 595
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/List;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    if-eqz v11, :cond_11

    move-object/from16 v21, v0

    .line 597
    :try_start_8
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v0

    move-object/from16 v32, v5

    const/4 v5, 0x0

    :goto_8
    if-ge v5, v0, :cond_12

    move/from16 v33, v0

    .line 598
    invoke-virtual {v11, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    .line 599
    :cond_e
    invoke-virtual {v11, v5}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    .line 600
    :cond_f
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v34, v0

    check-cast v34, Ljava/lang/CharSequence;

    invoke-static/range {v34 .. v34}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v34

    if-nez v34, :cond_10

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :cond_10
    add-int/lit8 v5, v5, 0x1

    move/from16 v0, v33

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object v4, v0

    move-object/from16 v5, v20

    goto/16 :goto_2

    :cond_11
    move-object/from16 v21, v0

    move-object/from16 v32, v5

    .line 604
    :cond_12
    :try_start_9
    const-string v0, "author"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    if-eqz v0, :cond_14

    const/4 v5, 0x0

    .line 605
    :try_start_a
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    if-nez v0, :cond_13

    goto :goto_a

    :cond_13
    move-object/from16 v36, v0

    move-object/from16 v5, v20

    :goto_9
    move-object/from16 v11, v26

    goto :goto_b

    :cond_14
    :goto_a
    move-object/from16 v5, v20

    :try_start_b
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v0

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    if-nez v11, :cond_15

    move-object/from16 v36, v0

    goto :goto_9

    :cond_15
    move-object/from16 v11, v26

    const/16 v36, 0x0

    .line 607
    :goto_b
    :try_start_c
    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 610
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    move-object/from16 v20, v12

    const/4 v12, 0x0

    :goto_c
    if-ge v12, v4, :cond_19

    move/from16 v26, v4

    .line 611
    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_16

    move-object/from16 v33, v0

    goto :goto_d

    :cond_16
    move-object/from16 v33, v0

    .line 612
    const-string/jumbo v0, "url"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 613
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_17

    move-object/from16 v38, v0

    goto :goto_e

    :cond_17
    :goto_d
    add-int/lit8 v12, v12, 0x1

    move/from16 v4, v26

    move-object/from16 v0, v33

    goto :goto_c

    :cond_18
    move-object/from16 v20, v12

    :cond_19
    const/16 v38, 0x0

    .line 621
    :goto_e
    invoke-static/range {v32 .. v32}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v0, v32

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    move-object/from16 v33, v32

    goto :goto_f

    :cond_1a
    const/16 v33, 0x0

    :goto_f
    if-eqz v29, :cond_1b

    .line 622
    move-object/from16 v0, v29

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    move-object/from16 v34, v29

    goto :goto_10

    :cond_1b
    const/16 v34, 0x0

    .line 623
    :goto_10
    move-object/from16 v12, v20

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_11

    :cond_1c
    const/16 v20, 0x0

    :goto_11
    if-eqz v20, :cond_1d

    move-object/from16 v39, v20

    check-cast v39, Ljava/lang/Iterable;

    const-string v0, ", "

    move-object/from16 v40, v0

    check-cast v40, Ljava/lang/CharSequence;

    const/16 v46, 0x3e

    const/16 v47, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    invoke-static/range {v39 .. v47}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v35, v0

    goto :goto_12

    :cond_1d
    const/16 v35, 0x0

    :goto_12
    if-eqz v21, :cond_1e

    .line 627
    move-object/from16 v0, v21

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    move-object/from16 v39, v21

    goto :goto_13

    :cond_1e
    const/16 v39, 0x0

    .line 620
    :goto_13
    new-instance v32, Lcom/gunes/tv/MovieInfo;

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x180

    const/16 v43, 0x0

    invoke-direct/range {v32 .. v43}, Lcom/gunes/tv/MovieInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    const/4 v4, 0x0

    goto :goto_15

    :catchall_3
    move-exception v0

    goto :goto_18

    :catchall_4
    move-exception v0

    goto :goto_17

    :catchall_5
    move-exception v0

    move-object/from16 v5, v20

    goto :goto_17

    :catchall_6
    move-exception v0

    goto :goto_16

    :cond_1f
    move-object/from16 v28, v4

    move-object/from16 p1, v5

    :goto_14
    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v5, v20

    move-object/from16 v7, v21

    move-object/from16 v11, v26

    const/4 v4, 0x0

    const/16 v32, 0x0

    .line 579
    :goto_15
    :try_start_d
    invoke-static {v2, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 571
    invoke-static/range {v32 .. v32}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    goto :goto_1c

    :catchall_7
    move-exception v0

    move-object/from16 v28, v4

    move-object/from16 p1, v5

    :goto_16
    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v5, v20

    move-object/from16 v7, v21

    :goto_17
    move-object/from16 v11, v26

    :goto_18
    move-object v4, v0

    .line 579
    :goto_19
    :try_start_e
    throw v4
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    :catchall_8
    move-exception v0

    :try_start_f
    invoke-static {v2, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    :catchall_9
    move-exception v0

    goto :goto_1b

    :catchall_a
    move-exception v0

    goto :goto_1a

    :catchall_b
    move-exception v0

    move-object/from16 v27, v2

    :goto_1a
    move-object/from16 v28, v4

    move-object/from16 p1, v5

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v5, v20

    move-object/from16 v7, v21

    move-object/from16 v11, v26

    .line 571
    :goto_1b
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 630
    :goto_1c
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    const/4 v0, 0x0

    :cond_20
    check-cast v0, Lcom/gunes/tv/MovieInfo;

    if-eqz v0, :cond_21

    return-object v0

    .line 635
    :cond_21
    iget-object v2, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$movieName:Ljava/lang/String;

    if-eqz v2, :cond_24

    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_22

    goto :goto_1d

    :cond_22
    const/4 v2, 0x0

    :goto_1d
    if-nez v2, :cond_23

    goto :goto_1e

    :cond_23
    move-object/from16 v0, p1

    move-object/from16 v26, v11

    move-object/from16 v4, v28

    goto :goto_20

    .line 636
    :cond_24
    :goto_1e
    iget-object v2, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$this_fetchMediaHubMovieInfo:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v2}, Lcom/gunes/tv/MainActivity;->getVodDatabase$app_release()Lcom/gunes/tv/VodDatabase;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gunes/tv/VodDatabase;->vodDao()Lcom/gunes/tv/VodDao;

    move-result-object v2

    iget-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->$streamId:Ljava/lang/String;

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    move-object/from16 v20, v0

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->L$0:Ljava/lang/Object;

    move-object/from16 v26, v11

    move-object/from16 v11, v28

    iput-object v11, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->L$1:Ljava/lang/Object;

    move-object/from16 v11, p1

    iput-object v11, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->L$2:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->L$3:Ljava/lang/Object;

    const/4 v11, 0x1

    iput v11, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2;->label:I

    invoke-interface {v2, v4, v12}, Lcom/gunes/tv/VodDao;->getVodItemByStreamId(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v2, v24

    if-ne v0, v2, :cond_25

    return-object v2

    :cond_25
    move-object/from16 v2, p1

    move-object/from16 v4, v28

    :goto_1f
    check-cast v0, Lcom/gunes/tv/VodItem;

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v48, v2

    move-object v2, v0

    move-object/from16 v0, v48

    goto :goto_20

    :cond_26
    move-object v0, v2

    move-object/from16 v2, v19

    .line 639
    :goto_20
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/mediahubmx-item.json"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v11, 0x7

    const/4 v1, 0x0

    const/4 v12, 0x0

    .line 640
    invoke-static {v12, v1, v12, v11, v1}, Lcom/gunes/tv/KoolResolverKt;->getMediaHubAuthSignature$default(ZLokhttp3/OkHttpClient;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 643
    :try_start_10
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 644
    invoke-static {v4}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_1

    move-object/from16 p1, v12

    .line 645
    const-string/jumbo v12, "tmdb_id"

    if-eqz p1, :cond_27

    .line 646
    :try_start_11
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 647
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v12, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_21

    .line 649
    :cond_27
    invoke-virtual {v1, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 650
    invoke-virtual {v1, v12, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 653
    :goto_21
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 654
    const-string/jumbo v12, "type"

    move-object/from16 v20, v5

    const-string v5, "movie"

    invoke-virtual {v4, v12, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 655
    const-string v5, "ids"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 656
    move-object v1, v2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 657
    invoke-virtual {v4, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 659
    :cond_28
    const-string v1, "language"

    const-string/jumbo v2, "tr"

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 660
    const-string/jumbo v1, "region"

    const-string v2, "TR"

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 661
    const-string v1, "clientVersion"

    const-string v2, "3.1.0"

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 664
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    .line 665
    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 666
    sget-object v1, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v4, "toString(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getJSON_MEDIA_TYPE$p()Lokhttp3/MediaType;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 667
    const-string v1, "okhttp/4.11.0"

    move-object/from16 v2, v27

    invoke-virtual {v0, v2, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 669
    move-object v1, v11

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_2a

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_29

    goto :goto_22

    .line 670
    :cond_29
    const-string v1, "mediahubmx-signature"

    invoke-virtual {v0, v1, v11}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 673
    :cond_2a
    :goto_22
    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getMediaHubHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v1

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 674
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v1

    if-nez v1, :cond_2b

    .line 675
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fetchMediaHubMovieInfo ba\u015far\u0131s\u0131z: HTTP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_1

    move-object/from16 v2, v18

    :try_start_12
    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 676
    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    const/16 v25, 0x0

    return-object v25

    :cond_2b
    move-object/from16 v2, v18

    .line 680
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_23

    :cond_2c
    const/4 v0, 0x0

    :goto_23
    if-nez v0, :cond_2d

    move-object/from16 v0, v19

    .line 681
    :cond_2d
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_40

    const/4 v1, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v0, v3, v5, v1, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    goto/16 :goto_32

    .line 686
    :cond_2e
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 687
    invoke-virtual {v1, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2f

    .line 688
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_24

    :cond_2f
    const/4 v4, 0x0

    :goto_24
    if-eqz v0, :cond_30

    .line 689
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_25

    :cond_30
    const/4 v0, 0x0

    :goto_25
    move-object/from16 v3, v31

    .line 690
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v11, v30

    .line 692
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    if-eqz v11, :cond_32

    const-wide/16 v12, 0x0

    .line 693
    invoke-virtual {v11, v10, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    invoke-static {v10, v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v14

    cmpl-double v11, v14, v12

    if-lez v11, :cond_31

    goto :goto_26

    :cond_31
    const/4 v10, 0x0

    :goto_26
    if-eqz v10, :cond_32

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v10

    sget-object v12, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-static {v10, v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const/4 v11, 0x1

    invoke-static {v10, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v10

    invoke-static {v8, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_27

    :cond_32
    const/4 v8, 0x0

    .line 695
    :goto_27
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 696
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/List;

    if-eqz v6, :cond_36

    .line 698
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v10

    move v11, v5

    :goto_28
    if-ge v11, v10, :cond_36

    .line 699
    invoke-virtual {v6, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    if-eqz v12, :cond_33

    invoke-virtual {v12, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_34

    .line 700
    :cond_33
    invoke-virtual {v6, v11}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v12

    .line 701
    :cond_34
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v12

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_35

    invoke-interface {v7, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_35
    add-int/lit8 v11, v11, 0x1

    goto :goto_28

    :cond_36
    move-object/from16 v6, v20

    .line 704
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_37

    goto :goto_29

    :cond_37
    const/4 v6, 0x0

    :goto_29
    move-object/from16 v11, v26

    .line 706
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_3a

    .line 709
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    :goto_2a
    if-ge v5, v9, :cond_3a

    .line 710
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    if-nez v10, :cond_38

    goto :goto_2b

    .line 711
    :cond_38
    const-string/jumbo v11, "url"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 712
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_39

    move-object v9, v10

    goto :goto_2c

    :cond_39
    :goto_2b
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    :cond_3a
    const/4 v9, 0x0

    .line 720
    :goto_2c
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3b

    move-object v1, v4

    move-object v4, v3

    goto :goto_2d

    :cond_3b
    move-object v1, v4

    const/4 v4, 0x0

    :goto_2d
    if-eqz v1, :cond_3c

    .line 721
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3c

    move-object v5, v1

    goto :goto_2e

    :cond_3c
    const/4 v5, 0x0

    .line 722
    :goto_2e
    move-object v1, v7

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3d

    goto :goto_2f

    :cond_3d
    const/4 v7, 0x0

    :goto_2f
    if-eqz v7, :cond_3e

    move-object v10, v7

    check-cast v10, Ljava/lang/Iterable;

    const-string v1, ", "

    move-object v11, v1

    check-cast v11, Ljava/lang/CharSequence;

    const/16 v17, 0x3e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v7, v6

    move-object v6, v1

    goto :goto_30

    :cond_3e
    move-object v7, v6

    const/4 v6, 0x0

    :goto_30
    if-eqz v0, :cond_3f

    .line 726
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3f

    move-object v10, v0

    goto :goto_31

    :cond_3f
    const/4 v10, 0x0

    .line 719
    :goto_31
    new-instance v3, Lcom/gunes/tv/MovieInfo;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x180

    const/4 v14, 0x0

    invoke-direct/range {v3 .. v14}, Lcom/gunes/tv/MovieInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v4, v3

    goto :goto_34

    .line 682
    :cond_40
    :goto_32
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fetchMediaHubMovieInfo hata yan\u0131t\u0131: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_0

    const/16 v25, 0x0

    return-object v25

    :catch_0
    move-exception v0

    goto :goto_33

    :catch_1
    move-exception v0

    move-object/from16 v2, v18

    :goto_33
    const/16 v25, 0x0

    .line 729
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "fetchMediaHubMovieInfo hatas\u0131: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object/from16 v4, v25

    :goto_34
    return-object v4
.end method
