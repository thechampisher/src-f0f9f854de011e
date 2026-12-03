.class final Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMediaHubVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMediaHubVodKt;->searchMHubVodOnline(Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/VodItem;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityMediaHubVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1233:1\n1761#2,3:1234\n*S KotlinDebug\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2\n*L\n379#1:1234,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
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
    c = "com.gunes.tv.MainActivityMediaHubVodKt$searchMHubVodOnline$2"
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
        0x2
    }
    l = {
        0x17a,
        0x19f,
        0x1a0
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope",
        "trimmed",
        "serverUrl",
        "$this$coroutineScope",
        "trimmed",
        "serverUrl",
        "v2VodPair",
        "catalogBaseUrl",
        "moviesJob",
        "seriesJob",
        "baseTimestamp",
        "$this$coroutineScope",
        "trimmed",
        "serverUrl",
        "v2VodPair",
        "catalogBaseUrl",
        "moviesJob",
        "seriesJob",
        "movies",
        "baseTimestamp"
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
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "J$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $query:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field J$0:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/VodSource;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->$query:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->$source:Lcom/gunes/tv/VodSource;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->$query:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-direct {v0, v1, v2, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$0:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 373
    iget v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->label:I

    const/4 v8, 0x3

    const/4 v4, 0x1

    const/4 v9, 0x2

    if-eqz v3, :cond_3

    if-eq v3, v4, :cond_2

    if-eq v3, v9, :cond_1

    if-ne v3, v8, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$7:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$6:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/Deferred;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$5:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/Deferred;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$4:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$3:Ljava/lang/Object;

    check-cast v2, Lkotlin/Pair;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_5

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-wide v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->J$0:J

    iget-object v5, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$6:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/Deferred;

    iget-object v6, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$5:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/Deferred;

    iget-object v7, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v9, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$3:Ljava/lang/Object;

    check-cast v9, Lkotlin/Pair;

    iget-object v10, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$2:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$1:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide v13, v3

    move-object/from16 v3, p1

    goto/16 :goto_3

    :cond_2
    iget-object v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$2:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v17, v3

    move-object v15, v4

    move-object/from16 v4, p1

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 374
    iget-object v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->$query:Ljava/lang/String;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 375
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v5, v9, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 377
    :cond_4
    sget-object v5, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    iget-object v6, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/gunes/tv/MediaHubClient;->normalizeEndpointUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 378
    sget-object v6, Lcom/gunes/tv/MHubEngine;->INSTANCE:Lcom/gunes/tv/MHubEngine;

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$0:Ljava/lang/Object;

    iput-object v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$2:Ljava/lang/Object;

    iput v4, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->label:I

    invoke-virtual {v6, v5, v7}, Lcom/gunes/tv/MHubEngine;->resolveVodAddonManifest(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_5

    goto/16 :goto_4

    :cond_5
    move-object v15, v3

    move-object/from16 v17, v5

    .line 373
    :goto_0
    move-object/from16 v18, v4

    check-cast v18, Lkotlin/Pair;

    if-eqz v18, :cond_9

    .line 379
    invoke-virtual/range {v18 .. v18}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    invoke-virtual {v3}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getCatalogs()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 1234
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_6

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_1

    .line 1235
    :cond_6
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/MHubEngine$MHubCatalog;

    .line 379
    invoke-virtual {v4}, Lcom/gunes/tv/MHubEngine$MHubCatalog;->getType()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "video"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    invoke-virtual {v4}, Lcom/gunes/tv/MHubEngine$MHubCatalog;->getType()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "series"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 380
    :cond_8
    invoke-virtual/range {v18 .. v18}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_2

    .line 382
    :cond_9
    :goto_1
    const-string v3, "https://www.mhub.mx/tmdb"

    :goto_2
    move-object v11, v3

    .line 385
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 387
    new-instance v10, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2$moviesJob$1;

    iget-object v12, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->$source:Lcom/gunes/tv/VodSource;

    const/16 v16, 0x0

    invoke-direct/range {v10 .. v16}, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2$moviesJob$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v5, v10

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v6

    .line 401
    new-instance v10, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2$seriesJob$1;

    iget-object v12, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-direct/range {v10 .. v16}, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2$seriesJob$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v5, v10

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v3, v6

    const/4 v6, 0x3

    move-object v4, v3

    const/4 v3, 0x0

    move-object v10, v4

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v5

    .line 415
    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$0:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$1:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$2:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$3:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$4:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$5:Ljava/lang/Object;

    iput-object v5, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$6:Ljava/lang/Object;

    iput-wide v13, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->J$0:J

    iput v9, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->label:I

    invoke-interface {v10, v3}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_a

    goto :goto_4

    :cond_a
    move-object v6, v10

    move-object v7, v11

    move-object v11, v15

    move-object/from16 v10, v17

    move-object/from16 v9, v18

    .line 373
    :goto_3
    check-cast v3, Ljava/util/List;

    .line 416
    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$0:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$1:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$2:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$3:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$4:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$5:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$6:Ljava/lang/Object;

    iput-object v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->L$7:Ljava/lang/Object;

    iput-wide v13, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->J$0:J

    iput v8, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$searchMHubVodOnline$2;->label:I

    invoke-interface {v5, v4}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_b

    :goto_4
    return-object v1

    :cond_b
    move-object v1, v3

    .line 373
    :goto_5
    check-cast v2, Ljava/util/List;

    .line 418
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 419
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v4, Ljava/util/Set;

    .line 420
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/VodItem;

    .line 421
    invoke-virtual {v5}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 423
    :cond_d
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/VodItem;

    .line 424
    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_f
    return-object v3
.end method
