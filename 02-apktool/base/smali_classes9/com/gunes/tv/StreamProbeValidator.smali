.class public final Lcom/gunes/tv/StreamProbeValidator;
.super Ljava/lang/Object;
.source "StreamProbeValidator.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/StreamProbeValidator$ValidationResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStreamProbeValidator.kt\nKotlin\n*S Kotlin\n*F\n+ 1 StreamProbeValidator.kt\ncom/gunes/tv/StreamProbeValidator\n+ 2 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,213:1\n216#2,2:214\n1#3:216\n*S KotlinDebug\n*F\n+ 1 StreamProbeValidator.kt\ncom/gunes/tv/StreamProbeValidator\n*L\n82#1:214,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0008\u0004\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001\u0014B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J,\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00052\u0014\u0008\u0002\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0011H\u0086@\u00a2\u0006\u0002\u0010\u0012J$\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00052\u0014\u0008\u0002\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0011R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0008\u001a\n \n*\u0004\u0018\u00010\t0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/gunes/tv/StreamProbeValidator;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "PRE_ROLL_AD_MAX_DURATION_SEC",
        "",
        "EXTINF_REGEX",
        "Ljava/util/regex/Pattern;",
        "kotlin.jvm.PlatformType",
        "probeClient",
        "Lokhttp3/OkHttpClient;",
        "probeStream",
        "Lcom/gunes/tv/StreamProbeValidator$ValidationResult;",
        "url",
        "headers",
        "",
        "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "probeStreamSync",
        "ValidationResult",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field private static final EXTINF_REGEX:Ljava/util/regex/Pattern;

.field public static final INSTANCE:Lcom/gunes/tv/StreamProbeValidator;

.field public static final PRE_ROLL_AD_MAX_DURATION_SEC:D = 180.0

.field private static final TAG:Ljava/lang/String; = "StreamProbeValidator"

