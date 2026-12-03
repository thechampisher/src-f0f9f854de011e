.class public final Lcom/gunes/tv/MainActivityXtreamVodKt;
.super Ljava/lang/Object;
.source "MainActivityXtreamVod.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityXtreamVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityXtreamVod.kt\ncom/gunes/tv/MainActivityXtreamVodKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,483:1\n1#2:484\n1869#3,2:485\n1056#3:487\n*S KotlinDebug\n*F\n+ 1 MainActivityXtreamVod.kt\ncom/gunes/tv/MainActivityXtreamVodKt\n*L\n139#1:485,2\n429#1:487\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010#\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\"\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0081@\u00a2\u0006\u0002\u0010\u0007\u001a.\u0010\u0008\u001a\u00020\t*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0012\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0\u000bH\u0083@\u00a2\u0006\u0002\u0010\r\u001aP\u0010\u000e\u001a\u00020\u00012\u0006\u0010\u000f\u001a\u00020\u000c2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u000c2\u0012\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0\u000b2\u0006\u0010\u0005\u001a\u00020\u00062\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0015H\u0083@\u00a2\u0006\u0002\u0010\u0016\u001a\u001a\u0010\u0017\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u0012\u001a\u00020\u000cH\u0002\u001a0\u0010\u001b\u001a\u0004\u0018\u00010\u001c*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u001d\u001a\u00020\u00112\n\u0008\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u000cH\u0081@\u00a2\u0006\u0002\u0010\u001f\u001a0\u0010 \u001a\u0004\u0018\u00010!*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\"\u001a\u00020\u00112\n\u0008\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u000cH\u0081@\u00a2\u0006\u0002\u0010\u001f\u00a8\u0006#"
    }
    d2 = {
        "fetchXtreamVod",
        "",
        "Lcom/gunes/tv/MainActivity;",
        "source",
        "Lcom/gunes/tv/VodSource;",
        "dao",
        "Lcom/gunes/tv/VodDao;",
        "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "fetchXtreamExpiryMetadata",
        "Lcom/gunes/tv/XtreamExpiryMetadata;",
        "headersMap",
        "",
        "",
        "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parseAndInsertStream",
        "urlStr",
        "sourceId",
        "",
        "type",
        "categoryMap",
        "seenIdsTracker",
        "",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parseSingleVodItem",
        "Lcom/gunes/tv/TempVodItem;",
        "reader",
        "Lcom/google/gson/stream/JsonReader;",
        "fetchSeriesInfo",
        "Lcom/gunes/tv/ParsedSeriesData;",
        "seriesId",
        "macOriginalId",
        "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "fetchMovieInfo",
        "Lcom/gunes/tv/MovieInfo;",
        "vodId",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final synthetic access$fetchXtreamExpiryMetadata(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/MainActivityXtreamVodKt;->fetchXtreamExpiryMetadata(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$parseAndInsertStream(Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/MainActivityXtreamVodKt;->parseAndInsertStream(Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final fetchMovieInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/VodSource;",
            "I",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MovieInfo;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p4

    instance-of v3, v2, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;

    iget v4, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_0

    iget v2, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;

    invoke-direct {v3, v2}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 437
    iget v5, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v5, :cond_3

    if-eq v5, v8, :cond_2

    if-ne v5, v7, :cond_1

    iget v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->I$0:I

    iget-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    iget-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MainActivity;

    :try_start_0
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->I$0:I

    iget-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    iget-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MainActivity;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object v2

    :cond_3
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 438
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodSource;->getSourceType()Lcom/gunes/tv/VodSource$SourceType;

    move-result-object v2

    sget-object v5, Lcom/gunes/tv/VodSource$SourceType;->MAC:Lcom/gunes/tv/VodSource$SourceType;

    if-ne v2, v5, :cond_5

    .line 439
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$0:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$1:Ljava/lang/Object;

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$2:Ljava/lang/Object;

    iput v1, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->I$0:I

    iput v8, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->label:I

    move-object/from16 v2, p1

    move-object/from16 v5, p3

    invoke-static {v0, v2, v1, v5, v3}, Lcom/gunes/tv/MainActivityMacVodKt;->fetchMacMovieInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_4

    goto/16 :goto_1

    :cond_4
    return-object v0

    :cond_5
    move-object/from16 v2, p1

    move-object/from16 v5, p3

    .line 441
    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_26

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_6

    goto/16 :goto_19

    .line 443
    :cond_6
    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/player_api.php?username="

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "&password="

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "&action=get_vod_info&vod_id="

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 444
    new-array v8, v8, [Lkotlin/Pair;

    const-string v11, "IPTVSmartersPlayer"

    const-string v12, "User-Agent"

    invoke-static {v12, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-static {v8}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v8

    .line 445
    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getUserAgent()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_7

    invoke-interface {v8, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    :cond_7
    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getReferer()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_8

    const-string v12, "Referer"

    invoke-interface {v8, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    :cond_8
    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getOrigin()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_9

    const-string v12, "Origin"

    invoke-interface {v8, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    :cond_9
    :try_start_1
    move-object v11, v0

    check-cast v11, Landroid/content/Context;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$2:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$3:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->L$4:Ljava/lang/Object;

    iput v1, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->I$0:I

    iput v7, v3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchMovieInfo$1;->label:I

    invoke-static {v11, v10, v8, v3}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_a

    :goto_1
    return-object v4

    .line 437
    :cond_a
    :goto_2
    check-cast v2, Ljava/lang/String;

    .line 451
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 452
    const-string v1, "info"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 454
    const-string/jumbo v2, "trailer"

    const-string v3, "movie_data"

    const-string v4, "plot"

    const-string/jumbo v5, "youtube_trailer"

    if-nez v1, :cond_16

    .line 455
    :try_start_2
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 456
    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_b

    goto :goto_4

    :cond_b
    :goto_3
    move-object v11, v3

    goto :goto_5

    :cond_c
    :goto_4
    if-eqz v1, :cond_d

    .line 457
    const-string v3, "description"

    invoke-virtual {v1, v3, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_d
    move-object v11, v9

    :goto_5
    if-eqz v1, :cond_f

    .line 458
    invoke-virtual {v1, v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_f

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_e

    goto :goto_6

    :cond_e
    move-object v3, v9

    :goto_6
    if-nez v3, :cond_13

    :cond_f
    if-eqz v1, :cond_11

    .line 459
    invoke-virtual {v1, v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_11

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10

    goto :goto_7

    :cond_10
    move-object v1, v9

    :goto_7
    move-object v3, v1

    goto :goto_8

    :cond_11
    move-object v3, v9

    :goto_8
    if-nez v3, :cond_13

    .line 460
    invoke-virtual {v0, v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_12

    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_9

    :cond_12
    move-object/from16 v16, v9

    goto :goto_a

    :cond_13
    :goto_9
    move-object/from16 v16, v3

    :goto_a
    if-nez v11, :cond_15

    if-eqz v16, :cond_14

    goto :goto_b

    :cond_14
    return-object v9

    .line 461
    :cond_15
    :goto_b
    new-instance v10, Lcom/gunes/tv/MovieInfo;

    const/16 v20, 0x1c0

    const/16 v21, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-direct/range {v10 .. v21}, Lcom/gunes/tv/MovieInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v10

    .line 464
    :cond_16
    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_17

    move-object v8, v4

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_17

    move-object v11, v4

    goto :goto_c

    :cond_17
    move-object v11, v9

    .line 465
    :goto_c
    const-string v4, "cover"

    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_18

    const-string v8, "http"

    invoke-static {v4, v8, v6, v7, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_18

    move-object v12, v4

    goto :goto_d

    :cond_18
    move-object v12, v9

    .line 466
    :goto_d
    const-string v4, "cast"

    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_19

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_19

    move-object v13, v4

    goto :goto_e

    :cond_19
    move-object v13, v9

    .line 467
    :goto_e
    const-string v4, "director"

    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1a

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1a

    move-object v14, v4

    goto :goto_f

    :cond_1a
    move-object v14, v9

    .line 468
    :goto_f
    const-string/jumbo v4, "rating"

    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1b

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1b

    move-object v15, v4

    goto :goto_10

    :cond_1b
    move-object v15, v9

    .line 469
    :goto_10
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 470
    invoke-virtual {v1, v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1d

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1c

    goto :goto_11

    :cond_1c
    move-object v4, v9

    :goto_11
    if-nez v4, :cond_23

    .line 471
    :cond_1d
    invoke-virtual {v1, v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1f

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1e

    goto :goto_12

    :cond_1e
    move-object v1, v9

    :goto_12
    move-object v4, v1

    goto :goto_13

    :cond_1f
    move-object v4, v9

    :goto_13
    if-nez v4, :cond_23

    if-eqz v3, :cond_21

    .line 472
    invoke-virtual {v3, v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_21

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_20

    goto :goto_14

    :cond_20
    move-object v1, v9

    :goto_14
    move-object v4, v1

    goto :goto_15

    :cond_21
    move-object v4, v9

    :goto_15
    if-nez v4, :cond_23

    .line 473
    invoke-virtual {v0, v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_22

    move-object v0, v4

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_22

    goto :goto_16

    :cond_22
    move-object/from16 v16, v9

    goto :goto_17

    :cond_23
    :goto_16
    move-object/from16 v16, v4

    :goto_17
    if-nez v11, :cond_25

    if-nez v12, :cond_25

    if-nez v13, :cond_25

    if-nez v14, :cond_25

    if-nez v15, :cond_25

    if-eqz v16, :cond_24

    goto :goto_18

    :cond_24
    return-object v9

    .line 476
    :cond_25
    :goto_18
    new-instance v10, Lcom/gunes/tv/MovieInfo;

    const/16 v20, 0x1c0

    const/16 v21, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-direct/range {v10 .. v21}, Lcom/gunes/tv/MovieInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v10

    :catch_0
    :cond_26
    :goto_19
    return-object v9
.end method

.method public static synthetic fetchMovieInfo$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p3, 0x0

    .line 437
    :cond_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/MainActivityXtreamVodKt;->fetchMovieInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final fetchSeriesInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/VodSource;",
            "I",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ParsedSeriesData;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p4

    const-string/jumbo v3, "youtube_trailer"

    const-string v4, "info"

    instance-of v5, v2, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;

    if-eqz v5, :cond_0

    move-object v5, v2

    check-cast v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;

    iget v6, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_0

    iget v2, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->label:I

    sub-int/2addr v2, v7

    iput v2, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;

    invoke-direct {v5, v2}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 332
    iget v7, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->label:I

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v7, :cond_3

    if-eq v7, v10, :cond_2

    if-ne v7, v8, :cond_1

    iget v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->I$0:I

    iget-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    iget-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MainActivity;

    :try_start_0
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :catch_0
    move-object/from16 v17, v11

    goto/16 :goto_1d

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->I$0:I

    iget-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    iget-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MainActivity;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object v2

    :cond_3
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 333
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodSource;->getSourceType()Lcom/gunes/tv/VodSource$SourceType;

    move-result-object v2

    sget-object v7, Lcom/gunes/tv/VodSource$SourceType;->MAC:Lcom/gunes/tv/VodSource$SourceType;

    if-ne v2, v7, :cond_6

    if-nez p3, :cond_4

    .line 334
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_4
    move-object/from16 v2, p3

    .line 335
    :goto_1
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$0:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$1:Ljava/lang/Object;

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$2:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$3:Ljava/lang/Object;

    iput v1, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->I$0:I

    iput v10, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->label:I

    move-object/from16 v7, p1

    invoke-static {v0, v7, v2, v5}, Lcom/gunes/tv/MainActivityMacVodKt;->fetchMacSeriesInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_5

    goto/16 :goto_2

    :cond_5
    return-object v0

    :cond_6
    move-object/from16 v7, p1

    .line 337
    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2c

    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7

    goto/16 :goto_1e

    .line 339
    :cond_7
    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/player_api.php?username="

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&password="

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&action=get_series_info&series_id="

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 340
    new-array v10, v10, [Lkotlin/Pair;

    const-string v12, "IPTVSmartersPlayer"

    const-string v13, "User-Agent"

    invoke-static {v13, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    aput-object v12, v10, v9

    invoke-static {v10}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v10

    .line 341
    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getUserAgent()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_8

    invoke-interface {v10, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 342
    :cond_8
    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getReferer()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_9

    const-string v13, "Referer"

    invoke-interface {v10, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 343
    :cond_9
    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getOrigin()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_a

    const-string v13, "Origin"

    invoke-interface {v10, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 346
    :cond_a
    :try_start_1
    move-object v12, v0

    check-cast v12, Landroid/content/Context;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$0:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$1:Ljava/lang/Object;

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$2:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$3:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->L$4:Ljava/lang/Object;

    iput v1, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->I$0:I

    iput v8, v5, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$1;->label:I

    invoke-static {v12, v2, v10, v5}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v6, :cond_b

    :goto_2
    return-object v6

    .line 332
    :cond_b
    :goto_3
    check-cast v2, Ljava/lang/String;

    .line 347
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 350
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 351
    const-string/jumbo v2, "rating"

    const-string v5, "cover"

    const-string v6, "plot"

    const-string v7, "http"

    if-eqz v1, :cond_16

    .line 352
    :try_start_2
    invoke-virtual {v1, v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_d

    move-object v12, v10

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_c

    goto :goto_4

    :cond_c
    move-object v10, v11

    :goto_4
    if-nez v10, :cond_10

    .line 353
    :cond_d
    const-string/jumbo v10, "trailer"

    invoke-virtual {v1, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_e

    move-object v12, v10

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_e

    goto :goto_5

    :cond_e
    move-object v10, v11

    :goto_5
    if-nez v10, :cond_10

    .line 354
    invoke-virtual {v0, v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_f

    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_f

    goto :goto_6

    :cond_f
    move-object/from16 v18, v11

    goto :goto_7

    :cond_10
    :goto_6
    move-object/from16 v18, v10

    .line 357
    :goto_7
    invoke-virtual {v1, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_11

    move-object v10, v3

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_11

    move-object v13, v3

    goto :goto_8

    :cond_11
    move-object v13, v11

    .line 358
    :goto_8
    invoke-virtual {v1, v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_12

    invoke-static {v3, v7, v9, v8, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_12

    move-object v14, v3

    goto :goto_9

    :cond_12
    move-object v14, v11

    .line 359
    :goto_9
    const-string v3, "actors"

    invoke-virtual {v1, v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_13

    move-object v10, v3

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_13

    move-object v15, v3

    goto :goto_a

    :cond_13
    move-object v15, v11

    .line 360
    :goto_a
    const-string v3, "director"

    invoke-virtual {v1, v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_14

    move-object v10, v3

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_14

    move-object/from16 v16, v3

    goto :goto_b

    :cond_14
    move-object/from16 v16, v11

    .line 361
    :goto_b
    invoke-virtual {v1, v2, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_15

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_15

    move-object/from16 v17, v1

    goto :goto_c

    :cond_15
    move-object/from16 v17, v11

    .line 356
    :goto_c
    new-instance v12, Lcom/gunes/tv/SeriesInfo;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1c0

    const/16 v23, 0x0

    invoke-direct/range {v12 .. v23}, Lcom/gunes/tv/SeriesInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_d

    :cond_16
    move-object v12, v11

    .line 366
    :goto_d
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v1, Ljava/util/Map;

    .line 367
    const-string/jumbo v3, "seasons"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 368
    const-string v10, "Sezon "

    if-eqz v3, :cond_1a

    .line 369
    :try_start_3
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v13

    move v14, v9

    :goto_e
    if-ge v14, v13, :cond_1a

    .line 370
    invoke-virtual {v3, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    .line 371
    const-string/jumbo v8, "season_number"

    const/4 v9, -0x1

    invoke-virtual {v15, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    if-eq v8, v9, :cond_19

    .line 373
    const-string v9, "name"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v15, v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    move-object/from16 p0, v3

    const/4 v11, 0x0

    .line 374
    :try_start_5
    invoke-virtual {v15, v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_17

    move-object/from16 p1, v5

    move/from16 p2, v8

    const/4 v5, 0x2

    const/4 v8, 0x0

    invoke-static {v3, v7, v8, v5, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_18

    goto :goto_f

    :cond_17
    move-object/from16 p1, v5

    move/from16 p2, v8

    :cond_18
    move-object v3, v11

    .line 375
    :goto_f
    const-string v5, "episode_count"

    invoke-virtual {v15, v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 376
    :try_start_6
    invoke-static/range {p2 .. p2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v11, Lkotlin/Triple;

    invoke-direct {v11, v9, v3, v5}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v8, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    :cond_19
    move-object/from16 p0, v3

    move-object/from16 p1, v5

    :goto_10
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, p0

    move-object/from16 v5, p1

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v11, 0x0

    goto :goto_e

    .line 381
    :cond_1a
    const-string v3, "episodes"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1b

    .line 382
    new-instance v0, Lcom/gunes/tv/ParsedSeriesData;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v12, v1}, Lcom/gunes/tv/ParsedSeriesData;-><init>(Lcom/gunes/tv/SeriesInfo;Ljava/util/List;)V

    return-object v0

    .line 384
    :cond_1b
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 385
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    .line 387
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :cond_1c
    :goto_11
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 388
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v8}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    if-eqz v9, :cond_1c

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 389
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    if-nez v8, :cond_1d

    goto :goto_11

    .line 391
    :cond_1d
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/List;

    .line 392
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v13

    const/4 v14, 0x0

    :goto_12
    if-ge v14, v13, :cond_25

    .line 393
    invoke-virtual {v8, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    move-object/from16 p0, v0

    .line 394
    const-string v0, "id"
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    move-object/from16 p1, v5

    const/4 v5, 0x0

    :try_start_7
    invoke-virtual {v15, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    if-nez v19, :cond_1f

    :cond_1e
    :goto_13
    move-object/from16 v28, v4

    move-object/from16 p3, v8

    move/from16 v29, v13

    const/4 v0, 0x0

    const/4 v15, 0x2

    goto/16 :goto_17

    .line 395
    :cond_1f
    :try_start_8
    invoke-static/range {v19 .. v19}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 396
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-nez v5, :cond_20

    goto :goto_13

    .line 397
    :cond_20
    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    move-object/from16 p2, v0

    .line 398
    const-string v0, "episode_num"

    move-object/from16 v28, v4

    add-int/lit8 v4, v14, 0x1

    invoke-virtual {v15, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 399
    const-string/jumbo v4, "title"

    move-object/from16 p3, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v29, v13

    const-string v13, "B\u00f6l\u00fcm "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v15, v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 400
    const-string v8, "container_extension"

    const-string v13, "mp4"

    invoke-virtual {v15, v8, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    .line 401
    const-string/jumbo v8, "season"

    invoke-virtual {v15, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v27
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    if-eqz v5, :cond_21

    const/4 v8, 0x0

    .line 402
    :try_start_9
    invoke-virtual {v5, v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    if-eqz v13, :cond_21

    :try_start_a
    move-object v8, v13

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_21

    move-object/from16 v23, v13

    goto :goto_14

    :catch_1
    move-object/from16 v17, v8

    goto/16 :goto_1d

    :cond_21
    const/16 v23, 0x0

    :goto_14
    if-eqz v5, :cond_22

    .line 403
    const-string v8, "movie_image"
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4

    const/4 v13, 0x0

    :try_start_b
    invoke-virtual {v5, v8, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_22

    move/from16 v26, v0

    const/4 v0, 0x0

    const/4 v15, 0x2

    invoke-static {v8, v7, v0, v15, v13}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_23

    move-object/from16 v24, v8

    goto :goto_15

    :catch_2
    move-object/from16 v17, v13

    goto/16 :goto_1d

    :cond_22
    move/from16 v26, v0

    const/4 v0, 0x0

    const/4 v15, 0x2

    :cond_23
    const/16 v24, 0x0

    :goto_15
    if-eqz v5, :cond_24

    const/4 v13, 0x0

    .line 404
    invoke-virtual {v5, v2, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2

    if-eqz v5, :cond_24

    :try_start_c
    move-object v8, v5

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_24

    move-object/from16 v25, v5

    goto :goto_16

    :cond_24
    const/16 v25, 0x0

    .line 407
    :goto_16
    new-instance v18, Lcom/gunes/tv/Episode;

    .line 408
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v21

    .line 407
    invoke-direct/range {v18 .. v27}, Lcom/gunes/tv/Episode;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    move-object/from16 v4, v18

    .line 406
    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_17
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move-object/from16 v8, p3

    move-object/from16 v4, v28

    move/from16 v13, v29

    goto/16 :goto_12

    :catch_3
    move-object/from16 v17, v5

    goto/16 :goto_1d

    :cond_25
    move-object/from16 p0, v0

    move-object/from16 v28, v4

    move-object/from16 p1, v5

    const/4 v0, 0x0

    const/4 v15, 0x2

    .line 415
    move-object v4, v11

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2a

    .line 416
    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlin/Triple;

    .line 418
    new-instance v18, Lcom/gunes/tv/Season;

    if-eqz v4, :cond_27

    .line 420
    invoke-virtual {v4}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_26

    goto :goto_19

    :cond_26
    :goto_18
    move-object/from16 v20, v5

    goto :goto_1a

    :cond_27
    :goto_19
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_18

    :goto_1a
    if-eqz v4, :cond_28

    .line 422
    invoke-virtual {v4}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    move-object/from16 v22, v5

    goto :goto_1b

    :cond_28
    const/16 v22, 0x0

    :goto_1b
    if-eqz v4, :cond_29

    .line 423
    invoke-virtual {v4}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    move-object/from16 v23, v4

    goto :goto_1c

    :cond_29
    const/16 v23, 0x0

    :goto_1c
    move/from16 v19, v9

    move-object/from16 v21, v11

    .line 418
    invoke-direct/range {v18 .. v23}, Lcom/gunes/tv/Season;-><init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v4, v18

    .line 417
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2a
    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move-object/from16 v4, v28

    goto/16 :goto_11

    .line 429
    :cond_2b
    new-instance v0, Lcom/gunes/tv/ParsedSeriesData;

    check-cast v3, Ljava/lang/Iterable;

    .line 487
    new-instance v1, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$$inlined$sortedBy$1;

    invoke-direct {v1}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchSeriesInfo$$inlined$sortedBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    invoke-static {v3, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 429
    invoke-direct {v0, v12, v1}, Lcom/gunes/tv/ParsedSeriesData;-><init>(Lcom/gunes/tv/SeriesInfo;Ljava/util/List;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_4

    return-object v0

    :catch_4
    const/16 v17, 0x0

    :goto_1d
    return-object v17

    :cond_2c
    :goto_1e
    move-object/from16 v17, v11

    return-object v17
.end method

.method public static synthetic fetchSeriesInfo$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p3, 0x0

    .line 332
    :cond_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/MainActivityXtreamVodKt;->fetchSeriesInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static final fetchXtreamExpiryMetadata(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/XtreamExpiryMetadata;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;

    iget v1, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;

    invoke-direct {v0, p3}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 173
    iget v2, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->L$3:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->L$2:Ljava/lang/Object;

    check-cast p0, Ljava/util/Map;

    iget-object p0, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->L$1:Ljava/lang/Object;

    check-cast p0, Lcom/gunes/tv/VodSource;

    iget-object p0, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/gunes/tv/MainActivity;

    :try_start_0
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 178
    :try_start_1
    invoke-virtual {p1}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/player_api.php?username="

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "&password="

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 179
    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->L$1:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->L$2:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->L$3:Ljava/lang/Object;

    iput v4, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1;->label:I

    invoke-static {v2, p3, p2, v0}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_3

    return-object v1

    .line 173
    :cond_3
    :goto_1
    check-cast p3, Ljava/lang/String;

    .line 180
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p1, "user_info"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 181
    new-instance p1, Lcom/gunes/tv/XtreamExpiryMetadata;

    if-eqz p0, :cond_4

    .line 183
    const-string p2, "exp_date"

    invoke-virtual {p0, p2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-static {p0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    goto :goto_2

    :cond_4
    move-object p0, v3

    .line 181
    :goto_2
    invoke-direct {p1, v4, p0}, Lcom/gunes/tv/XtreamExpiryMetadata;-><init>(ZLjava/lang/Long;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :catch_0
    move-exception p0

    .line 186
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Xtream hesap suresi okunamadi: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "VOD_STREAM"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    new-instance p0, Lcom/gunes/tv/XtreamExpiryMetadata;

    const/4 p1, 0x0

    invoke-direct {p0, p1, v3}, Lcom/gunes/tv/XtreamExpiryMetadata;-><init>(ZLjava/lang/Long;)V

    return-object p0
.end method

.method public static final fetchXtreamVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/VodDao;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move-object/from16 v0, p3

    const-string v7, "["

    instance-of v2, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;

    iget v3, v2, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    iget v0, v2, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->label:I

    sub-int/2addr v0, v4

    iput v0, v2, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;

    invoke-direct {v2, v0}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v8, v2

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    .line 58
    iget v2, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->label:I

    const/4 v10, 0x4

    const/4 v11, 0x3

    const-string v12, "&password="

    const-string v13, "/player_api.php?username="

    const/4 v14, 0x2

    const/4 v15, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_5

    if-eq v2, v15, :cond_4

    if-eq v2, v14, :cond_3

    if-eq v2, v11, :cond_2

    if-ne v2, v10, :cond_1

    iget v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->I$1:I

    iget v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->I$0:I

    iget-boolean v2, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->Z$0:Z

    iget-object v4, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$13:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v4, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$12:Ljava/lang/Object;

    iget-object v4, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$11:Ljava/lang/Object;

    check-cast v4, Ljava/util/Iterator;

    iget-object v5, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$10:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Iterable;

    iget-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$9:Ljava/lang/Object;

    check-cast v6, Ljava/util/Set;

    iget-object v7, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$8:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v11, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$7:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v12, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$6:Ljava/lang/Object;

    check-cast v12, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    iget-object v13, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$5:Ljava/lang/Object;

    check-cast v13, Ljava/util/HashSet;

    iget-object v14, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$4:Ljava/lang/Object;

    check-cast v14, Ljava/util/Map;

    iget-object v15, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$3:Ljava/lang/Object;

    check-cast v15, Ljava/util/Map;

    iget-object v3, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$2:Ljava/lang/Object;

    check-cast v3, Lcom/gunes/tv/VodDao;

    iget-object v10, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$1:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/VodSource;

    move-object/from16 v17, v0

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MainActivity;

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v16, v15

    move-object v15, v14

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move-object v11, v10

    move-object v10, v8

    move-object v8, v7

    move-object v7, v6

    const/4 v6, 0x4

    goto/16 :goto_f

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    move-object/from16 v17, v0

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$8:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$7:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$6:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    iget-object v3, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$5:Ljava/lang/Object;

    check-cast v3, Ljava/util/HashSet;

    iget-object v4, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$4:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    iget-object v5, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    iget-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$2:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/VodDao;

    iget-object v7, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$1:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodSource;

    iget-object v10, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$0:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/MainActivity;

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v25, v0

    move-object/from16 v0, v17

    goto/16 :goto_c

    :cond_3
    move-object/from16 v17, v0

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$3:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    iget-object v2, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$2:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/VodDao;

    iget-object v3, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lcom/gunes/tv/VodSource;

    iget-object v4, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/MainActivity;

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v22, v0

    move-object v10, v4

    move-object/from16 v0, v17

    :goto_1
    move-object v5, v1

    move-object/from16 v23, v2

    move-object/from16 v21, v3

    goto/16 :goto_b

    :cond_4
    move-object/from16 v17, v0

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$5:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$4:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$3:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Ljava/util/Map;

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$2:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/gunes/tv/VodDao;

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$1:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lcom/gunes/tv/VodSource;

    iget-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$0:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lcom/gunes/tv/MainActivity;

    :try_start_0
    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v10, v1

    move-object v1, v3

    move-object/from16 v0, v17

    const/4 v11, 0x0

    goto/16 :goto_3

    :catch_0
    move-exception v0

    move-object v10, v1

    move-object v1, v3

    goto/16 :goto_9

    :cond_5
    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 59
    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6

    goto/16 :goto_10

    .line 61
    :cond_6
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v3, v0

    check-cast v3, Ljava/util/Map;

    .line 62
    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getUserAgent()Ljava/lang/String;

    move-result-object v0

    const-string v2, "User-Agent"

    if-eqz v0, :cond_7

    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getUserAgent()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 63
    :cond_7
    const-string v0, "IPTVSmartersPlayer"

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    :goto_2
    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getReferer()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    const-string v2, "Referer"

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    :cond_8
    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getOrigin()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    const-string v2, "Origin"

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    :cond_9
    move-object v0, v1

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    sget-object v2, Lkotlinx/coroutines/NonCancellable;->INSTANCE:Lkotlinx/coroutines/NonCancellable;

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    invoke-virtual {v0, v2}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v18

    new-instance v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$4;

    invoke-direct {v0, v1, v6, v3, v4}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$4;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v20, v0

    check-cast v20, Lkotlin/jvm/functions/Function2;

    const/16 v21, 0x2

    const/16 v22, 0x0

    const/16 v19, 0x0

    invoke-static/range {v17 .. v22}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 78
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v10, v0

    check-cast v10, Ljava/util/Map;

    .line 81
    :try_start_1
    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&action=get_vod_categories"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 82
    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&action=get_series_categories"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 83
    new-instance v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$5;

    const/4 v5, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$5;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static/range {p0 .. p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$0:Ljava/lang/Object;

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$1:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_5

    move-object/from16 v1, p2

    :try_start_2
    iput-object v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$2:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$3:Ljava/lang/Object;

    iput-object v10, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$4:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$5:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$6:Ljava/lang/Object;

    iput v15, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->label:I

    invoke-static {v0, v8}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    if-ne v0, v9, :cond_a

    goto/16 :goto_e

    :cond_a
    move-object v2, v3

    move-object v5, v6

    move-object/from16 v6, p0

    :goto_3
    :try_start_3
    check-cast v0, Lkotlin/Pair;

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 89
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v15, 0x0

    invoke-static {v4, v7, v11, v14, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    const-string v11, "category_name"

    const-string v14, "category_id"

    if-eqz v4, :cond_d

    .line 90
    :try_start_4
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 91
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    const/4 v15, 0x0

    :goto_4
    if-ge v15, v3, :cond_d

    move-object/from16 p0, v1

    .line 92
    :try_start_5
    invoke-virtual {v4, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    move-object/from16 p1, v2

    move/from16 p2, v3

    const/4 v2, 0x0

    .line 93
    :try_start_6
    invoke-virtual {v1, v14, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 94
    invoke-virtual {v1, v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_b

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_b
    const/4 v1, 0x0

    :goto_5
    if-eqz v3, :cond_c

    if-eqz v1, :cond_c

    .line 96
    invoke-interface {v10, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    goto :goto_4

    :catch_1
    move-exception v0

    move-object/from16 p1, v2

    move-object/from16 v1, p0

    goto/16 :goto_9

    :cond_d
    move-object/from16 p0, v1

    move-object/from16 p1, v2

    .line 100
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v15, 0x0

    invoke-static {v1, v7, v3, v2, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 101
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 102
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v0, :cond_10

    .line 103
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v15, 0x0

    .line 104
    invoke-virtual {v2, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 105
    invoke-virtual {v2, v11, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_7

    :cond_e
    const/4 v2, 0x0

    :goto_7
    if-eqz v4, :cond_f

    if-eqz v2, :cond_f

    .line 107
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "s_"

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v10, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    :cond_f
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_10
    move-object/from16 v2, p0

    move-object/from16 v1, p1

    goto :goto_a

    :catch_2
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    goto :goto_9

    :catch_3
    move-exception v0

    move-object/from16 p0, v1

    move-object/from16 p1, v2

    goto :goto_9

    :catch_4
    move-exception v0

    goto :goto_8

    :catch_5
    move-exception v0

    move-object/from16 v1, p2

    :goto_8
    move-object v2, v3

    move-object v5, v6

    move-object/from16 v6, p0

    .line 112
    :goto_9
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Kategori \u00e7ekme hatas\u0131: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "VOD_STREAM"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v2

    move-object v2, v1

    move-object v1, v0

    :goto_a
    move-object v3, v5

    move-object v0, v10

    .line 115
    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v4

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$0:Ljava/lang/Object;

    iput-object v3, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$1:Ljava/lang/Object;

    iput-object v2, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$2:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$3:Ljava/lang/Object;

    iput-object v0, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$4:Ljava/lang/Object;

    const/4 v15, 0x0

    iput-object v15, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$5:Ljava/lang/Object;

    iput-object v15, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$6:Ljava/lang/Object;

    const/4 v5, 0x2

    iput v5, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->label:I

    invoke-interface {v2, v4, v8}, Lcom/gunes/tv/VodDao;->getAllStreamIdsForSource(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v9, :cond_11

    goto/16 :goto_e

    :cond_11
    move-object/from16 v22, v0

    move-object v0, v4

    move-object v10, v6

    goto/16 :goto_1

    :goto_b
    check-cast v0, Ljava/util/Collection;

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 116
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v24

    .line 117
    invoke-virtual/range {v21 .. v21}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {v21 .. v21}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {v21 .. v21}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&action=get_vod_streams"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    .line 118
    invoke-virtual/range {v21 .. v21}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {v21 .. v21}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {v21 .. v21}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&action=get_series"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    .line 119
    new-instance v19, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1;

    const/16 v26, 0x0

    invoke-direct/range {v19 .. v26}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v7, v21

    move-object/from16 v6, v23

    move-object/from16 v2, v24

    move-object/from16 v0, v19

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$0:Ljava/lang/Object;

    iput-object v7, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$1:Ljava/lang/Object;

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$2:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$4:Ljava/lang/Object;

    iput-object v3, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$5:Ljava/lang/Object;

    iput-object v2, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$7:Ljava/lang/Object;

    invoke-static/range {v25 .. v25}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$8:Ljava/lang/Object;

    const/4 v1, 0x3

    iput v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->label:I

    invoke-static {v0, v8}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_12

    goto/16 :goto_e

    :cond_12
    move-object/from16 v1, v20

    move-object/from16 v4, v22

    :goto_c
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 137
    move-object v11, v3

    check-cast v11, Ljava/util/Set;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v12, v2

    check-cast v12, Ljava/lang/Iterable;

    invoke-static {v11, v12}, Lkotlin/collections/SetsKt;->minus(Ljava/util/Set;Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v11

    .line 138
    move-object v12, v11

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_15

    .line 139
    move-object v12, v11

    check-cast v12, Ljava/lang/Iterable;

    const/16 v13, 0x1f4

    invoke-static {v12, v13}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/lang/Iterable;

    .line 485
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move-object v14, v4

    move-object v15, v5

    move-object v5, v12

    move-object v4, v13

    move-object v12, v2

    move-object v13, v3

    move-object v3, v6

    move-object v6, v11

    move v2, v0

    move-object v11, v1

    move-object v0, v10

    const/4 v1, 0x0

    move-object v10, v7

    move-object/from16 v7, v25

    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_14

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 p0, v0

    move-object/from16 v0, v17

    check-cast v0, Ljava/util/List;

    move-object/from16 p1, v5

    .line 140
    invoke-virtual {v10}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v5

    move-object/from16 p2, v6

    invoke-static/range {p0 .. p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$0:Ljava/lang/Object;

    iput-object v10, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$1:Ljava/lang/Object;

    iput-object v3, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$2:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$3:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$4:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$5:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$6:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$7:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$8:Ljava/lang/Object;

    invoke-static/range {p2 .. p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$9:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$10:Ljava/lang/Object;

    iput-object v4, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$11:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$12:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->L$13:Ljava/lang/Object;

    iput-boolean v2, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->Z$0:Z

    iput v1, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->I$0:I

    const/4 v6, 0x0

    iput v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->I$1:I

    const/4 v6, 0x4

    iput v6, v8, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$1;->label:I

    invoke-interface {v3, v5, v0, v8}, Lcom/gunes/tv/VodDao;->deleteItemsByStreamIds(ILjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_13

    :goto_e
    return-object v9

    :cond_13
    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move-object/from16 v16, v15

    move-object v15, v14

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move-object v11, v10

    move-object v10, v8

    move-object v8, v7

    move-object/from16 v7, p2

    :goto_f
    move-object v6, v7

    move-object v7, v8

    move-object v8, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v16

    goto/16 :goto_d

    :cond_14
    move v0, v2

    .line 143
    :cond_15
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_16
    :goto_10
    const/4 v3, 0x0

    .line 59
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private static final parseAndInsertStream(Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/VodDao;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v7, p2

    move-object/from16 v0, p3

    const/16 v23, 0x0

    const/4 v1, 0x0

    .line 204
    :try_start_0
    new-instance v2, Ljava/net/URL;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 205
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/16 v3, 0x3a98

    .line 206
    :try_start_1
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v3, 0x7530

    .line 207
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 208
    const-string v3, "GET"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 209
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->connect()V

    .line 211
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0xc8

    if-eq v3, v4, :cond_0

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 275
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    .line 213
    :cond_0
    :try_start_2
    new-instance v3, Lcom/google/gson/stream/JsonReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    const-string v6, "UTF-8"

    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    check-cast v4, Ljava/io/Reader;

    invoke-direct {v3, v4}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 216
    :try_start_3
    invoke-virtual {v3}, Lcom/google/gson/stream/JsonReader;->beginArray()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 221
    :try_start_4
    new-instance v1, Ljava/util/ArrayList;

    const/16 v4, 0x1f4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 222
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v24

    const-wide/16 v5, 0x0

    .line 225
    :goto_0
    invoke-virtual {v3}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    .line 226
    invoke-static {v3, v7}, Lcom/gunes/tv/MainActivityXtreamVodKt;->parseSingleVodItem(Lcom/google/gson/stream/JsonReader;Ljava/lang/String;)Lcom/gunes/tv/TempVodItem;

    move-result-object v8

    if-eqz v8, :cond_5

    .line 229
    const-string/jumbo v9, "series"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v9, :cond_1

    .line 230
    :try_start_5
    invoke-virtual {v8}, Lcom/gunes/tv/TempVodItem;->getCategoryId()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "s_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_2

    const-string v9, "Diziler"
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object/from16 v28, v2

    move-object v1, v3

    goto/16 :goto_7

    :catch_0
    move-object/from16 v28, v2

    move-object v1, v3

    goto/16 :goto_6

    .line 232
    :cond_1
    :try_start_6
    invoke-virtual {v8}, Lcom/gunes/tv/TempVodItem;->getCategoryId()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    if-nez v9, :cond_2

    :try_start_7
    const-string v9, "Filmler"
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 233
    :cond_2
    :goto_1
    :try_start_8
    invoke-static {v9}, Lcom/gunes/tv/VodStreamIdsKt;->normalizeVodCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 234
    invoke-virtual {v8}, Lcom/gunes/tv/TempVodItem;->getStreamIdInternal()I

    move-result v10

    invoke-static {v7, v10, v9}, Lcom/gunes/tv/VodStreamIdsKt;->buildXtreamVodStreamId(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 236
    invoke-virtual {v8}, Lcom/gunes/tv/TempVodItem;->getAdded()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/gunes/tv/MainActivityM3u8VodKt;->parseAddedDate(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v11
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    if-eqz v11, :cond_3

    :try_start_9
    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v11
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto :goto_2

    :cond_3
    add-long v11, v24, v5

    :goto_2
    move-wide v12, v11

    const-wide/16 v14, 0x1

    add-long v26, v5, v14

    move v5, v4

    .line 243
    :try_start_a
    invoke-virtual {v8}, Lcom/gunes/tv/TempVodItem;->getStreamIdInternal()I

    move-result v4

    move v6, v5

    .line 244
    invoke-virtual {v8}, Lcom/gunes/tv/TempVodItem;->getName()Ljava/lang/String;

    move-result-object v5

    move v11, v6

    .line 245
    invoke-virtual {v8}, Lcom/gunes/tv/TempVodItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v6

    move-object v14, v8

    move-object v8, v9

    .line 246
    invoke-virtual {v14}, Lcom/gunes/tv/TempVodItem;->getPlot()Ljava/lang/String;

    move-result-object v9

    .line 250
    invoke-virtual {v14}, Lcom/gunes/tv/TempVodItem;->getContainerExtension()Ljava/lang/String;

    move-result-object v14

    .line 240
    new-instance v0, Lcom/gunes/tv/VodItem;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    const v21, 0x7f001

    const/16 v22, 0x0

    move-object v15, v1

    const/4 v1, 0x0

    move-object/from16 v16, v3

    move-object v3, v10

    const/4 v10, 0x0

    move/from16 v17, v11

    move-object v11, v14

    const/4 v14, 0x0

    move-object/from16 v18, v15

    const/4 v15, 0x0

    move-object/from16 v19, v16

    const/16 v16, 0x0

    move/from16 v20, v17

    const/16 v17, 0x0

    move-object/from16 v28, v18

    const/16 v18, 0x0

    move-object/from16 v29, v19

    const/16 v19, 0x0

    move/from16 v30, v20

    const/16 v20, 0x0

    move-object/from16 v31, v28

    move-object/from16 v28, v2

    move/from16 v2, p1

    :try_start_b
    invoke-direct/range {v0 .. v22}, Lcom/gunes/tv/VodItem;-><init>(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v15, v31

    .line 254
    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p5

    .line 255
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 257
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v11, 0x1f4

    if-lt v1, v11, :cond_4

    .line 258
    move-object v1, v15

    check-cast v1, Ljava/util/List;

    move-object/from16 v2, p4

    invoke-interface {v2, v1}, Lcom/gunes/tv/VodDao;->insertAllItemsSync(Ljava/util/List;)V

    .line 259
    invoke-virtual {v15}, Ljava/util/ArrayList;->clear()V

    goto :goto_3

    :cond_4
    move-object/from16 v2, p4

    :goto_3
    move-object/from16 v7, p2

    move-object/from16 v0, p3

    move v4, v11

    move-object v1, v15

    move-wide/from16 v5, v26

    move-object/from16 v2, v28

    move-object/from16 v3, v29

    goto/16 :goto_0

    :cond_5
    move-object/from16 v0, p5

    move-object/from16 v28, v2

    move-object/from16 v2, p4

    move-object/from16 v7, p2

    move-object/from16 v0, p3

    move-object/from16 v2, v28

    goto/16 :goto_0

    :cond_6
    move-object v15, v1

    move-object/from16 v28, v2

    move-object/from16 v29, v3

    move-object/from16 v2, p4

    .line 264
    move-object v1, v15

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    .line 265
    move-object v1, v15

    check-cast v1, Ljava/util/List;

    invoke-interface {v2, v1}, Lcom/gunes/tv/VodDao;->insertAllItemsSync(Ljava/util/List;)V

    .line 268
    :cond_7
    invoke-virtual/range {v29 .. v29}, Lcom/google/gson/stream/JsonReader;->endArray()V

    const/4 v0, 0x1

    .line 269
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_5
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 274
    :try_start_c
    invoke-virtual/range {v29 .. v29}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1

    .line 275
    :catch_1
    invoke-virtual/range {v28 .. v28}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    :catch_2
    move-object/from16 v28, v2

    move-object/from16 v29, v3

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object/from16 v28, v2

    move-object/from16 v29, v3

    :goto_4
    move-object/from16 v1, v29

    goto :goto_7

    :catch_3
    move-object/from16 v28, v2

    move-object/from16 v29, v3

    .line 218
    :try_start_d
    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_5
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 274
    :try_start_e
    invoke-virtual/range {v29 .. v29}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_4

    .line 275
    :catch_4
    invoke-virtual/range {v28 .. v28}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    :catchall_2
    move-exception v0

    goto :goto_4

    :catch_5
    :goto_5
    move-object/from16 v1, v29

    goto :goto_6

    :catchall_3
    move-exception v0

    move-object/from16 v28, v2

    goto :goto_7

    :catch_6
    move-object/from16 v28, v2

    goto :goto_6

    :catchall_4
    move-exception v0

    move-object/from16 v28, v1

    goto :goto_7

    :catch_7
    move-object/from16 v28, v1

    .line 272
    :goto_6
    :try_start_f
    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    if-eqz v1, :cond_8

    .line 274
    :try_start_10
    invoke-virtual {v1}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_8

    :catch_8
    :cond_8
    if-eqz v28, :cond_9

    .line 275
    invoke-virtual/range {v28 .. v28}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9
    return-object v0

    :catchall_5
    move-exception v0

    :goto_7
    if-eqz v1, :cond_a

    .line 274
    :try_start_11
    invoke-virtual {v1}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_9

    :catch_9
    :cond_a
    if-eqz v28, :cond_b

    .line 275
    invoke-virtual/range {v28 .. v28}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_b
    throw v0
.end method

.method private static final parseSingleVodItem(Lcom/google/gson/stream/JsonReader;Ljava/lang/String;)Lcom/gunes/tv/TempVodItem;
    .locals 12

    .line 298
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->beginObject()V

    const/4 p1, -0x1

    const/4 v0, 0x0

    const-string v1, "0"

    const-string v2, "mp4"

    move v4, p1

    move-object v5, v0

    move-object v6, v5

    move-object v7, v6

    move-object v10, v7

    move-object v8, v1

    move-object v9, v2

    .line 299
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 300
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v1

    .line 301
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;

    move-result-object v2

    sget-object v3, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;

    if-ne v2, v3, :cond_1

    .line 302
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_a

    .line 306
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const-string v3, "nextString(...)"

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string/jumbo v2, "stream_icon"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto/16 :goto_1

    :sswitch_1
    const-string v2, "category_id"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_1

    .line 315
    :cond_2
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 306
    :sswitch_2
    const-string v2, "cover"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto/16 :goto_1

    .line 311
    :cond_3
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    .line 312
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v2, 0x0

    const/4 v3, 0x2

    const-string v11, "http"

    invoke-static {v1, v11, v2, v3, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v6, v1

    goto :goto_0

    .line 306
    :sswitch_3
    const-string v2, "added"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto/16 :goto_1

    :sswitch_4
    const-string v2, "plot"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto/16 :goto_1

    .line 314
    :cond_4
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    .line 306
    :sswitch_5
    const-string v2, "name"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_1

    .line 309
    :cond_5
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_0

    .line 306
    :sswitch_6
    const-string v2, "num"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_1

    .line 307
    :cond_6
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_0

    .line 306
    :sswitch_7
    const-string v2, "last_modified"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto :goto_1

    .line 317
    :cond_7
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_0

    .line 306
    :sswitch_8
    const-string/jumbo v2, "stream_id"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_1

    :sswitch_9
    const-string/jumbo v2, "series_id"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_1

    .line 308
    :cond_8
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->nextInt()I

    move-result v4

    goto/16 :goto_0

    .line 306
    :sswitch_a
    const-string v2, "container_extension"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_1

    .line 316
    :cond_9
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 318
    :cond_a
    :goto_1
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_0

    .line 321
    :cond_b
    invoke-virtual {p0}, Lcom/google/gson/stream/JsonReader;->endObject()V

    if-eq v4, p1, :cond_c

    if-eqz v5, :cond_c

    .line 324
    new-instance v3, Lcom/gunes/tv/TempVodItem;

    invoke-direct/range {v3 .. v10}, Lcom/gunes/tv/TempVodItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    :cond_c
    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x56b189ff -> :sswitch_a
        -0x21f3341d -> :sswitch_9
        -0x12d00dc6 -> :sswitch_8
        -0x1b0d5ae -> :sswitch_7
        0x1ab86 -> :sswitch_6
        0x337a8b -> :sswitch_5
        0x348ce1 -> :sswitch_4
        0x585e100 -> :sswitch_3
        0x5a753b7 -> :sswitch_2
        0x5ba8abfc -> :sswitch_1
        0x60fc55d8 -> :sswitch_0
    .end sparse-switch
.end method
