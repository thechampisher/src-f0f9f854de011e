.class public final Lcom/gunes/tv/VpnConnectionManager;
.super Ljava/lang/Object;
.source "VpnConnectionManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004*\u0001\t\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u000b\u001a\u00020\u00072\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u0007J\u0018\u0010\u000f\u001a\u00020\u00072\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u0007J\u0006\u0010\u0010\u001a\u00020\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\n\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/gunes/tv/VpnConnectionManager;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "isBound",
        "",
        "connection",
        "com/gunes/tv/VpnConnectionManager$connection$1",
        "Lcom/gunes/tv/VpnConnectionManager$connection$1;",
        "bindVpn",
        "context",
        "Landroid/content/Context;",
        "showToast",
        "unbindVpn",
        "isConnected",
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

.field public static final INSTANCE:Lcom/gunes/tv/VpnConnectionManager;

.field private static final TAG:Ljava/lang/String; = "VpnConnectionManager"

.field private static final connection:Lcom/gunes/tv/VpnConnectionManager$connection$1;

.field private static volatile isBound:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/VpnConnectionManager;

    invoke-direct {v0}, Lcom/gunes/tv/VpnConnectionManager;-><init>()V

    sput-object v0, Lcom/gunes/tv/VpnConnectionManager;->INSTANCE:Lcom/gunes/tv/VpnConnectionManager;

    .line 24
    new-instance v0, Lcom/gunes/tv/VpnConnectionManager$connection$1;

    invoke-direct {v0}, Lcom/gunes/tv/VpnConnectionManager$connection$1;-><init>()V

    sput-object v0, Lcom/gunes/tv/VpnConnectionManager;->connection:Lcom/gunes/tv/VpnConnectionManager$connection$1;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/VpnConnectionManager;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$setBound$p(Z)V
    .locals 0

    .line 18
    sput-boolean p0, Lcom/gunes/tv/VpnConnectionManager;->isBound:Z

    return-void
.end method

.method public static synthetic bindVpn$default(Lcom/gunes/tv/VpnConnectionManager;Landroid/content/Context;ZILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 41
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VpnConnectionManager;->bindVpn(Landroid/content/Context;Z)Z

    move-result p0

    return p0
.end method

.method public static synthetic unbindVpn$default(Lcom/gunes/tv/VpnConnectionManager;Landroid/content/Context;ZILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 79
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VpnConnectionManager;->unbindVpn(Landroid/content/Context;Z)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final bindVpn(Landroid/content/Context;Z)Z
    .locals 6

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    sget-boolean v0, Lcom/gunes/tv/VpnConnectionManager;->isBound:Z

    const/4 v1, 0x1

    const-string v2, "VpnConnectionManager"

    if-eqz v0, :cond_0

    .line 43
    const-string p1, "VPN zaten ba\u011fl\u0131 durumda."

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 47
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 50
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/gunes/tv/VpnHelperKt;->isVpnBindingServiceAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 51
    new-instance v0, Landroid/content/Intent;

    const-string v3, "app.sundnsguard.action.BIND_VPN"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 52
    new-instance v3, Landroid/content/ComponentName;

    const-string v4, "app.sundnsguard"

    const-string v5, "app.sundnsguard.sys.VpnBindingService"

    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 53
    const-string v3, "VPN_AUTH_TOKEN"

    const-string v4, "Gb002617"

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 57
    :try_start_0
    sget-object v3, Lcom/gunes/tv/VpnConnectionManager;->connection:Lcom/gunes/tv/VpnConnectionManager$connection$1;

    check-cast v3, Landroid/content/ServiceConnection;

    invoke-virtual {p1, v0, v3, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 59
    sput-boolean v1, Lcom/gunes/tv/VpnConnectionManager;->isBound:Z

    .line 60
    const-string v0, "bindService ba\u015far\u0131l\u0131 oldu. Ya\u015fam d\u00f6ng\u00fcs\u00fc ba\u011fland\u0131."

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 63
    :cond_1
    const-string v0, "bindService false d\u00f6nd\u00fc, eski broadcast fallback deneniyor."

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 66
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "bindService \u00e7a\u011fr\u0131s\u0131nda hata: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 69
    :cond_2
    const-string v0, "VpnBindingService bulunamad\u0131, eski broadcast y\u00f6ntemiyle ba\u015flat\u0131l\u0131yor."

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    :goto_0
    invoke-static {p1, p2}, Lcom/gunes/tv/VpnHelperKt;->startVpnService(Landroid/content/Context;Z)Z

    move-result p1

    return p1
.end method

.method public final isConnected()Z
    .locals 1

    .line 97
    sget-boolean v0, Lcom/gunes/tv/VpnConnectionManager;->isBound:Z

    return v0
.end method

.method public final unbindVpn(Landroid/content/Context;Z)Z
    .locals 6

    const-string v0, "VpnConnectionManager"

    const-string/jumbo v1, "unbindService \u00e7a\u011fr\u0131s\u0131nda hata: "

    const-string v2, "context"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 82
    sget-boolean v2, Lcom/gunes/tv/VpnConnectionManager;->isBound:Z

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 84
    :try_start_0
    sget-object v3, Lcom/gunes/tv/VpnConnectionManager;->connection:Lcom/gunes/tv/VpnConnectionManager$connection$1;

    check-cast v3, Landroid/content/ServiceConnection;

    invoke-virtual {p1, v3}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 85
    const-string/jumbo v3, "unbindService ba\u015far\u0131yla \u00e7a\u011fr\u0131ld\u0131."

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    :goto_0
    sput-boolean v2, Lcom/gunes/tv/VpnConnectionManager;->isBound:Z

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception v3

    .line 87
    :try_start_1
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v0, v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 89
    :goto_1
    sput-boolean v2, Lcom/gunes/tv/VpnConnectionManager;->isBound:Z

    throw p1

    .line 94
    :cond_0
    :goto_2
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p1, p2}, Lcom/gunes/tv/VpnHelperKt;->stopVpnService(Landroid/content/Context;Z)Z

    move-result p1

    return p1
.end method