.field private static final probeClient:Lokhttp3/OkHttpClient;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/gunes/tv/StreamProbeValidator;

    invoke-direct {v0}, Lcom/gunes/tv/StreamProbeValidator;-><init>()V

    sput-object v0, Lcom/gunes/tv/StreamProbeValidator;->INSTANCE:Lcom/gunes/tv/StreamProbeValidator;

    .line 36
    const-string v0, "#EXTINF:(\\d+(?:\\.\\d+)?)(?:,[^\\n]*)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/StreamProbeValidator;->EXTINF_REGEX:Ljava/util/regex/Pattern;

    .line 38
    sget-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v0}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 39
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 40
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 41
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 42
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->followSslRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/StreamProbeValidator;->probeClient:Lokhttp3/OkHttpClient;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/StreamProbeValidator;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic probeStream$default(Lcom/gunes/tv/StreamProbeValidator;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    .line 50
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    .line 48
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/StreamProbeValidator;->probeStream(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic probeStreamSync$default(Lcom/gunes/tv/StreamProbeValidator;Ljava/lang/String;Ljava/util/Map;ILjava/lang/Object;)Lcom/gunes/tv/StreamProbeValidator$ValidationResult;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 61
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    .line 59
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/StreamProbeValidator;->probeStreamSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final probeStream(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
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
            "Lcom/gunes/tv/StreamProbeValidator$ValidationResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 51
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/StreamProbeValidator$probeStream$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, Lcom/gunes/tv/StreamProbeValidator$probeStream$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final probeStreamSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/StreamProbeValidator$ValidationResult;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/StreamProbeValidator$ValidationResult;"
        }
    .end annotation

    move-object/from16 v0, p1

    const-string v1, "/"

    const-string v2, ".m3u8"

    const-string/jumbo v3, "url"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "headers"

    move-object/from16 v4, p2

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_25

    const-string v3, "http"

    const/4 v5, 0x1

    invoke-static {v0, v3, v5}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_14

    .line 67
    :cond_0
    sget-object v3, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    invoke-virtual {v3, v0}, Lcom/gunes/tv/FormatDetector;->normalizeStreamUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 68
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v6, "toLowerCase(...)"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    sget-object v7, Lcom/gunes/tv/UnifiedNetworkInterceptor;->INSTANCE:Lcom/gunes/tv/UnifiedNetworkInterceptor;

    invoke-virtual {v7, v3}, Lcom/gunes/tv/UnifiedNetworkInterceptor;->isAdOrPreviewMediaUrl(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 72
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    const-string v1, "Reklam veya \u00f6nizleme URL filtresi"

    invoke-direct {v0, v1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    return-object v0

    .line 76
    :cond_1
    sget-object v7, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    invoke-virtual {v7, v3}, Lcom/gunes/tv/FormatDetector;->isAudioOnlyStreamUrl(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 77
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    const-string v1, "Yaln\u0131zca ses ak\u0131\u015f\u0131 (Audio-only HLS elendi)"

    invoke-direct {v0, v1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    return-object v0

    .line 80
    :cond_2
    :try_start_0
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v7, p0

    check-cast v7, Lcom/gunes/tv/StreamProbeValidator;

    .line 81
    new-instance v7, Lokhttp3/Request$Builder;

    invoke-direct {v7}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v7, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 214
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    const-string v8, "Content-Length"

    if-eqz v7, :cond_4

    :try_start_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 83
    const-string v10, "Host"

    invoke-static {v9, v10, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_3

    invoke-static {v9, v8, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_3

    .line 84
    invoke-virtual {v0, v9, v7}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_0

    .line 88
    :cond_4
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    move-object v7, v2

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    invoke-static {v4, v7, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    const-string v7, ".mpd"

    if-nez v4, :cond_6

    :try_start_2
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    move-object v12, v7

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v4, v12, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 89
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const-string v12, "playlist"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v4, v12, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const-string v12, "master"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v4, v12, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const-string/jumbo v12, "stream.php"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v4, v12, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    :cond_5
    move v4, v9

    goto :goto_2

    :cond_6
    :goto_1
    move v4, v5

    :goto_2
    if-nez v4, :cond_7

    .line 92
    const-string v12, "Range"

    const-string v13, "bytes=0-8192"

    invoke-virtual {v0, v12, v13}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 95
    :cond_7
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 96
    sget-object v12, Lcom/gunes/tv/StreamProbeValidator;->probeClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v12, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    move-object v13, v12

    check-cast v13, Lokhttp3/Response;

    .line 97
    invoke-virtual {v13}, Lokhttp3/Response;->code()I

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    const/16 v14, 0x191

    .line 100
    const-string v15, "Upstream HTTP "

    if-eq v0, v14, :cond_23

    const/16 v14, 0x193

    if-eq v0, v14, :cond_23

    const/16 v14, 0x194

    if-eq v0, v14, :cond_23

    const/16 v14, 0x1f4

    if-lt v0, v14, :cond_8

    goto/16 :goto_10

    .line 104
    :cond_8
    :try_start_4
    invoke-virtual {v13}, Lokhttp3/Response;->isSuccessful()Z

    move-result v14

    if-nez v14, :cond_9

    const/16 v14, 0xce

    if-eq v0, v14, :cond_9

    .line 105
    new-instance v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ba\u015far\u0131s\u0131z"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;-><init>(Ljava/lang/String;)V

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    goto/16 :goto_11

    .line 108
    :cond_9
    const-string v0, "Content-Type"

    invoke-static {v13, v0, v11, v10, v11}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    const-string v14, ""

    if-nez v0, :cond_a

    move-object v0, v14

    :cond_a
    :try_start_5
    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    invoke-virtual {v13}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    move-object v5, v15

    check-cast v5, Ljava/lang/CharSequence;

    const-string/jumbo v6, "text/html"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    check-cast v0, Ljava/lang/CharSequence;

    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v0, v5, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 113
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    const-string v1, "HTML yan\u0131t\u0131 d\u00f6nd\u00fc (medya de\u011fil)"

    invoke-direct {v0, v1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    goto/16 :goto_11

    :cond_b
    const-wide/16 v5, 0x2000

    .line 117
    invoke-virtual {v13, v5, v6}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 118
    :try_start_6
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 216
    new-instance v5, Ljava/lang/String;

    .line 118
    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    :try_start_7
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    move-object v0, v14

    :cond_c
    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    .line 121
    move-object v0, v5

    check-cast v0, Ljava/lang/CharSequence;

    const-string v6, "#EXTM3U"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    const-string v6, "/hls/"

    if-nez v0, :cond_d

    :try_start_8
    move-object v0, v15

    check-cast v0, Ljava/lang/CharSequence;

    const-string v17, "mpegurl"

    move-object/from16 v18, v2

    move-object/from16 v2, v17

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 122
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    move-object/from16 v2, v18

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "master.txt"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 123
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "playlist.txt"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 126
    :cond_d
    move-object v0, v5

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "#EXT-X-STREAM-INF"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 127
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;

    .line 128
    sget-object v1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 129
    const-string v2, "HLS Master Playlist (#EXT-X-STREAM-INF)"

    .line 127
    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;-><init>(Lcom/gunes/tv/MediaSourceType;Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    goto/16 :goto_11

    .line 133
    :cond_e
    move-object v0, v5

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "#EXT-X-ENDLIST"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    .line 134
    move-object v2, v5

    check-cast v2, Ljava/lang/CharSequence;

    const-string v17, "#EXT-X-MEDIA-SEQUENCE"

    move/from16 p1, v0

    move-object/from16 v0, v17

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez p1, :cond_1c

    .line 138
    move-object v2, v5

    check-cast v2, Ljava/lang/CharSequence;

    const-string v16, "#EXTINF:"

    move/from16 p1, v0

    move-object/from16 v0, v16

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    if-eqz p1, :cond_f

    goto/16 :goto_9

    .line 170
    :cond_f
    move-object v0, v5

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "<MPD"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    move-object v0, v15

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "dash+xml"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v0, v7, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_8

    .line 185
    :cond_10
    invoke-static {v13, v8, v11, v10, v11}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    goto :goto_4

    :cond_11
    const-wide/16 v7, 0x0

    .line 186
    :goto_4
    const-string v0, "Content-Range"

    invoke-static {v13, v0, v11, v10, v11}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-nez v0, :cond_12

    goto :goto_5

    :cond_12
    move-object v14, v0

    .line 187
    :goto_5
    :try_start_9
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 188
    move-object v0, v14

    check-cast v0, Ljava/lang/CharSequence;

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {v14, v1, v11, v10, v11}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    goto :goto_6

    :cond_13
    move-object v0, v11

    .line 187
    :goto_6
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    :try_start_a
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 189
    :goto_7
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    move-object v0, v11

    :cond_14
    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_15

    .line 187
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    :cond_15
    if-nez v4, :cond_18

    .line 191
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string/jumbo v0, "video/"

    invoke-static {v15, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, ".mp4"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    check-cast v3, Ljava/lang/CharSequence;

    const-string v0, ".mkv"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v3, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    :cond_16
    const-wide/16 v0, 0x1

    cmp-long v0, v0, v7

    if-gtz v0, :cond_17

    const-wide/32 v0, 0x989681

    cmp-long v0, v7, v0

    if-gez v0, :cond_17

    .line 194
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    const-string v1, "K\u00fc\u00e7\u00fck video dosyas\u0131 / reklam (<10MB)"

    invoke-direct {v0, v1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    goto/16 :goto_11

    :cond_17
    const/high16 v0, 0x100000

    int-to-long v0, v0

    .line 196
    div-long/2addr v7, v0

    .line 197
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;

    .line 199
    sget-object v1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    .line 200
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Progresif Video ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " MB)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x409c200000000000L    # 1800.0

    .line 197
    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;-><init>(DLcom/gunes/tv/MediaSourceType;Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    goto/16 :goto_11

    .line 205
    :cond_18
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Indeterminate;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "200 OK al\u0131nd\u0131 (tip: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Indeterminate;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    goto/16 :goto_11

    .line 171
    :cond_19
    :goto_8
    check-cast v5, Ljava/lang/CharSequence;

    const-string/jumbo v0, "type=\"dynamic\""

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 172
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;

    .line 173
    sget-object v1, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    .line 174
    const-string v2, "DASH Dinamik Canl\u0131 Ak\u0131\u015f"

    .line 172
    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;-><init>(Lcom/gunes/tv/MediaSourceType;Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    goto/16 :goto_11

    .line 177
    :cond_1a
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;

    .line 179
    sget-object v1, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    .line 180
    const-string v2, "DASH Statik VOD"

    const-wide v3, 0x40ac200000000000L    # 3600.0

    .line 177
    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;-><init>(DLcom/gunes/tv/MediaSourceType;Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    goto/16 :goto_11

    .line 140
    :cond_1b
    :goto_9
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;

    .line 141
    sget-object v1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 142
    const-string v2, "Canl\u0131 TV (#EXTINF mevcut, ENDLIST yok)"

    .line 140
    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;-><init>(Lcom/gunes/tv/MediaSourceType;Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto/16 :goto_11

    .line 148
    :cond_1c
    :try_start_b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v13}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_1d
    move-object v0, v11

    :goto_a
    if-nez v0, :cond_1e

    goto :goto_b

    :cond_1e
    move-object v14, v0

    :goto_b
    invoke-static {v14}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    goto :goto_c

    :catchall_2
    move-exception v0

    :try_start_c
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_c
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_d

    :cond_1f
    move-object v5, v0

    :goto_d
    check-cast v5, Ljava/lang/String;

    .line 150
    sget-object v0, Lcom/gunes/tv/StreamProbeValidator;->EXTINF_REGEX:Ljava/util/regex/Pattern;

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v0, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-wide/16 v1, 0x0

    move-wide v3, v1

    .line 151
    :goto_e
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_21

    const/4 v5, 0x1

    .line 152
    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_20

    invoke-static {v6}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v6

    if-eqz v6, :cond_20

    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    goto :goto_f

    :cond_20
    move-wide v6, v1

    :goto_f
    add-double/2addr v3, v6

    goto :goto_e

    :cond_21
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpg-double v0, v0, v3

    if-gtz v0, :cond_22

    const-wide v0, 0x4066800000000000L    # 180.0

    cmpg-double v0, v3, v0

    if-gtz v0, :cond_22

    .line 157
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    double-to-int v1, v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "K\u0131sa video / reklam elendi ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "s < 3dk)"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    goto :goto_11

    :cond_22
    const/16 v0, 0x3c

    int-to-double v0, v0

    div-double v0, v3, v0

    double-to-int v0, v0

    .line 161
    new-instance v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;

    .line 163
    sget-object v2, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 164
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Dizi/Film VOD ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " dakika)"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 161
    invoke-direct {v1, v3, v4, v2, v0}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;-><init>(DLcom/gunes/tv/MediaSourceType;Ljava/lang/String;)V

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    goto :goto_11

    .line 101
    :cond_23
    :goto_10
    new-instance v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " reddedildi"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;-><init>(Ljava/lang/String;)V

    check-cast v1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 96
    :goto_11
    :try_start_d
    invoke-static {v12, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 80
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_12

    :catchall_3
    move-exception v0

    move-object v1, v0

    .line 96
    :try_start_e
    throw v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :catchall_4
    move-exception v0

    :try_start_f
    invoke-static {v12, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    :catchall_5
    move-exception v0

    .line 80
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 207
    :goto_12
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_24

    goto :goto_13

    .line 208
    :cond_24
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Probe istisnas\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "StreamProbeValidator"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Indeterminate;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "A\u011f hatas\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Indeterminate;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    .line 207
    :goto_13
    check-cast v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    return-object v0

    .line 64
    :cond_25
    :goto_14
    new-instance v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    const-string v1, "Ge\u00e7ersiz URL \u015femas\u0131"

    invoke-direct {v0, v1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    return-object v0
.end method
