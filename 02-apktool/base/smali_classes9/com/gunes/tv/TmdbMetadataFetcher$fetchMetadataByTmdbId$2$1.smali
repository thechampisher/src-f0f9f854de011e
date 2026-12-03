.class final Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TmdbMetadataFetcher.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1"
    f = "TmdbMetadataFetcher.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $fetchSeasonTasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlinx/coroutines/Deferred<",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbEpisode;",
            ">;>;>;>;"
        }
    .end annotation
.end field

.field final synthetic $seasonsArray:Lorg/json/JSONArray;

.field final synthetic $tmdbId:I

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lorg/json/JSONArray;Ljava/util/List;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljava/util/List<",
            "Lkotlinx/coroutines/Deferred<",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbEpisode;",
            ">;>;>;>;I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->$seasonsArray:Lorg/json/JSONArray;

    iput-object p2, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->$fetchSeasonTasks:Ljava/util/List;

    iput p3, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->$tmdbId:I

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

    new-instance v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;

    iget-object v1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->$seasonsArray:Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->$fetchSeasonTasks:Ljava/util/List;

    iget v3, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->$tmdbId:I

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;-><init>(Lorg/json/JSONArray;Ljava/util/List;ILkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget-object v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->L$0:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 218
    iget v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 219
    iget-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->$seasonsArray:Lorg/json/JSONArray;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    .line 220
    iget-object v2, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->$seasonsArray:Lorg/json/JSONArray;

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 221
    const-string/jumbo v3, "season_number"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_0

    .line 223
    iget-object v7, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->$fetchSeasonTasks:Ljava/util/List;

    new-instance v3, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1$1;

    iget v4, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1;->$tmdbId:I

    const/4 v5, 0x0

    invoke-direct {v3, v4, v2, v5}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1$1;-><init>(IILkotlin/coroutines/Continuation;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 228
    :cond_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 218
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
