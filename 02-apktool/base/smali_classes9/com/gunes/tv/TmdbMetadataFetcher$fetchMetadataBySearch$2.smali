.class final Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TmdbMetadataFetcher.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/TmdbMetadataFetcher;->fetchMetadataBySearch(Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.gunes.tv.TmdbMetadataFetcher$fetchMetadataBySearch$2"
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
        0x0
    }
    l = {
        0x85
    }
    m = "invokeSuspend"
    n = {
        "cleanTitle",
        "encodedTitle",
        "type",
        "yearParam",
        "searchUrl",
        "searchResponse",
        "results",
        "topResult",
        "tmdbId"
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
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $isMovie:Z

.field final synthetic $title:Ljava/lang/String;

.field final synthetic $year:Ljava/lang/String;

.field I$0:I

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
.method constructor <init>(Ljava/lang/String;ZLjava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$title:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$isMovie:Z

    iput-object p3, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$year:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;

    iget-object v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$title:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$isMovie:Z

    iget-object v2, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$year:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;-><init>(Ljava/lang/String;ZLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 100
    iget v1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$7:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$6:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONArray;

    iget-object v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$5:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 101
    iget-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$title:Ljava/lang/String;

    check-cast p1, Ljava/lang/CharSequence;

    .line 102
    new-instance v1, Lkotlin/text/Regex;

    const-string v3, "\\s*\\(.*?\\)\\s*"

    invoke-direct {v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v3, " "

    invoke-virtual {v1, p1, v3}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 103
    new-instance v1, Lkotlin/text/Regex;

    const-string v4, "\\s*\\[.*?\\]\\s*"

    invoke-direct {v1, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, v3}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 104
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 105
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    return-object v3

    .line 107
    :cond_2
    const-string v1, "UTF-8"

    invoke-static {p1, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 108
    iget-boolean v4, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$isMovie:Z

    if-eqz v4, :cond_3

    const-string v4, "movie"

    goto :goto_0

    :cond_3
    const-string/jumbo v4, "tv"

    .line 109
    :goto_0
    iget-object v5, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$year:Ljava/lang/String;

    if-eqz v5, :cond_5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 110
    iget-boolean v5, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$isMovie:Z

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$year:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "&year="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    iget-object v5, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$year:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "&first_air_date_year="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    .line 111
    :cond_5
    const-string v5, ""

    .line 114
    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "https://api.themoviedb.org/3/search/"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "?query="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "&language=tr-TR"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 115
    sget-object v10, Lcom/gunes/tv/TmdbMetadataFetcher;->INSTANCE:Lcom/gunes/tv/TmdbMetadataFetcher;

    invoke-static {v10, v6}, Lcom/gunes/tv/TmdbMetadataFetcher;->access$makeRequest(Lcom/gunes/tv/TmdbMetadataFetcher;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 116
    const-string/jumbo v11, "results"

    if-eqz v10, :cond_6

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    goto :goto_3

    :cond_6
    move-object v12, v3

    :goto_3
    if-eqz v12, :cond_7

    .line 119
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-nez v13, :cond_9

    :cond_7
    move-object v13, v5

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_9

    .line 120
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 121
    sget-object v7, Lcom/gunes/tv/TmdbMetadataFetcher;->INSTANCE:Lcom/gunes/tv/TmdbMetadataFetcher;

    invoke-static {v7, v6}, Lcom/gunes/tv/TmdbMetadataFetcher;->access$makeRequest(Lcom/gunes/tv/TmdbMetadataFetcher;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_8

    .line 122
    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    move-object v12, v7

    goto :goto_4

    :cond_8
    move-object v12, v3

    :cond_9
    :goto_4
    if-eqz v12, :cond_d

    .line 125
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-nez v7, :cond_a

    goto :goto_5

    :cond_a
    const/4 v7, 0x0

    .line 129
    invoke-virtual {v12, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 130
    const-string v8, "id"

    const/4 v9, -0x1

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    if-gtz v8, :cond_b

    return-object v3

    .line 133
    :cond_b
    sget-object v3, Lcom/gunes/tv/TmdbMetadataFetcher;->INSTANCE:Lcom/gunes/tv/TmdbMetadataFetcher;

    iget-boolean v9, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->$isMovie:Z

    move-object v11, p0

    check-cast v11, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$0:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$2:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$3:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$4:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$5:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$6:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->L$7:Ljava/lang/Object;

    iput v8, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->I$0:I

    iput v2, p0, Lcom/gunes/tv/TmdbMetadataFetcher$fetchMetadataBySearch$2;->label:I

    invoke-virtual {v3, v8, v9, v11}, Lcom/gunes/tv/TmdbMetadataFetcher;->fetchMetadataByTmdbId(IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_c

    return-object v0

    :cond_c
    return-object p1

    :cond_d
    :goto_5
    return-object v3
.end method
