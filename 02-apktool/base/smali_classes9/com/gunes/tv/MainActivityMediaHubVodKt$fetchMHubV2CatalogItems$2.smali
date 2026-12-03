.class final Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMediaHubVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMediaHubVodKt;->fetchMHubV2CatalogItems(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/MHubEngine$MHubAddonManifest;Ljava/lang/String;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nMainActivityMediaHubVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1233:1\n1761#2,3:1234\n*S KotlinDebug\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2\n*L\n195#1:1234,3\n*E\n"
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
    c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2"
    f = "MainActivityMediaHubVod.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0xe7,
        0xe8
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope",
        "catalogBaseUrl",
        "moviesJob",
        "seriesJob",
        "$this$coroutineScope",
        "catalogBaseUrl",
        "moviesJob",
        "seriesJob",
        "movies"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $addonBase:Ljava/lang/String;

.field final synthetic $baseTimestamp:J

.field final synthetic $manifest:Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MHubEngine$MHubAddonManifest;Ljava/lang/String;Lcom/gunes/tv/VodSource;JLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/VodSource;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$manifest:Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$addonBase:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$source:Lcom/gunes/tv/VodSource;

    iput-wide p4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$baseTimestamp:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$manifest:Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$addonBase:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$source:Lcom/gunes/tv/VodSource;

    iget-wide v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$baseTimestamp:J

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;-><init>(Lcom/gunes/tv/MHubEngine$MHubAddonManifest;Ljava/lang/String;Lcom/gunes/tv/VodSource;JLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$0:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 193
    iget v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->label:I

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v9, :cond_1

    if-ne v3, v8, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$4:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$3:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/Deferred;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$2:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/Deferred;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$3:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/Deferred;

    iget-object v4, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$2:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/Deferred;

    iget-object v5, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$1:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v4

    move-object/from16 v4, p1

    goto/16 :goto_2

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 195
    iget-object v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$manifest:Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    invoke-virtual {v3}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getCatalogs()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 1234
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_3

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_0

    .line 1235
    :cond_3
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/MHubEngine$MHubCatalog;

    .line 195
    invoke-virtual {v4}, Lcom/gunes/tv/MHubEngine$MHubCatalog;->getType()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "video"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v4}, Lcom/gunes/tv/MHubEngine$MHubCatalog;->getType()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "series"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 196
    :cond_5
    iget-object v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$addonBase:Ljava/lang/String;

    goto :goto_1

    .line 199
    :cond_6
    :goto_0
    const-string v3, "https://www.mhub.mx/tmdb"

    :goto_1
    move-object v11, v3

    .line 202
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mHub v2 katalog kayna\u011f\u0131: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MediaHubVod"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    new-instance v10, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2$moviesJob$1;

    iget-object v12, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$source:Lcom/gunes/tv/VodSource;

    iget-wide v13, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$baseTimestamp:J

    const/4 v15, 0x0

    invoke-direct/range {v10 .. v15}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2$moviesJob$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;JLkotlin/coroutines/Continuation;)V

    move-object v5, v10

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v4

    .line 218
    new-instance v10, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2$seriesJob$1;

    iget-object v12, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$source:Lcom/gunes/tv/VodSource;

    iget-wide v13, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->$baseTimestamp:J

    invoke-direct/range {v10 .. v15}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2$seriesJob$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;JLkotlin/coroutines/Continuation;)V

    move-object v5, v10

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v10, v4

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v3

    .line 231
    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$0:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$1:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$2:Ljava/lang/Object;

    iput-object v3, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$3:Ljava/lang/Object;

    iput v9, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->label:I

    invoke-interface {v10, v4}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_7

    goto :goto_3

    :cond_7
    move-object v5, v11

    .line 193
    :goto_2
    check-cast v4, Ljava/util/List;

    .line 232
    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$0:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$1:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$2:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$3:Ljava/lang/Object;

    iput-object v4, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->L$4:Ljava/lang/Object;

    iput v8, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2;->label:I

    invoke-interface {v3, v6}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_8

    :goto_3
    return-object v1

    :cond_8
    move-object v1, v4

    .line 193
    :goto_4
    check-cast v2, Ljava/util/List;

    .line 234
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 235
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v4, Ljava/util/Set;

    .line 237
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/VodItem;

    .line 238
    invoke-virtual {v5}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 240
    :cond_a
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/VodItem;

    .line 241
    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_c
    return-object v3
.end method
