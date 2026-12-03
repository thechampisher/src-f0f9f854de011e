.class public final Lcom/gunes/tv/ConfiguredDataSourceFactory;
.super Ljava/lang/Object;
.source "ConfiguredDataSourceFactory.kt"

# interfaces
.implements Landroidx/media3/datasource/DataSource$Factory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \u00102\u00020\u0001:\u0001\u0010B;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0014\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u0008\u0010\u000e\u001a\u00020\u000fH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\rR\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/gunes/tv/ConfiguredDataSourceFactory;",
        "Landroidx/media3/datasource/DataSource$Factory;",
        "context",
        "Landroid/content/Context;",
        "initialHeaders",
        "",
        "",
        "playbackRequestId",
        "",
        "isPreviewExtractor",
        "",
        "<init>",
        "(Landroid/content/Context;Ljava/util/Map;Ljava/lang/Long;Z)V",
        "Ljava/lang/Long;",
        "createDataSource",
        "Landroidx/media3/datasource/DataSource;",
        "Companion",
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

.field public static final Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

.field private static final DISALLOWED_REQUEST_HEADERS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final TAG:Ljava/lang/String; = "ConfiguredDSFactory"

.field private static final httpClient:Lokhttp3/OkHttpClient;

.field private static final playbackCallFactory:Lokhttp3/Call$Factory;


# instance fields
.field private final context:Landroid/content/Context;

.field private final initialHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final isPreviewExtractor:Z

.field private final playbackRequestId:Ljava/lang/Long;


# direct methods
.method public static synthetic $r8$lambda$ge3sAV9hjRY7jAdfIOyIhfYeEOk(Lokhttp3/OkHttpClient$Builder;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ConfiguredDataSourceFactory;->playbackCallFactory$lambda$0(Lokhttp3/OkHttpClient$Builder;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->$stable:I

    .line 26
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->newAppOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v2, 0xf

    .line 27
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v4}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v2, 0x19

    .line 28
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v4}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 29
    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 30
    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient$Builder;->followSslRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 31
    new-instance v3, Lcom/gunes/tv/HlsPlaylistTimeoutInterceptor;

    invoke-direct {v3}, Lcom/gunes/tv/HlsPlaylistTimeoutInterceptor;-><init>()V

    check-cast v3, Lokhttp3/Interceptor;

    invoke-virtual {v0, v3}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 32
    new-instance v3, Lcom/gunes/tv/CronetBridgeInterceptor;

    invoke-direct {v3, v1, v2, v1}, Lcom/gunes/tv/CronetBridgeInterceptor;-><init>(Landroid/content/Context;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v3, Lokhttp3/Interceptor;

    invoke-virtual {v0, v3}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 33
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->httpClient:Lokhttp3/OkHttpClient;

    .line 35
    new-instance v0, Lcom/gunes/tv/ConfiguredDataSourceFactory$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/gunes/tv/ConfiguredDataSourceFactory$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lcom/gunes/tv/AppHttpSecurityKt;->buildTrustedResolverScopedCallFactory(Lkotlin/jvm/functions/Function1;)Lokhttp3/Call$Factory;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->playbackCallFactory:Lokhttp3/Call$Factory;

    .line 45
    const-string/jumbo v5, "upgrade"

    const-string v6, "accept-encoding"

    const-string v1, "host"

    const-string v2, "connection"

    const-string v3, "content-length"

    const-string/jumbo v4, "transfer-encoding"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    .line 44
    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->DISALLOWED_REQUEST_HEADERS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/Map;Ljava/lang/Long;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Long;",
            "Z)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->context:Landroid/content/Context;

    .line 17
    iput-object p2, p0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->initialHeaders:Ljava/util/Map;

    .line 18
    iput-object p3, p0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->playbackRequestId:Ljava/lang/Long;

    .line 19
    iput-boolean p4, p0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->isPreviewExtractor:Z

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Ljava/util/Map;Ljava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    const/4 p3, 0x0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    const/4 p4, 0x0

    .line 15
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/ConfiguredDataSourceFactory;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/lang/Long;Z)V

    return-void
.end method

