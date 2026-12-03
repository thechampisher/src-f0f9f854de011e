.class public final Lcom/gunes/tv/ChannelManifestPrefetcher;
.super Ljava/lang/Object;
.source "ChannelManifestPrefetcher.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelManifestPrefetcher.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelManifestPrefetcher.kt\ncom/gunes/tv/ChannelManifestPrefetcher\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,138:1\n1#2:139\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010$\n\u0002\u0008\u0004\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J4\u0010\u000c\u001a\u00020\r2\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000f2\u0006\u0010\u0011\u001a\u00020\u00122\u0016\u0008\u0002\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0014J&\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0016\u001a\u00020\u00102\u0014\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0014H\u0002J\u0006\u0010\u0017\u001a\u00020\rR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00070\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelManifestPrefetcher;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "PREFETCH_TTL_MS",
        "",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "recentPrefetches",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "prefetchAdjacentChannels",
        "",
        "channels",
        "",
        "Lcom/gunes/tv/Channel;",
        "currentIndex",
        "",
        "providerHeaders",
        "",
        "prefetchSingleChannel",
        "channel",
        "clear",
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

.field public static final INSTANCE:Lcom/gunes/tv/ChannelManifestPrefetcher;

.field private static final PREFETCH_TTL_MS:J = 0x3a98L

.field private static final TAG:Ljava/lang/String; = "ManifestPrefetcher"

