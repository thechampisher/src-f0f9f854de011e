.class final Lcom/gunes/tv/FormatDetector$detectFormat$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "FormatDetector.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/FormatDetector;->detectFormat(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/MediaSourceType;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/MediaSourceType;",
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
    c = "com.gunes.tv.FormatDetector$detectFormat$2"
    f = "FormatDetector.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $url:Ljava/lang/String;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/FormatDetector$detectFormat$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$url:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$headers:Ljava/util/Map;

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

    new-instance p1, Lcom/gunes/tv/FormatDetector$detectFormat$2;

    iget-object v0, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$url:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$headers:Ljava/util/Map;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/FormatDetector$detectFormat$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/FormatDetector$detectFormat$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/MediaSourceType;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/FormatDetector$detectFormat$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/FormatDetector$detectFormat$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/FormatDetector$detectFormat$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    const-string v0, "FormatDetector"

    const-string/jumbo v1, "\u2705 Content-Type audio/video ailesi \u2192 PROGRESSIVE: "

    const-string/jumbo v2, "\u2705 Magic bytes ile tespit edildi: "

    const-string/jumbo v3, "\u2705 Content-Type ile tespit: "

    const-string/jumbo v4, "\u26a0\ufe0f Fallback URL tahmini: "

    const-string/jumbo v5, "\u26a1 H\u0131zl\u0131 URL tespiti (A\u011f atland\u0131): "

    const-string v6, "Format tespiti ba\u015flat\u0131ld\u0131: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 60
    iget v7, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->label:I

    if-nez v7, :cond_d

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 62
    :try_start_0
    iget-object p1, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$url:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    sget-object p1, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    iget-object v6, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$url:Ljava/lang/String;

    invoke-static {p1, v6}, Lcom/gunes/tv/FormatDetector;->access$quickGuessFromUrl(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object p1

    .line 66
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    if-eq p1, v6, :cond_0

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    .line 72
    :cond_0
    sget-object p1, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    iget-object v5, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$url:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$headers:Ljava/util/Map;

    invoke-static {p1, v5, v6}, Lcom/gunes/tv/FormatDetector;->access$getContentTypeViaGet(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/FormatDetector$GetProbeResult;

    move-result-object p1

    if-eqz p1, :cond_c

    .line 74
    invoke-virtual {p1}, Lcom/gunes/tv/FormatDetector$GetProbeResult;->getRawBytes()[B

    move-result-object v5

    .line 75
    invoke-virtual {p1}, Lcom/gunes/tv/FormatDetector$GetProbeResult;->getBodySnippet()Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v7, "toLowerCase(...)"

    const/4 v8, 0x0

    if-eqz v6, :cond_1

    :try_start_1
    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v6, v8

    :goto_0
    const/4 v9, 0x0

    if-eqz v5, :cond_3

    .line 78
    array-length v10, v5

    if-nez v10, :cond_2

    const/4 v10, 0x1

    goto :goto_1

    :cond_2
    move v10, v9

    :goto_1
    if-nez v10, :cond_3

    .line 79
    sget-object v10, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    invoke-static {v10, v5}, Lcom/gunes/tv/FormatDetector;->access$detectFromMagicBytes(Lcom/gunes/tv/FormatDetector;[B)Lcom/gunes/tv/MediaSourceType;

    move-result-object v5

    .line 80
    sget-object v10, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    if-eq v5, v10, :cond_3

    .line 81
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v5

    :cond_3
    const/4 v2, 0x2

    if-eqz v6, :cond_6

    .line 87
    const-string v5, "#extm3u"

    invoke-static {v6, v5, v9, v2, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 88
    const-string/jumbo p1, "\u2705 Snippet #EXTM3U \u2192 HLS"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 91
    :cond_4
    const-string v5, "<?xml"

    invoke-static {v6, v5, v9, v2, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "<mpd"

    invoke-static {v6, v5, v9, v2, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 92
    :cond_5
    const-string/jumbo p1, "\u2705 Snippet DASH \u2192 DASH"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 98
    :cond_6
    invoke-virtual {p1}, Lcom/gunes/tv/FormatDetector$GetProbeResult;->getContentType()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 100
    sget-object v5, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    invoke-static {v5, p1}, Lcom/gunes/tv/FormatDetector;->access$detectFromContentType(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object v5

    .line 101
    sget-object v10, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    if-eq v5, v10, :cond_7

    .line 102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v5

    .line 106
    :cond_7
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    const-string v5, "audio/"

    invoke-static {v3, v5, v9, v2, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    const-string/jumbo v5, "video/"

    invoke-static {v3, v5, v9, v2, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 108
    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    :cond_9
    if-eqz v6, :cond_c

    .line 113
    const-string p1, "<!doctype html"

    invoke-static {v6, p1, v9, v2, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "<html"

    invoke-static {v6, p1, v9, v2, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "<head"

    invoke-static {v6, p1, v9, v2, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "<body"

    invoke-static {v6, p1, v9, v2, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    check-cast v6, Ljava/lang/CharSequence;

    const-string p1, "<iframe"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v6, p1, v9, v2, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 114
    :cond_a
    sget-object p1, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    iget-object v1, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$url:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/gunes/tv/FormatDetector;->access$guessFromUrl(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object p1

    .line 115
    sget-object v1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    if-eq p1, v1, :cond_b

    sget-object v1, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    if-eq p1, v1, :cond_b

    return-object p1

    .line 118
    :cond_b
    const-string/jumbo p1, "\ud83d\udd17 HTML sayfas\u0131 tespit edildi \u2192 IFRAME modu"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 124
    :cond_c
    sget-object p1, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    iget-object v1, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$url:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/gunes/tv/FormatDetector;->access$guessFromUrl(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object p1

    .line 125
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 129
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Format tespiti ba\u015far\u0131s\u0131z: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", URL\'den tahmin yap\u0131l\u0131yor"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    sget-object p1, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    iget-object v0, p0, Lcom/gunes/tv/FormatDetector$detectFormat$2;->$url:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gunes/tv/FormatDetector;->access$guessFromUrl(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object p1

    return-object p1

    .line 60
    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