.method public static final synthetic access$getDISALLOWED_REQUEST_HEADERS$cp()Ljava/util/Set;
    .locals 1

    .line 14
    sget-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->DISALLOWED_REQUEST_HEADERS:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getHttpClient$cp()Lokhttp3/OkHttpClient;
    .locals 1

    .line 14
    sget-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->httpClient:Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private static final playbackCallFactory$lambda$0(Lokhttp3/OkHttpClient$Builder;)Lkotlin/Unit;
    .locals 3

    const-string v0, "$this$buildTrustedResolverScopedCallFactory"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v0, 0xf

    .line 36
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, v2}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    const-wide/16 v0, 0x19

    .line 37
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, v2}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    const/4 v0, 0x1

    .line 38
    invoke-virtual {p0, v0}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    .line 39
    invoke-virtual {p0, v0}, Lokhttp3/OkHttpClient$Builder;->followSslRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    .line 40
    new-instance v1, Lcom/gunes/tv/HlsPlaylistTimeoutInterceptor;

    invoke-direct {v1}, Lcom/gunes/tv/HlsPlaylistTimeoutInterceptor;-><init>()V

    check-cast v1, Lokhttp3/Interceptor;

    invoke-virtual {p0, v1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    .line 41
    new-instance v1, Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;

    invoke-direct {v1}, Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;-><init>()V

    check-cast v1, Lokhttp3/Interceptor;

    invoke-virtual {p0, v1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    .line 42
    new-instance v1, Lcom/gunes/tv/CronetBridgeInterceptor;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0, v2}, Lcom/gunes/tv/CronetBridgeInterceptor;-><init>(Landroid/content/Context;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v1, Lokhttp3/Interceptor;

    invoke-virtual {p0, v1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    .line 43
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public createDataSource()Landroidx/media3/datasource/DataSource;
    .locals 5

    .line 58
    sget-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    iget-object v1, p0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->initialHeaders:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->sanitizeHeaders(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 61
    iget-object v1, p0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->context:Landroid/content/Context;

    invoke-static {v1}, Landroidx/media3/exoplayer/upstream/DefaultBandwidthMeter;->getSingletonInstance(Landroid/content/Context;)Landroidx/media3/exoplayer/upstream/DefaultBandwidthMeter;

    move-result-object v1

    const-string v2, "getSingletonInstance(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    new-instance v2, Landroidx/media3/datasource/okhttp/OkHttpDataSource$Factory;

    sget-object v3, Lcom/gunes/tv/ConfiguredDataSourceFactory;->playbackCallFactory:Lokhttp3/Call$Factory;

    invoke-direct {v2, v3}, Landroidx/media3/datasource/okhttp/OkHttpDataSource$Factory;-><init>(Lokhttp3/Call$Factory;)V

    .line 63
    check-cast v1, Landroidx/media3/datasource/TransferListener;

    invoke-virtual {v2, v1}, Landroidx/media3/datasource/okhttp/OkHttpDataSource$Factory;->setTransferListener(Landroidx/media3/datasource/TransferListener;)Landroidx/media3/datasource/okhttp/OkHttpDataSource$Factory;

    move-result-object v2

    const-string/jumbo v3, "setTransferListener(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 64
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 65
    :cond_0
    invoke-virtual {v2, v0}, Landroidx/media3/datasource/okhttp/OkHttpDataSource$Factory;->setDefaultRequestProperties(Ljava/util/Map;)Landroidx/media3/datasource/okhttp/OkHttpDataSource$Factory;

    .line 67
    :cond_1
    :goto_0
    new-instance v3, Landroidx/media3/datasource/DefaultDataSource$Factory;

    iget-object v4, p0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->context:Landroid/content/Context;

    check-cast v2, Landroidx/media3/datasource/DataSource$Factory;

    invoke-direct {v3, v4, v2}, Landroidx/media3/datasource/DefaultDataSource$Factory;-><init>(Landroid/content/Context;Landroidx/media3/datasource/DataSource$Factory;)V

    .line 68
    invoke-virtual {v3, v1}, Landroidx/media3/datasource/DefaultDataSource$Factory;->setTransferListener(Landroidx/media3/datasource/TransferListener;)Landroidx/media3/datasource/DefaultDataSource$Factory;

    move-result-object v1

    .line 69
    invoke-virtual {v1}, Landroidx/media3/datasource/DefaultDataSource$Factory;->createDataSource()Landroidx/media3/datasource/DefaultDataSource;

    move-result-object v1

    const-string v2, "createDataSource(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    new-instance v2, Lcom/gunes/tv/SmartCronetDataSource;

    check-cast v1, Landroidx/media3/datasource/DataSource;

    iget-object v3, p0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->playbackRequestId:Ljava/lang/Long;

    invoke-direct {v2, v1, v0, v3}, Lcom/gunes/tv/SmartCronetDataSource;-><init>(Landroidx/media3/datasource/DataSource;Ljava/util/Map;Ljava/lang/Long;)V

    .line 71
    new-instance v0, Lcom/gunes/tv/SharedSegmentCachingDataSource;

    check-cast v2, Landroidx/media3/datasource/DataSource;

    iget-boolean v1, p0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->isPreviewExtractor:Z

    invoke-direct {v0, v2, v1}, Lcom/gunes/tv/SharedSegmentCachingDataSource;-><init>(Landroidx/media3/datasource/DataSource;Z)V

    check-cast v0, Landroidx/media3/datasource/DataSource;

    return-object v0
.end method
