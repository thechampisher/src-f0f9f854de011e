.class final Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMediaHubVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMediaHubVodKt;->resolveMediaHubVodUrl(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityMediaHubVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1233:1\n1068#2:1234\n1068#2:1236\n1#3:1235\n*S KotlinDebug\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2\n*L\n1074#1:1234\n1179#1:1236\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2"
    f = "MainActivityMediaHubVod.kt"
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
        0x1
    }
    l = {
        0x42d,
        0x441
    }
    m = "invokeSuspend"
    n = {
        "tmdbId",
        "serverUrl",
        "formattedItemId",
        "tmdbId",
        "serverUrl",
        "formattedItemId",
        "v2Sources",
        "sortedV2Sources",
        "sourceItem",
        "candidateUrl"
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
        "L$6",
        "L$7"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $currentPlaybackStreamId:Ljava/lang/String;

.field final synthetic $onSourcesLoaded:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lcom/gunes/tv/MHubEngine$MHubSourceItem;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $vodItem:Lcom/gunes/tv/VodItem;

.field final synthetic $vodSource:Lcom/gunes/tv/VodSource;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodItem;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/MHubEngine$MHubSourceItem;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodItem:Lcom/gunes/tv/VodItem;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodSource:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$currentPlaybackStreamId:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$onSourcesLoaded:Lkotlin/jvm/functions/Function1;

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

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodItem:Lcom/gunes/tv/VodItem;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodSource:Lcom/gunes/tv/VodSource;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$currentPlaybackStreamId:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$onSourcesLoaded:Lkotlin/jvm/functions/Function1;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;-><init>(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32

    move-object/from16 v1, p0

    const-string/jumbo v2, "toString(...)"

    const-string v3, "3.1.0"

    const-string v4, "clientVersion"

    const-string v5, "AT"

    const-string/jumbo v6, "region"

    const-string v7, "de"

    const-string v8, "language"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1054
    iget v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->label:I

    const-string v10, ")"

    const-string v11, "1_1"

    const-string v12, "_"

    const-string/jumbo v13, "series"

    const-string v16, ""

    const-string v15, "MediaHubVod"

    const/4 v14, 0x1

    if-eqz v9, :cond_2

    if-eq v9, v14, :cond_1

    const/4 v14, 0x2

    if-ne v9, v14, :cond_0

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$7:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$6:Ljava/lang/Object;

    check-cast v9, Lcom/gunes/tv/MHubEngine$MHubSourceItem;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$5:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    iget-object v14, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$4:Ljava/lang/Object;

    check-cast v14, Ljava/util/List;

    move-object/from16 v18, v9

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$3:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    move-object/from16 v19, v9

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    move-object/from16 v20, v9

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$1:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    move-object/from16 v21, v9

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$0:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v22, v20

    move-object/from16 v20, v2

    move-object v2, v9

    move-object/from16 v9, v18

    move-object/from16 v18, v11

    move-object/from16 v11, v22

    move-object/from16 v24, v3

    move-object/from16 v26, v4

    move-object/from16 v25, v10

    move-object/from16 v22, v19

    move-object/from16 v3, p1

    move-object/from16 v19, v12

    move-object v12, v14

    move-object/from16 v14, v21

    move-object/from16 v21, v13

    goto/16 :goto_7

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v14, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$1:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    move-object/from16 v18, v9

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$0:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v19, v18

    move-object/from16 v18, v11

    move-object/from16 v11, v19

    move-object/from16 v20, v2

    move-object v2, v9

    move-object/from16 v19, v12

    move-object/from16 v21, v13

    move-object/from16 v9, p1

    goto/16 :goto_3

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1055
    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodItem:Lcom/gunes/tv/VodItem;

    invoke-virtual {v9}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/gunes/tv/VodStreamIdsKt;->parseMediaHubTmdbId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_3

    return-object v16

    .line 1056
    :cond_3
    sget-object v14, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    move-object/from16 v18, v11

    iget-object v11, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodSource:Lcom/gunes/tv/VodSource;

    invoke-virtual {v11}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v14, v11}, Lcom/gunes/tv/MediaHubClient;->normalizeEndpointUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 1059
    iget-object v11, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodItem:Lcom/gunes/tv/VodItem;

    invoke-virtual {v11}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 1060
    iget-object v11, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$currentPlaybackStreamId:Ljava/lang/String;

    invoke-static {v11}, Lcom/gunes/tv/VodStreamIdsKt;->extractEpisodeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_4

    move-object/from16 v11, v18

    .line 1061
    :cond_4
    move-object/from16 v19, v11

    check-cast v19, Ljava/lang/CharSequence;

    filled-new-array {v12}, [Ljava/lang/String;

    move-result-object v20

    const/16 v23, 0x6

    const/16 v24, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v19 .. v24}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v11

    move-object/from16 v19, v12

    const/4 v12, 0x0

    .line 1062
    invoke-static {v11, v12}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Ljava/lang/String;

    if-eqz v20, :cond_5

    invoke-static/range {v20 .. v20}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    if-eqz v12, :cond_5

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_0

    :cond_5
    const/4 v12, 0x1

    :goto_0
    move-object/from16 v20, v2

    const/4 v2, 0x1

    .line 1063
    invoke-static {v11, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_6

    invoke-static {v11}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_1

    :cond_6
    const/4 v2, 0x1

    .line 1064
    :goto_1
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v21, v13

    const-string v13, ":"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_7
    move-object/from16 v20, v2

    move-object/from16 v19, v12

    move-object/from16 v21, v13

    move-object v2, v9

    .line 1069
    :goto_2
    sget-object v11, Lcom/gunes/tv/MHubEngine;->INSTANCE:Lcom/gunes/tv/MHubEngine;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodItem:Lcom/gunes/tv/VodItem;

    invoke-virtual {v12}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v12

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$0:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$1:Ljava/lang/Object;

    move-object/from16 p1, v9

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$2:Ljava/lang/Object;

    const/4 v9, 0x1

    iput v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->label:I

    invoke-virtual {v11, v14, v12, v2, v13}, Lcom/gunes/tv/MHubEngine;->fetchVodSources(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v0, :cond_8

    goto/16 :goto_6

    :cond_8
    move-object v11, v2

    move-object/from16 v2, p1

    .line 1054
    :goto_3
    check-cast v9, Ljava/util/List;

    .line 1070
    move-object v12, v9

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_d

    .line 1071
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v12

    iget-object v13, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodItem:Lcom/gunes/tv/VodItem;

    invoke-virtual {v13}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v13

    move-object/from16 p1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v22, v9

    const-string v9, "mHub v2 \u00fczerinden "

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " kaynak bulundu ("

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1074
    move-object/from16 v9, v22

    check-cast v9, Ljava/lang/Iterable;

    .line 1234
    new-instance v2, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2$invokeSuspend$$inlined$sortedByDescending$1;

    invoke-direct {v2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2$invokeSuspend$$inlined$sortedByDescending$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v9, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    .line 1083
    iget-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$onSourcesLoaded:Lkotlin/jvm/functions/Function1;

    if-eqz v9, :cond_9

    invoke-interface {v9, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1085
    :cond_9
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move-object v12, v2

    move-object/from16 v2, p1

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_e

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/gunes/tv/MHubEngine$MHubSourceItem;

    move-object/from16 p1, v11

    .line 1086
    invoke-virtual {v13}, Lcom/gunes/tv/MHubEngine$MHubSourceItem;->getUrl()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v23, v12

    .line 1087
    invoke-virtual {v13}, Lcom/gunes/tv/MHubEngine$MHubSourceItem;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v13}, Lcom/gunes/tv/MHubEngine$MHubSourceItem;->getQuality()Ljava/lang/String;

    move-result-object v24

    move-object/from16 v25, v10

    if-nez v24, :cond_a

    move-object/from16 v10, v16

    goto :goto_5

    :cond_a
    move-object/from16 v10, v24

    :goto_5
    move-object/from16 v24, v3

    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v26, v4

    const-string v4, "mHub v2 kaynak deneniyor: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ") -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v15, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1089
    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$0:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$1:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$2:Ljava/lang/Object;

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$3:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$4:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$5:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$6:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->L$7:Ljava/lang/Object;

    const/4 v4, 0x2

    iput v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->label:I

    invoke-static {v14, v13, v3}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->resolveSingleMHubSource(Ljava/lang/String;Lcom/gunes/tv/MHubEngine$MHubSourceItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_b

    :goto_6
    return-object v0

    :cond_b
    move-object/from16 v11, p1

    move-object/from16 v12, v23

    .line 1054
    :goto_7
    check-cast v3, Ljava/lang/String;

    .line 1090
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_c

    return-object v3

    :cond_c
    move-object/from16 v3, v24

    move-object/from16 v10, v25

    move-object/from16 v4, v26

    goto/16 :goto_4

    :cond_d
    move-object/from16 p1, v2

    :cond_e
    move-object/from16 v24, v3

    move-object/from16 v26, v4

    move-object/from16 v25, v10

    .line 1097
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/mediahubmx-source.json"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1098
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/mediahubmx-resolve.json"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x7

    const/4 v9, 0x0

    const/4 v12, 0x0

    .line 1099
    invoke-static {v12, v9, v12, v4, v9}, Lcom/gunes/tv/KoolResolverKt;->getMediaHubAuthSignature$default(ZLokhttp3/OkHttpClient;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1102
    :try_start_0
    invoke-static {v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    .line 1103
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 1104
    const-string/jumbo v12, "tmdb_id"

    const-string/jumbo v13, "tmdb"

    if-eqz v10, :cond_f

    .line 1105
    :try_start_1
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v11, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1106
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v11, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_8

    .line 1108
    :cond_f
    invoke-virtual {v11, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1109
    invoke-virtual {v11, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1112
    :goto_8
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget-object v10, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodItem:Lcom/gunes/tv/VodItem;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$currentPlaybackStreamId:Ljava/lang/String;

    .line 1113
    invoke-virtual {v2, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1114
    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1115
    const-string v13, "adult"

    const/4 v14, 0x0

    invoke-virtual {v2, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-object/from16 v14, v24

    move-object/from16 v13, v26

    .line 1116
    invoke-virtual {v2, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1117
    const-string v9, "ids"

    invoke-virtual {v2, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1118
    const-string v9, "name"

    invoke-virtual {v10}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1120
    invoke-virtual {v10}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v11, v21

    invoke-static {v9, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move/from16 v21, v9

    const-string/jumbo v9, "type"

    if-eqz v21, :cond_13

    .line 1121
    :try_start_2
    invoke-virtual {v2, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1122
    invoke-static {v12}, Lcom/gunes/tv/VodStreamIdsKt;->extractEpisodeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_10

    move-object/from16 v11, v18

    goto :goto_9

    :cond_10
    move-object v11, v9

    .line 1123
    :goto_9
    move-object/from16 v26, v11

    check-cast v26, Ljava/lang/CharSequence;

    filled-new-array/range {v19 .. v19}, [Ljava/lang/String;

    move-result-object v27

    const/16 v30, 0x6

    const/16 v31, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    invoke-static/range {v26 .. v31}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v9

    const/4 v12, 0x0

    .line 1124
    invoke-static {v9, v12}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    if-eqz v10, :cond_11

    invoke-static {v10}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_11

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_a

    :cond_11
    const/4 v10, 0x1

    :goto_a
    const/4 v11, 0x1

    .line 1125
    invoke-static {v9, v11}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-eqz v9, :cond_12

    invoke-static {v9}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    if-eqz v9, :cond_12

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_b

    :cond_12
    move v9, v11

    .line 1126
    :goto_b
    const-string v11, "episode"

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v17, v3

    .line 1127
    const-string/jumbo v3, "season"

    invoke-virtual {v12, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1128
    const-string v3, "episode"

    invoke-virtual {v12, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1129
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1126
    invoke-virtual {v2, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_d

    :cond_13
    move-object/from16 v17, v3

    .line 1131
    const-string v3, "movie"

    invoke-virtual {v2, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1133
    invoke-virtual {v10}, Lcom/gunes/tv/VodItem;->getYear()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_15

    move-object v9, v3

    check-cast v9, Ljava/lang/CharSequence;

    new-instance v10, Lkotlin/text/Regex;

    const-string v11, "\\d{4}-\\d{2}-\\d{2}"

    invoke-direct {v10, v11}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_14

    goto :goto_c

    :cond_14
    const/4 v3, 0x0

    :goto_c
    if-eqz v3, :cond_15

    .line 1134
    const-string/jumbo v9, "releaseDate"

    invoke-virtual {v2, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1139
    :cond_15
    :goto_d
    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    .line 1140
    invoke-virtual {v3, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 1141
    sget-object v3, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v9, v20

    invoke-static {v2, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getJSON_MEDIA_TYPE$p()Lokhttp3/MediaType;

    move-result-object v10

    invoke-virtual {v3, v2, v10}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v2

    invoke-virtual {v0, v2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 1142
    const-string v2, "User-Agent"

    const-string v3, "okhttp/4.11.0"

    invoke-virtual {v0, v2, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 1144
    move-object v2, v4

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_17

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_e

    .line 1145
    :cond_16
    const-string v2, "mediahubmx-signature"

    invoke-virtual {v0, v2, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 1148
    :cond_17
    :goto_e
    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getMediaHubHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v2

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v2, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 1149
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v2

    if-nez v2, :cond_18

    .line 1150
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Source iste\u011fi ba\u015far\u0131s\u0131z: HTTP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1151
    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    return-object v16

    .line 1155
    :cond_18
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_19
    const/4 v0, 0x0

    :goto_f
    if-nez v0, :cond_1a

    move-object/from16 v0, v16

    .line 1156
    :cond_1a
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_27

    const-string/jumbo v2, "{\"error\""

    const/4 v3, 0x2

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-static {v0, v2, v12, v3, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    goto/16 :goto_18

    .line 1161
    :cond_1b
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1162
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 1163
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const/4 v12, 0x0

    :goto_10
    const-string/jumbo v10, "url"

    if-ge v12, v3, :cond_1e

    .line 1164
    :try_start_3
    invoke-virtual {v2, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_1c

    goto :goto_11

    .line 1165
    :cond_1c
    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1166
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_1d

    .line 1167
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1d
    :goto_11
    add-int/lit8 v12, v12, 0x1

    goto :goto_10

    .line 1171
    :cond_1e
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 1172
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2;->$vodItem:Lcom/gunes/tv/VodItem;

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Hi\u00e7 kaynak URL\'si bulunamad\u0131 ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v0, v25

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v16

    .line 1176
    :cond_1f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " adet kaynak adresi al\u0131nd\u0131, \u00e7\u00f6z\u00fcmleniyor..."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1179
    check-cast v0, Ljava/lang/Iterable;

    .line 1236
    new-instance v2, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2$invokeSuspend$$inlined$sortedByDescending$2;

    invoke-direct {v2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2$invokeSuspend$$inlined$sortedByDescending$2;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 1190
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 1191
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1192
    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1193
    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1194
    invoke-virtual {v0, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1195
    invoke-virtual {v0, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1198
    new-instance v11, Lokhttp3/Request$Builder;

    invoke-direct {v11}, Lokhttp3/Request$Builder;-><init>()V

    move-object/from16 v12, v17

    .line 1199
    invoke-virtual {v11, v12}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v11

    move-object/from16 v17, v0

    .line 1200
    sget-object v0, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-virtual/range {v17 .. v17}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v17, v2

    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getJSON_MEDIA_TYPE$p()Lokhttp3/MediaType;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v0

    invoke-virtual {v11, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 1201
    const-string v1, "User-Agent"

    const-string v2, "okhttp/4.11.0"

    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 1203
    move-object v1, v4

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_21

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_20

    goto :goto_13

    .line 1204
    :cond_20
    const-string v1, "mediahubmx-signature"

    invoke-virtual {v0, v1, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 1208
    :cond_21
    :goto_13
    :try_start_4
    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getMediaHubResolveHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v1

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 1209
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v1

    if-nez v1, :cond_22

    .line 1210
    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    :goto_14
    move-object/from16 v1, p0

    :goto_15
    move-object/from16 v2, v17

    move-object/from16 v17, v12

    goto :goto_12

    .line 1214
    :cond_22
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    :cond_23
    const/4 v0, 0x0

    :goto_16
    if-nez v0, :cond_24

    move-object/from16 v0, v16

    .line 1215
    :cond_24
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    .line 1217
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1218
    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1219
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    const-string v1, "http"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    move-object/from16 p1, v4

    const/4 v2, 0x2

    const/4 v4, 0x0

    const/4 v11, 0x0

    :try_start_5
    invoke-static {v0, v1, v4, v2, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 1220
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MediaHub ak\u0131\u015f URL\'si ba\u015far\u0131yla \u00e7\u00f6z\u00fcld\u00fc: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    goto :goto_17

    :cond_25
    const/4 v11, 0x0

    goto :goto_14

    :catch_1
    move-exception v0

    move-object/from16 p1, v4

    const/4 v4, 0x0

    const/4 v11, 0x0

    .line 1224
    :goto_17
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Aday URL \u00e7\u00f6z\u00fcmlenemedi ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_26
    move-object/from16 v1, p0

    move-object/from16 v4, p1

    goto/16 :goto_15

    .line 1157
    :cond_27
    :goto_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Source hatas\u0131: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    return-object v16

    :catch_2
    move-exception v0

    .line 1228
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "resolveMediaHubVodUrl hatas\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v15, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_28
    return-object v16
.end method
