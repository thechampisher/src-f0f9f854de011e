.class public final Lcom/gunes/tv/SmartCronetDataSource;
.super Ljava/lang/Object;
.source "SmartCronetDataSource.kt"

# interfaces
.implements Landroidx/media3/datasource/DataSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SmartCronetDataSource$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSmartCronetDataSource.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SmartCronetDataSource.kt\ncom/gunes/tv/SmartCronetDataSource\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,451:1\n2746#2,3:452\n295#2,2:455\n774#2:458\n865#2,2:459\n295#2,2:461\n1761#2,3:463\n295#2,2:466\n774#2:468\n865#2,2:469\n1869#2,2:471\n295#2,2:473\n295#2,2:475\n774#2:477\n865#2,2:478\n1869#2,2:480\n774#2:482\n865#2,2:483\n1869#2,2:485\n1#3:457\n*S KotlinDebug\n*F\n+ 1 SmartCronetDataSource.kt\ncom/gunes/tv/SmartCronetDataSource\n*L\n87#1:452,3\n93#1:455,2\n98#1:458\n98#1:459,2\n109#1:461,2\n146#1:463,3\n178#1:466,2\n183#1:468\n183#1:469,2\n183#1:471,2\n185#1:473,2\n213#1:475,2\n219#1:477\n219#1:478,2\n219#1:480,2\n243#1:482\n243#1:483,2\n243#1:485,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000d\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0010%\n\u0002\u0008\u000c\n\u0002\u0010\u0003\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 82\u00020\u0001:\u00018B1\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0014\u0010\u0003\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0005H\u0002J\u0010\u0010\u0014\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0005H\u0002J\u0010\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0005H\u0002J(\u0010\u0016\u001a\u00020\u0017*\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00182\u0006\u0010\u0019\u001a\u00020\u00052\u0006\u0010\u001a\u001a\u00020\u0005H\u0002J(\u0010\u001b\u001a\u00020\u0017*\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00182\u0006\u0010\u0019\u001a\u00020\u00052\u0006\u0010\u001a\u001a\u00020\u0005H\u0002J\u0018\u0010\u001c\u001a\u00020\u0017*\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0018H\u0002J$\u0010\u001d\u001a\u00020\u00172\u0012\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00182\u0006\u0010\u001f\u001a\u00020\u0005H\u0002J$\u0010 \u001a\u00020\u00172\u0006\u0010\u0013\u001a\u00020\u00052\u0012\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0018H\u0002J$\u0010!\u001a\u00020\u00172\u0006\u0010\u0013\u001a\u00020\u00052\u0012\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0018H\u0002J0\u0010\"\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00042\u0006\u0010\u0013\u001a\u00020\u00052\u0012\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004H\u0002J\u0010\u0010#\u001a\u00020\u00122\u0006\u0010$\u001a\u00020%H\u0002J\u0010\u0010&\u001a\u00020\u00122\u0006\u0010$\u001a\u00020%H\u0002J\u0010\u0010\'\u001a\u00020\u00172\u0006\u0010(\u001a\u00020)H\u0016J\u0010\u0010*\u001a\u00020\u00072\u0006\u0010+\u001a\u00020,H\u0016J \u0010-\u001a\u00020.2\u0006\u0010/\u001a\u0002002\u0006\u00101\u001a\u00020.2\u0006\u00102\u001a\u00020.H\u0016J\n\u00103\u001a\u0004\u0018\u000104H\u0016J\u001a\u00105\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u0005060\u0004H\u0016J\u0008\u00107\u001a\u00020\u0017H\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0003\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\nR\u000e\u0010\u000b\u001a\u00020\u0005X\u0082D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u00069"
    }
    d2 = {
        "Lcom/gunes/tv/SmartCronetDataSource;",
        "Landroidx/media3/datasource/DataSource;",
        "httpDataSource",
        "defaultHeaders",
        "",
        "",
        "playbackRequestId",
        "",
        "<init>",
        "(Landroidx/media3/datasource/DataSource;Ljava/util/Map;Ljava/lang/Long;)V",
        "Ljava/lang/Long;",
        "TAG",
        "currentResolvedUrl",
        "currentClassifiedUrl",
        "browserUserAgent",
        "getBrowserUserAgent",
        "()Ljava/lang/String;",
        "isLikelyHlsPlaylist",
        "",
        "url",
        "isLikelyMediaSegment",
        "isLikelyBrowserProtectedHlsRequest",
        "putIfMissingHeader",
        "",
        "",
        "name",
        "value",
        "putOrReplaceHeader",
        "removeDisallowedHeaders",
        "normalizeBareRefererHeader",
        "headers",
        "requestUrl",
        "addWebViewCookies",
        "addBrowserLikeHlsHeaders",
        "buildBrowserFallbackHeaders",
        "isForbiddenResponse",
        "error",
        "",
        "isRateLimitedResponse",
        "addTransferListener",
        "transferListener",
        "Landroidx/media3/datasource/TransferListener;",
        "open",
        "dataSpec",
        "Landroidx/media3/datasource/DataSpec;",
        "read",
        "",
        "buffer",
        "",
        "offset",
        "length",
        "getUri",
        "Landroid/net/Uri;",
        "getResponseHeaders",
        "",
        "close",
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

.field private static final COOKIE_CACHE_TTL_MS:J = 0x493e0L

.field public static final Companion:Lcom/gunes/tv/SmartCronetDataSource$Companion;

.field private static final cookieCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field private static lastDetectedThumbnailBaseUrl:Ljava/lang/String;

.field private static lastDetectedThumbnailHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static thumbnailBaseDetected:Z

.field private static thumbnailUrlObserver:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final TAG:Ljava/lang/String;

.field private currentClassifiedUrl:Ljava/lang/String;

.field private currentResolvedUrl:Ljava/lang/String;

.field private final defaultHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final httpDataSource:Landroidx/media3/datasource/DataSource;

.field private final playbackRequestId:Ljava/lang/Long;


# direct methods
.method public static synthetic $r8$lambda$lusSlkA3g8sUTGAaj2HJF5dVQeA(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SmartCronetDataSource;->open$lambda$2(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/SmartCronetDataSource$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/SmartCronetDataSource$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/SmartCronetDataSource;->Companion:Lcom/gunes/tv/SmartCronetDataSource$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/SmartCronetDataSource;->$stable:I

    .line 50
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/SmartCronetDataSource;->cookieCache:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public constructor <init>(Landroidx/media3/datasource/DataSource;Ljava/util/Map;Ljava/lang/Long;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/datasource/DataSource;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Long;",
            ")V"
        }
    .end annotation

    const-string v0, "httpDataSource"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    .line 15
    iput-object p2, p0, Lcom/gunes/tv/SmartCronetDataSource;->defaultHeaders:Ljava/util/Map;

    .line 16
    iput-object p3, p0, Lcom/gunes/tv/SmartCronetDataSource;->playbackRequestId:Ljava/lang/Long;

    .line 19
    const-string p1, "SmartHttpLog"

    iput-object p1, p0, Lcom/gunes/tv/SmartCronetDataSource;->TAG:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/media3/datasource/DataSource;Ljava/util/Map;Ljava/lang/Long;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 13
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SmartCronetDataSource;-><init>(Landroidx/media3/datasource/DataSource;Ljava/util/Map;Ljava/lang/Long;)V

    return-void
.end method

.method public static final synthetic access$getLastDetectedThumbnailBaseUrl$cp()Ljava/lang/String;
    .locals 1

    .line 12
    sget-object v0, Lcom/gunes/tv/SmartCronetDataSource;->lastDetectedThumbnailBaseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getLastDetectedThumbnailHeaders$cp()Ljava/util/Map;
    .locals 1

    .line 12
    sget-object v0, Lcom/gunes/tv/SmartCronetDataSource;->lastDetectedThumbnailHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public static final synthetic access$getThumbnailUrlObserver$cp()Lkotlin/jvm/functions/Function1;
    .locals 1

    .line 12
    sget-object v0, Lcom/gunes/tv/SmartCronetDataSource;->thumbnailUrlObserver:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public static final synthetic access$setLastDetectedThumbnailBaseUrl$cp(Ljava/lang/String;)V
    .locals 0

    .line 12
    sput-object p0, Lcom/gunes/tv/SmartCronetDataSource;->lastDetectedThumbnailBaseUrl:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setLastDetectedThumbnailHeaders$cp(Ljava/util/Map;)V
    .locals 0

    .line 12
    sput-object p0, Lcom/gunes/tv/SmartCronetDataSource;->lastDetectedThumbnailHeaders:Ljava/util/Map;

    return-void
.end method

.method public static final synthetic access$setThumbnailBaseDetected$cp(Z)V
    .locals 0

    .line 12
    sput-boolean p0, Lcom/gunes/tv/SmartCronetDataSource;->thumbnailBaseDetected:Z

    return-void
.end method

.method public static final synthetic access$setThumbnailUrlObserver$cp(Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 12
    sput-object p0, Lcom/gunes/tv/SmartCronetDataSource;->thumbnailUrlObserver:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method private final addBrowserLikeHlsHeaders(Ljava/lang/String;Ljava/util/Map;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 169
    invoke-direct {p0, p1}, Lcom/gunes/tv/SmartCronetDataSource;->isLikelyBrowserProtectedHlsRequest(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 171
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/SmartCronetDataSource;->isLikelyHlsPlaylist(Ljava/lang/String;)Z

    move-result v0

    .line 172
    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/SmartCronetDataSource;->normalizeBareRefererHeader(Ljava/util/Map;Ljava/lang/String;)V

    .line 173
    const-string p1, "Accept"

    const-string v1, "*/*"

    invoke-direct {p0, p2, p1, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    const-string p1, "Accept-Language"

    const-string/jumbo v1, "tr-TR,tr;q=0.9,en-US,en;q=0.8"

    invoke-direct {p0, p2, p1, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    const-string p1, "Cache-Control"

    const-string v1, "no-cache"

    invoke-direct {p0, p2, p1, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    const-string p1, "Pragma"

    invoke-direct {p0, p2, p1, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 466
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/util/Map$Entry;

    .line 178
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "User-Agent"

    invoke-static {v4, v5, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_0
    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_4

    .line 179
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/SmartCronetDataSource;->getBrowserUserAgent()Ljava/lang/String;

    move-result-object p1

    .line 181
    :cond_4
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const-string v4, "Firefox"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    const-string v5, "Sec-CH-UA"

    if-nez v4, :cond_c

    const-string v4, "Gecko/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_2

    .line 185
    :cond_5
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 473
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    .line 185
    invoke-static {v6, v5, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_1

    :cond_7
    move-object v4, v2

    :goto_1
    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_8

    .line 186
    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    :cond_8
    if-eqz v2, :cond_9

    .line 187
    check-cast v2, Ljava/lang/CharSequence;

    const-string v1, "Android WebView"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v2, v1, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_b

    :cond_9
    if-eqz v4, :cond_a

    .line 188
    invoke-interface {p2, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 189
    :cond_a
    sget-object v1, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v1, p1}, Lcom/gunes/tv/BrowserIdentityProfile;->buildSecChUa(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    :cond_b
    sget-object v1, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v1, p1}, Lcom/gunes/tv/BrowserIdentityProfile;->buildSecChUaMobile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Sec-CH-UA-Mobile"

    invoke-direct {p0, p2, v2, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    sget-object v1, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v1, p1}, Lcom/gunes/tv/BrowserIdentityProfile;->buildSecChUaPlatform(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "Sec-CH-UA-Platform"

    invoke-direct {p0, p2, v1, p1}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 183
    :cond_c
    :goto_2
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 468
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 469
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    .line 183
    invoke-static {v4, v5, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 469
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 470
    :cond_e
    check-cast v1, Ljava/util/List;

    .line 468
    check-cast v1, Ljava/lang/Iterable;

    .line 471
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 183
    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 195
    :cond_f
    :goto_5
    const-string p1, "Sec-Fetch-Site"

    const-string v1, "cross-site"

    invoke-direct {p0, p2, p1, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    const-string p1, "Sec-Fetch-Storage-Access"

    const-string v1, "active"

    invoke-direct {p0, p2, p1, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    const-string p1, "Priority"

    const-string v1, "Sec-Fetch-Mode"

    const-string v2, "Sec-Fetch-Dest"

    if-eqz v0, :cond_10

    .line 198
    const-string v0, "empty"

    invoke-direct {p0, p2, v2, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    const-string v0, "cors"

    invoke-direct {p0, p2, v1, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    const-string/jumbo v0, "u=1, i"

    invoke-direct {p0, p2, p1, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 202
    :cond_10
    const-string v0, "Accept-Encoding"

    const-string v3, "identity;q=1, *;q=0"

    invoke-direct {p0, p2, v0, v3}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    const-string/jumbo v0, "video"

    invoke-direct {p0, p2, v2, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    const-string v0, "no-cors"

    invoke-direct {p0, p2, v1, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    const-string v0, "i"

    invoke-direct {p0, p2, p1, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final addWebViewCookies(Ljava/lang/String;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 146
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 463
    instance-of v1, v0, Ljava/util/Collection;

    const-string v2, "Cookie"

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 464
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 146
    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 147
    :cond_2
    :goto_0
    const-string v0, "content://"

    invoke-static {p1, v0, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "file://"

    invoke-static {p1, v0, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_5

    :cond_3
    const/4 v0, 0x0

    .line 148
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/SmartCronetDataSource;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v1, v0

    :goto_1
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_2
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    move-object v1, v0

    :cond_5
    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_6

    goto/16 :goto_5

    .line 149
    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 150
    sget-object v5, Lcom/gunes/tv/SmartCronetDataSource;->cookieCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlin/Pair;

    if-eqz v5, :cond_7

    .line 151
    invoke-virtual {v5}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    cmp-long v6, v3, v6

    if-gez v6, :cond_7

    .line 152
    invoke-virtual {v5}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_4

    .line 154
    :cond_7
    :try_start_1
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v5, p0

    check-cast v5, Lcom/gunes/tv/SmartCronetDataSource;

    .line 155
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 154
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 156
    :goto_3
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    move-object p1, v0

    :cond_8
    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_9

    move-object v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_9

    move-object v0, p1

    :cond_9
    if-eqz v0, :cond_a

    .line 158
    sget-object p1, Lcom/gunes/tv/SmartCronetDataSource;->cookieCache:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast p1, Ljava/util/Map;

    new-instance v5, Lkotlin/Pair;

    const-wide/32 v6, 0x493e0

    add-long/2addr v3, v6

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-direct {v5, v0, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    move-object p1, v0

    .line 162
    :goto_4
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_c

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_5

    .line 163
    :cond_b
    invoke-interface {p2, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    :goto_5
    return-void
.end method

.method private final buildBrowserFallbackHeaders(Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 210
    invoke-static {p2}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    .line 213
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 475
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "User-Agent"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/util/Map$Entry;

    .line 213
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, v2, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v0, v3

    .line 214
    :goto_1
    sget-object v1, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/BrowserIdentityProfile;->sanitizeWebViewUserAgent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-direct {p0}, Lcom/gunes/tv/SmartCronetDataSource;->getBrowserUserAgent()Ljava/lang/String;

    move-result-object v0

    :cond_3
    check-cast v0, Ljava/lang/String;

    .line 216
    invoke-direct {p0, p2, v2, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "Firefox"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    const-string v5, "Sec-CH-UA"

    if-nez v2, :cond_5

    const-string v2, "Gecko/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_2

    .line 221
    :cond_4
    sget-object v1, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/BrowserIdentityProfile;->buildSecChUa(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p2, v5, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    sget-object v1, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/BrowserIdentityProfile;->buildSecChUaMobile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Sec-CH-UA-Mobile"

    invoke-direct {p0, p2, v2, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    sget-object v1, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/BrowserIdentityProfile;->buildSecChUaPlatform(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Sec-CH-UA-Platform"

    invoke-direct {p0, p2, v1, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 219
    :cond_5
    :goto_2
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 477
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 478
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Ljava/lang/String;

    .line 219
    invoke-static {v6, v5, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 478
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 479
    :cond_7
    check-cast v1, Ljava/util/List;

    .line 477
    check-cast v1, Ljava/lang/Iterable;

    .line 480
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 219
    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 225
    :cond_8
    :goto_5
    const-string v0, "Sec-Fetch-Site"

    const-string v1, "cross-site"

    invoke-direct {p0, p2, v0, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    const-string v0, "Sec-Fetch-Storage-Access"

    const-string v1, "active"

    invoke-direct {p0, p2, v0, v1}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    invoke-direct {p0, p1}, Lcom/gunes/tv/SmartCronetDataSource;->isLikelyHlsPlaylist(Ljava/lang/String;)Z

    move-result v0

    .line 229
    const-string v1, "Priority"

    const-string v2, "Sec-Fetch-Mode"

    const-string v5, "Sec-Fetch-Dest"

    if-eqz v0, :cond_9

    .line 230
    const-string v0, "empty"

    invoke-direct {p0, p2, v5, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    const-string v0, "cors"

    invoke-direct {p0, p2, v2, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    const-string/jumbo v0, "u=1, i"

    invoke-direct {p0, p2, v1, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 234
    :cond_9
    const-string v0, "Accept-Encoding"

    const-string v6, "identity;q=1, *;q=0"

    invoke-direct {p0, p2, v0, v6}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    const-string/jumbo v0, "video"

    invoke-direct {p0, p2, v5, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    const-string v0, "no-cors"

    invoke-direct {p0, p2, v2, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    const-string v0, "i"

    invoke-direct {p0, p2, v1, v0}, Lcom/gunes/tv/SmartCronetDataSource;->putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    :goto_6
    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/SmartCronetDataSource;->normalizeBareRefererHeader(Ljava/util/Map;Ljava/lang/String;)V

    .line 243
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 482
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 483
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v5, "Cookie"

    if-eqz v2, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Ljava/lang/String;

    .line 243
    invoke-static {v6, v5, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 483
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 484
    :cond_b
    check-cast v1, Ljava/util/List;

    .line 482
    check-cast v1, Ljava/lang/Iterable;

    .line 485
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 243
    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 244
    :cond_c
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/SmartCronetDataSource;

    .line 245
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 244
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_9

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 246
    :goto_9
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    move-object p1, v3

    :cond_d
    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_f

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    move-object v3, p1

    :cond_e
    if-eqz v3, :cond_f

    .line 247
    invoke-interface {p2, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    :cond_f
    invoke-direct {p0, p2}, Lcom/gunes/tv/SmartCronetDataSource;->removeDisallowedHeaders(Ljava/util/Map;)V

    return-object p2
.end method

.method private final getBrowserUserAgent()Ljava/lang/String;
    .locals 3

    .line 24
    sget-object v0, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/gunes/tv/BrowserIdentityProfile;->mobileUserAgent$default(Lcom/gunes/tv/BrowserIdentityProfile;Landroid/content/Context;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final isForbiddenResponse(Ljava/lang/Throwable;)Z
    .locals 5

    const/4 v0, 0x0

    move-object v1, p1

    move v2, v0

    :goto_0
    const/4 v3, 0x1

    if-eqz v1, :cond_2

    const/4 v4, 0x6

    if-ge v2, v4, :cond_2

    .line 258
    instance-of v4, v1, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;

    if-eqz v4, :cond_1

    .line 259
    check-cast v1, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;

    iget p1, v1, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;->responseCode:I

    const/16 v1, 0x193

    if-ne p1, v1, :cond_0

    return v3

    :cond_0
    return v0

    .line 261
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 264
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    check-cast p1, Ljava/lang/CharSequence;

    const-string v1, "Response code: 403"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    const/4 v4, 0x0

    invoke-static {p1, v1, v0, v2, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-ne p1, v3, :cond_3

    return v3

    :cond_3
    return v0
.end method

.method private final isLikelyBrowserProtectedHlsRequest(Ljava/lang/String;)Z
    .locals 1

    .line 83
    invoke-direct {p0, p1}, Lcom/gunes/tv/SmartCronetDataSource;->isLikelyHlsPlaylist(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lcom/gunes/tv/SmartCronetDataSource;->isLikelyMediaSegment(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private final isLikelyHlsPlaylist(Ljava/lang/String;)Z
    .locals 6

    .line 55
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x3f

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 56
    invoke-static {p1, v0, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 57
    const-string v3, ".m3u8"

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 58
    const-string v5, "/master.txt"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 59
    const-string v5, "/playlist.txt"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 60
    const-string v5, "/index.txt"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 61
    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, "nm.php"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 62
    const-string v0, "m.php?v="

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 63
    const-string/jumbo v0, "stream.php"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 64
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {p1, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    return v4

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private final isLikelyMediaSegment(Ljava/lang/String;)Z
    .locals 5

    const/16 v0, 0x3f

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 68
    invoke-static {p1, v0, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    const-string v3, ".ts"

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 71
    const-string v3, ".m4s"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 72
    const-string v3, ".cmfv"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 73
    const-string v3, ".jpg"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 74
    const-string v3, ".jpeg"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 75
    const-string v3, ".mp4"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 76
    const-string v3, ".image"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 77
    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, "/tos-"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 78
    check-cast p1, Ljava/lang/CharSequence;

    const-string/jumbo v0, "tiktokcdn.com"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 79
    const-string v0, "ibyteimg.com"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    return v4

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private final isRateLimitedResponse(Ljava/lang/Throwable;)Z
    .locals 5

    const/4 v0, 0x0

    move-object v1, p1

    move v2, v0

    :goto_0
    const/4 v3, 0x1

    if-eqz v1, :cond_2

    const/4 v4, 0x6

    if-ge v2, v4, :cond_2

    .line 271
    instance-of v4, v1, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;

    if-eqz v4, :cond_1

    .line 272
    check-cast v1, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;

    iget p1, v1, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;->responseCode:I

    const/16 v1, 0x1ad

    if-ne p1, v1, :cond_0

    return v3

    :cond_0
    return v0

    .line 274
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 277
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    check-cast p1, Ljava/lang/CharSequence;

    const-string v1, "Response code: 429"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    const/4 v4, 0x0

    invoke-static {p1, v1, v0, v2, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-ne p1, v3, :cond_3

    return v3

    :cond_3
    return v0
.end method

.method private final normalizeBareRefererHeader(Ljava/util/Map;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 109
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 461
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    .line 109
    const-string v5, "Referer"

    invoke-static {v4, v5, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_2

    goto/16 :goto_7

    .line 110
    :cond_2
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    move-object v0, v3

    :goto_1
    const-string v4, ""

    if-nez v0, :cond_4

    move-object v0, v4

    .line 111
    :cond_4
    move-object v5, v0

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto/16 :goto_7

    .line 113
    :cond_5
    :try_start_0
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v5, p0

    check-cast v5, Lcom/gunes/tv/SmartCronetDataSource;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v5

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v5}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    :goto_2
    invoke-static {v5}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    move-object v5, v3

    :cond_6
    check-cast v5, Landroid/net/Uri;

    if-nez v5, :cond_7

    goto/16 :goto_7

    .line 114
    :cond_7
    :try_start_1
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, p0

    check-cast v6, Lcom/gunes/tv/SmartCronetDataSource;

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p2

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    :goto_3
    invoke-static {p2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    move-object p2, v3

    :cond_8
    check-cast p2, Landroid/net/Uri;

    if-nez p2, :cond_9

    goto/16 :goto_7

    .line 119
    :cond_9
    invoke-virtual {p2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_a

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "toLowerCase(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_4

    :cond_a
    move-object v6, v3

    :goto_4
    if-nez v6, :cond_b

    goto :goto_5

    :cond_b
    move-object v4, v6

    .line 120
    :goto_5
    check-cast v4, Ljava/lang/CharSequence;

    const-string/jumbo v6, "twimg.com"

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x0

    const/4 v8, 0x2

    invoke-static {v4, v6, v7, v8, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    const-string v9, "Origin"

    if-nez v6, :cond_17

    const-string/jumbo v6, "twitter.com"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v4, v6, v7, v8, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_17

    const-string/jumbo v6, "x.com"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v4, v6, v7, v8, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    goto/16 :goto_8

    .line 128
    :cond_c
    invoke-virtual {v5}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    const-string v6, "/"

    if-eqz v4, :cond_10

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_d

    goto :goto_6

    :cond_d
    invoke-virtual {p2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_10

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_e

    goto :goto_6

    .line 129
    :cond_e
    invoke-virtual {v5}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_10

    .line 130
    invoke-virtual {v5}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_f

    const-string p2, "https"

    :cond_f
    invoke-virtual {v5}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "://"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    invoke-direct {p0, p1, v9, p2}, Lcom/gunes/tv/SmartCronetDataSource;->putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 133
    :cond_10
    :goto_6
    invoke-static {v0, v6, v7, v8, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_16

    .line 134
    invoke-virtual {v5}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    if-eqz p2, :cond_16

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_11

    goto :goto_7

    .line 135
    :cond_11
    invoke-virtual {v5}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    if-eqz p2, :cond_16

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_12

    goto :goto_7

    .line 136
    :cond_12
    invoke-virtual {v5}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    if-eqz p2, :cond_13

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_16

    .line 137
    :cond_13
    invoke-virtual {v5}, Landroid/net/Uri;->getEncodedQuery()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    if-eqz p2, :cond_14

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_16

    .line 138
    :cond_14
    invoke-virtual {v5}, Landroid/net/Uri;->getEncodedFragment()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    if-eqz p2, :cond_15

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_16

    .line 140
    :cond_15
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_16
    :goto_7
    return-void

    .line 121
    :cond_17
    :goto_8
    const-string p2, "https://twitter.com/"

    invoke-interface {p1, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    const-string p2, "https://twitter.com"

    invoke-interface {p1, v9, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final open$lambda$2(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 0

    .line 329
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final putIfMissingHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 87
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 452
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 453
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x1

    .line 87
    invoke-static {v1, p2, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 88
    :cond_2
    :goto_0
    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final putOrReplaceHeader(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 93
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 455
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x1

    .line 93
    invoke-static {v2, p2, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-interface {p1, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 94
    :cond_2
    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final removeDisallowedHeaders(Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 98
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 458
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 459
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    .line 99
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "toLowerCase(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 100
    const-string v4, "host"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "connection"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "content-length"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 101
    const-string/jumbo v4, "transfer-encoding"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string/jumbo v4, "upgrade"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "accept-encoding"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 459
    :cond_1
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 460
    :cond_2
    check-cast v1, Ljava/util/List;

    .line 103
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 104
    invoke-interface {p1, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    return-void
.end method


# virtual methods
.method public addTransferListener(Landroidx/media3/datasource/TransferListener;)V
    .locals 1

    const-string/jumbo v0, "transferListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 281
    iget-object v0, p0, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0, p1}, Landroidx/media3/datasource/DataSource;->addTransferListener(Landroidx/media3/datasource/TransferListener;)V

    return-void
.end method

.method public close()V
    .locals 3

    .line 440
    iget-object v0, p0, Lcom/gunes/tv/SmartCronetDataSource;->currentClassifiedUrl:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 441
    const-string v1, "file://"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "content://"

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    :cond_0
    const/4 v0, 0x0

    .line 444
    :try_start_0
    iget-object v1, p0, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v1}, Landroidx/media3/datasource/DataSource;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 446
    iput-object v0, p0, Lcom/gunes/tv/SmartCronetDataSource;->currentClassifiedUrl:Ljava/lang/String;

    return-void

    :catchall_0
    move-exception v1

    iput-object v0, p0, Lcom/gunes/tv/SmartCronetDataSource;->currentClassifiedUrl:Ljava/lang/String;

    .line 447
    throw v1
.end method

.method public getResponseHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 437
    iget-object v0, p0, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->getResponseHeaders()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 434
    iget-object v0, p0, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->getUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public open(Landroidx/media3/datasource/DataSpec;)J
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "dataSpec"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 285
    iget-object v0, v2, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v0, "toString(...)"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 286
    iget-object v0, v2, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v5, "toLowerCase(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v0, v4

    .line 287
    :goto_0
    const-string v5, "file"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_15

    const-string v5, "content"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_a

    .line 293
    :cond_1
    iput-object v3, v1, Lcom/gunes/tv/SmartCronetDataSource;->currentResolvedUrl:Ljava/lang/String;

    .line 294
    iput-object v3, v1, Lcom/gunes/tv/SmartCronetDataSource;->currentClassifiedUrl:Ljava/lang/String;

    .line 295
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->playbackRequestId:Ljava/lang/Long;

    if-eqz v0, :cond_2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    sget-object v0, Lcom/gunes/tv/PlaybackNetworkTracker;->INSTANCE:Lcom/gunes/tv/PlaybackNetworkTracker;

    invoke-virtual {v0, v5, v6, v3}, Lcom/gunes/tv/PlaybackNetworkTracker;->recordOpen(JLjava/lang/String;)V

    .line 301
    :cond_2
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v5, v0

    check-cast v5, Ljava/util/Map;

    .line 302
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->defaultHeaders:Ljava/util/Map;

    if-eqz v0, :cond_3

    invoke-interface {v5, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 303
    :cond_3
    iget-object v0, v2, Landroidx/media3/datasource/DataSpec;->httpRequestHeaders:Ljava/util/Map;

    const-string v6, "httpRequestHeaders"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 304
    iget-object v0, v2, Landroidx/media3/datasource/DataSpec;->httpRequestHeaders:Ljava/util/Map;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 306
    :cond_4
    invoke-direct {v1, v5}, Lcom/gunes/tv/SmartCronetDataSource;->removeDisallowedHeaders(Ljava/util/Map;)V

    .line 308
    invoke-direct {v1, v3, v5}, Lcom/gunes/tv/SmartCronetDataSource;->addWebViewCookies(Ljava/lang/String;Ljava/util/Map;)V

    .line 309
    invoke-direct {v1, v3, v5}, Lcom/gunes/tv/SmartCronetDataSource;->addBrowserLikeHlsHeaders(Ljava/lang/String;Ljava/util/Map;)V

    .line 314
    sget-boolean v0, Lcom/gunes/tv/SmartCronetDataSource;->thumbnailBaseDetected:Z

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-nez v0, :cond_5

    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    const-string v8, "/main/thumbnail-"

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v9, 0x0

    invoke-static {v0, v8, v9, v6, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, ".jpg"

    invoke-static {v3, v0, v9, v6, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 316
    :try_start_0
    move-object v10, v3

    check-cast v10, Ljava/lang/CharSequence;

    const-string v11, "/main/thumbnail-"

    const/4 v14, 0x6

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v0

    if-lez v0, :cond_5

    .line 318
    invoke-virtual {v3, v9, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v8, "substring(...)"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 319
    sput-boolean v7, Lcom/gunes/tv/SmartCronetDataSource;->thumbnailBaseDetected:Z

    .line 320
    sput-object v0, Lcom/gunes/tv/SmartCronetDataSource;->lastDetectedThumbnailBaseUrl:Ljava/lang/String;

    .line 321
    invoke-static {v5}, Lkotlin/collections/MapsKt;->toMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v8

    sput-object v8, Lcom/gunes/tv/SmartCronetDataSource;->lastDetectedThumbnailHeaders:Ljava/util/Map;

    .line 326
    sget-object v8, Lcom/gunes/tv/SmartCronetDataSource;->thumbnailUrlObserver:Lkotlin/jvm/functions/Function1;

    if-eqz v8, :cond_5

    .line 328
    new-instance v9, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v10, Lcom/gunes/tv/SmartCronetDataSource$$ExternalSyntheticLambda0;

    invoke-direct {v10, v8, v0}, Lcom/gunes/tv/SmartCronetDataSource$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 334
    iget-object v8, v1, Lcom/gunes/tv/SmartCronetDataSource;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Thumbnail URL parse hatas\u0131: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    :cond_5
    :goto_1
    invoke-virtual {v2}, Landroidx/media3/datasource/DataSpec;->buildUpon()Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v0

    .line 339
    invoke-virtual {v0, v5}, Landroidx/media3/datasource/DataSpec$Builder;->setHttpRequestHeaders(Ljava/util/Map;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v0

    .line 340
    invoke-virtual {v0}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object v8

    const-string v9, "build(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 343
    :try_start_1
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0, v8}, Landroidx/media3/datasource/DataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    move-result-wide v10

    .line 344
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->getUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    move-object v0, v4

    :goto_2
    if-nez v0, :cond_7

    move-object v0, v3

    .line 346
    :cond_7
    iput-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->currentResolvedUrl:Ljava/lang/String;

    .line 347
    iput-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->currentClassifiedUrl:Ljava/lang/String;

    .line 348
    iget-object v12, v1, Lcom/gunes/tv/SmartCronetDataSource;->playbackRequestId:Ljava/lang/Long;

    if-eqz v12, :cond_8

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    sget-object v14, Lcom/gunes/tv/PlaybackNetworkTracker;->INSTANCE:Lcom/gunes/tv/PlaybackNetworkTracker;

    invoke-virtual {v14, v12, v13, v0}, Lcom/gunes/tv/PlaybackNetworkTracker;->recordOpen(JLjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :cond_8
    return-wide v10

    :catch_1
    move-exception v0

    move-object v10, v0

    .line 358
    move-object v11, v10

    check-cast v11, Ljava/lang/Throwable;

    invoke-direct {v1, v11}, Lcom/gunes/tv/SmartCronetDataSource;->isRateLimitedResponse(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_10

    move v12, v7

    :goto_3
    const/4 v0, 0x5

    if-ge v12, v0, :cond_10

    .line 361
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    :try_start_3
    sget-object v13, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4
    if-eq v12, v7, :cond_b

    if-eq v12, v6, :cond_a

    const/4 v0, 0x3

    if-eq v12, v0, :cond_9

    const-wide/16 v13, 0x9c4

    goto :goto_5

    :cond_9
    const-wide/16 v13, 0x7d0

    goto :goto_5

    :cond_a
    const-wide/16 v13, 0x5dc

    goto :goto_5

    :cond_b
    const-wide/16 v13, 0x320

    .line 368
    :goto_5
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u26a0\ufe0f 429 RATE LIMIT: "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms beklenip tekrar deneniyor (deneme "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/4)..."

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V

    .line 370
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0, v8}, Landroidx/media3/datasource/DataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    move-result-wide v13

    .line 371
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->getUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_c
    const/4 v0, 0x0

    :goto_6
    if-nez v0, :cond_d

    move-object v0, v3

    .line 373
    :cond_d
    iput-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->currentResolvedUrl:Ljava/lang/String;

    .line 374
    iput-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->currentClassifiedUrl:Ljava/lang/String;

    .line 375
    iget-object v4, v1, Lcom/gunes/tv/SmartCronetDataSource;->playbackRequestId:Ljava/lang/Long;

    if-eqz v4, :cond_e

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    sget-object v4, Lcom/gunes/tv/PlaybackNetworkTracker;->INSTANCE:Lcom/gunes/tv/PlaybackNetworkTracker;

    invoke-virtual {v4, v6, v7, v0}, Lcom/gunes/tv/PlaybackNetworkTracker;->recordOpen(JLjava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :cond_e
    return-wide v13

    :catch_2
    move-exception v0

    .line 381
    move-object v4, v0

    check-cast v4, Ljava/lang/Throwable;

    invoke-direct {v1, v4}, Lcom/gunes/tv/SmartCronetDataSource;->isRateLimitedResponse(Ljava/lang/Throwable;)Z

    move-result v4

    if-eqz v4, :cond_f

    const/4 v4, 0x4

    if-eq v12, v4, :cond_f

    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x1

    goto/16 :goto_3

    .line 382
    :cond_f
    iget-object v2, v1, Lcom/gunes/tv/SmartCronetDataSource;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u274c 429 RETRY BA\u015eARISIZ ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    throw v0

    .line 389
    :cond_10
    invoke-direct {v1, v11}, Lcom/gunes/tv/SmartCronetDataSource;->isForbiddenResponse(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-direct {v1, v3}, Lcom/gunes/tv/SmartCronetDataSource;->isLikelyBrowserProtectedHlsRequest(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 390
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    :goto_7
    invoke-direct {v1, v3, v5}, Lcom/gunes/tv/SmartCronetDataSource;->buildBrowserFallbackHeaders(Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 398
    invoke-virtual {v2}, Landroidx/media3/datasource/DataSpec;->buildUpon()Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v2

    .line 399
    invoke-virtual {v2, v0}, Landroidx/media3/datasource/DataSpec$Builder;->setHttpRequestHeaders(Ljava/util/Map;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v0

    .line 400
    invoke-virtual {v0}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 403
    :try_start_5
    iget-object v2, v1, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v2, v0}, Landroidx/media3/datasource/DataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    move-result-wide v4

    .line 404
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->getUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    goto :goto_8

    :cond_11
    const/16 v16, 0x0

    :goto_8
    if-nez v16, :cond_12

    goto :goto_9

    :cond_12
    move-object/from16 v3, v16

    .line 406
    :goto_9
    iput-object v3, v1, Lcom/gunes/tv/SmartCronetDataSource;->currentResolvedUrl:Ljava/lang/String;

    .line 407
    iput-object v3, v1, Lcom/gunes/tv/SmartCronetDataSource;->currentClassifiedUrl:Ljava/lang/String;

    .line 408
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->playbackRequestId:Ljava/lang/Long;

    if-eqz v0, :cond_13

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    sget-object v0, Lcom/gunes/tv/PlaybackNetworkTracker;->INSTANCE:Lcom/gunes/tv/PlaybackNetworkTracker;

    invoke-virtual {v0, v6, v7, v3}, Lcom/gunes/tv/PlaybackNetworkTracker;->recordOpen(JLjava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    :cond_13
    return-wide v4

    :catch_3
    move-exception v0

    .line 415
    iget-object v2, v1, Lcom/gunes/tv/SmartCronetDataSource;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u274c 403 RETRY BA\u015eARISIZ: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    throw v0

    .line 420
    :cond_14
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->TAG:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u274c BA\u011eLANTI BA\u015eARISIZ: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    throw v10

    .line 288
    :cond_15
    :goto_a
    iput-object v3, v1, Lcom/gunes/tv/SmartCronetDataSource;->currentResolvedUrl:Ljava/lang/String;

    .line 289
    iput-object v3, v1, Lcom/gunes/tv/SmartCronetDataSource;->currentClassifiedUrl:Ljava/lang/String;

    .line 290
    iget-object v0, v1, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0, v2}, Landroidx/media3/datasource/DataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    move-result-wide v2

    return-wide v2
.end method

.method public read([BII)I
    .locals 2

    const-string v0, "buffer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 426
    iget-object v0, p0, Lcom/gunes/tv/SmartCronetDataSource;->httpDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/datasource/DataSource;->read([BII)I

    move-result p1

    if-lez p1, :cond_0

    .line 429
    iget-object p2, p0, Lcom/gunes/tv/SmartCronetDataSource;->playbackRequestId:Ljava/lang/Long;

    if-eqz p2, :cond_0

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide p2

    sget-object v0, Lcom/gunes/tv/PlaybackNetworkTracker;->INSTANCE:Lcom/gunes/tv/PlaybackNetworkTracker;

    iget-object v1, p0, Lcom/gunes/tv/SmartCronetDataSource;->currentClassifiedUrl:Ljava/lang/String;

    invoke-virtual {v0, p2, p3, v1, p1}, Lcom/gunes/tv/PlaybackNetworkTracker;->recordBytesRead(JLjava/lang/String;I)V

    :cond_0
    return p1
.end method
