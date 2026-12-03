.class public final Lcom/gunes/tv/AppHttpSecurityKt;
.super Ljava/lang/Object;
.source "AppHttpSecurity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000`\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u0006\u0010\u0015\u001a\u00020\u0016\u001a\u0006\u0010\u0017\u001a\u00020\u0016\u001a\u0006\u0010\u0018\u001a\u00020\u0016\u001a\u0012\u0010\u0019\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u001a\u001a\u00020\u0001H\u0002\u001a\u000e\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u0001\u001a\u0018\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00012\u0006\u0010 \u001a\u00020\u0001H\u0000\u001a\u0010\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001a\u001a\u00020!H\u0000\u001a\u000e\u0010\"\u001a\u00020#2\u0006\u0010\u001a\u001a\u00020$\u001a\u001f\u0010%\u001a\u00020&2\u0017\u0010\'\u001a\u0013\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001c0(\u00a2\u0006\u0002\u0008)\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"N\u0010\u0002\u001aB\u0012\u000c\u0012\n \u0004*\u0004\u0018\u00010\u00010\u0001\u0012\u000c\u0012\n \u0004*\u0004\u0018\u00010\u00050\u0005 \u0004* \u0012\u000c\u0012\n \u0004*\u0004\u0018\u00010\u00010\u0001\u0012\u000c\u0012\n \u0004*\u0004\u0018\u00010\u00050\u0005\u0018\u00010\u00030\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u001b\u0010\u0006\u001a\u00020\u00078BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\n\u0010\u000b\u001a\u0004\u0008\u0008\u0010\t\"\u001b\u0010\u000c\u001a\u00020\r8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0010\u0010\u000b\u001a\u0004\u0008\u000e\u0010\u000f\"\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006*"
    }
    d2 = {
        "HTTP_SECURITY_TAG",
        "",
        "trustedResolverTlsBypassHosts",
        "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;",
        "kotlin.jvm.PlatformType",
        "",
        "trustAllCertificates",
        "Ljavax/net/ssl/X509TrustManager;",
        "getTrustAllCertificates",
        "()Ljavax/net/ssl/X509TrustManager;",
        "trustAllCertificates$delegate",
        "Lkotlin/Lazy;",
        "unsafeSslSocketFactory",
        "Ljavax/net/ssl/SSLSocketFactory;",
        "getUnsafeSslSocketFactory",
        "()Ljavax/net/ssl/SSLSocketFactory;",
        "unsafeSslSocketFactory$delegate",
        "unsafeHostnameVerifier",
        "Ljavax/net/ssl/HostnameVerifier;",
        "appSharedConnectionPool",
        "Lokhttp3/ConnectionPool;",
        "newSafeOkHttpBuilder",
        "Lokhttp3/OkHttpClient$Builder;",
        "newAppOkHttpBuilder",
        "newLenientOkHttpBuilder",
        "extractHttpsHost",
        "url",
        "rememberTrustedResolverHostForTemporaryTlsBypass",
        "",
        "resolvedUrl",
        "shouldBypassTlsValidation",
        "protocol",
        "host",
        "Lokhttp3/HttpUrl;",
        "openAppConnection",
        "Ljava/net/HttpURLConnection;",
        "Ljava/net/URL;",
        "buildTrustedResolverScopedCallFactory",
        "Lokhttp3/Call$Factory;",
        "configure",
        "Lkotlin/Function1;",
        "Lkotlin/ExtensionFunctionType;",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final HTTP_SECURITY_TAG:Ljava/lang/String; = "AppHttpSecurity"

.field private static final appSharedConnectionPool:Lokhttp3/ConnectionPool;

.field private static final trustAllCertificates$delegate:Lkotlin/Lazy;

.field private static final trustedResolverTlsBypassHosts:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final unsafeHostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

.field private static final unsafeSslSocketFactory$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$I1DKUGUrfbNkP0cb47EU64_y7Yk()Lcom/gunes/tv/AppHttpSecurityKt$trustAllCertificates$2$1;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->trustAllCertificates_delegate$lambda$0()Lcom/gunes/tv/AppHttpSecurityKt$trustAllCertificates$2$1;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$T6vUFC2o6LVZPwP_2xW_rH9Z7MY()Ljavax/net/ssl/SSLSocketFactory;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->unsafeSslSocketFactory_delegate$lambda$0()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$preY2iIovM7yeNeQ4OlZKu-Ul90(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AppHttpSecurityKt;->unsafeHostnameVerifier$lambda$0(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 27
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AppHttpSecurityKt;->trustedResolverTlsBypassHosts:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 29
    new-instance v0, Lcom/gunes/tv/AppHttpSecurityKt$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/gunes/tv/AppHttpSecurityKt$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AppHttpSecurityKt;->trustAllCertificates$delegate:Lkotlin/Lazy;

    .line 39
    new-instance v0, Lcom/gunes/tv/AppHttpSecurityKt$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/gunes/tv/AppHttpSecurityKt$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AppHttpSecurityKt;->unsafeSslSocketFactory$delegate:Lkotlin/Lazy;

    .line 45
    new-instance v0, Lcom/gunes/tv/AppHttpSecurityKt$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/gunes/tv/AppHttpSecurityKt$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/gunes/tv/AppHttpSecurityKt;->unsafeHostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    .line 47
    new-instance v0, Lokhttp3/ConnectionPool;

    const-wide/16 v1, 0x5

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const/16 v4, 0x20

    invoke-direct {v0, v4, v1, v2, v3}, Lokhttp3/ConnectionPool;-><init>(IJLjava/util/concurrent/TimeUnit;)V

    sput-object v0, Lcom/gunes/tv/AppHttpSecurityKt;->appSharedConnectionPool:Lokhttp3/ConnectionPool;

    return-void
.end method

.method public static final buildTrustedResolverScopedCallFactory(Lkotlin/jvm/functions/Function1;)Lokhttp3/Call$Factory;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lokhttp3/OkHttpClient$Builder;",
            "Lkotlin/Unit;",
            ">;)",
            "Lokhttp3/Call$Factory;"
        }
    .end annotation

    const-string v0, "configure"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->newSafeOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    .line 114
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->newSafeOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    .line 115
    invoke-interface {p0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->getUnsafeSslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p0

    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->getTrustAllCertificates()Ljavax/net/ssl/X509TrustManager;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/X509TrustManager;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p0

    .line 117
    sget-object v1, Lcom/gunes/tv/AppHttpSecurityKt;->unsafeHostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {p0, v1}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p0

    .line 118
    invoke-virtual {p0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p0

    .line 120
    new-instance v1, Lcom/gunes/tv/AppHttpSecurityKt$buildTrustedResolverScopedCallFactory$1;

    invoke-direct {v1, p0, v0}, Lcom/gunes/tv/AppHttpSecurityKt$buildTrustedResolverScopedCallFactory$1;-><init>(Lokhttp3/OkHttpClient;Lokhttp3/OkHttpClient;)V

    check-cast v1, Lokhttp3/Call$Factory;

    return-object v1
.end method

.method private static final extractHttpsHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    .line 68
    :try_start_0
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 69
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object p0, v0

    .line 70
    :goto_0
    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "https"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    move-object v1, p0

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_2

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    return-object p0

    :catch_0
    :cond_2
    :goto_1
    return-object v0
.end method

.method private static final getTrustAllCertificates()Ljavax/net/ssl/X509TrustManager;
    .locals 1

    .line 29
    sget-object v0, Lcom/gunes/tv/AppHttpSecurityKt;->trustAllCertificates$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/X509TrustManager;

    return-object v0
.end method

.method private static final getUnsafeSslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;
    .locals 2

    .line 39
    sget-object v0, Lcom/gunes/tv/AppHttpSecurityKt;->unsafeSslSocketFactory$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getValue(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljavax/net/ssl/SSLSocketFactory;

    return-object v0
.end method

.method public static final newAppOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;
    .locals 1

    .line 60
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->newSafeOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static final newLenientOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;
    .locals 3

    .line 62
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->newSafeOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 63
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->getUnsafeSslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->getTrustAllCertificates()Ljavax/net/ssl/X509TrustManager;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/X509TrustManager;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 64
    sget-object v1, Lcom/gunes/tv/AppHttpSecurityKt;->unsafeHostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static final newSafeOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;
    .locals 2

    .line 56
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    .line 57
    sget-object v1, Lcom/gunes/tv/AppHttpSecurityKt;->appSharedConnectionPool:Lokhttp3/ConnectionPool;

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->connectionPool(Lokhttp3/ConnectionPool;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 58
    sget-object v1, Lcom/gunes/tv/FastIpv4FirstDns;->INSTANCE:Lcom/gunes/tv/FastIpv4FirstDns;

    check-cast v1, Lokhttp3/Dns;

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->dns(Lokhttp3/Dns;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static final openAppConnection(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .locals 3

    const-string/jumbo v0, "url"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    .line 99
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 100
    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p0

    const-string v2, "getProtocol(...)"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lcom/gunes/tv/AppHttpSecurityKt;->shouldBypassTlsValidation(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 102
    instance-of p0, v0, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz p0, :cond_0

    .line 106
    move-object p0, v0

    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->getUnsafeSslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 107
    sget-object v1, Lcom/gunes/tv/AppHttpSecurityKt;->unsafeHostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {p0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    .line 109
    :cond_0
    const-string p0, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method public static final rememberTrustedResolverHostForTemporaryTlsBypass(Ljava/lang/String;)V
    .locals 2

    const-string/jumbo v0, "resolvedUrl"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    invoke-static {p0}, Lcom/gunes/tv/AppHttpSecurityKt;->extractHttpsHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 78
    :cond_0
    sget-object v0, Lcom/gunes/tv/AppHttpSecurityKt;->trustedResolverTlsBypassHosts:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string/jumbo v1, "trustedResolverTlsBypassHosts"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0, p0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static final shouldBypassTlsValidation(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const-string v0, "protocol"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "host"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    const-string v0, "https"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 91
    :cond_0
    sget-object p0, Lcom/gunes/tv/AppHttpSecurityKt;->trustedResolverTlsBypassHosts:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final shouldBypassTlsValidation(Lokhttp3/HttpUrl;)Z
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    invoke-virtual {p0}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/gunes/tv/AppHttpSecurityKt;->shouldBypassTlsValidation(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static final trustAllCertificates_delegate$lambda$0()Lcom/gunes/tv/AppHttpSecurityKt$trustAllCertificates$2$1;
    .locals 1

    .line 30
    new-instance v0, Lcom/gunes/tv/AppHttpSecurityKt$trustAllCertificates$2$1;

    invoke-direct {v0}, Lcom/gunes/tv/AppHttpSecurityKt$trustAllCertificates$2$1;-><init>()V

    return-object v0
.end method

.method private static final unsafeHostnameVerifier$lambda$0(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method private static final unsafeSslSocketFactory_delegate$lambda$0()Ljavax/net/ssl/SSLSocketFactory;
    .locals 4

    .line 40
    const-string v0, "TLS"

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    .line 41
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->getTrustAllCertificates()Ljavax/net/ssl/X509TrustManager;

    move-result-object v1

    filled-new-array {v1}, [Ljavax/net/ssl/X509TrustManager;

    move-result-object v1

    check-cast v1, [Ljavax/net/ssl/TrustManager;

    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 42
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    return-object v0
.end method
