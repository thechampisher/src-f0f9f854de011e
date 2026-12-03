.class final Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SubtitleManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager;->searchOnlineSubtitles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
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
    value = "SMAP\nSubtitleManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SubtitleManager.kt\ncom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,4385:1\n1#2:4386\n774#3:4387\n865#3,2:4388\n*S KotlinDebug\n*F\n+ 1 SubtitleManager.kt\ncom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1\n*L\n2995#1:4387\n2995#1:4388,2\n*E\n"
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
    c = "com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1"
    f = "SubtitleManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2
    }
    l = {
        0xb09,
        0xb40,
        0xb5a
    }
    m = "invokeSuspend"
    n = {
        "results",
        "cleanId",
        "numericImdb",
        "results",
        "cleanId",
        "cleanTmdbStr",
        "cleanTmdbInt",
        "results",
        "foundExactFromTmdb"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $apiKey:Ljava/lang/String;

.field final synthetic $callback:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $episodeNumber:Ljava/lang/Integer;

.field final synthetic $isSeries:Z

.field final synthetic $languages:Ljava/lang/String;

.field final synthetic $onIdDiscovered:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $query:Ljava/lang/String;

.field final synthetic $rawId:Ljava/lang/String;

.field final synthetic $seasonNumber:Ljava/lang/Integer;

.field final synthetic $token:Ljava/lang/String;

.field final synthetic $videoFps:Ljava/lang/Float;

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Float;ZLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/SubtitleManager;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            "Z",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$rawId:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    iput-object p6, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    iput-object p7, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    iput-boolean p9, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$isSeries:Z

    iput-object p10, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$query:Ljava/lang/String;

    iput-object p11, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$onIdDiscovered:Lkotlin/jvm/functions/Function1;

    iput-object p12, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$callback:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p13}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 14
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

    new-instance v0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$rawId:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    iget-object v6, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    iget-boolean v9, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$isSeries:Z

    iget-object v10, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$query:Ljava/lang/String;

    iget-object v11, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$onIdDiscovered:Lkotlin/jvm/functions/Function1;

    iget-object v12, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$callback:Lkotlin/jvm/functions/Function1;

    move-object/from16 v13, p2

    invoke-direct/range {v0 .. v13}, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Float;ZLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    const-string/jumbo v0, "tmdb_"

    const-string v2, "Smart TMDb bridge error for query \'"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 2802
    iget v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->label:I

    const-string v5, "SubtitleManager"

    const-string v7, "parent_imdb_id"

    const-string v8, "imdb_id"

    const-string v9, "TT"

    const-string/jumbo v11, "tt"

    const-string/jumbo v13, "tmdb_id"

    const-string v14, "parent_tmdb_id"

    const-string v15, "episode_number"

    const/16 v16, 0x30

    const-string/jumbo v10, "season_number"

    const-string v6, "languages"

    const/4 v12, 0x1

    if-eqz v4, :cond_3

    if-eq v4, v12, :cond_2

    const/4 v3, 0x2

    if-eq v4, v3, :cond_1

    const/4 v3, 0x3

    if-ne v4, v3, :cond_0

    iget v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->I$0:I

    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$0:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v21, v5

    move-object/from16 v19, v9

    move-object/from16 v20, v11

    move-object/from16 v5, p1

    move v9, v3

    move-object v3, v4

    const/4 v4, 0x0

    goto/16 :goto_a

    :catch_0
    move-exception v0

    move v9, v3

    move-object/from16 v21, v5

    goto/16 :goto_14

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_9

    move-object v4, v0

    move-object/from16 v19, v9

    move-object/from16 v20, v11

    move-object/from16 v0, p1

    goto/16 :goto_5

    :cond_2
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_9

    move-object v4, v0

    move-object/from16 v0, p1

    goto/16 :goto_1

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2803
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 2805
    :try_start_3
    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$rawId:Ljava/lang/String;

    check-cast v12, Ljava/lang/CharSequence;

    if-eqz v12, :cond_15

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_4

    goto/16 :goto_8

    .line 2806
    :cond_4
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v2, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$rawId:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/gunes/tv/SubtitleManager;->access$cleanMediaId(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v9

    const/4 v2, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x2

    .line 2807
    invoke-static {v0, v11, v9, v12, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 2809
    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v0, v11}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v9, v19

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v2, v9}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x1

    new-array v11, v9, [C

    const/16 v17, 0x0

    aput-char v16, v11, v17

    invoke-static {v2, v11}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v2

    .line 2810
    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    if-eqz v11, :cond_6

    .line 2811
    new-array v11, v9, [Lkotlin/Pair;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/16 v17, 0x0

    aput-object v9, v11, v17

    invoke-static {v11}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v9

    .line 2812
    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    if-eqz v11, :cond_5

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    if-eqz v11, :cond_5

    .line 2813
    invoke-interface {v9, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2814
    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v9, v10, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2815
    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v9, v15, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2817
    :cond_5
    invoke-interface {v9, v8, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2819
    :goto_0
    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v7, v9, v8, v11, v12}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v4, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2821
    :cond_6
    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v7, v0, v8, v9, v11}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesRest(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v4, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2824
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_14

    .line 2825
    sget-object v7, Lcom/gunes/tv/TmdbMetadataFetcher;->INSTANCE:Lcom/gunes/tv/TmdbMetadataFetcher;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$1:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$2:Ljava/lang/Object;

    const/4 v9, 0x1

    iput v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->label:I

    invoke-virtual {v7, v0, v8}, Lcom/gunes/tv/TmdbMetadataFetcher;->resolveTmdbIdForImdb(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_7

    goto/16 :goto_9

    .line 2802
    :cond_7
    :goto_1
    check-cast v0, Lkotlin/Pair;

    if-eqz v0, :cond_9

    .line 2827
    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 2828
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 2829
    iget-object v2, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v2, v0, v3, v7, v8}, Lcom/gunes/tv/SubtitleManager;->access$searchVdrkSubtitles(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v4, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2830
    iget-object v2, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    if-eqz v2, :cond_9

    const/4 v9, 0x1

    .line 2831
    new-array v2, v9, [Lkotlin/Pair;

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v17, 0x0

    aput-object v3, v2, v17

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    .line 2832
    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    if-eqz v3, :cond_8

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    if-eqz v3, :cond_8

    .line 2833
    invoke-interface {v2, v14, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2834
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2835
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v15, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 2837
    :cond_8
    invoke-interface {v2, v13, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2839
    :goto_2
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v0, v2, v3, v6, v7}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_9
    :goto_3
    move-object v2, v5

    goto/16 :goto_17

    :cond_a
    const/4 v9, 0x1

    .line 2845
    new-array v2, v9, [C

    const/16 v17, 0x0

    aput-char v16, v2, v17

    invoke-static {v0, v2}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v2

    .line 2847
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    move-object/from16 p1, v0

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    move-object/from16 v20, v11

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v9, v2, v12, v0, v11}, Lcom/gunes/tv/SubtitleManager;->access$searchVdrkSubtitles(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2850
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    if-eqz v0, :cond_f

    const/4 v9, 0x1

    .line 2851
    new-array v0, v9, [Lkotlin/Pair;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/16 v17, 0x0

    aput-object v9, v0, v17

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 2852
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    if-eqz v9, :cond_b

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    if-eqz v9, :cond_b

    .line 2853
    invoke-interface {v0, v14, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2854
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2855
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v15, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2856
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v13, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v9, v0, v11, v12, v13}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto/16 :goto_4

    .line 2857
    :cond_b
    iget-boolean v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$isSeries:Z

    if-eqz v9, :cond_d

    .line 2858
    invoke-interface {v0, v14, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2859
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v14, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v9, v0, v11, v12, v14}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2861
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v12, 0x2

    .line 2862
    new-array v0, v12, [Lkotlin/Pair;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/16 v17, 0x0

    aput-object v9, v0, v17

    invoke-static {v13, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/16 v18, 0x1

    aput-object v9, v0, v18

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 2863
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v13, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v9, v0, v11, v12, v13}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_4

    .line 2866
    :cond_d
    invoke-interface {v0, v13, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2867
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v13, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v9, v0, v11, v12, v13}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2869
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v12, 0x2

    .line 2870
    new-array v0, v12, [Lkotlin/Pair;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/16 v17, 0x0

    aput-object v9, v0, v17

    invoke-static {v14, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/16 v18, 0x1

    aput-object v9, v0, v18

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 2871
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v13, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v9, v0, v11, v12, v13}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_e
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 2877
    :cond_f
    :goto_4
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 2878
    invoke-static {v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 2879
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-lez v9, :cond_14

    .line 2880
    sget-object v9, Lcom/gunes/tv/TmdbMetadataFetcher;->INSTANCE:Lcom/gunes/tv/TmdbMetadataFetcher;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v11

    iget-boolean v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$isSeries:Z

    const/16 v18, 0x1

    xor-int/lit8 v12, v12, 0x1

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$0:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$1:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$2:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$3:Ljava/lang/Object;

    const/4 v2, 0x2

    iput v2, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->label:I

    invoke-virtual {v9, v11, v12, v13}, Lcom/gunes/tv/TmdbMetadataFetcher;->resolveImdbIdForTmdb(IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_10

    goto/16 :goto_9

    .line 2802
    :cond_10
    :goto_5
    check-cast v0, Ljava/lang/String;

    .line 2881
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_9

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_11

    goto/16 :goto_3

    .line 2882
    :cond_11
    move-object/from16 v11, v20

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v0, v11}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v9, v19

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v2, v9}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x1

    new-array v3, v9, [C

    const/16 v17, 0x0

    aput-char v16, v3, v17

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v2

    .line 2883
    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    if-eqz v3, :cond_13

    .line 2884
    new-array v3, v9, [Lkotlin/Pair;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/16 v17, 0x0

    aput-object v6, v3, v17

    invoke-static {v3}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v3

    .line 2885
    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    if-eqz v6, :cond_12

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    if-eqz v6, :cond_12

    .line 2886
    invoke-interface {v3, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2887
    iget-object v2, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v10, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2888
    iget-object v2, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v15, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 2890
    :cond_12
    invoke-interface {v3, v8, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2892
    :goto_6
    iget-object v2, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v2, v3, v6, v7, v8}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v4, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2894
    :cond_13
    iget-object v2, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v2, v0, v3, v6, v7}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesRest(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_3

    :cond_14
    :goto_7
    move-object/from16 p1, v4

    move-object v2, v5

    goto/16 :goto_16

    :cond_15
    :goto_8
    move-object/from16 v19, v9

    move-object/from16 v20, v11

    .line 2899
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$query:Ljava/lang/String;

    check-cast v9, Ljava/lang/CharSequence;

    if-eqz v9, :cond_14

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_9

    if-eqz v9, :cond_16

    goto :goto_7

    .line 2906
    :cond_16
    :try_start_4
    sget-object v9, Lcom/gunes/tv/TmdbMetadataFetcher;->INSTANCE:Lcom/gunes/tv/TmdbMetadataFetcher;

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$query:Ljava/lang/String;

    iget-boolean v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$isSeries:Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6

    const/16 v18, 0x1

    xor-int/lit8 v12, v12, 0x1

    move-object/from16 v21, v5

    :try_start_5
    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->L$0:Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    move-object/from16 p1, v4

    const/4 v4, 0x0

    :try_start_6
    iput v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->I$0:I

    const/4 v4, 0x3

    iput v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->label:I

    const/4 v4, 0x0

    invoke-virtual {v9, v11, v4, v12, v5}, Lcom/gunes/tv/TmdbMetadataFetcher;->fetchMetadataBySearch(Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    if-ne v5, v3, :cond_17

    :goto_9
    return-object v3

    :cond_17
    move-object/from16 v3, p1

    const/4 v9, 0x0

    .line 2802
    :goto_a
    :try_start_7
    check-cast v5, Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;

    if-eqz v5, :cond_25

    .line 2908
    invoke-virtual {v5}, Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;->getTmdbId()Ljava/lang/Integer;

    move-result-object v11
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    if-eqz v11, :cond_18

    :try_start_8
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    goto :goto_b

    :catch_1
    move-exception v0

    goto/16 :goto_12

    :cond_18
    move-object v11, v4

    .line 2909
    :goto_b
    :try_start_9
    invoke-virtual {v5}, Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;->getImdbId()Ljava/lang/String;

    move-result-object v5
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    if-nez v5, :cond_1a

    if-eqz v11, :cond_19

    .line 2910
    :try_start_a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    goto :goto_c

    :cond_19
    move-object v12, v4

    goto :goto_c

    :cond_1a
    move-object v12, v5

    .line 2912
    :goto_c
    :try_start_b
    move-object v0, v12

    check-cast v0, Ljava/lang/CharSequence;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    if-eqz v0, :cond_1c

    :try_start_c
    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_d

    .line 2913
    :cond_1b
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$onIdDiscovered:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_1c

    invoke-interface {v0, v12}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1

    .line 2917
    :cond_1c
    :goto_d
    :try_start_d
    move-object v0, v11

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1e

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_e

    .line 2918
    :cond_1d
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_3

    move/from16 p1, v9

    :try_start_e
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v0, v11, v4, v12, v9}, Lcom/gunes/tv/SubtitleManager;->access$searchVdrkSubtitles(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_f

    :cond_1e
    :goto_e
    move/from16 p1, v9

    .line 2922
    :goto_f
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    if-eqz v0, :cond_23

    if-eqz v5, :cond_20

    .line 2924
    move-object/from16 v11, v20

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v5, v11}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v9, v19

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v0, v9}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x1

    new-array v4, v9, [C

    const/16 v17, 0x0

    aput-char v16, v4, v17

    invoke-static {v0, v4}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v0

    .line 2925
    new-array v4, v9, [Lkotlin/Pair;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v4, v17

    invoke-static {v4}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v4

    .line 2926
    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    if-eqz v9, :cond_1f

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    if-eqz v9, :cond_1f

    .line 2927
    invoke-interface {v4, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2928
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2929
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v15, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    .line 2931
    :cond_1f
    invoke-interface {v4, v8, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2933
    :goto_10
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v0, v4, v7, v8, v9}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_11

    :cond_20
    if-eqz v11, :cond_23

    const/4 v9, 0x1

    .line 2935
    new-array v0, v9, [Lkotlin/Pair;

    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v17, 0x0

    aput-object v4, v0, v17

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 2936
    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    if-eqz v4, :cond_21

    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    if-eqz v4, :cond_21

    .line 2937
    invoke-interface {v0, v14, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2938
    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v10, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2939
    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v15, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_11

    .line 2940
    :cond_21
    iget-boolean v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$isSeries:Z

    if-eqz v4, :cond_22

    .line 2941
    invoke-interface {v0, v14, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2942
    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v4, v0, v7, v8, v9}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2943
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_23

    const/4 v12, 0x2

    .line 2944
    new-array v0, v12, [Lkotlin/Pair;

    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v17, 0x0

    aput-object v4, v0, v17

    invoke-static {v13, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v18, 0x1

    aput-object v4, v0, v18

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 2945
    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v4, v0, v7, v8, v9}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_11

    .line 2948
    :cond_22
    invoke-interface {v0, v13, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2949
    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v4, v0, v7, v8, v9}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2950
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_23

    const/4 v12, 0x2

    .line 2951
    new-array v0, v12, [Lkotlin/Pair;

    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v17, 0x0

    aput-object v4, v0, v17

    invoke-static {v14, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v18, 0x1

    aput-object v4, v0, v18

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 2952
    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v4, v0, v7, v8, v9}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_23
    :goto_11
    if-eqz v5, :cond_24

    .line 2959
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v0, v5, v4, v7, v8}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesRest(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2962
    :cond_24
    move-object v0, v3

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_2

    if-nez v0, :cond_26

    move-object v4, v3

    move-object/from16 v2, v21

    const/4 v9, 0x1

    goto :goto_15

    :catch_2
    move-exception v0

    move/from16 v9, p1

    goto :goto_12

    :cond_25
    move/from16 p1, v9

    :cond_26
    move/from16 v9, p1

    move-object v4, v3

    move-object/from16 v2, v21

    goto :goto_15

    :catch_3
    move-exception v0

    move/from16 p1, v9

    :goto_12
    move-object v4, v3

    goto :goto_14

    :catch_4
    move-exception v0

    move-object/from16 v4, p1

    goto :goto_13

    :catch_5
    move-exception v0

    move-object/from16 p1, v4

    goto :goto_13

    :catch_6
    move-exception v0

    move-object/from16 p1, v4

    move-object/from16 v21, v5

    :goto_13
    const/4 v9, 0x0

    .line 2967
    :goto_14
    :try_start_f
    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\': "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_7

    move-object/from16 v2, v21

    :try_start_10
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_15
    if-nez v9, :cond_2a

    .line 2972
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    if-eqz v0, :cond_29

    const/4 v12, 0x2

    .line 2973
    new-array v0, v12, [Lkotlin/Pair;

    const-string/jumbo v3, "query"

    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$query:Ljava/lang/String;

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v17, 0x0

    aput-object v3, v0, v17

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v6, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v18, 0x1

    aput-object v3, v0, v18

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 2974
    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    if-eqz v3, :cond_27

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2975
    :cond_27
    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    if-eqz v3, :cond_28

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v15, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2976
    :cond_28
    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$apiKey:Ljava/lang/String;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$token:Ljava/lang/String;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    invoke-static {v3, v0, v5, v6, v7}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2978
    :cond_29
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$query:Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$seasonNumber:Ljava/lang/Integer;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$episodeNumber:Ljava/lang/Integer;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$languages:Ljava/lang/String;

    invoke-static {v0, v3, v5, v6, v7}, Lcom/gunes/tv/SubtitleManager;->access$searchOpenSubtitlesRestByQuery(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_17

    :catch_7
    move-exception v0

    move-object/from16 v2, v21

    goto/16 :goto_1b

    :goto_16
    move-object/from16 v4, p1

    .line 2983
    :cond_2a
    :goto_17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 2984
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v3, Ljava/util/Set;

    .line 2985
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2b
    :goto_18
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_8

    const-string/jumbo v6, "toLowerCase(...)"

    const-string v7, "ROOT"

    if-eqz v5, :cond_2c

    :try_start_11
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    .line 2986
    invoke-virtual {v5}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getName()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v9, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "_"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2987
    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2b

    .line 2988
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    .line 2993
    :cond_2c
    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$query:Ljava/lang/String;

    if-eqz v3, :cond_2f

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v3, :cond_2f

    check-cast v3, Ljava/lang/CharSequence;

    .line 2994
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "\\s+"

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v9, 0x0

    invoke-virtual {v4, v3, v9}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_2f

    .line 2993
    check-cast v3, Ljava/lang/Iterable;

    .line 4387
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 4388
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2d
    :goto_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/String;

    .line 2995
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v12, 0x2

    if-le v7, v12, :cond_2d

    const-string/jumbo v7, "the"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2d

    .line 4388
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_19

    .line 4389
    :cond_2e
    check-cast v4, Ljava/util/List;

    goto :goto_1a

    .line 2996
    :cond_2f
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    .line 2998
    :goto_1a
    check-cast v0, Ljava/lang/Iterable;

    .line 2999
    new-instance v3, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$compareByDescending$1;

    invoke-direct {v3}, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$compareByDescending$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    .line 3000
    new-instance v5, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$1;

    invoke-direct {v5, v3}, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$1;-><init>(Ljava/util/Comparator;)V

    check-cast v5, Ljava/util/Comparator;

    .line 3001
    new-instance v3, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$2;

    invoke-direct {v3, v5, v4}, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$2;-><init>(Ljava/util/Comparator;Ljava/util/List;)V

    check-cast v3, Ljava/util/Comparator;

    .line 3007
    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$videoFps:Ljava/lang/Float;

    new-instance v5, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1;

    invoke-direct {v5, v3, v4}, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;Ljava/lang/Float;)V

    check-cast v5, Ljava/util/Comparator;

    .line 2998
    invoke-static {v0, v5}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 3016
    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$callback:Lkotlin/jvm/functions/Function1;

    invoke-interface {v3, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_8

    goto :goto_1c

    :catch_8
    move-exception v0

    goto :goto_1b

    :catch_9
    move-exception v0

    move-object v2, v5

    .line 3018
    :goto_1b
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "searchOnlineSubtitles error: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3019
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->$callback:Lkotlin/jvm/functions/Function1;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3021
    :goto_1c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