.field private static final recentPrefetches:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/ChannelManifestPrefetcher;

    invoke-direct {v0}, Lcom/gunes/tv/ChannelManifestPrefetcher;-><init>()V

    sput-object v0, Lcom/gunes/tv/ChannelManifestPrefetcher;->INSTANCE:Lcom/gunes/tv/ChannelManifestPrefetcher;

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 29
    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ChannelManifestPrefetcher;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 30
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/ChannelManifestPrefetcher;->recentPrefetches:Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/ChannelManifestPrefetcher;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$prefetchSingleChannel(Lcom/gunes/tv/ChannelManifestPrefetcher;Lcom/gunes/tv/Channel;Ljava/util/Map;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelManifestPrefetcher;->prefetchSingleChannel(Lcom/gunes/tv/Channel;Ljava/util/Map;)V

    return-void
.end method

.method public static synthetic prefetchAdjacentChannels$default(Lcom/gunes/tv/ChannelManifestPrefetcher;Ljava/util/List;ILjava/util/Map;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 32
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelManifestPrefetcher;->prefetchAdjacentChannels(Ljava/util/List;ILjava/util/Map;)V

    return-void
.end method

.method private final prefetchSingleChannel(Lcom/gunes/tv/Channel;Ljava/util/Map;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 67
    invoke-static {p1}, Lcom/gunes/tv/MainActivityKt;->allStreamSources(Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/ChannelStreamSource;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 68
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 70
    :cond_1
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_2

    return-void

    :cond_2
    const-string v2, "http://"

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "https://"

    invoke-static {v0, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_3

    goto/16 :goto_a

    :cond_3
    const/4 v2, 0x0

    const/4 v4, 0x2

    .line 75
    const-string v5, "http://localhost/"

    const/4 v6, 0x0

    invoke-static {v0, v5, v2, v4, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c

    const-string v2, "kool.to"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_1c

    const-string/jumbo v2, "vavoo.to"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_a

    .line 80
    :cond_4
    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isWatchtivoOrStalkerLiveUrl(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1c

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isXtreamLiveUrl(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1c

    const-string v2, "extension=ts"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_1c

    const-string v2, "/play/live.php"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_5

    goto/16 :goto_a

    .line 84
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 85
    sget-object v4, Lcom/gunes/tv/ChannelManifestPrefetcher;->recentPrefetches:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    goto :goto_0

    :cond_6
    const-wide/16 v7, 0x0

    :goto_0
    sub-long v7, v1, v7

    const-wide/16 v9, 0x3a98

    cmp-long v5, v7, v9

    if-gez v5, :cond_7

    goto/16 :goto_a

    .line 90
    :cond_7
    check-cast v4, Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v4, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isWatchtivoOrStalkerLiveUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 93
    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->normalizeStalkerLiveUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 98
    :cond_8
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v1

    .line 100
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    const-string v4, "User-Agent"

    if-eqz v2, :cond_a

    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_9

    goto :goto_1

    :cond_9
    move-object v2, v6

    :goto_1
    if-nez v2, :cond_c

    :cond_a
    if-eqz p2, :cond_b

    .line 101
    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_b

    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_b

    goto :goto_2

    :cond_b
    move-object v2, v6

    :goto_2
    if-nez v2, :cond_c

    .line 102
    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:144.0) Gecko/20100101 Firefox/144.0"

    .line 104
    :cond_c
    invoke-virtual {v1, v4, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 105
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getReferrer()Ljava/lang/String;

    move-result-object v2

    const-string v4, "Referer"

    if-eqz v2, :cond_e

    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_d

    goto :goto_3

    :cond_d
    move-object v2, v6

    :goto_3
    if-eqz v2, :cond_e

    invoke-virtual {v1, v4, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    if-nez v2, :cond_10

    :cond_e
    if-eqz p2, :cond_10

    .line 106
    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_10

    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_f

    goto :goto_4

    :cond_f
    move-object v2, v6

    :goto_4
    if-eqz v2, :cond_10

    invoke-virtual {v1, v4, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 107
    :cond_10
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getOrigin()Ljava/lang/String;

    move-result-object v2

    const-string v4, "Origin"

    if-eqz v2, :cond_12

    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_11

    goto :goto_5

    :cond_11
    move-object v2, v6

    :goto_5
    if-eqz v2, :cond_12

    invoke-virtual {v1, v4, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    if-nez v2, :cond_14

    :cond_12
    if-eqz p2, :cond_14

    .line 108
    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_14

    move-object v2, p2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_13

    goto :goto_6

    :cond_13
    move-object p2, v6

    :goto_6
    if-eqz p2, :cond_14

    invoke-virtual {v1, v4, p2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 109
    :cond_14
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getCookie()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_16

    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_15

    goto :goto_7

    :cond_15
    move-object p1, v6

    :goto_7
    if-eqz p1, :cond_16

    const-string p2, "Cookie"

    invoke-virtual {v1, p2, p1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 112
    :cond_16
    check-cast v0, Ljava/lang/CharSequence;

    const-string p1, ".m3u8"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_18

    .line 113
    const-string p1, "extension=m3u8"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_17

    goto :goto_8

    .line 115
    :cond_17
    const-string p1, "Range"

    const-string p2, "bytes=0-2048"

    invoke-virtual {v1, p1, p2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 118
    :cond_18
    :goto_8
    sget-object p1, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p1

    .line 119
    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p2

    invoke-virtual {p1, p2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    check-cast p1, Ljava/io/Closeable;

    :try_start_0
    move-object p2, p1

    check-cast p2, Lokhttp3/Response;

    .line 120
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-nez v0, :cond_19

    invoke-virtual {p2}, Lokhttp3/Response;->code()I

    move-result v0

    const/16 v1, 0xce

    if-ne v0, v1, :cond_1b

    .line 122
    :cond_19
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    if-eqz p2, :cond_1a

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_9

    :cond_1a
    move-object p2, v6

    :goto_9
    if-eqz p2, :cond_1b

    const/16 v0, 0x1000

    .line 124
    new-array v0, v0, [B

    .line 125
    invoke-virtual {p2, v0}, Ljava/io/InputStream;->read([B)I

    .line 131
    :cond_1b
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    invoke-static {p1, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-void

    :catchall_0
    move-exception p2

    :try_start_1
    throw p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {p1, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_1c
    :goto_a
    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 1

    .line 135
    sget-object v0, Lcom/gunes/tv/ChannelManifestPrefetcher;->recentPrefetches:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method public final prefetchAdjacentChannels(Ljava/util/List;ILjava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "channels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    if-ltz p2, :cond_1

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 39
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v1, p2, -0x1

    if-gez v1, :cond_0

    add-int/lit8 v1, v0, -0x1

    :cond_0
    const/4 v2, 0x1

    add-int/2addr p2, v2

    .line 41
    rem-int/2addr p2, v0

    const/4 v0, 0x2

    .line 44
    new-array v0, v0, [Lcom/gunes/tv/Channel;

    const/4 v3, 0x0

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v0, v3

    .line 45
    invoke-static {p1, p2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    aput-object p1, v0, v2

    .line 43
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 48
    sget-object v0, Lcom/gunes/tv/ChannelManifestPrefetcher;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance p2, Lcom/gunes/tv/ChannelManifestPrefetcher$prefetchAdjacentChannels$1;

    const/4 v1, 0x0

    invoke-direct {p2, p1, p3, v1}, Lcom/gunes/tv/ChannelManifestPrefetcher$prefetchAdjacentChannels$1;-><init>(Ljava/util/List;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    move-object v3, p2

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method
