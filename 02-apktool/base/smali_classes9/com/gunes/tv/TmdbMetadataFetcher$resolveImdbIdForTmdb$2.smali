.class final Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TmdbMetadataFetcher.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/TmdbMetadataFetcher;->resolveImdbIdForTmdb(IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nTmdbMetadataFetcher.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TmdbMetadataFetcher.kt\ncom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,319:1\n1#2:320\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.TmdbMetadataFetcher$resolveImdbIdForTmdb$2"
    f = "TmdbMetadataFetcher.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $isMovie:Z

.field final synthetic $tmdbId:I

.field label:I


# direct methods
.method constructor <init>(ZILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->$isMovie:Z

    iput p2, p0, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->$tmdbId:I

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

    new-instance p1, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;

    iget-boolean v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->$isMovie:Z

    iget v1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->$tmdbId:I

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;-><init>(ZILkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    const-string v0, "/external_ids"

    const-string v1, "/"

    const-string v2, "https://api.themoviedb.org/3/"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 285
    iget v3, p0, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->label:I

    if-nez v3, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 287
    :try_start_0
    iget-boolean v3, p0, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->$isMovie:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "movie"

    const-string/jumbo v5, "tv"

    if-eqz v3, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_0
    move-object v3, v5

    .line 288
    :goto_0
    :try_start_1
    iget v6, p0, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->$tmdbId:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 289
    sget-object v6, Lcom/gunes/tv/TmdbMetadataFetcher;->INSTANCE:Lcom/gunes/tv/TmdbMetadataFetcher;

    invoke-static {v6, v3}, Lcom/gunes/tv/TmdbMetadataFetcher;->access$makeRequest(Lcom/gunes/tv/TmdbMetadataFetcher;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 290
    const-string v6, "imdb_id"

    if-eqz v3, :cond_1

    :try_start_2
    invoke-virtual {v3, v6, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_1

    :cond_1
    move-object v3, p1

    :goto_1
    if-eqz v3, :cond_2

    return-object v3

    .line 294
    :cond_2
    iget-boolean v3, p0, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->$isMovie:Z

    if-eqz v3, :cond_3

    move-object v4, v5

    .line 295
    :cond_3
    iget v3, p0, Lcom/gunes/tv/TmdbMetadataFetcher$resolveImdbIdForTmdb$2;->$tmdbId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 296
    sget-object v1, Lcom/gunes/tv/TmdbMetadataFetcher;->INSTANCE:Lcom/gunes/tv/TmdbMetadataFetcher;

    invoke-static {v1, v0}, Lcom/gunes/tv/TmdbMetadataFetcher;->access$makeRequest(Lcom/gunes/tv/TmdbMetadataFetcher;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 297
    invoke-virtual {v0, v6, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    if-nez v1, :cond_4

    return-object v0

    :catch_0
    :cond_4
    return-object p1

    .line 285
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
