.class public final Lcom/gunes/tv/FormatDetector;
.super Ljava/lang/Object;
.source "FormatDetector.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/FormatDetector$GetProbeResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFormatDetector.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FormatDetector.kt\ncom/gunes/tv/FormatDetector\n+ 2 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,693:1\n216#2,2:694\n216#2,2:696\n1761#3,3:698\n1761#3,3:701\n*S KotlinDebug\n*F\n+ 1 FormatDetector.kt\ncom/gunes/tv/FormatDetector\n*L\n38#1:694,2\n191#1:696,2\n598#1:698,3\n630#1:701,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0005\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001*B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J&\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000e2\u0014\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0011H\u0002J.\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00052\u0016\u0008\u0002\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0011H\u0087@\u00a2\u0006\u0002\u0010\u0015J\u000e\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0005J\u000e\u0010\u0017\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0005J(\u0010\u0018\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0014\u001a\u00020\u00052\u0014\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0011H\u0002J(\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u0014\u001a\u00020\u00052\u0014\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0011H\u0003J0\u0010\u001b\u001a\u0004\u0018\u00010\u001c2\u0006\u0010\u0014\u001a\u00020\u00052\u0014\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u00112\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u0010\u0010\u001f\u001a\u00020\u00132\u0006\u0010 \u001a\u00020\u0005H\u0002J\u0010\u0010!\u001a\u00020\u00132\u0006\u0010\"\u001a\u00020\u001cH\u0002J\u0010\u0010#\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0005H\u0002J\u0010\u0010$\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0005H\u0002J\u0010\u0010%\u001a\u00020&2\u0006\u0010\u0014\u001a\u00020\u0005H\u0002J\u0010\u0010\'\u001a\u00020&2\u0006\u0010\u0014\u001a\u00020\u0005H\u0002J\u000e\u0010(\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0005J\u000e\u0010)\u001a\u00020&2\u0006\u0010\u0014\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0006\u001a\u00020\u00078BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\n\u0010\u000b\u001a\u0004\u0008\u0008\u0010\tR\u000e\u0010\u000c\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006+"
    }
    d2 = {
        "Lcom/gunes/tv/FormatDetector;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "okHttpClient",
        "Lokhttp3/OkHttpClient;",
        "getOkHttpClient",
        "()Lokhttp3/OkHttpClient;",
        "okHttpClient$delegate",
        "Lkotlin/Lazy;",
        "DEFAULT_BROWSER_UA",
        "applyBrowserHeaders",
        "Lokhttp3/Request$Builder;",
        "builder",
        "headers",
        "",
        "detectFormat",
        "Lcom/gunes/tv/MediaSourceType;",
        "url",
        "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "guessFormatFromUrl",
        "guessFormatFromUrlStrict",
        "getContentType",
        "getContentTypeViaGet",
        "Lcom/gunes/tv/FormatDetector$GetProbeResult;",
        "readFirstBytes",
        "",
        "count",
        "",
        "detectFromContentType",
        "contentType",
        "detectFromMagicBytes",
        "bytes",
        "quickGuessFromUrl",
        "guessFromUrl",
        "isKnownMovieOrEmbedDomain",
        "",
        "isKnownStreamDomain",
        "normalizeStreamUrl",
        "isAudioOnlyStreamUrl",
        "GetProbeResult",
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

.field private static final DEFAULT_BROWSER_UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

.field public static final INSTANCE:Lcom/gunes/tv/FormatDetector;

.field private static final TAG:Ljava/lang/String; = "FormatDetector"

.field private static final okHttpClient$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$gZNXdH0ts3IpsvDm-zXKGbq-zm4()Lokhttp3/OkHttpClient;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/FormatDetector;->okHttpClient_delegate$lambda$0()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/FormatDetector;

    invoke-direct {v0}, Lcom/gunes/tv/FormatDetector;-><init>()V

    sput-object v0, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    .line 24
    new-instance v0, Lcom/gunes/tv/FormatDetector$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/gunes/tv/FormatDetector$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/FormatDetector;->okHttpClient$delegate:Lkotlin/Lazy;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/FormatDetector;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$detectFromContentType(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/gunes/tv/FormatDetector;->detectFromContentType(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$detectFromMagicBytes(Lcom/gunes/tv/FormatDetector;[B)Lcom/gunes/tv/MediaSourceType;
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/gunes/tv/FormatDetector;->detectFromMagicBytes([B)Lcom/gunes/tv/MediaSourceType;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContentTypeViaGet(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/FormatDetector$GetProbeResult;
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/FormatDetector;->getContentTypeViaGet(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/FormatDetector$GetProbeResult;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$guessFromUrl(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/gunes/tv/FormatDetector;->guessFromUrl(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$quickGuessFromUrl(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/gunes/tv/FormatDetector;->quickGuessFromUrl(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object p0

    return-object p0
.end method

.method private final applyBrowserHeaders(Lokhttp3/Request$Builder;Ljava/util/Map;)Lokhttp3/Request$Builder;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/Request$Builder;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lokhttp3/Request$Builder;"
        }
    .end annotation

    .line 35
    const-string v0, "User-Agent"

    if-eqz p2, :cond_0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_1

    :cond_0
    const-string v1, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    :cond_1
    invoke-virtual {p1, v0, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 36
    const-string v1, "Accept"

    if-eqz p2, :cond_2

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_3

    :cond_2
    const-string/jumbo v2, "text/html,application/xhtml+xml,application/xml;q=0.9,video/*,audio/*,*/*;q=0.8"

    :cond_3
    invoke-virtual {p1, v1, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 37
    const-string v2, "Accept-Language"

    if-eqz p2, :cond_4

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_5

    :cond_4
    const-string/jumbo v3, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7"

    :cond_5
    invoke-virtual {p1, v2, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    if-eqz p2, :cond_7

    .line 694
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_6
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v5, 0x1

    .line 39
    invoke-static {v4, v0, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_6

    .line 40
    invoke-static {v4, v1, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_6

    .line 41
    invoke-static {v4, v2, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_6

    .line 42
    invoke-virtual {p1, v4, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_0

    :cond_7
    return-object p1
.end method

.method public static synthetic detectFormat$default(Lcom/gunes/tv/FormatDetector;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const/4 p2, 0x0

    .line 59
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/FormatDetector;->detectFormat(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final detectFromContentType(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;
    .locals 2

    .line 263
    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, "mpegurl"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 264
    :cond_0
    const-string/jumbo v0, "vnd.apple.mpegurl"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 265
    :cond_1
    const-string/jumbo v0, "x-mpegURL"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 266
    :cond_2
    const-string v0, "application/m3u8"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 269
    :cond_3
    const-string v0, "application/dash+xml"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 270
    :cond_4
    const-string v0, "application/dash"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 273
    :cond_5
    const-string/jumbo v0, "video/mp4"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 274
    :cond_6
    const-string/jumbo v0, "video/x-matroska"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 275
    :cond_7
    const-string/jumbo v0, "video/avi"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 276
    :cond_8
    const-string/jumbo v0, "video/webm"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 277
    :cond_9
    const-string/jumbo v0, "video/x-flv"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 278
    :cond_a
    const-string/jumbo v0, "video/MP2T"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 279
    :cond_b
    const-string/jumbo v0, "video/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 282
    :cond_c
    const-string v0, "audio/aac"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 283
    :cond_d
    const-string v0, "audio/mpeg"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 284
    :cond_e
    const-string v0, "audio/mp3"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 285
    :cond_f
    const-string v0, "audio/ogg"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_10

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 286
    :cond_10
    const-string v0, "audio/opus"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 287
    :cond_11
    const-string v0, "audio/wav"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_12

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 288
    :cond_12
    const-string v0, "audio/x-wav"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_13

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 289
    :cond_13
    const-string v0, "audio/flac"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_14

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 290
    :cond_14
    const-string v0, "audio/mp4"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_15

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 291
    :cond_15
    const-string v0, "audio/x-m4a"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 293
    :cond_16
    const-string v0, "audio/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_17

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 295
    :cond_17
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    return-object p1
.end method

.method private final detectFromMagicBytes([B)Lcom/gunes/tv/MediaSourceType;
    .locals 7

    .line 303
    array-length v0, p1

    if-nez v0, :cond_0

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    :cond_0
    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p1

    .line 305
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->decodeToString$default([BIIZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 308
    const-string v1, "#EXTM3U"

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {p1, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 309
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 313
    :cond_1
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "toLowerCase(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 314
    const-string v6, "<!doctype html"

    invoke-static {v5, v6, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    const-string v6, "<html"

    invoke-static {v5, v6, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    const-string v6, "<head"

    invoke-static {v5, v6, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    const-string v6, "<body"

    invoke-static {v5, v6, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto/16 :goto_1

    .line 320
    :cond_2
    invoke-static {v1}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "<?xml"

    invoke-static {v5, v6, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    invoke-static {v1}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "<MPD"

    invoke-static {v1, v5, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_0

    .line 325
    :cond_3
    array-length v1, v0

    const/16 v5, 0x8

    const/4 v6, 0x4

    if-lt v1, v5, :cond_4

    .line 326
    aget-byte v1, v0, v6

    const/16 v5, 0x66

    if-ne v1, v5, :cond_4

    const/4 v1, 0x5

    .line 327
    aget-byte v1, v0, v1

    const/16 v5, 0x74

    if-ne v1, v5, :cond_4

    const/4 v1, 0x6

    .line 328
    aget-byte v1, v0, v1

    const/16 v5, 0x79

    if-ne v1, v5, :cond_4

    const/4 v1, 0x7

    .line 329
    aget-byte v1, v0, v1

    const/16 v5, 0x70

    if-ne v1, v5, :cond_4

    .line 332
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 337
    :cond_4
    aget-byte v1, v0, v2

    const/16 v5, 0x47

    if-ne v1, v5, :cond_5

    .line 338
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 342
    :cond_5
    array-length v1, v0

    const/4 v5, 0x3

    if-lt v1, v5, :cond_6

    const-string v1, "FLV"

    invoke-static {p1, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 343
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 347
    :cond_6
    array-length v1, v0

    if-lt v1, v6, :cond_7

    const-string v1, "OggS"

    invoke-static {p1, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 348
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 352
    :cond_7
    array-length v1, v0

    if-lt v1, v5, :cond_8

    const-string v1, "ID3"

    invoke-static {p1, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 353
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 357
    :cond_8
    array-length v1, v0

    if-lt v1, v3, :cond_9

    aget-byte v1, v0, v2

    const/4 v5, -0x1

    if-ne v1, v5, :cond_9

    const/4 v1, 0x1

    aget-byte v1, v0, v1

    const/16 v5, 0xe0

    and-int/2addr v1, v5

    if-ne v1, v5, :cond_9

    .line 358
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 362
    :cond_9
    array-length v1, v0

    if-lt v1, v6, :cond_a

    const-string v1, "fLaC"

    invoke-static {p1, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 363
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 367
    :cond_a
    array-length v0, v0

    if-lt v0, v6, :cond_b

    const-string v0, "RIFF"

    invoke-static {p1, v0, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 368
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 371
    :cond_b
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 321
    :cond_c
    :goto_0
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 315
    :cond_d
    :goto_1
    const-string p1, "FormatDetector"

    const-string/jumbo v0, "\u26a0\ufe0f Magic bytes HTML sayfas\u0131 tespit etti \u2192 IFRAME modu"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    return-object p1
.end method

.method private final getContentType(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 146
    const-string v0, "FormatDetector"

    .line 0
    const-string v1, "HEAD Response (code="

    const/4 v2, 0x0

    .line 147
    :try_start_0
    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    .line 148
    invoke-virtual {v3, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 149
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->head()Lokhttp3/Request$Builder;

    move-result-object p1

    .line 151
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/FormatDetector;->applyBrowserHeaders(Lokhttp3/Request$Builder;Ljava/util/Map;)Lokhttp3/Request$Builder;

    .line 153
    invoke-direct {p0}, Lcom/gunes/tv/FormatDetector;->getOkHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p2

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    .line 154
    const-string p2, "Content-Type"

    const/4 v3, 0x2

    invoke-static {p1, p2, v2, v3, v2}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 155
    invoke-virtual {p1}, Lokhttp3/Response;->isSuccessful()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result v3

    const/16 v4, 0x130

    if-ne v3, v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v3, 0x1

    .line 156
    :goto_1
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 158
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") - Content-Type: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_2

    return-object p2

    :cond_2
    return-object v2

    :catch_0
    move-exception p1

    .line 161
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "HEAD request ba\u015far\u0131s\u0131z: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method private final getContentTypeViaGet(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/FormatDetector$GetProbeResult;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/FormatDetector$GetProbeResult;"
        }
    .end annotation

    .line 177
    const-string v1, "FormatDetector"

    const/4 v2, 0x0

    .line 178
    :try_start_0
    invoke-direct {p0}, Lcom/gunes/tv/FormatDetector;->getOkHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 179
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x5

    invoke-virtual {v0, v4, v5, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 180
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x3

    invoke-virtual {v0, v4, v5, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 181
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    .line 183
    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    .line 184
    invoke-virtual {v3, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 185
    invoke-virtual {v3}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v3

    .line 186
    const-string v4, "Icy-MetaData"

    const-string v5, "1"

    invoke-virtual {v3, v4, v5}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 188
    invoke-direct {p0, v3, p2}, Lcom/gunes/tv/FormatDetector;->applyBrowserHeaders(Lokhttp3/Request$Builder;Ljava/util/Map;)Lokhttp3/Request$Builder;

    if-eqz p2, :cond_0

    .line 696
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 192
    invoke-virtual {v3, v5, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_0

    .line 195
    :cond_0
    invoke-virtual {v3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p2

    invoke-virtual {v0, p2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p2

    invoke-interface {p2}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p2

    .line 196
    const-string v0, "Content-Type"

    const/4 v3, 0x2

    invoke-static {p2, v0, v2, v3, v2}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 197
    const-string v4, "icy-name"

    invoke-static {p2, v4, v2, v3, v2}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 198
    const-string v5, "icy-genre"

    invoke-static {p2, v5, v2, v3, v2}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 199
    const-string v6, "icy-br"

    invoke-static {p2, v6, v2, v3, v2}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v6, 0x1000

    .line 203
    :try_start_1
    invoke-virtual {p2, v6, v7}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object v6

    invoke-virtual {v6}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move-object v6, v2

    :goto_1
    if-eqz v6, :cond_1

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 206
    :try_start_2
    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->decodeToString$default([BIIZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    :cond_1
    move-object v7, v2

    :goto_2
    if-eqz v6, :cond_3

    .line 210
    array-length v8, v6

    const/4 v9, 0x1

    if-nez v8, :cond_2

    move v8, v9

    goto :goto_3

    :cond_2
    const/4 v8, 0x0

    :goto_3
    if-nez v8, :cond_3

    if-eqz v7, :cond_3

    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_3

    const-string v10, "#EXTM3U"

    invoke-static {v8, v10, v9}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    if-ne v8, v9, :cond_3

    .line 212
    :try_start_3
    sget-object v8, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v8, p1, v6, v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putManifestOrResource(Ljava/lang/String;[BLjava/lang/String;)V

    .line 213
    array-length v8, v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "\u26a1 Manifest RAM cache\'e \u00f6nceden kaydedildi ("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " B): "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 217
    :catchall_0
    :cond_3
    :try_start_4
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->close()V

    .line 218
    :cond_4
    invoke-virtual {p2}, Lokhttp3/Response;->close()V

    if-nez v4, :cond_7

    if-nez v5, :cond_7

    if-eqz v3, :cond_5

    goto :goto_5

    :cond_5
    if-eqz v7, :cond_6

    const/16 p1, 0x1e

    .line 226
    invoke-static {v7, p1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_6
    move-object p1, v2

    :goto_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GET probe Content-Type: "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", body snippet: "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    new-instance p1, Lcom/gunes/tv/FormatDetector$GetProbeResult;

    invoke-direct {p1, v0, v7, v6}, Lcom/gunes/tv/FormatDetector$GetProbeResult;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    move-object v2, p1

    goto :goto_6

    .line 222
    :cond_7
    :goto_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo p2, "\ud83c\udfb5 Icy header\'lar bulundu \u2192 Radyo stream: icy-name="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", icy-br="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    new-instance p1, Lcom/gunes/tv/FormatDetector$GetProbeResult;

    if-nez v0, :cond_8

    const-string v0, "audio/mpeg"

    :cond_8
    invoke-direct {p1, v0, v7, v6}, Lcom/gunes/tv/FormatDetector$GetProbeResult;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    return-object p1

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 229
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "GET probe ba\u015far\u0131s\u0131z: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    return-object v2
.end method

.method private final getOkHttpClient()Lokhttp3/OkHttpClient;
    .locals 1

    .line 24
    sget-object v0, Lcom/gunes/tv/FormatDetector;->okHttpClient$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private final guessFromUrl(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;
    .locals 8

    .line 476
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 477
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    new-array v3, v0, [C

    const/4 v1, 0x0

    const/16 v4, 0x3f

    aput-char v4, v3, v1

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 480
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "[?&](?:extension|type|format)=([^&]+)"

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v4, v2, v1, v5, v6}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-interface {v4}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v4, v6

    :goto_0
    if-eqz v4, :cond_5

    .line 482
    new-array v0, v0, [C

    const/16 v7, 0x2f

    aput-char v7, v0, v1

    invoke-static {v4, v0}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v4, "mpeg2ts"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_1

    :sswitch_1
    const-string v4, "opus"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_1

    :sswitch_2
    const-string v4, "m3u8"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_1

    :sswitch_3
    const-string v4, "flac"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_1

    :sswitch_4
    const-string v4, "dash"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    :sswitch_5
    const-string/jumbo v4, "wav"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_1

    :sswitch_6
    const-string v4, "ogg"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_1

    :sswitch_7
    const-string v4, "mpd"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 484
    :cond_1
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 482
    :sswitch_8
    const-string v4, "mp4"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :sswitch_9
    const-string v4, "mp3"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :sswitch_a
    const-string v4, "mkv"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :sswitch_b
    const-string v4, "m4a"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :sswitch_c
    const-string v4, "hls"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 483
    :cond_2
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 482
    :sswitch_d
    const-string v4, "flv"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :sswitch_e
    const-string v4, "aac"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    .line 486
    :cond_3
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 482
    :sswitch_f
    const-string/jumbo v4, "ts"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :sswitch_10
    const-string v4, "mpegts"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 485
    :cond_4
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 491
    :cond_5
    :goto_1
    const-string v0, "dt-switch.akamaized.net"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, "dt-vod-beinsports.akamaized.net"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 492
    const-string v0, "akamaized.net"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string/jumbo v0, "switch=beinsports"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, "format=4"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto/16 :goto_6

    .line 498
    :cond_6
    const-string v0, ".m3u8"

    invoke-static {v3, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 499
    const-string v0, "master.txt"

    invoke-static {v3, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 500
    const-string v0, "playlist.txt"

    invoke-static {v3, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 501
    const-string v0, "index.txt"

    invoke-static {v3, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 502
    const-string v0, "manifest.txt"

    invoke-static {v3, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 503
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    const-string v4, "/hls/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const-string v4, ".txt"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto/16 :goto_5

    .line 505
    :cond_7
    const-string v4, "/get.php"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 506
    :cond_8
    const-string v4, "/player/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    const-string v4, ".php"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 507
    :cond_9
    const-string/jumbo v4, "stream.php"

    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v0, v7, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_28

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    goto/16 :goto_4

    .line 510
    :cond_a
    const-string v4, ".mpd"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 513
    :cond_b
    const-string v4, ".mp4"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 514
    :cond_c
    const-string v4, ".mkv"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 515
    :cond_d
    const-string v4, ".avi"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 516
    :cond_e
    const-string v4, ".webm"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 517
    :cond_f
    const-string v4, ".flv"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 518
    :cond_10
    const-string v4, ".ts"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 519
    :cond_11
    const-string v4, ".mov"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 522
    :cond_12
    const-string v4, ".aac"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 523
    :cond_13
    const-string v4, ".mp3"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 524
    :cond_14
    const-string v4, ".ogg"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 525
    :cond_15
    const-string v4, ".opus"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 526
    :cond_16
    const-string v4, ".wav"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 527
    :cond_17
    const-string v4, ".flac"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 528
    :cond_18
    const-string v4, ".m4a"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 529
    :cond_19
    const-string v4, ".wma"

    invoke-static {v3, v4, v1, v5, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 532
    :cond_1a
    const-string v3, "/shoutcast/"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 533
    :cond_1b
    const-string v3, "/icecast/"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 534
    :cond_1c
    const-string v3, "/stream"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 535
    :cond_1d
    const-string v3, "/radio"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 536
    :cond_1e
    const-string v3, "/play/"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 537
    :cond_1f
    const-string v3, "/listen"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 540
    :cond_20
    invoke-direct {p0, p1}, Lcom/gunes/tv/FormatDetector;->isKnownStreamDomain(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 543
    :cond_21
    const-string v0, "/sheila/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "/embed/sheila"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    goto/16 :goto_3

    .line 546
    :cond_22
    invoke-direct {p0, p1}, Lcom/gunes/tv/FormatDetector;->isKnownMovieOrEmbedDomain(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_23

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 549
    :cond_23
    const-string p1, "/embed"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 550
    const-string p1, "?embed="

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 551
    const-string p1, "/iframe"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 552
    const-string p1, "iframe.php"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 553
    const-string p1, "/video/embed/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 554
    const-string p1, "/watch/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 555
    const-string p1, "/film/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 556
    const-string p1, "/dizi/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 557
    const-string p1, "/movies/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 558
    const-string p1, "/series/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 559
    const-string p1, "/channel/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    const-string v0, ".html"

    if-eqz p1, :cond_24

    move-object p1, v0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 560
    :cond_24
    const-string p1, "/live/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v2, p1, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_2

    .line 563
    :cond_25
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 560
    :cond_26
    :goto_2
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 543
    :cond_27
    :goto_3
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 507
    :cond_28
    :goto_4
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 503
    :cond_29
    :goto_5
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 493
    :cond_2a
    :goto_6
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3fa6013c -> :sswitch_10
        0xe7f -> :sswitch_f
        0x17843 -> :sswitch_e
        0x18c70 -> :sswitch_d
        0x193ef -> :sswitch_c
        0x19fda -> :sswitch_b
        0x1a698 -> :sswitch_a
        0x1a6f0 -> :sswitch_9
        0x1a6f1 -> :sswitch_8
        0x1a721 -> :sswitch_7
        0x1ad8f -> :sswitch_6
        0x1caec -> :sswitch_5
        0x2eef92 -> :sswitch_4
        0x2fff68 -> :sswitch_3
        0x325a49 -> :sswitch_2
        0x34283f -> :sswitch_1
        0x4ae4e28c -> :sswitch_0
    .end sparse-switch
.end method

.method private final isKnownMovieOrEmbedDomain(Ljava/lang/String;)Z
    .locals 26

    .line 571
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 595
    const-string/jumbo v24, "smashystream"

    .line 596
    const-string v25, "autoembed"

    const-string v2, "hdfilmcehennemi"

    const-string v3, "filmmodu"

    const-string v4, "fullhdfilm"

    const-string v5, "hdfilmizle"

    const-string v6, "dizipal"

    const-string v7, "dizigom"

    const-string/jumbo v8, "sezonlukdizi"

    const-string/jumbo v9, "sinefy"

    const-string v10, "filmakinesi"

    const-string/jumbo v11, "webteizle"

    const-string v12, "diziroll"

    const-string v13, "dizibox"

    const-string v14, "dizioz"

    const-string/jumbo v15, "vidmoly"

    const-string/jumbo v16, "rapidrame"

    const-string v17, "doodstream"

    const-string/jumbo v18, "streamtape"

    const-string/jumbo v19, "streamwish"

    const-string v20, "filemoon"

    const-string/jumbo v21, "vidsrc"

    const-string/jumbo v22, "superembed"

    const-string v23, "2embed"

    filled-new-array/range {v2 .. v25}, [Ljava/lang/String;

    move-result-object v1

    .line 572
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 598
    check-cast v1, Ljava/lang/Iterable;

    .line 698
    instance-of v2, v1, Ljava/util/Collection;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return v3

    .line 699
    :cond_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 598
    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v4, v2, v3, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_2
    return v3
.end method

.method private final isKnownStreamDomain(Ljava/lang/String;)Z
    .locals 23

    .line 606
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 627
    const-string v21, "canliradyo"

    .line 628
    const-string v22, "dinle."

    const-string/jumbo v2, "radyotvonline.net"

    const-string/jumbo v3, "radyotvonline.com"

    const-string/jumbo v4, "shoutcast.com"

    const-string v5, "icecast."

    const-string/jumbo v6, "radyo."

    const-string/jumbo v7, "radio."

    const-string v8, "cast.my"

    const-string/jumbo v9, "streamserver."

    const-string v10, "live365.com"

    const-string/jumbo v11, "securenetsystems.net"

    const-string/jumbo v12, "radionomy.com"

    const-string/jumbo v13, "zeno.fm"

    const-string v14, "airtime.pro"

    const-string v15, "myradiostream.com"

    const-string/jumbo v16, "radiojar.com"

    const-string v17, "laut.fm"

    const-string/jumbo v18, "stream.laut.fm"

    const-string/jumbo v19, "radiot\u00fcrk"

    const-string/jumbo v20, "radiotuerk"

    filled-new-array/range {v2 .. v22}, [Ljava/lang/String;

    move-result-object v1

    .line 607
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 630
    check-cast v1, Ljava/lang/Iterable;

    .line 701
    instance-of v2, v1, Ljava/util/Collection;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return v3

    .line 702
    :cond_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 630
    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v4, v2, v3, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_2
    return v3
.end method

.method private static final okHttpClient_delegate$lambda$0()Lokhttp3/OkHttpClient;
    .locals 4

    .line 25
    sget-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v0}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0x8

    .line 26
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0x3

    .line 27
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 28
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method private final quickGuessFromUrl(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;
    .locals 10

    .line 385
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 388
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "[?&](?:extension|type|format)=([^&]+)"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    const/4 v2, 0x2

    const/4 v9, 0x0

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v1

    const/4 v4, 0x1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, v9

    .line 389
    :goto_0
    const-string v5, "FormatDetector"

    if-eqz v1, :cond_8

    .line 390
    new-array v6, v4, [C

    const/16 v7, 0x2f

    aput-char v7, v6, v0

    invoke-static {v1, v6}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v7, "mpeg2ts"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    goto/16 :goto_1

    :sswitch_1
    const-string v7, "opus"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    goto/16 :goto_1

    :sswitch_2
    const-string v7, "m3u8"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    goto/16 :goto_1

    :sswitch_3
    const-string v7, "flac"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    goto/16 :goto_1

    :sswitch_4
    const-string v7, "dash"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto/16 :goto_1

    :sswitch_5
    const-string/jumbo v7, "wav"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    goto/16 :goto_1

    :sswitch_6
    const-string v7, "ogg"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    goto/16 :goto_1

    :sswitch_7
    const-string v7, "mpd"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto/16 :goto_1

    .line 392
    :cond_1
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    goto/16 :goto_2

    .line 390
    :sswitch_8
    const-string v7, "mp4"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    goto/16 :goto_1

    :sswitch_9
    const-string v7, "mp3"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    goto/16 :goto_1

    :sswitch_a
    const-string v7, "mkv"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 395
    :cond_2
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_2

    .line 390
    :sswitch_b
    const-string v7, "m4a"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    goto :goto_1

    :sswitch_c
    const-string v7, "hls"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_1

    .line 391
    :cond_3
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    goto :goto_2

    .line 390
    :sswitch_d
    const-string v7, "flv"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_1

    .line 396
    :cond_4
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_2

    .line 390
    :sswitch_e
    const-string v7, "aac"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    goto :goto_1

    .line 397
    :cond_5
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_2

    .line 390
    :sswitch_f
    const-string/jumbo v7, "ts"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_1

    :sswitch_10
    const-string v7, "4"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_1

    .line 394
    :cond_6
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_2

    .line 390
    :sswitch_11
    const-string v7, "mpegts"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_1

    .line 393
    :cond_7
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_2

    .line 398
    :goto_1
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    .line 400
    :goto_2
    sget-object v7, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    if-eq v6, v7, :cond_8

    .line 401
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u26a1 Query param tespiti (extension="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "): "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v6

    .line 407
    :cond_8
    const-string v1, "dt-switch.akamaized.net"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    const-string v1, "dt-vod-beinsports.akamaized.net"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    .line 408
    const-string v1, "akamaized.net"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string/jumbo v1, "switch=beinsports"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    const-string v1, "format=4"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto/16 :goto_6

    .line 414
    :cond_9
    const-string v1, "m.php?v="

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "/m.php?"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "nm.php?v="

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "/nm.php?"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "dplayer"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, ".php"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    .line 415
    :cond_a
    const-string/jumbo v1, "stream.php"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "/api/stream.php"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    .line 416
    const-string v1, "/sheila/"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "/embed/sheila"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_5

    .line 422
    :cond_b
    new-array v4, v4, [C

    const/16 v1, 0x3f

    aput-char v1, v4, v0

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 425
    const-string v3, ".m3u8"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    .line 426
    const-string v3, "master.txt"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    .line 427
    const-string v3, "playlist.txt"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    .line 428
    const-string v3, "index.txt"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    .line 429
    const-string v3, "manifest.txt"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    .line 430
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "/hls/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v0, v2, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    const-string v3, ".txt"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    goto/16 :goto_3

    .line 433
    :cond_c
    const-string v3, ".mpd"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    goto/16 :goto_4

    .line 436
    :cond_d
    const-string v3, ".mp4"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto/16 :goto_4

    .line 437
    :cond_e
    const-string v3, ".mkv"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto/16 :goto_4

    .line 438
    :cond_f
    const-string v3, ".avi"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto/16 :goto_4

    .line 439
    :cond_10
    const-string v3, ".webm"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto/16 :goto_4

    .line 440
    :cond_11
    const-string v3, ".flv"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto/16 :goto_4

    .line 441
    :cond_12
    const-string v3, ".mov"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto/16 :goto_4

    .line 444
    :cond_13
    const-string v3, ".aac"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 445
    :cond_14
    const-string v3, ".mp3"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 446
    :cond_15
    const-string v3, ".ogg"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 447
    :cond_16
    const-string v3, ".opus"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 448
    :cond_17
    const-string v3, ".wav"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 449
    :cond_18
    const-string v3, ".flac"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 450
    :cond_19
    const-string v3, ".m4a"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 451
    :cond_1a
    const-string v3, ".wma"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 454
    :cond_1b
    const-string v3, ".ts"

    invoke-static {v1, v3, v0, v2, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 456
    :cond_1c
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 430
    :cond_1d
    :goto_3
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 459
    :goto_4
    sget-object v1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    if-eq v0, v1, :cond_1e

    return-object v0

    .line 464
    :cond_1e
    invoke-direct {p0, p1}, Lcom/gunes/tv/FormatDetector;->isKnownMovieOrEmbedDomain(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 465
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 468
    :cond_1f
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 417
    :cond_20
    :goto_5
    const-string/jumbo p1, "\u26a1 DPlayer / Pilavyer / MolyStream Sheila HLS ak\u0131\u015f endpointi tespit edildi: HLS"

    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    .line 409
    :cond_21
    :goto_6
    const-string/jumbo p1, "\u26a1 beIN SPORTS Akamai Switch MP4 video ak\u0131\u015f\u0131 tespit edildi: PROGRESSIVE"

    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    return-object p1

    :sswitch_data_0
    .sparse-switch
        -0x3fa6013c -> :sswitch_11
        0x34 -> :sswitch_10
        0xe7f -> :sswitch_f
        0x17843 -> :sswitch_e
        0x18c70 -> :sswitch_d
        0x193ef -> :sswitch_c
        0x19fda -> :sswitch_b
        0x1a698 -> :sswitch_a
        0x1a6f0 -> :sswitch_9
        0x1a6f1 -> :sswitch_8
        0x1a721 -> :sswitch_7
        0x1ad8f -> :sswitch_6
        0x1caec -> :sswitch_5
        0x2eef92 -> :sswitch_4
        0x2fff68 -> :sswitch_3
        0x325a49 -> :sswitch_2
        0x34283f -> :sswitch_1
        0x4ae4e28c -> :sswitch_0
    .end sparse-switch
.end method

.method private final readFirstBytes(Ljava/lang/String;Ljava/util/Map;I)[B
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;I)[B"
        }
    .end annotation

    .line 238
    const-string v0, "FormatDetector"

    .line 0
    const-string v1, "Range Request - \u0130lk "

    const-string v2, "bytes=0-"

    const/4 v3, 0x0

    .line 239
    :try_start_0
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    .line 240
    invoke-virtual {v4, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 241
    const-string v4, "Range"

    add-int/lit8 v5, p3, -0x1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v4, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 243
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/FormatDetector;->applyBrowserHeaders(Lokhttp3/Request$Builder;Ljava/util/Map;)Lokhttp3/Request$Builder;

    .line 245
    invoke-direct {p0}, Lcom/gunes/tv/FormatDetector;->getOkHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p2

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    .line 246
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v3

    .line 247
    :goto_0
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    if-eqz p2, :cond_1

    .line 249
    array-length p1, p2

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " byte okundu: "

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " byte"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p1

    .line 252
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Range request ba\u015far\u0131s\u0131z: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method


# virtual methods
.method public final detectFormat(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
            "Lcom/gunes/tv/MediaSourceType;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 60
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/FormatDetector$detectFormat$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, Lcom/gunes/tv/FormatDetector$detectFormat$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final guessFormatFromUrl(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;
    .locals 2

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    invoke-direct {p0, p1}, Lcom/gunes/tv/FormatDetector;->quickGuessFromUrl(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object v0

    .line 137
    sget-object v1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    if-eq v0, v1, :cond_0

    return-object v0

    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/FormatDetector;->guessFromUrl(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object p1

    return-object p1
.end method

.method public final guessFormatFromUrlStrict(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    invoke-direct {p0, p1}, Lcom/gunes/tv/FormatDetector;->quickGuessFromUrl(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object p1

    return-object p1
.end method

.method public final isAudioOnlyStreamUrl(Ljava/lang/String;)Z
    .locals 6

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 669
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 670
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 672
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string/jumbo v2, "stream.php"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    const-string/jumbo v5, "stream_a"

    if-eqz v2, :cond_1

    move-object v2, v5

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    .line 676
    :cond_1
    const-string v2, "master.txt"

    invoke-static {p1, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "master.m3u8"

    invoke-static {p1, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "master.m3u8?"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "master.txt?"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto/16 :goto_1

    .line 679
    :cond_2
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v0, v5, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 680
    const-string p1, "/audio/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 681
    const-string p1, "audio.m3u8"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 682
    const-string p1, "/audio.txt"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 683
    const-string p1, "_audio.m3u8"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 684
    const-string p1, "/a0/index.m3u8"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 685
    const-string p1, "audio-only"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 686
    const-string/jumbo p1, "sublist_aud"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 687
    const-string p1, "_aud1."

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 688
    const-string p1, "_aud2."

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 689
    const-string p1, "_audio1."

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 690
    const-string p1, "_audio2."

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    return v1

    :cond_4
    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_5
    :goto_1
    return v1
.end method

.method public final normalizeStreamUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 641
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 642
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 643
    check-cast v1, Ljava/lang/CharSequence;

    const-string/jumbo v2, "stream.php"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string/jumbo v2, "stream_v"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string/jumbo v2, "stream_a"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string/jumbo v2, "stream_"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 645
    :cond_1
    new-instance v2, Lkotlin/text/Regex;

    const-string v6, "&p=stream_[^&]*"

    sget-object v7, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v2, v6, v7}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const-string v6, ""

    invoke-virtual {v2, v0, v6}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 646
    new-instance v7, Lkotlin/text/Regex;

    const-string v8, "\\?p=stream_[^&]*&"

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v7, v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const-string v8, "?"

    invoke-virtual {v7, v2, v8}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 647
    new-instance v7, Lkotlin/text/Regex;

    const-string v8, "\\?p=stream_[^&]*$"

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v7, v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v7, v2, v6}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 648
    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    return-object v2

    .line 652
    :cond_2
    const-string v2, "/txt/sublist"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "/sublist_aud"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "/sublist_vid"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "/sublist_"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 654
    :cond_3
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "/txt/sublist_[^/?#]+\\.txt"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const-string v2, "/txt/master.txt"

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 655
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "/sublist_aud[^/?#]*\\.(?:txt|m3u8)"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const-string v2, "/master.txt"

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 656
    new-instance v1, Lkotlin/text/Regex;

    const-string v3, "/sublist_[0-9]+\\.(?:txt|m3u8)"

    sget-object v4, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 657
    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return-object v0

    :cond_4
    :goto_0
    return-object p1
.end method
