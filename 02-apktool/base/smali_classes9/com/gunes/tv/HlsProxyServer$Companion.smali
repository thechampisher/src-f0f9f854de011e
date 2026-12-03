.class public final Lcom/gunes/tv/HlsProxyServer$Companion;
.super Ljava/lang/Object;
.source "HlsProxyServer.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/HlsProxyServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0008\u0010\tR\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\u000c\u001a\u001a\u0012\u0004\u0012\u00020\u0005\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000f0\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/gunes/tv/HlsProxyServer$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "PROXY_PATH",
        "DEFAULT_UA",
        "getDEFAULT_UA",
        "()Ljava/lang/String;",
        "GENERIC_EDGE_M3U8_PATTERN",
        "Lkotlin/text/Regex;",
        "edgeTokenCache",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "Lkotlin/Pair;",
        "",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/HlsProxyServer$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$getDEFAULT_UA(Lcom/gunes/tv/HlsProxyServer$Companion;)Ljava/lang/String;
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/gunes/tv/HlsProxyServer$Companion;->getDEFAULT_UA()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final getDEFAULT_UA()Ljava/lang/String;
    .locals 3

    .line 34
    sget-object v0, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/gunes/tv/BrowserIdentityProfile;->mobileUserAgent$default(Lcom/gunes/tv/BrowserIdentityProfile;Landroid/content/Context;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
