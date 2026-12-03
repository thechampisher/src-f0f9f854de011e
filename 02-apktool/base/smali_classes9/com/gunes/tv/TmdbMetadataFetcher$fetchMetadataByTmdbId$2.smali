.class final Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TmdbMetadataFetcher.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/TmdbMetadataFetcher;->fetchMetadataByTmdbId(IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTmdbMetadataFetcher.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TmdbMetadataFetcher.kt\ncom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,319:1\n1#2:320\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;",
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
    c = "com.gunes.tv.TmdbMetadataFetcher$fetchMetadataByTmdbId$2"
    f = "TmdbMetadataFetcher.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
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
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0xda,
        0xe5
    }
    m = "invokeSuspend"
    n = {
        "type",
        "detailsUrl",
        "detailsResponse",
        "plot",
        "posterPath",
        "backdropPath",
        "rating",
        "externalIds",
        "imdbId",
        "genresArray",
        "genresList",
        "genres",
        "year",
        "cast",
        "director",
        "credits",
        "trailerUrl",
        "fallbackVideoUrl",
        "videos",
        "seasonsArray",
        "fetchSeasonTasks",
        "type",
        "detailsUrl",
        "detailsResponse",
        "plot",
        "posterPath",
        "backdropPath",
        "rating",
        "externalIds",
        "imdbId",
        "genresArray",
        "genresList",
        "genres",
        "year",
        "cast",
        "director",
        "credits",
        "trailerUrl",
        "fallbackVideoUrl",
        "videos",
        "seasonsArray",
        "fetchSeasonTasks"
    }
    s = {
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
        "L$11",
        "L$12",
        "L$13",
        "L$14",
        "L$15",
        "L$16",
        "L$17",
        "L$18",
        "L$19",
        "L$20",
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
        "L$11",
        "L$12",
        "L$13",
        "L$14",
        "L$15",
        "L$16",
        "L$17",
        "L$18",
        "L$19",
        "L$20"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $isMovie:Z

.field final synthetic $tmdbId:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$10:Ljava/lang/Object;

.field L$11:Ljava/lang/Object;

.field L$12:Ljava/lang/Object;

.field L$13:Ljava/lang/Object;

.field L$14:Ljava/lang/Object;

.field L$15:Ljava/lang/Object;

.field L$16:Ljava/lang/Object;

.field L$17:Ljava/lang/Object;

.field L$18:Ljava/lang/Object;

.field L$19:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$20:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ZILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$isMovie:Z

    iput p2, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$tmdbId:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;

    iget-boolean v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$isMovie:Z

    iget v1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$tmdbId:I

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;-><init>(ZILkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 35

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 136
    iget v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->label:I

    const-string v3, "movie"

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$20:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v1, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$19:Ljava/lang/Object;

    check-cast v1, Lorg/json/JSONArray;

    iget-object v1, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$18:Ljava/lang/Object;

    check-cast v1, Lorg/json/JSONArray;

    iget-object v1, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$17:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$16:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$15:Ljava/lang/Object;

    check-cast v2, Lorg/json/JSONObject;

    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$14:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v4, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$13:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$12:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$11:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$10:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v8, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$9:Ljava/lang/Object;

    check-cast v8, Lorg/json/JSONArray;

    iget-object v8, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$8:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$7:Ljava/lang/Object;

    check-cast v9, Lorg/json/JSONObject;

    iget-object v9, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$6:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$5:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$4:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v12, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$3:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v13, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$2:Ljava/lang/Object;

    check-cast v13, Lorg/json/JSONObject;

    iget-object v13, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$1:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v13, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$0:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v20, v3

    move-object v14, v12

    move-object v12, v4

    move-object v4, v2

    move-object/from16 v2, p1

    goto/16 :goto_16

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$20:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v5, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$19:Ljava/lang/Object;

    check-cast v5, Lorg/json/JSONArray;

    iget-object v7, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$18:Ljava/lang/Object;

    check-cast v7, Lorg/json/JSONArray;

    iget-object v8, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$17:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$16:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$15:Ljava/lang/Object;

    check-cast v10, Lorg/json/JSONObject;

    iget-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$14:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v12, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$13:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v13, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$12:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v14, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$11:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    iget-object v15, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$10:Ljava/lang/Object;

    check-cast v15, Ljava/util/List;

    iget-object v4, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$9:Ljava/lang/Object;

    check-cast v4, Lorg/json/JSONArray;

    const/16 v16, 0x0

    iget-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$8:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    move-object/from16 v17, v2

    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$7:Ljava/lang/Object;

    check-cast v2, Lorg/json/JSONObject;

    move-object/from16 v18, v2

    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$6:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    move-object/from16 v19, v2

    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$5:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    move-object/from16 v20, v2

    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$4:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    move-object/from16 v21, v2

    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$3:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    move-object/from16 v22, v2

    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$2:Ljava/lang/Object;

    check-cast v2, Lorg/json/JSONObject;

    move-object/from16 v23, v2

    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    move-object/from16 v24, v2

    iget-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$0:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v27, v8

    move-object/from16 v26, v10

    move-object/from16 p1, v17

    move-object/from16 v10, v20

    move-object/from16 v20, v3

    move-object v8, v6

    move-object v3, v7

    move-object v7, v14

    move-object/from16 v6, v21

    move-object/from16 v14, v22

    move-object/from16 v21, v24

    move-object/from16 v22, v18

    move-object/from16 v18, v23

    move-object/from16 v23, v4

    move-object v4, v11

    move-object v11, v5

    move-object v5, v13

    move-object v13, v1

    move-object v1, v9

    move-object/from16 v9, v19

    move-object/from16 v19, v2

    goto/16 :goto_14

    :cond_2
    const/16 v16, 0x0

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 138
    iget-boolean v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$isMovie:Z

    if-eqz v2, :cond_3

    move-object v2, v3

    goto :goto_0

    :cond_3
    const-string/jumbo v2, "tv"

    .line 139
    :goto_0
    iget v4, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$tmdbId:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "https://api.themoviedb.org/3/"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "?language=tr-TR&append_to_response=credits,videos,external_ids"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 140
    sget-object v6, Lcom/gunes/tv/TmdbMetadataFetcher;->INSTANCE:Lcom/gunes/tv/TmdbMetadataFetcher;

    invoke-static {v6, v4}, Lcom/gunes/tv/TmdbMetadataFetcher;->access$makeRequest(Lcom/gunes/tv/TmdbMetadataFetcher;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_4

    return-object v16

    .line 142
    :cond_4
    const-string v7, "overview"

    move-object/from16 v8, v16

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    if-eqz v16, :cond_5

    move-object/from16 v7, v16

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_5

    move-object/from16 v7, v16

    goto :goto_1

    :cond_5
    move-object v7, v8

    .line 143
    :goto_1
    const-string v9, "poster_path"

    invoke-virtual {v6, v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v8, "null"

    if-eqz v9, :cond_6

    move-object v10, v9

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_6

    invoke-static {v9, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    goto :goto_2

    :cond_6
    const/4 v9, 0x0

    .line 144
    :goto_2
    const-string v10, "backdrop_path"

    const/4 v11, 0x0

    invoke-virtual {v6, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_7

    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_7

    invoke-static {v10, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    move-object v8, v10

    goto :goto_3

    :cond_7
    const/4 v8, 0x0

    .line 145
    :goto_3
    const-string/jumbo v10, "vote_average"

    const-wide/16 v11, 0x0

    invoke-virtual {v6, v10, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    cmpl-double v10, v13, v11

    if-lez v10, :cond_8

    sget-object v10, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v13, v14}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    const-string v12, "%.1f"

    invoke-static {v10, v12, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "format(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_4

    :cond_8
    const/4 v10, 0x0

    .line 146
    :goto_4
    const-string v11, "external_ids"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 147
    const-string v12, "imdb_id"

    if-eqz v11, :cond_a

    const/4 v13, 0x0

    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_a

    move-object v13, v14

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_9

    goto :goto_5

    :cond_9
    const/4 v14, 0x0

    :goto_5
    if-nez v14, :cond_c

    :cond_a
    const/4 v13, 0x0

    .line 148
    invoke-virtual {v6, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_b

    move-object v13, v12

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_b

    move-object v14, v12

    goto :goto_6

    :cond_b
    const/4 v14, 0x0

    .line 150
    :cond_c
    :goto_6
    const-string v12, "genres"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 151
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move-object v15, v13

    check-cast v15, Ljava/util/List;

    .line 152
    const-string v13, "optString(...)"

    const-string v5, "name"

    const/16 v18, 0x0

    move-object/from16 v19, v2

    if-eqz v12, :cond_d

    .line 153
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v2

    move-object/from16 v20, v3

    move/from16 v3, v18

    :goto_7
    if-ge v3, v2, :cond_e

    move/from16 p1, v2

    .line 154
    invoke-virtual {v12, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v15, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    move/from16 v2, p1

    goto :goto_7

    :cond_d
    move-object/from16 v20, v3

    .line 157
    :cond_e
    move-object v2, v15

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const-string v3, ", "

    if-nez v2, :cond_f

    move-object/from16 v21, v15

    check-cast v21, Ljava/lang/Iterable;

    move-object/from16 v22, v3

    check-cast v22, Ljava/lang/CharSequence;

    const/16 v28, 0x3e

    const/16 v29, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-static/range {v21 .. v29}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_8

    :cond_f
    const/4 v2, 0x0

    :goto_8
    move-object/from16 p1, v3

    .line 159
    iget-boolean v3, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$isMovie:Z

    move/from16 v21, v3

    const-string v3, "-"

    if-eqz v21, :cond_11

    move-object/from16 v21, v4

    .line 160
    const-string/jumbo v4, "release_date"

    move-object/from16 v22, v11

    const/4 v11, 0x0

    invoke-virtual {v6, v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v23, v12

    if-eqz v4, :cond_10

    const/4 v12, 0x2

    invoke-static {v4, v3, v11, v12, v11}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v3, v16

    goto :goto_9

    :cond_10
    move-object v3, v11

    goto :goto_9

    :cond_11
    move-object/from16 v21, v4

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    const/4 v11, 0x0

    const/4 v12, 0x2

    .line 162
    const-string v4, "first_air_date"

    invoke-virtual {v6, v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_12

    invoke-static {v4, v3, v11, v12, v11}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_9

    :cond_12
    const/4 v3, 0x0

    .line 167
    :goto_9
    const-string v4, "credits"

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_18

    .line 169
    const-string v11, "cast"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    if-eqz v11, :cond_14

    .line 171
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/List;

    move-object/from16 v24, v15

    .line 172
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v15

    move-object/from16 v25, v1

    const/16 v1, 0xa

    invoke-static {v15, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    move/from16 v15, v18

    :goto_a
    if-ge v15, v1, :cond_13

    move/from16 v26, v1

    .line 173
    invoke-virtual {v11, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    move/from16 v1, v26

    goto :goto_a

    .line 175
    :cond_13
    move-object v1, v12

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    move-object/from16 v26, v12

    check-cast v26, Ljava/lang/Iterable;

    move-object/from16 v27, p1

    check-cast v27, Ljava/lang/CharSequence;

    const/16 v33, 0x3e

    const/16 v34, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-static/range {v26 .. v34}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_b

    :cond_14
    move-object/from16 v25, v1

    move-object/from16 v24, v15

    :cond_15
    const/4 v1, 0x0

    .line 177
    :goto_b
    const-string v11, "crew"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    if-eqz v11, :cond_17

    .line 179
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v12

    move/from16 v13, v18

    :goto_c
    if-ge v13, v12, :cond_17

    .line 180
    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    move-object/from16 p1, v1

    .line 181
    const-string v1, "job"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v26, v4

    const-string v4, "Director"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 182
    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    move-object/from16 v1, p1

    goto :goto_e

    :cond_16
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p1

    move-object/from16 v4, v26

    goto :goto_c

    :cond_17
    move-object/from16 p1, v1

    move-object/from16 v26, v4

    move-object/from16 v1, p1

    goto :goto_d

    :cond_18
    move-object/from16 v25, v1

    move-object/from16 v26, v4

    move-object/from16 v24, v15

    const/4 v1, 0x0

    :goto_d
    const/4 v4, 0x0

    .line 191
    :goto_e
    const-string/jumbo v5, "videos"

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_19

    const-string/jumbo v11, "results"

    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    goto :goto_f

    :cond_19
    const/4 v5, 0x0

    :goto_f
    if-eqz v5, :cond_1f

    .line 193
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v11

    move/from16 v13, v18

    const/4 v12, 0x0

    :goto_10
    if-ge v13, v11, :cond_1e

    .line 194
    invoke-virtual {v5, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    move-object/from16 p1, v5

    .line 195
    const-string/jumbo v5, "site"

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move/from16 v18, v11

    const-string v11, "YouTube"

    move-object/from16 v27, v12

    const/4 v12, 0x1

    invoke-static {v5, v11, v12}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1c

    .line 196
    const-string v5, "key"

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 197
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v5

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_1c

    .line 198
    const-string/jumbo v11, "type"

    invoke-virtual {v15, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 199
    const-string v15, "Trailer"

    invoke-static {v11, v15, v12}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    const-string v12, "https://www.youtube.com/watch?v="

    if-eqz v15, :cond_1a

    .line 200
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_12

    :cond_1a
    if-nez v27, :cond_1c

    .line 202
    const-string v15, "Teaser"

    move/from16 v28, v13

    const/4 v13, 0x1

    invoke-static {v11, v15, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    if-nez v15, :cond_1b

    const-string v15, "Clip"

    invoke-static {v11, v15, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_1d

    .line 203
    :cond_1b
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_11

    :cond_1c
    move/from16 v28, v13

    :cond_1d
    move-object/from16 v12, v27

    :goto_11
    add-int/lit8 v13, v28, 0x1

    move-object/from16 v5, p1

    move/from16 v11, v18

    goto :goto_10

    :cond_1e
    move-object/from16 p1, v5

    move-object/from16 v27, v12

    const/4 v5, 0x0

    :goto_12
    if-nez v5, :cond_20

    move-object/from16 v5, v27

    goto :goto_13

    :cond_1f
    move-object/from16 p1, v5

    const/4 v5, 0x0

    const/16 v27, 0x0

    .line 214
    :cond_20
    :goto_13
    iget-boolean v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$isMovie:Z

    if-nez v11, :cond_24

    .line 215
    const-string/jumbo v11, "seasons"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    if-eqz v11, :cond_24

    .line 217
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/List;

    .line 218
    new-instance v13, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;

    iget v15, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$tmdbId:I

    move-object/from16 v18, v6

    const/4 v6, 0x0

    invoke-direct {v13, v11, v12, v15, v6}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;-><init>(Lorg/json/JSONArray;Ljava/util/List;ILkotlin/coroutines/Continuation;)V

    check-cast v13, Lkotlin/jvm/functions/Function2;

    move-object v15, v0

    check-cast v15, Lkotlin/coroutines/Continuation;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$0:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$1:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$2:Ljava/lang/Object;

    iput-object v7, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$3:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$4:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$5:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$6:Ljava/lang/Object;

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$7:Ljava/lang/Object;

    iput-object v14, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$8:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$9:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$10:Ljava/lang/Object;

    iput-object v2, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$11:Ljava/lang/Object;

    iput-object v3, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$12:Ljava/lang/Object;

    iput-object v1, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$13:Ljava/lang/Object;

    iput-object v4, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$14:Ljava/lang/Object;

    invoke-static/range {v26 .. v26}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$15:Ljava/lang/Object;

    iput-object v5, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$16:Ljava/lang/Object;

    invoke-static/range {v27 .. v27}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$17:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$18:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$19:Ljava/lang/Object;

    iput-object v12, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$20:Ljava/lang/Object;

    const/4 v6, 0x1

    iput v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->label:I

    invoke-static {v13, v15}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v13, v25

    if-ne v6, v13, :cond_21

    goto/16 :goto_15

    :cond_21
    move-object v6, v3

    move-object/from16 v3, p1

    move-object/from16 p1, v12

    move-object v12, v1

    move-object v1, v5

    move-object v5, v6

    move-object v6, v9

    move-object v9, v10

    move-object/from16 v15, v24

    move-object v10, v8

    move-object v8, v14

    move-object v14, v7

    move-object v7, v2

    .line 229
    :goto_14
    move-object/from16 v2, p1

    check-cast v2, Ljava/util/Collection;

    move-object/from16 v17, v3

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    move-object/from16 v24, v11

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$0:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$1:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$2:Ljava/lang/Object;

    iput-object v14, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$3:Ljava/lang/Object;

    iput-object v6, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$4:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$5:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$6:Ljava/lang/Object;

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$7:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$8:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$9:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$10:Ljava/lang/Object;

    iput-object v7, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$11:Ljava/lang/Object;

    iput-object v5, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$12:Ljava/lang/Object;

    iput-object v12, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$13:Ljava/lang/Object;

    iput-object v4, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$14:Ljava/lang/Object;

    invoke-static/range {v26 .. v26}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$15:Ljava/lang/Object;

    iput-object v1, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$16:Ljava/lang/Object;

    invoke-static/range {v27 .. v27}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$17:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$18:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$19:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->L$20:Ljava/lang/Object;

    const/4 v11, 0x2

    iput v11, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->label:I

    invoke-static {v2, v3}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v13, :cond_22

    :goto_15
    return-object v13

    :cond_22
    move-object v11, v6

    :goto_16
    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    .line 230
    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_23

    .line 231
    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v2

    move-object/from16 v31, v1

    move-object/from16 v32, v2

    move-object/from16 v30, v4

    move-object/from16 v28, v5

    move-object/from16 v27, v7

    move-object/from16 v34, v8

    move-object/from16 v26, v9

    move-object v8, v10

    move-object v9, v11

    move-object/from16 v29, v12

    move-object/from16 v23, v14

    goto :goto_18

    :cond_23
    move-object/from16 v31, v1

    move-object/from16 v30, v4

    move-object/from16 v28, v5

    move-object/from16 v27, v7

    move-object/from16 v34, v8

    move-object/from16 v26, v9

    move-object v8, v10

    move-object v9, v11

    move-object/from16 v29, v12

    move-object/from16 v23, v14

    :goto_17
    const/16 v32, 0x0

    goto :goto_18

    :cond_24
    move-object/from16 v29, v1

    move-object/from16 v27, v2

    move-object/from16 v28, v3

    move-object/from16 v30, v4

    move-object/from16 v31, v5

    move-object/from16 v23, v7

    move-object/from16 v26, v10

    move-object/from16 v34, v14

    goto :goto_17

    .line 237
    :goto_18
    iget-boolean v1, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$isMovie:Z

    if-eqz v1, :cond_25

    move-object/from16 v22, v20

    goto :goto_19

    :cond_25
    const-string/jumbo v3, "series"

    move-object/from16 v22, v3

    :goto_19
    if-eqz v9, :cond_26

    .line 239
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://image.tmdb.org/t/p/w500"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v24, v1

    goto :goto_1a

    :cond_26
    const/16 v24, 0x0

    :goto_1a
    if-eqz v8, :cond_27

    .line 240
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://image.tmdb.org/t/p/original"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v25, v6

    goto :goto_1b

    :cond_27
    const/16 v25, 0x0

    .line 248
    :goto_1b
    iget v1, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->$tmdbId:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v33

    .line 236
    new-instance v21, Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;

    invoke-direct/range {v21 .. v34}, Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;Ljava/lang/String;)V

    return-object v21
.end method
