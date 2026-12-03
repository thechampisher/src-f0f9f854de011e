.class public final Lcom/gunes/tv/MediaHubClient;
.super Ljava/lang/Object;
.source "MediaHubClient.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/MediaHubClient$V2Catalog;,
        Lcom/gunes/tv/MediaHubClient$V2Manifest;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaHubClient.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaHubClient.kt\ncom/gunes/tv/MediaHubClient\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 4 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,689:1\n1#2:690\n216#3,2:691\n1069#4,2:693\n*S KotlinDebug\n*F\n+ 1 MediaHubClient.kt\ncom/gunes/tv/MediaHubClient\n*L\n324#1:691,2\n554#1:693,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u00029:B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0005J\u000e\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u0005J2\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u000f2\u0006\u0010\u0016\u001a\u00020\u00172\u0014\u0008\u0002\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0086@\u00a2\u0006\u0002\u0010\u001aJ0\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u000f2\u0006\u0010\u001c\u001a\u00020\u00052\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0082@\u00a2\u0006\u0002\u0010\u001dJB\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u000f2\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u00052\u0008\u0010!\u001a\u0004\u0018\u00010\u00052\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0082@\u00a2\u0006\u0002\u0010\"J:\u0010#\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u000f2\u0006\u0010\u001f\u001a\u00020\u00052\u0008\u0010!\u001a\u0004\u0018\u00010\u00052\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0082@\u00a2\u0006\u0002\u0010$J\u001a\u0010%\u001a\u0004\u0018\u00010\u00152\u0006\u0010&\u001a\u00020\'2\u0006\u0010(\u001a\u00020\u0005H\u0002J8\u0010)\u001a\u0004\u0018\u00010\'2\u0006\u0010*\u001a\u00020\u00052\u0006\u0010+\u001a\u00020\'2\u0008\u0010!\u001a\u0004\u0018\u00010\u00052\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0002J&\u0010,\u001a\u0004\u0018\u00010-2\u0006\u0010\u001c\u001a\u00020\u00052\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0002J8\u0010.\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u000f2\u0006\u0010\u001c\u001a\u00020\u00052\u0006\u0010/\u001a\u00020-2\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0082@\u00a2\u0006\u0002\u00100J \u00101\u001a\u00020\u00052\u0006\u00102\u001a\u00020\u00052\u0006\u00103\u001a\u00020\u00052\u0006\u00104\u001a\u00020\u0005H\u0002J\u000e\u00105\u001a\u00020\u00052\u0006\u00106\u001a\u00020\u0005J\u000e\u00107\u001a\u00020\u00052\u0006\u00108\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0008\u001a\u00020\t8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000c\u0010\r\u001a\u0004\u0008\n\u0010\u000bR\u0014\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006;"
    }
    d2 = {
        "Lcom/gunes/tv/MediaHubClient;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "BROWSER_UA",
        "CLIENT_VERSION",
        "httpClient",
        "Lokhttp3/OkHttpClient;",
        "getHttpClient",
        "()Lokhttp3/OkHttpClient;",
        "httpClient$delegate",
        "Lkotlin/Lazy;",
        "DEFAULT_V1_GROUPS",
        "",
        "normalizeEndpointUrl",
        "rawUrl",
        "cleanMediaHubChannelName",
        "rawName",
        "fetchChannels",
        "Lcom/gunes/tv/Channel;",
        "provider",
        "Lcom/gunes/tv/MediaHubProvider;",
        "extraHeaders",
        "",
        "(Lcom/gunes/tv/MediaHubProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "fetchV1Channels",
        "endpoint",
        "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "fetchV1ChannelsForGroup",
        "catalogApiUrl",
        "groupName",
        "signature",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "fetchV1GenericCatalog",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parseV1ChannelItem",
        "item",
        "Lorg/json/JSONObject;",
        "fallbackGroup",
        "executePostJson",
        "url",
        "payload",
        "fetchV2Manifest",
        "Lcom/gunes/tv/MediaHubClient$V2Manifest;",
        "fetchV2Channels",
        "manifest",
        "(Ljava/lang/String;Lcom/gunes/tv/MediaHubClient$V2Manifest;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "resolveV2Category",
        "rawGroup",
        "rawCountry",
        "catalogFallback",
        "resolveCountryDisplayName",
        "rawCodeOrName",
        "translateGenre",
        "genre",
        "V2Catalog",
        "V2Manifest",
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

.field private static final BROWSER_UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36"

.field private static final CLIENT_VERSION:Ljava/lang/String; = "3.1.0"

.field private static final DEFAULT_V1_GROUPS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final INSTANCE:Lcom/gunes/tv/MediaHubClient;

.field private static final TAG:Ljava/lang/String; = "MediaHubClient"

.field private static final httpClient$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$Nb3G8mtH_APDg4ifAZlhB3wvkuk()Lokhttp3/OkHttpClient;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/MediaHubClient;->httpClient_delegate$lambda$0()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/gunes/tv/MediaHubClient;

    invoke-direct {v0}, Lcom/gunes/tv/MediaHubClient;-><init>()V

    sput-object v0, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    .line 25
    new-instance v0, Lcom/gunes/tv/MediaHubClient$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/gunes/tv/MediaHubClient$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/MediaHubClient;->httpClient$delegate:Lkotlin/Lazy;

    .line 47
    const-string v14, "Romania"

    .line 48
    const-string v15, "Bulgaria"

    const-string v1, "Turkey"

    const-string v2, "Germany"

    const-string v3, "United Kingdom"

    const-string v4, "France"

    const-string v5, "Italy"

    const-string v6, "Spain"

    const-string v7, "Arabia"

    const-string v8, "Balkans"

    const-string v9, "Russia"

    const-string v10, "Poland"

    const-string v11, "Portugal"

    const-string v12, "Netherlands"

    const-string v13, "Albania"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v0

    .line 33
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/MediaHubClient;->DEFAULT_V1_GROUPS:Ljava/util/List;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/MediaHubClient;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$executePostJson(Lcom/gunes/tv/MediaHubClient;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Map;)Lorg/json/JSONObject;
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/MediaHubClient;->executePostJson(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$fetchV1Channels(Lcom/gunes/tv/MediaHubClient;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/MediaHubClient;->fetchV1Channels(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$fetchV1ChannelsForGroup(Lcom/gunes/tv/MediaHubClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 19
    invoke-direct/range {p0 .. p5}, Lcom/gunes/tv/MediaHubClient;->fetchV1ChannelsForGroup(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$fetchV1GenericCatalog(Lcom/gunes/tv/MediaHubClient;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/MediaHubClient;->fetchV1GenericCatalog(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$fetchV2Channels(Lcom/gunes/tv/MediaHubClient;Ljava/lang/String;Lcom/gunes/tv/MediaHubClient$V2Manifest;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/MediaHubClient;->fetchV2Channels(Ljava/lang/String;Lcom/gunes/tv/MediaHubClient$V2Manifest;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getDEFAULT_V1_GROUPS$p()Ljava/util/List;
    .locals 1

    .line 19
    sget-object v0, Lcom/gunes/tv/MediaHubClient;->DEFAULT_V1_GROUPS:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getHttpClient(Lcom/gunes/tv/MediaHubClient;)Lokhttp3/OkHttpClient;
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/gunes/tv/MediaHubClient;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$parseV1ChannelItem(Lcom/gunes/tv/MediaHubClient;Lorg/json/JSONObject;Ljava/lang/String;)Lcom/gunes/tv/Channel;
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/MediaHubClient;->parseV1ChannelItem(Lorg/json/JSONObject;Ljava/lang/String;)Lcom/gunes/tv/Channel;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$resolveV2Category(Lcom/gunes/tv/MediaHubClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/MediaHubClient;->resolveV2Category(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final executePostJson(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Map;)Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    .line 312
    const-string v0, "MediaHubClient"

    const-string v1, "User-Agent"

    const/4 v2, 0x0

    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/gunes/tv/MediaHubClient;

    .line 313
    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    .line 314
    invoke-virtual {v3, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 315
    sget-object v4, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v5, "toString(...)"

    invoke-static {p2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    const-string v6, "application/json; charset=utf-8"

    invoke-virtual {v5, v6}, Lokhttp3/MediaType$Companion;->get(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v5

    invoke-virtual {v4, p2, v5}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object p2

    invoke-virtual {v3, p2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 316
    invoke-interface {p4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_0

    const-string v3, "okhttp/4.11.0"

    :cond_0
    invoke-virtual {p2, v1, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 317
    const-string v3, "Accept"

    const-string v4, "application/json"

    invoke-virtual {p2, v3, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 318
    const-string v3, "Accept-Language"

    const-string v4, "de"

    invoke-virtual {p2, v3, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 320
    move-object v3, p3

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_2

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 321
    :cond_1
    const-string v3, "mediahubmx-signature"

    invoke-virtual {p2, v3, p3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 691
    :cond_2
    :goto_0
    invoke-interface {p4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_3
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/util/Map$Entry;

    invoke-interface {p4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    const/4 v4, 0x1

    .line 325
    invoke-static {v3, v1, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_3

    .line 326
    invoke-virtual {p2, v3, p4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_1

    .line 330
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/MediaHubClient;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p3

    invoke-virtual {p2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p2

    invoke-virtual {p3, p2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p2

    invoke-interface {p2}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p2

    check-cast p2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object p3, p2

    check-cast p3, Lokhttp3/Response;

    .line 331
    invoke-virtual {p3}, Lokhttp3/Response;->isSuccessful()Z

    move-result p4

    if-nez p4, :cond_5

    .line 332
    invoke-virtual {p3}, Lokhttp3/Response;->code()I

    move-result p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MediaHub POST iste\u011fi ba\u015far\u0131s\u0131z ("

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "): "

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 335
    :cond_5
    invoke-virtual {p3}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_6
    move-object p1, v2

    :goto_2
    if-nez p1, :cond_7

    const-string p1, ""

    .line 336
    :cond_7
    move-object p3, p1

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p3, :cond_8

    .line 330
    :goto_3
    :try_start_2
    invoke-static {p2, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object p3, v2

    goto :goto_4

    .line 337
    :cond_8
    :try_start_3
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 330
    :try_start_4
    invoke-static {p2, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 312
    :goto_4
    invoke-static {p3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_5

    :catchall_0
    move-exception p1

    .line 330
    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception p3

    :try_start_6
    invoke-static {p2, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    .line 312
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 339
    :goto_5
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p2

    if-nez p2, :cond_9

    move-object v2, p1

    goto :goto_6

    .line 340
    :cond_9
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "MediaHub POST hatas\u0131: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    :goto_6
    check-cast v2, Lorg/json/JSONObject;

    return-object v2
.end method

.method public static synthetic fetchChannels$default(Lcom/gunes/tv/MediaHubClient;Lcom/gunes/tv/MediaHubProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    .line 82
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    .line 80
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/MediaHubClient;->fetchChannels(Lcom/gunes/tv/MediaHubProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final fetchV1Channels(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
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
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 114
    new-instance v0, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lcom/gunes/tv/MediaHubClient$fetchV1Channels$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, p3}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private final fetchV1ChannelsForGroup(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 158
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/MediaHubClient$fetchV1ChannelsForGroup$2;

    const/4 v6, 0x0

    move-object v2, p1

    move-object v5, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/MediaHubClient$fetchV1ChannelsForGroup$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private final fetchV1GenericCatalog(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 201
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/MediaHubClient$fetchV1GenericCatalog$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, p3, v2}, Lcom/gunes/tv/MediaHubClient$fetchV1GenericCatalog$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private final fetchV2Channels(Ljava/lang/String;Lcom/gunes/tv/MediaHubClient$V2Manifest;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MediaHubClient$V2Manifest;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 390
    new-instance v0, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;

    const/4 v1, 0x0

    invoke-direct {v0, p2, p1, p3, v1}, Lcom/gunes/tv/MediaHubClient$fetchV2Channels$2;-><init>(Lcom/gunes/tv/MediaHubClient$V2Manifest;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, p4}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private final fetchV2Manifest(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/MediaHubClient$V2Manifest;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/MediaHubClient$V2Manifest;"
        }
    .end annotation

    .line 353
    const-string v0, "name"

    const-string v1, "id"

    const-string v2, "User-Agent"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/mhub-addon.json"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    .line 354
    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/gunes/tv/MediaHubClient;

    .line 355
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v4, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 356
    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-nez p2, :cond_0

    const-string p2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36"

    :cond_0
    invoke-virtual {p1, v2, p2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 357
    const-string p2, "Accept"

    const-string v2, "application/json"

    invoke-virtual {p1, p2, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 358
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 360
    invoke-direct {p0}, Lcom/gunes/tv/MediaHubClient;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p2

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    check-cast p1, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object p2, p1

    check-cast p2, Lokhttp3/Response;

    .line 361
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_1

    .line 360
    :goto_0
    :try_start_2
    invoke-static {p1, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v0, v3

    goto/16 :goto_4

    .line 362
    :cond_1
    :try_start_3
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    move-object p2, v3

    :goto_1
    if-nez p2, :cond_3

    const-string p2, ""

    .line 363
    :cond_3
    move-object v2, p2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_0

    .line 364
    :cond_4
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 366
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 367
    invoke-virtual {v2, v0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 368
    const-string v5, "catalogs"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_5

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 369
    :cond_5
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/List;

    .line 371
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v6, :cond_8

    .line 372
    invoke-virtual {v2, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_6

    goto :goto_3

    .line 373
    :cond_6
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 374
    const-string/jumbo v10, "type"

    const-string/jumbo v11, "video"

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 375
    invoke-virtual {v8, v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 376
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_7

    .line 377
    new-instance v11, Lcom/gunes/tv/MediaHubClient$V2Catalog;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v11, v9, v10, v8}, Lcom/gunes/tv/MediaHubClient$V2Catalog;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 381
    :cond_8
    new-instance v0, Lcom/gunes/tv/MediaHubClient$V2Manifest;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v0, p2, v4, v5}, Lcom/gunes/tv/MediaHubClient$V2Manifest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 360
    :try_start_4
    invoke-static {p1, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 354
    :goto_4
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_5

    :catchall_0
    move-exception p2

    .line 360
    :try_start_5
    throw p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-static {p1, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    .line 354
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 383
    :goto_5
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    goto :goto_6

    :cond_9
    move-object v3, p1

    :goto_6
    check-cast v3, Lcom/gunes/tv/MediaHubClient$V2Manifest;

    return-object v3
.end method

.method private final getHttpClient()Lokhttp3/OkHttpClient;
    .locals 1

    .line 25
    sget-object v0, Lcom/gunes/tv/MediaHubClient;->httpClient$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private static final httpClient_delegate$lambda$0()Lokhttp3/OkHttpClient;
    .locals 4

    .line 26
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->newLenientOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0xf

    .line 27
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0x19

    .line 28
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 29
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method private final parseV1ChannelItem(Lorg/json/JSONObject;Ljava/lang/String;)Lcom/gunes/tv/Channel;
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 241
    const-string/jumbo v2, "url"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 242
    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v2, "play"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_0
    check-cast v2, Ljava/lang/CharSequence;

    .line 243
    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v2, "href"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1
    const-string v3, "ifBlank(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/String;

    .line 244
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 245
    move-object v2, v7

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    return-object v4

    .line 247
    :cond_2
    const-string v2, "name"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "optString(...)"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 248
    invoke-virtual {v0, v2}, Lcom/gunes/tv/MediaHubClient;->cleanMediaHubChannelName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 249
    const-string v2, "ids"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "id"

    if-eqz v8, :cond_4

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3

    goto :goto_0

    :cond_3
    move-object v8, v4

    :goto_0
    if-nez v8, :cond_6

    .line 250
    :cond_4
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_5

    goto :goto_1

    :cond_5
    move-object v8, v4

    :goto_1
    if-nez v8, :cond_6

    .line 251
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v9, "toString(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 253
    :cond_6
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_7

    const-string/jumbo v9, "tvg"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    move-object v9, v2

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_7

    move-object/from16 v17, v2

    goto :goto_2

    :cond_7
    move-object/from16 v17, v4

    .line 256
    :goto_2
    const-string v2, "countries"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 257
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-lez v9, :cond_8

    const/4 v9, 0x0

    .line 258
    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 260
    :cond_8
    const-string v2, ""

    :goto_3
    move-object v9, v2

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 261
    const-string v2, "country"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 264
    :cond_9
    const-string v5, "group"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    .line 265
    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_a

    const-string v5, "category"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_a
    check-cast v5, Ljava/lang/CharSequence;

    .line 266
    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_b

    move-object/from16 v5, p2

    :cond_b
    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/String;

    .line 267
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 269
    move-object v9, v2

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_c

    .line 270
    invoke-virtual {v0, v2}, Lcom/gunes/tv/MediaHubClient;->resolveCountryDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_4

    .line 272
    :cond_c
    invoke-virtual {v0, v5}, Lcom/gunes/tv/MediaHubClient;->resolveCountryDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 275
    :goto_4
    const-string v10, "TR"

    const/4 v11, 0x1

    invoke-static {v2, v10, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    const-string v10, "T\u00fcrkiye"

    if-nez v2, :cond_f

    const-string v2, "Turkey"

    invoke-static {v5, v2, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_f

    invoke-static {v5, v10, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_5

    .line 277
    :cond_d
    move-object v2, v5

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_e

    move-object/from16 v2, p2

    invoke-static {v5, v2, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_e

    .line 278
    invoke-virtual {v0, v5}, Lcom/gunes/tv/MediaHubClient;->translateGenre(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_5

    :cond_e
    move-object v11, v9

    goto :goto_6

    :cond_f
    :goto_5
    move-object v11, v10

    .line 283
    :goto_6
    const-string v2, "images"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 284
    const-string v5, "logo"

    if-eqz v2, :cond_11

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_11

    move-object v12, v10

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_10

    goto :goto_7

    :cond_10
    move-object v10, v4

    :goto_7
    if-nez v10, :cond_17

    .line 285
    :cond_11
    const-string v10, "poster"

    if-eqz v2, :cond_12

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_12

    move-object v12, v2

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_12

    goto :goto_8

    :cond_12
    move-object v2, v4

    :goto_8
    if-nez v2, :cond_16

    .line 286
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 287
    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_13

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_13
    check-cast v2, Ljava/lang/CharSequence;

    .line 288
    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_14

    const-string v2, "image"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_14
    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/String;

    .line 289
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 290
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    move-object v10, v1

    goto :goto_9

    :cond_15
    move-object v10, v4

    goto :goto_9

    :cond_16
    move-object v10, v2

    .line 292
    :cond_17
    :goto_9
    new-instance v4, Lcom/gunes/tv/Channel;

    const v28, 0x7fcb80

    const/16 v29, 0x0

    move-object v5, v8

    move-object v8, v9

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-string v15, "live"

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v18, v11

    invoke-direct/range {v4 .. v29}, Lcom/gunes/tv/Channel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v4
.end method

.method private final resolveV2Category(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 526
    const-string v0, "TR"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const-string v2, "T\u00fcrkiye"

    if-nez v0, :cond_4

    .line 527
    const-string v0, "Turkey"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    .line 528
    invoke-static {p1, v2, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 534
    :cond_0
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "Genel"

    if-nez v0, :cond_1

    .line 535
    invoke-virtual {p0, p2}, Lcom/gunes/tv/MediaHubClient;->resolveCountryDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 536
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object p2

    .line 542
    :cond_1
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 543
    invoke-virtual {p0, p1}, Lcom/gunes/tv/MediaHubClient;->translateGenre(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 546
    :cond_2
    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    move-object v1, p3

    :goto_0
    check-cast v1, Ljava/lang/String;

    return-object v1

    :cond_4
    :goto_1
    return-object v2
.end method


# virtual methods
.method public final cleanMediaHubChannelName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string/jumbo v0, "rawName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo p1, "\u0130simsiz Kanal"

    return-object p1

    .line 70
    :cond_0
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "\\s*(\\.[a-zA-Z0-9]{1,3})+$"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 71
    new-instance v2, Lkotlin/text/Regex;

    const-string v3, "\\s*\\((?:\\d+|[A-Za-z]{1,3})\\)\\s*$"

    invoke-direct {v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 72
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "\\s+"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 73
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 74
    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final fetchChannels(Lcom/gunes/tv/MediaHubProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MediaHubProvider;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 83
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/MediaHubClient$fetchChannels$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, Lcom/gunes/tv/MediaHubClient$fetchChannels$2;-><init>(Lcom/gunes/tv/MediaHubProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final normalizeEndpointUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string/jumbo v0, "rawUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 56
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 57
    :cond_0
    const-string v0, "http://"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "https://"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 60
    :cond_1
    new-array v0, v1, [C

    const/16 v1, 0x2f

    const/4 v2, 0x0

    aput-char v1, v0, v2

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final resolveCountryDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 26

    move-object/from16 v0, p1

    const-string/jumbo v1, "rawCodeOrName"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 550
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 551
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Genel"

    return-object v0

    .line 554
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v3, 0x2

    const-string v4, "Avusturya"

    const-string v5, "Almanya"

    const-string v6, "Finlandiya"

    const-string/jumbo v7, "\u0130sve\u00e7"

    const-string v8, "S\u0131rbistan"

    const-string v9, "Rusya"

    const-string v10, "Arnavutluk"

    const-string v11, "Polonya"

    const-string v12, "Norve\u00e7"

    const-string v13, "Yunanistan"

    const-string v14, "Fransa"

    const-string v15, "K\u0131br\u0131s"

    const-string v16, "Bulgaristan"

    const-string v17, "Kanada"

    const-string v18, "Brezilya"

    const-string v19, "Bosna-Hersek"

    const-string v20, "T\u00fcrkiye"

    const-string v21, "Kuzey Makedonya"

    const-string v22, "Amerika Birle\u015fik Devletleri"

    const-string/jumbo v23, "\u0130spanya"

    move-object/from16 p1, v4

    const-string v4, "ROOT"

    if-ne v0, v3, :cond_34

    const/4 v0, 0x0

    .line 693
    :goto_0
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-ge v0, v3, :cond_2

    invoke-interface {v2, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    .line 554
    invoke-static {v3}, Ljava/lang/Character;->isLetter(C)Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_6

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 555
    :cond_2
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "toUpperCase(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 556
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v3, "UZ"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto/16 :goto_1

    .line 594
    :cond_3
    const-string/jumbo v0, "\u00d6zbekistan"

    return-object v0

    .line 556
    :sswitch_1
    const-string v3, "US"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto/16 :goto_1

    :cond_4
    return-object v22

    :sswitch_2
    const-string v3, "UK"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    goto/16 :goto_1

    :sswitch_3
    const-string v3, "UA"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto/16 :goto_1

    .line 567
    :cond_5
    const-string v0, "Ukrayna"

    return-object v0

    .line 556
    :sswitch_4
    const-string v3, "TR"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    goto/16 :goto_1

    :cond_6
    return-object v20

    :sswitch_5
    const-string v3, "TM"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    goto/16 :goto_1

    .line 596
    :cond_7
    const-string v0, "T\u00fcrkmenistan"

    return-object v0

    .line 556
    :sswitch_6
    const-string v3, "SE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    goto/16 :goto_1

    :cond_8
    return-object v7

    :sswitch_7
    const-string v3, "SA"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    goto/16 :goto_1

    .line 572
    :cond_9
    const-string v0, "Suudi Arabistan"

    return-object v0

    .line 556
    :sswitch_8
    const-string v3, "RU"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    goto/16 :goto_1

    :cond_a
    return-object v9

    :sswitch_9
    const-string v3, "RS"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    goto/16 :goto_1

    :cond_b
    return-object v8

    :sswitch_a
    const-string v3, "RO"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    goto/16 :goto_1

    .line 587
    :cond_c
    const-string v0, "Romanya"

    return-object v0

    .line 556
    :sswitch_b
    const-string v3, "PT"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    goto/16 :goto_1

    .line 586
    :cond_d
    const-string v0, "Portekiz"

    return-object v0

    .line 556
    :sswitch_c
    const-string v3, "PL"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    goto/16 :goto_1

    :cond_e
    return-object v11

    :sswitch_d
    const-string v3, "PK"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    goto/16 :goto_1

    .line 599
    :cond_f
    const-string v0, "Pakistan"

    return-object v0

    .line 556
    :sswitch_e
    const-string v3, "NO"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    goto/16 :goto_1

    :cond_10
    return-object v12

    :sswitch_f
    const-string v3, "NL"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    goto/16 :goto_1

    .line 566
    :cond_11
    const-string v0, "Hollanda"

    return-object v0

    .line 556
    :sswitch_10
    const-string v3, "MK"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    goto/16 :goto_1

    :cond_12
    return-object v21

    :sswitch_11
    const-string v3, "KZ"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    goto/16 :goto_1

    .line 595
    :cond_13
    const-string v0, "Kazakistan"

    return-object v0

    .line 556
    :sswitch_12
    const-string v3, "KR"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14

    goto/16 :goto_1

    .line 601
    :cond_14
    const-string v0, "G\u00fcney Kore"

    return-object v0

    .line 556
    :sswitch_13
    const-string v3, "KG"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    goto/16 :goto_1

    .line 597
    :cond_15
    const-string v0, "K\u0131rg\u0131zistan"

    return-object v0

    .line 556
    :sswitch_14
    const-string v3, "JP"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16

    goto/16 :goto_1

    .line 600
    :cond_16
    const-string v0, "Japonya"

    return-object v0

    .line 556
    :sswitch_15
    const-string v3, "IT"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    goto/16 :goto_1

    .line 563
    :cond_17
    const-string/jumbo v0, "\u0130talya"

    return-object v0

    .line 556
    :sswitch_16
    const-string v3, "IR"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    goto/16 :goto_1

    .line 570
    :cond_18
    const-string/jumbo v0, "\u0130ran"

    return-object v0

    .line 556
    :sswitch_17
    const-string v3, "IQ"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    goto/16 :goto_1

    .line 571
    :cond_19
    const-string v0, "Irak"

    return-object v0

    .line 556
    :sswitch_18
    const-string v3, "IN"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_1

    .line 598
    :cond_1a
    const-string v0, "Hindistan"

    return-object v0

    .line 556
    :sswitch_19
    const-string v3, "GR"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1b

    goto/16 :goto_1

    :cond_1b
    return-object v13

    :sswitch_1a
    const-string v3, "GE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1c

    goto/16 :goto_1

    .line 593
    :cond_1c
    const-string v0, "G\u00fcrcistan"

    return-object v0

    .line 556
    :sswitch_1b
    const-string v3, "GB"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    goto/16 :goto_1

    .line 561
    :cond_1d
    const-string v0, "Birle\u015fik Krall\u0131k"

    return-object v0

    .line 556
    :sswitch_1c
    const-string v3, "FR"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1e

    goto/16 :goto_1

    :cond_1e
    return-object v14

    :sswitch_1d
    const-string v3, "FI"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1f

    goto/16 :goto_1

    :cond_1f
    return-object v6

    :sswitch_1e
    const-string v3, "ES"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20

    goto/16 :goto_1

    :cond_20
    return-object v23

    :sswitch_1f
    const-string v3, "EG"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_21

    goto/16 :goto_1

    .line 573
    :cond_21
    const-string v0, "M\u0131s\u0131r"

    return-object v0

    .line 556
    :sswitch_20
    const-string v3, "DK"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_22

    goto/16 :goto_1

    .line 583
    :cond_22
    const-string v0, "Danimarka"

    return-object v0

    .line 556
    :sswitch_21
    const-string v3, "DE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    goto/16 :goto_1

    :cond_23
    return-object v5

    :sswitch_22
    const-string v3, "CY"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_24

    goto/16 :goto_1

    :cond_24
    return-object v15

    :sswitch_23
    const-string v3, "CN"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_25

    goto/16 :goto_1

    .line 602
    :cond_25
    const-string/jumbo v0, "\u00c7in"

    return-object v0

    .line 556
    :sswitch_24
    const-string v3, "CH"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_26

    goto/16 :goto_1

    .line 580
    :cond_26
    const-string/jumbo v0, "\u0130svi\u00e7re"

    return-object v0

    .line 556
    :sswitch_25
    const-string v3, "CA"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_27

    goto/16 :goto_1

    :cond_27
    return-object v17

    :sswitch_26
    const-string v3, "BR"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    goto :goto_1

    :cond_28
    return-object v18

    :sswitch_27
    const-string v3, "BG"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_29

    goto :goto_1

    :cond_29
    return-object v16

    :sswitch_28
    const-string v3, "BE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2a

    goto :goto_1

    .line 578
    :cond_2a
    const-string v0, "Bel\u00e7ika"

    return-object v0

    .line 556
    :sswitch_29
    const-string v3, "BA"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2b

    goto :goto_1

    :cond_2b
    return-object v19

    :sswitch_2a
    const-string v3, "AZ"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    goto :goto_1

    .line 558
    :cond_2c
    const-string v0, "Azerbaycan"

    return-object v0

    .line 556
    :sswitch_2b
    const-string v3, "AU"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2d

    goto :goto_1

    .line 577
    :cond_2d
    const-string v0, "Avustralya"

    return-object v0

    .line 556
    :sswitch_2c
    const-string v3, "AT"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2e

    goto :goto_1

    :cond_2e
    return-object p1

    :sswitch_2d
    const-string v3, "AR"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2f

    goto :goto_1

    .line 575
    :cond_2f
    const-string v0, "Arjantin"

    return-object v0

    .line 556
    :sswitch_2e
    const-string v3, "AL"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_30

    goto :goto_1

    :cond_30
    return-object v10

    .line 604
    :goto_1
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v3, p0

    check-cast v3, Lcom/gunes/tv/MediaHubClient;

    .line 605
    new-instance v3, Ljava/util/Locale;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object/from16 v24, v2

    :try_start_1
    const-string v2, ""

    invoke-direct {v3, v2, v0}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    new-instance v2, Ljava/util/Locale;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object/from16 v25, v5

    :try_start_2
    const-string/jumbo v5, "tr"

    invoke-direct {v2, v5}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/util/Locale;->getDisplayCountry(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_31

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    goto :goto_2

    :cond_31
    const/4 v2, 0x0

    .line 604
    :goto_2
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object/from16 v24, v2

    :goto_3
    move-object/from16 v25, v5

    :goto_4
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 607
    :goto_5
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    const/4 v0, 0x0

    :cond_32
    check-cast v0, Ljava/lang/String;

    .line 608
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_35

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_33

    goto :goto_7

    :cond_33
    return-object v0

    :cond_34
    :goto_6
    move-object/from16 v24, v2

    move-object/from16 v25, v5

    .line 612
    :cond_35
    :goto_7
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 613
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_1

    goto/16 :goto_8

    :sswitch_2f
    const-string v2, "italien"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    goto/16 :goto_8

    :sswitch_30
    const-string/jumbo v2, "united kingdom"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4a

    goto/16 :goto_8

    :sswitch_31
    const-string v2, "azerbaijan"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    goto/16 :goto_8

    .line 622
    :cond_36
    const-string v1, "Azerbaycan"

    goto/16 :goto_a

    .line 613
    :sswitch_32
    const-string v2, "argentina"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    goto/16 :goto_8

    .line 652
    :cond_37
    const-string v1, "Arjantin"

    goto/16 :goto_a

    .line 613
    :sswitch_33
    const-string v2, "netherlands"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c

    goto/16 :goto_8

    :sswitch_34
    const-string/jumbo v2, "south korea"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    goto/16 :goto_8

    .line 648
    :cond_38
    const-string v1, "G\u00fcney Kore"

    goto/16 :goto_a

    .line 613
    :sswitch_35
    const-string v2, "denmark"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    goto/16 :goto_8

    .line 634
    :cond_39
    const-string v1, "Danimarka"

    goto/16 :goto_a

    .line 613
    :sswitch_36
    const-string/jumbo v2, "saudi arabia"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    goto/16 :goto_8

    .line 644
    :cond_3a
    const-string v1, "Suudi Arabistan"

    goto/16 :goto_a

    .line 613
    :sswitch_37
    const-string/jumbo v2, "romania"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    goto/16 :goto_8

    .line 630
    :cond_3b
    const-string v1, "Romanya"

    goto/16 :goto_a

    .line 613
    :sswitch_38
    const-string v2, "holland"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c

    goto/16 :goto_8

    .line 623
    :cond_3c
    const-string v1, "Hollanda"

    goto/16 :goto_a

    .line 613
    :sswitch_39
    const-string/jumbo v2, "switzerland"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    goto/16 :goto_8

    .line 625
    :cond_3d
    const-string/jumbo v1, "\u0130svi\u00e7re"

    goto/16 :goto_a

    .line 613
    :sswitch_3a
    const-string v2, "pakistan"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    goto/16 :goto_8

    .line 650
    :cond_3e
    const-string v1, "Pakistan"

    goto/16 :goto_a

    .line 613
    :sswitch_3b
    const-string/jumbo v2, "russland"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_50

    goto/16 :goto_8

    :sswitch_3c
    const-string v2, "australia"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f

    goto/16 :goto_8

    .line 654
    :cond_3f
    const-string v1, "Avustralya"

    goto/16 :goto_a

    .line 613
    :sswitch_3d
    const-string v2, "frankreich"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    goto/16 :goto_8

    :sswitch_3e
    const-string v2, "portugal"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40

    goto/16 :goto_8

    .line 629
    :cond_40
    const-string v1, "Portekiz"

    goto/16 :goto_a

    .line 613
    :sswitch_3f
    const-string/jumbo v2, "spain"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_60

    goto/16 :goto_8

    :sswitch_40
    const-string v2, "japan"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    goto/16 :goto_8

    .line 647
    :cond_41
    const-string v1, "Japonya"

    goto/16 :goto_a

    .line 613
    :sswitch_41
    const-string v2, "italy"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    goto/16 :goto_8

    .line 619
    :cond_42
    const-string/jumbo v1, "\u0130talya"

    goto/16 :goto_a

    .line 613
    :sswitch_42
    const-string v2, "india"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    goto/16 :goto_8

    .line 649
    :cond_43
    const-string v1, "Hindistan"

    goto/16 :goto_a

    .line 613
    :sswitch_43
    const-string v2, "egypt"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_44

    goto/16 :goto_8

    .line 645
    :cond_44
    const-string v1, "M\u0131s\u0131r"

    goto/16 :goto_a

    .line 613
    :sswitch_44
    const-string v2, "china"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_45

    goto/16 :goto_8

    .line 646
    :cond_45
    const-string/jumbo v1, "\u00c7in"

    goto/16 :goto_a

    .line 613
    :sswitch_45
    const-string v2, "iraq"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    goto/16 :goto_8

    .line 643
    :cond_46
    const-string v1, "Irak"

    goto/16 :goto_a

    .line 613
    :sswitch_46
    const-string v2, "iran"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    goto/16 :goto_8

    .line 642
    :cond_47
    const-string/jumbo v1, "\u0130ran"

    goto/16 :goto_a

    .line 613
    :sswitch_47
    const-string v2, "arab"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto/16 :goto_8

    :sswitch_48
    const-string/jumbo v2, "usa"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5f

    goto/16 :goto_8

    :sswitch_49
    const-string/jumbo v2, "uk"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4a

    goto/16 :goto_8

    :sswitch_4a
    const-string v2, "germany"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4c

    goto/16 :goto_8

    :sswitch_4b
    const-string v2, "bosnia and herzegovina"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5a

    goto/16 :goto_8

    :sswitch_4c
    const-string v2, "belgium"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_48

    goto/16 :goto_8

    .line 627
    :cond_48
    const-string v1, "Bel\u00e7ika"

    goto/16 :goto_a

    .line 613
    :sswitch_4d
    const-string v2, "balkans"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5c

    goto/16 :goto_8

    :sswitch_4e
    const-string/jumbo v2, "ukraine"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49

    goto/16 :goto_8

    .line 636
    :cond_49
    const-string v1, "Ukrayna"

    goto/16 :goto_a

    .line 613
    :sswitch_4f
    const-string v2, "north macedonia"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    goto/16 :goto_8

    :sswitch_50
    const-string v2, "great britain"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4a

    goto/16 :goto_8

    .line 617
    :cond_4a
    const-string v1, "Birle\u015fik Krall\u0131k"

    goto/16 :goto_a

    .line 613
    :sswitch_51
    const-string v2, "austria"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    goto/16 :goto_8

    :cond_4b
    move-object/from16 v1, p1

    goto/16 :goto_a

    :sswitch_52
    const-string/jumbo v2, "t\u00fcrkei"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5b

    goto/16 :goto_8

    :sswitch_53
    const-string v2, "deutschland"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4c

    goto/16 :goto_8

    :cond_4c
    move-object/from16 v1, v25

    goto/16 :goto_a

    :sswitch_54
    const-string v2, "finland"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d

    goto/16 :goto_8

    :cond_4d
    move-object v1, v6

    goto/16 :goto_a

    :sswitch_55
    const-string/jumbo v2, "turkey"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5b

    goto/16 :goto_8

    :sswitch_56
    const-string/jumbo v2, "turkei"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5b

    goto/16 :goto_8

    :sswitch_57
    const-string/jumbo v2, "sweden"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4e

    goto/16 :goto_8

    :cond_4e
    move-object v1, v7

    goto/16 :goto_a

    :sswitch_58
    const-string/jumbo v2, "serbia"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f

    goto/16 :goto_8

    :cond_4f
    move-object v1, v8

    goto/16 :goto_a

    :sswitch_59
    const-string/jumbo v2, "russia"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_50

    goto/16 :goto_8

    :cond_50
    move-object v1, v9

    goto/16 :goto_a

    :sswitch_5a
    const-string v2, "albania"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    goto/16 :goto_8

    :cond_51
    move-object v1, v10

    goto/16 :goto_a

    :sswitch_5b
    const-string/jumbo v2, "turkiye"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5b

    goto/16 :goto_8

    :sswitch_5c
    const-string v2, "poland"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    goto/16 :goto_8

    :cond_52
    move-object v1, v11

    goto/16 :goto_a

    :sswitch_5d
    const-string v2, "norway"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    goto/16 :goto_8

    :cond_53
    move-object v1, v12

    goto/16 :goto_a

    :sswitch_5e
    const-string v2, "greece"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_54

    goto/16 :goto_8

    :cond_54
    move-object v1, v13

    goto/16 :goto_a

    :sswitch_5f
    const-string v2, "france"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    goto/16 :goto_8

    :cond_55
    move-object v1, v14

    goto/16 :goto_a

    :sswitch_60
    const-string v2, "cyprus"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_56

    goto/16 :goto_8

    :cond_56
    move-object v1, v15

    goto/16 :goto_a

    :sswitch_61
    const-string v2, "bulgaria"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_57

    goto/16 :goto_8

    :cond_57
    move-object/from16 v1, v16

    goto/16 :goto_a

    :sswitch_62
    const-string v2, "canada"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_58

    goto/16 :goto_8

    :cond_58
    move-object/from16 v1, v17

    goto/16 :goto_a

    :sswitch_63
    const-string v2, "brazil"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_59

    goto/16 :goto_8

    :cond_59
    move-object/from16 v1, v18

    goto/16 :goto_a

    :sswitch_64
    const-string v2, "bosnia"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5a

    goto :goto_8

    :cond_5a
    move-object/from16 v1, v19

    goto/16 :goto_a

    :sswitch_65
    const-string/jumbo v2, "t\u00fcrkiye"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5b

    goto :goto_8

    :cond_5b
    move-object/from16 v1, v20

    goto/16 :goto_a

    :sswitch_66
    const-string v2, "balkan"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5c

    goto :goto_8

    .line 656
    :cond_5c
    const-string v1, "Balkanlar"

    goto/16 :goto_a

    .line 613
    :sswitch_67
    const-string v2, "arabic"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto :goto_8

    :sswitch_68
    const-string v2, "arabia"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto :goto_8

    .line 655
    :cond_5d
    const-string v1, "Arap\u00e7a / Arap \u00dclkeleri"

    goto :goto_a

    .line 613
    :sswitch_69
    const-string v2, "macedonia"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    goto :goto_8

    :cond_5e
    move-object/from16 v1, v21

    goto :goto_a

    :sswitch_6a
    const-string/jumbo v2, "united states"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5f

    goto :goto_8

    :cond_5f
    move-object/from16 v1, v22

    goto :goto_a

    :sswitch_6b
    const-string/jumbo v2, "spanien"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_60

    goto :goto_8

    :cond_60
    move-object/from16 v1, v23

    goto :goto_a

    .line 657
    :goto_8
    invoke-interface/range {v24 .. v24}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_62

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v3

    if-eqz v3, :cond_61

    new-instance v3, Ljava/util/Locale;

    const-string/jumbo v4, "tr"

    invoke-direct {v3, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v3}, Lkotlin/text/CharsKt;->titlecase(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_9

    :cond_61
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    :goto_9
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "substring(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_62
    :goto_a
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x82b -> :sswitch_2e
        0x831 -> :sswitch_2d
        0x833 -> :sswitch_2c
        0x834 -> :sswitch_2b
        0x839 -> :sswitch_2a
        0x83f -> :sswitch_29
        0x843 -> :sswitch_28
        0x845 -> :sswitch_27
        0x850 -> :sswitch_26
        0x85e -> :sswitch_25
        0x865 -> :sswitch_24
        0x86b -> :sswitch_23
        0x876 -> :sswitch_22
        0x881 -> :sswitch_21
        0x887 -> :sswitch_20
        0x8a2 -> :sswitch_1f
        0x8ae -> :sswitch_1e
        0x8c3 -> :sswitch_1d
        0x8cc -> :sswitch_1c
        0x8db -> :sswitch_1b
        0x8de -> :sswitch_1a
        0x8eb -> :sswitch_19
        0x925 -> :sswitch_18
        0x928 -> :sswitch_17
        0x929 -> :sswitch_16
        0x92b -> :sswitch_15
        0x946 -> :sswitch_14
        0x95c -> :sswitch_13
        0x967 -> :sswitch_12
        0x96f -> :sswitch_11
        0x99e -> :sswitch_10
        0x9be -> :sswitch_f
        0x9c1 -> :sswitch_e
        0x9fb -> :sswitch_d
        0x9fc -> :sswitch_c
        0xa04 -> :sswitch_b
        0xa3d -> :sswitch_a
        0xa41 -> :sswitch_9
        0xa43 -> :sswitch_8
        0xa4e -> :sswitch_7
        0xa52 -> :sswitch_6
        0xa79 -> :sswitch_5
        0xa7e -> :sswitch_4
        0xa8c -> :sswitch_3
        0xa96 -> :sswitch_2
        0xa9e -> :sswitch_1
        0xaa5 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x77ea1cb8 -> :sswitch_6b
        -0x7229dc61 -> :sswitch_6a
        -0x5b730d9b -> :sswitch_69
        -0x5405df56 -> :sswitch_68
        -0x5405df54 -> :sswitch_67
        -0x533b7555 -> :sswitch_66
        -0x532f35ac -> :sswitch_65
        -0x5272f180 -> :sswitch_64
        -0x5250ac94 -> :sswitch_63
        -0x5185d932 -> :sswitch_62
        -0x506f14e9 -> :sswitch_61
        -0x50327a6a -> :sswitch_60
        -0x4b7d77e5 -> :sswitch_5f
        -0x49c6ef93 -> :sswitch_5e
        -0x3df91d82 -> :sswitch_5d
        -0x3a927796 -> :sswitch_5c
        -0x398d7185 -> :sswitch_5b
        -0x36e567e4 -> :sswitch_5a
        -0x36d0c7c5 -> :sswitch_59
        -0x35fe1b66 -> :sswitch_58
        -0x35065614 -> :sswitch_57
        -0x3367a962 -> :sswitch_56
        -0x3367a952 -> :sswitch_55
        -0x32d6df8a -> :sswitch_54
        -0x2e18f8dd -> :sswitch_53
        -0x2bf9445b -> :sswitch_52
        -0x269188ab -> :sswitch_51
        -0x1a4d74a8 -> :sswitch_50
        -0x171262f6 -> :sswitch_4f
        -0x15bc3985 -> :sswitch_4e
        -0x143334d8 -> :sswitch_4d
        -0xd6184fd -> :sswitch_4c
        -0x5ba14db -> :sswitch_4b
        -0x48b344d -> :sswitch_4a
        0xe96 -> :sswitch_49
        0x1c583 -> :sswitch_48
        0x2dd012 -> :sswitch_47
        0x317316 -> :sswitch_46
        0x317319 -> :sswitch_45
        0x5a3f557 -> :sswitch_44
        0x5bfec5b -> :sswitch_43
        0x5fb2937 -> :sswitch_42
        0x5fdd8a3 -> :sswitch_41
        0x6038406 -> :sswitch_40
        0x688f1c9 -> :sswitch_3f
        0x2b792e3e -> :sswitch_3e
        0x30087929 -> :sswitch_3d
        0x37aa8980 -> :sswitch_3c
        0x3a43804e -> :sswitch_3b
        0x3a5449dd -> :sswitch_3a
        0x3b847ba3 -> :sswitch_39
        0x41167bb0 -> :sswitch_38
        0x521e13d5 -> :sswitch_37
        0x53de049e -> :sswitch_36
        0x5c89bc5a -> :sswitch_35
        0x5e1e9097 -> :sswitch_34
        0x65387a90 -> :sswitch_33
        0x6b73c4e7 -> :sswitch_32
        0x6f9103f3 -> :sswitch_31
        0x73a86c4e -> :sswitch_30
        0x7dea0c7c -> :sswitch_2f
    .end sparse-switch
.end method

.method public final translateGenre(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "genre"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 662
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "ROOT"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string/jumbo v1, "vehicles"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto/16 :goto_0

    :sswitch_1
    const-string/jumbo v1, "science"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 671
    :cond_0
    const-string p1, "Bilim"

    return-object p1

    .line 662
    :sswitch_2
    const-string v1, "children"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_0

    :sswitch_3
    const-string v1, "documentaries"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_0

    :sswitch_4
    const-string/jumbo v1, "weather"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 674
    :cond_1
    const-string p1, "Hava Durumu"

    return-object p1

    .line 662
    :sswitch_5
    const-string v1, "culture"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    .line 677
    :cond_2
    const-string p1, "K\u00fclt\u00fcr"

    return-object p1

    .line 662
    :sswitch_6
    const-string v1, "animation"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_0

    :sswitch_7
    const-string v1, "cooking"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto/16 :goto_0

    :sswitch_8
    const-string v1, "classic"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_0

    :sswitch_9
    const-string v1, "classics"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_0

    .line 683
    :cond_3
    const-string p1, "Klasik"

    return-object p1

    .line 662
    :sswitch_a
    const-string v1, "documentary"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_0

    :sswitch_b
    const-string v1, "entertainment"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_0

    .line 670
    :cond_4
    const-string p1, "E\u011flence"

    return-object p1

    .line 662
    :sswitch_c
    const-string/jumbo v1, "religious"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_0

    :sswitch_d
    const-string/jumbo v1, "sport"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_0

    :sswitch_e
    const-string v1, "music"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_0

    .line 667
    :cond_5
    const-string p1, "M\u00fczik"

    return-object p1

    .line 662
    :sswitch_f
    const-string v1, "movie"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto/16 :goto_0

    :sswitch_10
    const-string v1, "films"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto/16 :goto_0

    :sswitch_11
    const-string v1, "news"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto/16 :goto_0

    .line 663
    :cond_6
    const-string p1, "Haber"

    return-object p1

    .line 662
    :sswitch_12
    const-string v1, "kids"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_0

    :sswitch_13
    const-string v1, "food"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto/16 :goto_0

    .line 675
    :cond_7
    const-string p1, "Yemek"

    return-object p1

    .line 662
    :sswitch_14
    const-string v1, "film"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto/16 :goto_0

    :sswitch_15
    const-string v1, "docs"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_0

    .line 668
    :cond_8
    const-string p1, "Belgesel"

    return-object p1

    .line 662
    :sswitch_16
    const-string v1, "auto"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto/16 :goto_0

    .line 682
    :cond_9
    const-string p1, "Otomotiv"

    return-object p1

    .line 662
    :sswitch_17
    const-string v1, "general"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_0

    .line 672
    :cond_a
    const-string p1, "Genel"

    return-object p1

    .line 662
    :sswitch_18
    const-string v1, "legislative"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto/16 :goto_0

    .line 684
    :cond_b
    const-string p1, "Meclis / Yasama"

    return-object p1

    .line 662
    :sswitch_19
    const-string v1, "educational"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_0

    :sswitch_1a
    const-string v1, "lifestyle"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_0

    .line 679
    :cond_c
    const-string p1, "Ya\u015fam"

    return-object p1

    .line 662
    :sswitch_1b
    const-string v1, "education"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_0

    .line 676
    :cond_d
    const-string p1, "E\u011fitim"

    return-object p1

    .line 662
    :sswitch_1c
    const-string/jumbo v1, "religion"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_0

    .line 673
    :cond_e
    const-string p1, "Dini"

    return-object p1

    .line 662
    :sswitch_1d
    const-string/jumbo v1, "travel"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_0

    .line 681
    :cond_f
    const-string p1, "Seyahat"

    return-object p1

    .line 662
    :sswitch_1e
    const-string/jumbo v1, "sports"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_0

    .line 664
    :cond_10
    const-string p1, "Spor"

    return-object p1

    .line 662
    :sswitch_1f
    const-string/jumbo v1, "series"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_0

    .line 666
    :cond_11
    const-string p1, "Dizi"

    return-object p1

    .line 662
    :sswitch_20
    const-string v1, "movies"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_0

    :sswitch_21
    const-string v1, "business"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_0

    .line 680
    :cond_12
    const-string p1, "Ekonomi"

    return-object p1

    .line 662
    :sswitch_22
    const-string v1, "family"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_0

    .line 669
    :cond_13
    const-string/jumbo p1, "\u00c7ocuk"

    return-object p1

    .line 662
    :sswitch_23
    const-string v1, "comedy"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    goto :goto_0

    .line 678
    :cond_14
    const-string p1, "Komedi"

    return-object p1

    .line 662
    :sswitch_24
    const-string v1, "cinema"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_0

    .line 665
    :cond_15
    const-string p1, "Sinema"

    return-object p1

    .line 685
    :goto_0
    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v2

    if-eqz v2, :cond_16

    new-instance v2, Ljava/util/Locale;

    const-string/jumbo v3, "tr"

    invoke-direct {v2, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lkotlin/text/CharsKt;->titlecase(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_16
    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    :goto_1
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v1, "substring(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_17
    return-object p1

    :sswitch_data_0
    .sparse-switch
        -0x51150d0f -> :sswitch_24
        -0x50c0f567 -> :sswitch_23
        -0x4c67a49c -> :sswitch_22
        -0x445b4040 -> :sswitch_21
        -0x3fac58bd -> :sswitch_20
        -0x35fe0189 -> :sswitch_1f
        -0x35643881 -> :sswitch_1e
        -0x339980e6 -> :sswitch_1d
        -0x20a132cf -> :sswitch_1c
        -0x11549858 -> :sswitch_1b
        -0x112593cb -> :sswitch_1a
        -0xe8fd62d -> :sswitch_19
        -0xa61a76f -> :sswitch_18
        -0x4c6f718 -> :sswitch_17
        0x2dddaf -> :sswitch_16
        0x2f223b -> :sswitch_15
        0x2ff584 -> :sswitch_14
        0x300c5e -> :sswitch_13
        0x323a6d -> :sswitch_12
        0x338ad3 -> :sswitch_11
        0x5cebb6f -> :sswitch_10
        0x6343f30 -> :sswitch_f
        0x636ee25 -> :sswitch_e
        0x6892774 -> :sswitch_d
        0xc7ada3b -> :sswitch_c
        0x1dcd7f88 -> :sswitch_b
        0x1e334f6d -> :sswitch_a
        0x2945da21 -> :sswitch_9
        0x32e13892 -> :sswitch_8
        0x38c1439a -> :sswitch_7
        0x42ab1b84 -> :sswitch_6
        0x42d855ae -> :sswitch_5
        0x48ec37f4 -> :sswitch_4
        0x5e9cf8cb -> :sswitch_3
        0x62ea5dff -> :sswitch_2
        0x72539a64 -> :sswitch_1
        0x780e56c7 -> :sswitch_0
    .end sparse-switch
.end method
