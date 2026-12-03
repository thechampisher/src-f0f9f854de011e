.class public final Lcom/gunes/tv/VpnConstants;
.super Ljava/lang/Object;
.source "VpnHelper.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u000b\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/gunes/tv/VpnConstants;",
        "",
        "<init>",
        "()V",
        "ACTION_VPN_STATE_CHANGED",
        "",
        "VPN_PACKAGE_NAME",
        "ACTION_START_VPN",
        "ACTION_STOP_VPN",
        "VPN_RECEIVER_CLASS",
        "ACTION_BIND_VPN",
        "VPN_BINDING_SERVICE_CLASS",
        "PREFS_NAME",
        "IS_VPN_ACTIVATED_KEY",
        "AUTH_TOKEN_KEY",
        "AUTH_TOKEN_VALUE",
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
.field public static final $stable:I = 0x0

.field public static final ACTION_BIND_VPN:Ljava/lang/String; = "app.sundnsguard.action.BIND_VPN"

.field public static final ACTION_START_VPN:Ljava/lang/String; = "app.sundnsguard.intent.action.START_VPN"

.field public static final ACTION_STOP_VPN:Ljava/lang/String; = "app.sundnsguard.intent.action.STOP_VPN"

.field public static final ACTION_VPN_STATE_CHANGED:Ljava/lang/String; = "app.sundnsguard.intent.action.VPN_STATE_CHANGED"

.field public static final AUTH_TOKEN_KEY:Ljava/lang/String; = "VPN_AUTH_TOKEN"

.field public static final AUTH_TOKEN_VALUE:Ljava/lang/String; = "Gb002617"

.field public static final INSTANCE:Lcom/gunes/tv/VpnConstants;

.field public static final IS_VPN_ACTIVATED_KEY:Ljava/lang/String; = "is_vpn_activated"

.field public static final PREFS_NAME:Ljava/lang/String; = "vpn_status_local"

.field public static final VPN_BINDING_SERVICE_CLASS:Ljava/lang/String; = "app.sundnsguard.sys.VpnBindingService"

.field public static final VPN_PACKAGE_NAME:Ljava/lang/String; = "app.sundnsguard"

.field public static final VPN_RECEIVER_CLASS:Ljava/lang/String; = "app.sundnsguard.sys.VpnControlReceiver"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/VpnConstants;

    invoke-direct {v0}, Lcom/gunes/tv/VpnConstants;-><init>()V

    sput-object v0, Lcom/gunes/tv/VpnConstants;->INSTANCE:Lcom/gunes/tv/VpnConstants;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
