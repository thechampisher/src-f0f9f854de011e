.class final Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMediaHubVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMediaHubVodKt;->fetchMediaHubSeriesInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/ParsedSeriesData;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityMediaHubVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 5 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,1233:1\n1#2:1234\n1011#3,2:1235\n1011#3,2:1237\n1011#3,2:1249\n1056#3:1252\n382#4,7:1239\n126#5:1246\n153#5,2:1247\n155#5:1251\n*S KotlinDebug\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2\n*L\n844#1:1235,2\n858#1:1237,2\n973#1:1249,2\n981#1:1252\n969#1:1239,7\n972#1:1246\n972#1:1247,2\n972#1:1251\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/ParsedSeriesData;",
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
    c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2"
    f = "MainActivityMediaHubVod.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x364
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
.field final synthetic $seriesName:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $streamId:Ljava/lang/String;

.field final synthetic $this_fetchMediaHubSeriesInfo:Lcom/gunes/tv/MainActivity;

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
            "Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$streamId:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$seriesName:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$this_fetchMediaHubSeriesInfo:Lcom/gunes/tv/MainActivity;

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

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$streamId:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$seriesName:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$this_fetchMediaHubSeriesInfo:Lcom/gunes/tv/MainActivity;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/ParsedSeriesData;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 54

    move-object/from16 v1, p0

    const-string v2, "application/json"

    const-string v3, "Accept"

    const-string v4, "Mozilla/5.0"

    const-string v5, ".json"

    const-string v6, "MediaHubVod"

    const-string v0, "https://www.mhub.mx/tmdb/item/series/tmdb:"

    iget-object v7, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    .line 741
    iget v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->label:I

    const-string v10, "cast"

    const-string/jumbo v11, "ratings"

    const-string v12, "backdrop"

    const-string/jumbo v14, "{\"error\""

    const-string v15, "User-Agent"

    move-object/from16 v17, v14

    const-string v13, "description"

    const-string v14, "poster"

    move-object/from16 v20, v7

    const-string v7, "images"

    move-object/from16 v21, v6

    const-string/jumbo v6, "tmdb"

    const-string v22, ""

    move-object/from16 v23, v8

    const-string v8, "name"

    move-object/from16 v24, v8

    const/4 v8, 0x1

    move-object/from16 v26, v10

    const/4 v10, 0x0

    if-eqz v9, :cond_1

    if-ne v9, v8, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ParsedSeriesData;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v2, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v45, v6

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v48, v14

    move-object/from16 v10, v24

    move-object/from16 v44, v26

    move-object v6, v0

    move-object/from16 v24, v17

    move-object/from16 v0, p1

    goto/16 :goto_2d

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 742
    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$streamId:Ljava/lang/String;

    invoke-static {v9}, Lcom/gunes/tv/VodStreamIdsKt;->parseMediaHubTmdbId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_2

    return-object v10

    .line 743
    :cond_2
    sget-object v8, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v10}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/gunes/tv/MediaHubClient;->normalizeEndpointUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 746
    :try_start_0
    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 747
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 748
    new-instance v10, Lokhttp3/Request$Builder;

    invoke-direct {v10}, Lokhttp3/Request$Builder;-><init>()V

    .line 749
    invoke-virtual {v10, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 750
    invoke-virtual {v0, v15, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 751
    invoke-virtual {v0, v3, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 752
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 754
    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getMediaHubHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v10

    invoke-virtual {v10, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_19

    :try_start_1
    move-object v0, v10

    check-cast v0, Lokhttp3/Response;

    .line 755
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v28

    if-nez v28, :cond_3

    move-object/from16 v45, v6

    move-object/from16 p1, v8

    move-object v1, v10

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v48, v14

    move-object/from16 v10, v24

    move-object/from16 v44, v26

    const/4 v0, 0x0

    const/4 v2, 0x0

    move-object/from16 v24, v17

    move-object/from16 v17, v9

    goto/16 :goto_27

    .line 756
    :cond_3
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_16

    if-eqz v0, :cond_4

    :try_start_2
    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object/from16 v45, v6

    move-object/from16 p1, v8

    move-object v1, v10

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v48, v14

    move-object/from16 v10, v24

    move-object/from16 v44, v26

    move-object/from16 v24, v17

    move-object/from16 v17, v9

    goto/16 :goto_28

    :cond_4
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_5

    move-object/from16 v0, v22

    .line 757
    :cond_5
    :try_start_3
    move-object/from16 v28, v0

    check-cast v28, Ljava/lang/CharSequence;

    invoke-static/range {v28 .. v28}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v28
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_16

    if-nez v28, :cond_29

    move-object/from16 p1, v17

    move-object/from16 v17, v9

    move-object/from16 v9, p1

    move-object/from16 p1, v8

    move-object/from16 v28, v10

    const/4 v1, 0x0

    const/4 v8, 0x2

    const/4 v10, 0x0

    :try_start_4
    invoke-static {v0, v9, v1, v8, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v29

    if-eqz v29, :cond_6

    move-object/from16 v10, v24

    move-object/from16 v24, v9

    goto/16 :goto_25

    .line 759
    :cond_6
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 760
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_15

    if-eqz v0, :cond_7

    .line 761
    :try_start_5
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object/from16 v45, v6

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    :goto_1
    move-object/from16 v48, v14

    move-object/from16 v10, v24

    move-object/from16 v44, v26

    move-object/from16 v1, v28

    move-object/from16 v24, v9

    goto/16 :goto_28

    :cond_7
    const/4 v8, 0x0

    :goto_2
    if-eqz v0, :cond_9

    .line 762
    const-string v10, "backdrops"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    if-eqz v10, :cond_9

    move-object/from16 v29, v8

    const/4 v8, 0x0

    invoke-virtual {v10, v8}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_8

    goto :goto_3

    :cond_8
    move-object v0, v10

    goto :goto_4

    :cond_9
    move-object/from16 v29, v8

    :goto_3
    if-eqz v0, :cond_a

    .line 763
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_4

    :cond_a
    const/4 v0, 0x0

    .line 764
    :goto_4
    :try_start_6
    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 766
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_15

    if-eqz v10, :cond_c

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    const-wide/16 v11, 0x0

    .line 767
    :try_start_7
    invoke-virtual {v10, v6, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v10

    move-object/from16 v18, v10

    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v18

    cmpl-double v32, v18, v11

    if-lez v32, :cond_b

    goto :goto_5

    :cond_b
    const/4 v10, 0x0

    :goto_5
    if-eqz v10, :cond_d

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v10

    sget-object v12, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    const-string v12, "%.1f"

    invoke-static {v10, v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const/4 v11, 0x1

    invoke-static {v10, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v10

    invoke-static {v12, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "format(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object/from16 v37, v10

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v2, v0

    move-object/from16 v45, v6

    goto :goto_1

    :cond_c
    move-object/from16 v30, v11

    move-object/from16 v31, v12

    :cond_d
    const/16 v37, 0x0

    :goto_6
    move-object/from16 v10, v26

    .line 769
    :try_start_8
    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 770
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/List;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_14

    if-eqz v11, :cond_11

    move-object/from16 v26, v0

    .line 772
    :try_start_9
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v0

    move-object/from16 v32, v8

    const/4 v8, 0x0

    :goto_7
    if-ge v8, v0, :cond_12

    move/from16 v33, v0

    .line 773
    invoke-virtual {v11, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    if-eqz v0, :cond_e

    move-object/from16 v44, v10

    move-object/from16 v10, v24

    :try_start_a
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    goto :goto_8

    :cond_e
    move-object/from16 v44, v10

    move-object/from16 v10, v24

    .line 774
    :goto_8
    invoke-virtual {v11, v8}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    .line 775
    :cond_f
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v24, v0

    check-cast v24, Ljava/lang/CharSequence;

    invoke-static/range {v24 .. v24}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v24

    if-nez v24, :cond_10

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :cond_10
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v24, v10

    move/from16 v0, v33

    move-object/from16 v10, v44

    goto :goto_7

    :catchall_3
    move-exception v0

    goto :goto_9

    :catchall_4
    move-exception v0

    move-object/from16 v44, v10

    move-object/from16 v10, v24

    :goto_9
    move-object v2, v0

    move-object/from16 v45, v6

    move-object/from16 v24, v9

    :goto_a
    move-object/from16 v48, v14

    goto/16 :goto_24

    :cond_11
    move-object/from16 v26, v0

    move-object/from16 v32, v8

    :cond_12
    move-object/from16 v44, v10

    move-object/from16 v10, v24

    .line 780
    :try_start_b
    invoke-static/range {v32 .. v32}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v8, v32

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_13

    if-nez v0, :cond_13

    move-object/from16 v33, v32

    goto :goto_b

    :cond_13
    const/16 v33, 0x0

    :goto_b
    if-eqz v29, :cond_14

    .line 781
    :try_start_c
    move-object/from16 v8, v29

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    if-nez v0, :cond_14

    move-object/from16 v34, v29

    goto :goto_c

    :cond_14
    const/16 v34, 0x0

    .line 782
    :goto_c
    :try_start_d
    move-object v0, v12

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_13

    if-nez v0, :cond_15

    goto :goto_d

    :cond_15
    const/4 v12, 0x0

    :goto_d
    if-eqz v12, :cond_16

    :try_start_e
    move-object/from16 v45, v12

    check-cast v45, Ljava/lang/Iterable;

    const-string v0, ", "

    move-object/from16 v46, v0

    check-cast v46, Ljava/lang/CharSequence;

    const/16 v52, 0x3e

    const/16 v53, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    invoke-static/range {v45 .. v53}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v35, v0

    goto :goto_e

    :cond_16
    const/16 v35, 0x0

    :goto_e
    if-eqz v26, :cond_17

    .line 786
    move-object/from16 v0, v26

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    if-nez v0, :cond_17

    move-object/from16 v39, v26

    goto :goto_f

    :cond_17
    const/16 v39, 0x0

    .line 779
    :goto_f
    :try_start_f
    new-instance v32, Lcom/gunes/tv/SeriesInfo;

    const/16 v36, 0x0

    const/16 v38, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x180

    const/16 v43, 0x0

    invoke-direct/range {v32 .. v43}, Lcom/gunes/tv/SeriesInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v8, v32

    .line 790
    const-string v0, "catalogs"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_13

    if-nez v0, :cond_18

    :try_start_10
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    :cond_18
    move-object v1, v0

    .line 791
    :try_start_11
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v11, v0

    check-cast v11, Ljava/util/List;

    .line 793
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v12
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_13

    move-object/from16 v24, v9

    const/4 v9, 0x0

    :goto_10
    if-ge v9, v12, :cond_27

    .line 794
    :try_start_12
    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_19

    move-object/from16 v26, v1

    move-object/from16 v49, v2

    move-object/from16 v51, v3

    move-object/from16 v52, v4

    move-object/from16 v45, v6

    move/from16 v32, v9

    move/from16 v43, v12

    :goto_11
    move-object/from16 v48, v14

    goto/16 :goto_20

    :cond_19
    move-object/from16 v26, v1

    .line 795
    const-string/jumbo v1, "season"

    move/from16 v32, v9

    add-int/lit8 v9, v32, 0x1

    invoke-virtual {v0, v1, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 796
    const-string v9, "id"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move/from16 v43, v12

    .line 797
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_11

    move-object/from16 v45, v6

    :try_start_13
    const-string v6, ". Sezon"

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v10, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 798
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_10

    if-eqz v0, :cond_1b

    :try_start_14
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_5

    if-nez v0, :cond_1a

    goto :goto_12

    :cond_1a
    move-object v12, v0

    goto :goto_13

    :catchall_5
    move-exception v0

    move-object v2, v0

    goto/16 :goto_a

    :cond_1b
    :goto_12
    move-object/from16 v12, v29

    .line 800
    :goto_13
    :try_start_15
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v0, v9

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_25

    .line 803
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v46, v6

    move-object v6, v0

    check-cast v6, Ljava/util/List;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_10

    .line 804
    :try_start_16
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 805
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_f

    move-object/from16 v47, v12

    .line 806
    :try_start_17
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_e

    move-object/from16 v48, v14

    :try_start_18
    const-string v14, "https://www.mhub.mx/tmdb/catalog/video/"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 807
    invoke-virtual {v0, v15, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 808
    invoke-virtual {v0, v3, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 809
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 811
    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getMediaHubHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v9

    invoke-virtual {v9, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/io/Closeable;
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_d

    :try_start_19
    move-object v0, v9

    check-cast v0, Lokhttp3/Response;

    .line 812
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v12

    if-eqz v12, :cond_23

    .line 813
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_1c
    const/4 v0, 0x0

    :goto_14
    if-nez v0, :cond_1d

    move-object/from16 v0, v22

    .line 814
    :cond_1d
    move-object v12, v0

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_23

    .line 815
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 816
    const-string v0, "items"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_1e

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 817
    :cond_1e
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v12
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_a

    const/4 v14, 0x0

    :goto_15
    if-ge v14, v12, :cond_23

    move-object/from16 v49, v2

    .line 818
    :try_start_1a
    invoke-virtual {v0, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1f

    move-object/from16 v50, v0

    move/from16 v42, v1

    move-object/from16 v51, v3

    move-object/from16 v52, v4

    goto/16 :goto_19

    :cond_1f
    move-object/from16 v50, v0

    .line 819
    const-string v0, "episode"
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_8

    move-object/from16 v51, v3

    add-int/lit8 v3, v14, 0x1

    :try_start_1b
    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 820
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_7

    move-object/from16 v52, v4

    :try_start_1c
    const-string v4, ". B\u00f6l\u00fcm"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v10, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v35

    .line 821
    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 822
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_20

    const-string/jumbo v4, "thumbnail"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_16

    :cond_20
    const/4 v2, 0x0

    .line 826
    :goto_16
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_6

    move/from16 v42, v1

    :try_start_1d
    const-string v1, "_"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v34

    .line 827
    invoke-static/range {v35 .. v35}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 829
    const-string v37, "m3u8"

    .line 830
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_21

    move-object/from16 v38, v3

    goto :goto_17

    :cond_21
    const/16 v38, 0x0

    :goto_17
    if-nez v2, :cond_22

    move-object/from16 v39, v47

    goto :goto_18

    :cond_22
    move-object/from16 v39, v2

    .line 825
    :goto_18
    new-instance v33, Lcom/gunes/tv/Episode;

    const/16 v40, 0x0

    move/from16 v41, v0

    move/from16 v36, v0

    invoke-direct/range {v33 .. v42}, Lcom/gunes/tv/Episode;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    move-object/from16 v0, v33

    .line 824
    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_19
    add-int/lit8 v14, v14, 0x1

    move/from16 v1, v42

    move-object/from16 v2, v49

    move-object/from16 v0, v50

    move-object/from16 v3, v51

    move-object/from16 v4, v52

    goto/16 :goto_15

    :catchall_6
    move-exception v0

    move/from16 v42, v1

    goto :goto_1c

    :catchall_7
    move-exception v0

    move/from16 v42, v1

    goto :goto_1b

    :catchall_8
    move-exception v0

    move/from16 v42, v1

    goto :goto_1a

    :cond_23
    move/from16 v42, v1

    move-object/from16 v49, v2

    move-object/from16 v51, v3

    move-object/from16 v52, v4

    .line 840
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_9

    const/4 v1, 0x0

    .line 811
    :try_start_1e
    invoke-static {v9, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 841
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 804
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_c

    goto :goto_1f

    :catchall_9
    move-exception v0

    goto :goto_1c

    :catchall_a
    move-exception v0

    move/from16 v42, v1

    move-object/from16 v49, v2

    :goto_1a
    move-object/from16 v51, v3

    :goto_1b
    move-object/from16 v52, v4

    :goto_1c
    move-object v1, v0

    .line 811
    :try_start_1f
    throw v1
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_b

    :catchall_b
    move-exception v0

    :try_start_20
    invoke-static {v9, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_c

    :catchall_c
    move-exception v0

    goto :goto_1e

    :catchall_d
    move-exception v0

    move/from16 v42, v1

    move-object/from16 v49, v2

    move-object/from16 v51, v3

    move-object/from16 v52, v4

    goto :goto_1e

    :catchall_e
    move-exception v0

    move/from16 v42, v1

    move-object/from16 v49, v2

    move-object/from16 v51, v3

    move-object/from16 v52, v4

    goto :goto_1d

    :catchall_f
    move-exception v0

    move/from16 v42, v1

    move-object/from16 v49, v2

    move-object/from16 v51, v3

    move-object/from16 v52, v4

    move-object/from16 v47, v12

    :goto_1d
    move-object/from16 v48, v14

    .line 804
    :goto_1e
    :try_start_21
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 843
    :goto_1f
    move-object v0, v6

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    .line 1235
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_24

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2$invokeSuspend$lambda$0$0$$inlined$sortBy$1;

    invoke-direct {v0}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2$invokeSuspend$lambda$0$0$$inlined$sortBy$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v6, v0}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    .line 846
    :cond_24
    new-instance v33, Lcom/gunes/tv/Season;

    .line 848
    invoke-static/range {v46 .. v46}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 851
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v36, v6

    move/from16 v34, v42

    move-object/from16 v35, v46

    move-object/from16 v37, v47

    .line 846
    invoke-direct/range {v33 .. v38}, Lcom/gunes/tv/Season;-><init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v33

    .line 845
    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_25
    move-object/from16 v49, v2

    move-object/from16 v51, v3

    move-object/from16 v52, v4

    goto/16 :goto_11

    :cond_26
    :goto_20
    add-int/lit8 v9, v32, 0x1

    move-object/from16 v1, v26

    move/from16 v12, v43

    move-object/from16 v6, v45

    move-object/from16 v14, v48

    move-object/from16 v2, v49

    move-object/from16 v3, v51

    move-object/from16 v4, v52

    goto/16 :goto_10

    :catchall_10
    move-exception v0

    goto :goto_21

    :catchall_11
    move-exception v0

    move-object/from16 v45, v6

    goto :goto_21

    :cond_27
    move-object/from16 v45, v6

    move-object/from16 v48, v14

    .line 857
    move-object v0, v11

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 1237
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_28

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2$invokeSuspend$lambda$0$0$$inlined$sortBy$2;

    invoke-direct {v0}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2$invokeSuspend$lambda$0$0$$inlined$sortBy$2;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v11, v0}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    .line 859
    :cond_28
    new-instance v0, Lcom/gunes/tv/ParsedSeriesData;

    invoke-direct {v0, v8, v11}, Lcom/gunes/tv/ParsedSeriesData;-><init>(Lcom/gunes/tv/SeriesInfo;Ljava/util/List;)V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_12

    move-object/from16 v1, v28

    goto :goto_26

    :catchall_12
    move-exception v0

    goto :goto_23

    :catchall_13
    move-exception v0

    move-object/from16 v45, v6

    move-object/from16 v24, v9

    :goto_21
    move-object/from16 v48, v14

    goto :goto_23

    :catchall_14
    move-exception v0

    move-object/from16 v45, v6

    move-object/from16 v44, v10

    move-object/from16 v48, v14

    move-object/from16 v10, v24

    goto :goto_22

    :catchall_15
    move-exception v0

    move-object/from16 v45, v6

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v48, v14

    move-object/from16 v10, v24

    move-object/from16 v44, v26

    :goto_22
    move-object/from16 v24, v9

    :goto_23
    move-object v2, v0

    :goto_24
    move-object/from16 v1, v28

    goto :goto_28

    :cond_29
    move-object/from16 p1, v8

    move-object/from16 v28, v10

    move-object/from16 v10, v24

    move-object/from16 v24, v17

    move-object/from16 v17, v9

    :goto_25
    move-object/from16 v45, v6

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v48, v14

    move-object/from16 v44, v26

    :cond_2a
    move-object/from16 v1, v28

    const/4 v0, 0x0

    :goto_26
    const/4 v2, 0x0

    .line 754
    :goto_27
    :try_start_22
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 746
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_18

    goto :goto_2a

    :catchall_16
    move-exception v0

    move-object/from16 v45, v6

    move-object/from16 p1, v8

    move-object v1, v10

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v48, v14

    move-object/from16 v10, v24

    move-object/from16 v44, v26

    move-object/from16 v24, v17

    move-object/from16 v17, v9

    move-object v2, v0

    .line 754
    :goto_28
    :try_start_23
    throw v2
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_17

    :catchall_17
    move-exception v0

    :try_start_24
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_18

    :catchall_18
    move-exception v0

    goto :goto_29

    :catchall_19
    move-exception v0

    move-object/from16 v45, v6

    move-object/from16 p1, v8

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move-object/from16 v48, v14

    move-object/from16 v10, v24

    move-object/from16 v44, v26

    move-object/from16 v24, v17

    move-object/from16 v17, v9

    .line 746
    :goto_29
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 862
    :goto_2a
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    const/4 v0, 0x0

    :cond_2b
    check-cast v0, Lcom/gunes/tv/ParsedSeriesData;

    if-eqz v0, :cond_2c

    return-object v0

    :cond_2c
    move-object/from16 v1, p0

    .line 867
    iget-object v2, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$seriesName:Ljava/lang/String;

    if-eqz v2, :cond_2f

    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2d

    goto :goto_2b

    :cond_2d
    const/4 v2, 0x0

    :goto_2b
    if-nez v2, :cond_2e

    goto :goto_2c

    :cond_2e
    move-object/from16 v8, p1

    move-object/from16 v9, v17

    goto :goto_2e

    .line 868
    :cond_2f
    :goto_2c
    iget-object v2, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$this_fetchMediaHubSeriesInfo:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v2}, Lcom/gunes/tv/MainActivity;->getVodDatabase$app_release()Lcom/gunes/tv/VodDatabase;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gunes/tv/VodDatabase;->vodDao()Lcom/gunes/tv/VodDao;

    move-result-object v2

    iget-object v3, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->$streamId:Ljava/lang/String;

    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->L$0:Ljava/lang/Object;

    move-object/from16 v5, v17

    iput-object v5, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->L$1:Ljava/lang/Object;

    move-object/from16 v6, p1

    iput-object v6, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->L$2:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->L$3:Ljava/lang/Object;

    const/4 v11, 0x1

    iput v11, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2;->label:I

    invoke-interface {v2, v3, v4}, Lcom/gunes/tv/VodDao;->getVodItemByStreamId(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v2, v23

    if-ne v0, v2, :cond_30

    return-object v2

    :cond_30
    move-object v2, v5

    :goto_2d
    check-cast v0, Lcom/gunes/tv/VodItem;

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v0

    move-object v9, v2

    move-object v8, v6

    move-object v2, v0

    goto :goto_2e

    :cond_31
    move-object v9, v2

    move-object v8, v6

    move-object/from16 v2, v22

    .line 871
    :goto_2e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/mediahubmx-item.json"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x7

    const/4 v4, 0x0

    const/4 v8, 0x0

    .line 872
    invoke-static {v8, v4, v8, v3, v4}, Lcom/gunes/tv/KoolResolverKt;->getMediaHubAuthSignature$default(ZLokhttp3/OkHttpClient;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 875
    :try_start_25
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 876
    invoke-static {v9}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_1

    .line 877
    const-string/jumbo v6, "tmdb_id"

    if-eqz v5, :cond_32

    .line 878
    :try_start_26
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move-object/from16 v11, v45

    invoke-virtual {v4, v11, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 879
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_2f

    :cond_32
    move-object/from16 v11, v45

    .line 881
    invoke-virtual {v4, v11, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 882
    invoke-virtual {v4, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 885
    :goto_2f
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 886
    const-string/jumbo v6, "type"

    const-string/jumbo v8, "series"

    invoke-virtual {v5, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 887
    const-string v6, "ids"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 888
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_33

    .line 889
    invoke-virtual {v5, v10, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 891
    :cond_33
    const-string v2, "language"

    const-string/jumbo v4, "tr"

    invoke-virtual {v5, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 892
    const-string/jumbo v2, "region"

    const-string v4, "TR"

    invoke-virtual {v5, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 893
    const-string v2, "clientVersion"

    const-string v4, "3.1.0"

    invoke-virtual {v5, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 896
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 897
    invoke-virtual {v2, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 898
    sget-object v2, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "toString(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getJSON_MEDIA_TYPE$p()Lokhttp3/MediaType;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v2

    invoke-virtual {v0, v2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 899
    const-string v2, "okhttp/4.11.0"

    invoke-virtual {v0, v15, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 901
    move-object v2, v3

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_35

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_34

    goto :goto_30

    .line 902
    :cond_34
    const-string v2, "mediahubmx-signature"

    invoke-virtual {v0, v2, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 905
    :cond_35
    :goto_30
    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getMediaHubHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v2

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v2, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 906
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v2

    if-nez v2, :cond_36

    .line 907
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fetchMediaHubSeriesInfo ba\u015far\u0131s\u0131z: HTTP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_1

    move-object/from16 v3, v21

    :try_start_27
    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 908
    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    const/16 v27, 0x0

    return-object v27

    :cond_36
    move-object/from16 v3, v21

    .line 912
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_37

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    :cond_37
    const/4 v0, 0x0

    :goto_31
    if-nez v0, :cond_38

    move-object/from16 v0, v22

    .line 913
    :cond_38
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_51

    move-object/from16 v9, v24

    const/4 v2, 0x2

    const/4 v4, 0x0

    const/4 v8, 0x0

    invoke-static {v0, v9, v8, v2, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_39

    goto/16 :goto_43

    .line 918
    :cond_39
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 919
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3a

    move-object/from16 v4, v48

    .line 920
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move/from16 v25, v8

    move-object v8, v5

    goto :goto_32

    :cond_3a
    move-object/from16 v4, v48

    move/from16 v25, v8

    const/4 v8, 0x0

    :goto_32
    if-eqz v0, :cond_3b

    move-object/from16 v5, v31

    .line 921
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    :cond_3b
    const/4 v0, 0x0

    .line 922
    :goto_33
    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v6, v30

    .line 924
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_3d

    const-wide/16 v14, 0x0

    .line 925
    invoke-virtual {v6, v11, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    invoke-static {v6, v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    cmpl-double v7, v11, v14

    if-lez v7, :cond_3c

    goto :goto_34

    :cond_3c
    const/4 v6, 0x0

    :goto_34
    if-eqz v6, :cond_3d

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    sget-object v9, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    const-string v9, "%.1f"

    invoke-static {v6, v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const/4 v11, 0x1

    invoke-static {v6, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    invoke-static {v9, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "format(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v33, v6

    goto :goto_35

    :cond_3d
    const/16 v33, 0x0

    :goto_35
    move-object/from16 v6, v44

    .line 927
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 928
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/List;

    if-eqz v6, :cond_41

    .line 930
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    move/from16 v11, v25

    :goto_36
    if-ge v11, v9, :cond_41

    .line 931
    invoke-virtual {v6, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    if-eqz v12, :cond_3e

    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_3f

    .line 932
    :cond_3e
    invoke-virtual {v6, v11}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v12

    .line 933
    :cond_3f
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v14, v12

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_40

    invoke-interface {v7, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_40
    add-int/lit8 v11, v11, 0x1

    goto :goto_36

    .line 938
    :cond_41
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_42

    move-object/from16 v29, v5

    goto :goto_37

    :cond_42
    const/16 v29, 0x0

    :goto_37
    if-eqz v8, :cond_43

    .line 939
    move-object v5, v8

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_43

    move-object/from16 v30, v8

    goto :goto_38

    :cond_43
    const/16 v30, 0x0

    .line 940
    :goto_38
    move-object v5, v7

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_44

    goto :goto_39

    :cond_44
    const/4 v7, 0x0

    :goto_39
    if-eqz v7, :cond_45

    move-object v14, v7

    check-cast v14, Ljava/lang/Iterable;

    const-string v5, ", "

    move-object v15, v5

    check-cast v15, Ljava/lang/CharSequence;

    const/16 v21, 0x3e

    const/16 v22, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v14 .. v22}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v31, v5

    goto :goto_3a

    :cond_45
    const/16 v31, 0x0

    .line 941
    :goto_3a
    const-string v5, "director"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_46

    move-object/from16 v32, v5

    goto :goto_3b

    :cond_46
    const/16 v32, 0x0

    :goto_3b
    if-eqz v0, :cond_47

    .line 944
    move-object v5, v0

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_47

    move-object/from16 v35, v0

    goto :goto_3c

    :cond_47
    const/16 v35, 0x0

    .line 937
    :goto_3c
    new-instance v28, Lcom/gunes/tv/SeriesInfo;

    const/16 v34, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x180

    const/16 v39, 0x0

    invoke-direct/range {v28 .. v39}, Lcom/gunes/tv/SeriesInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v28

    .line 947
    const-string v5, "episodes"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_48

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 948
    :cond_48
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v5, Ljava/util/Map;

    .line 950
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    move/from16 v7, v25

    :goto_3d
    if-ge v7, v6, :cond_4e

    .line 951
    invoke-virtual {v2, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_49

    goto/16 :goto_41

    .line 952
    :cond_49
    const-string/jumbo v11, "season"

    const/4 v12, 0x1

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    .line 953
    const-string v14, "episode"

    invoke-virtual {v9, v14, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    .line 954
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ". B\u00f6l\u00fcm"

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 955
    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 956
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v15, v9

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_4a

    goto :goto_3e

    :cond_4a
    const/4 v9, 0x0

    .line 959
    :goto_3e
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 960
    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 962
    const-string v18, "m3u8"

    .line 963
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v12

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4b

    move-object/from16 v19, v12

    goto :goto_3f

    :cond_4b
    const/16 v19, 0x0

    :goto_3f
    if-nez v9, :cond_4c

    move-object/from16 v20, v8

    goto :goto_40

    :cond_4c
    move-object/from16 v20, v9

    :goto_40
    move/from16 v17, v14

    .line 958
    new-instance v14, Lcom/gunes/tv/Episode;

    const/16 v21, 0x0

    move/from16 v22, v17

    move/from16 v23, v11

    invoke-direct/range {v14 .. v23}, Lcom/gunes/tv/Episode;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 969
    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1239
    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_4d

    .line 969
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/List;

    .line 1242
    invoke-interface {v5, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1240
    :cond_4d
    check-cast v9, Ljava/util/List;

    .line 969
    invoke-interface {v9, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_41
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p0

    goto/16 :goto_3d

    .line 1246
    :cond_4e
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1247
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_42
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_50

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 1248
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Ljava/util/List;

    .line 1249
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v4

    const/4 v11, 0x1

    if-le v4, v11, :cond_4f

    new-instance v4, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2$invokeSuspend$lambda$13$$inlined$sortBy$1;

    invoke-direct {v4}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2$invokeSuspend$lambda$13$$inlined$sortBy$1;-><init>()V

    check-cast v4, Ljava/util/Comparator;

    invoke-static {v7, v4}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    .line 974
    :cond_4f
    new-instance v4, Lcom/gunes/tv/Season;

    .line 976
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ". Sezon"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 979
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    .line 974
    invoke-direct/range {v4 .. v9}, Lcom/gunes/tv/Season;-><init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 1248
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_42

    .line 1251
    :cond_50
    check-cast v1, Ljava/util/List;

    .line 1246
    check-cast v1, Ljava/lang/Iterable;

    .line 1252
    new-instance v2, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2$invokeSuspend$$inlined$sortedBy$1;

    invoke-direct {v2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2$invokeSuspend$$inlined$sortedBy$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 983
    new-instance v2, Lcom/gunes/tv/ParsedSeriesData;

    invoke-direct {v2, v0, v1}, Lcom/gunes/tv/ParsedSeriesData;-><init>(Lcom/gunes/tv/SeriesInfo;Ljava/util/List;)V

    move-object v10, v2

    goto :goto_45

    .line 914
    :cond_51
    :goto_43
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fetchMediaHubSeriesInfo hata yan\u0131t\u0131: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_0

    const/16 v27, 0x0

    return-object v27

    :catch_0
    move-exception v0

    goto :goto_44

    :catch_1
    move-exception v0

    move-object/from16 v3, v21

    :goto_44
    const/16 v27, 0x0

    .line 985
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "fetchMediaHubSeriesInfo hatas\u0131: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object/from16 v10, v27

    :goto_45
    return-object v10
.end method
