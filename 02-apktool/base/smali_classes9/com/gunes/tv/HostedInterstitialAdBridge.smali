.class public final Lcom/gunes/tv/HostedInterstitialAdBridge;
.super Ljava/lang/Object;
.source "InterstitialAdHostActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0005J\u0008\u0010\t\u001a\u0004\u0018\u00010\u0005J\u0006\u0010\n\u001a\u00020\u0007R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/gunes/tv/HostedInterstitialAdBridge;",
        "",
        "<init>",
        "()V",
        "pendingAd",
        "Lcom/gunes/tv/HostedInterstitialAd;",
        "offer",
        "",
        "ad",
        "consume",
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

.field public static final INSTANCE:Lcom/gunes/tv/HostedInterstitialAdBridge;

.field private static pendingAd:Lcom/gunes/tv/HostedInterstitialAd;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/HostedInterstitialAdBridge;

    invoke-direct {v0}, Lcom/gunes/tv/HostedInterstitialAdBridge;-><init>()V

    sput-object v0, Lcom/gunes/tv/HostedInterstitialAdBridge;->INSTANCE:Lcom/gunes/tv/HostedInterstitialAdBridge;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/HostedInterstitialAdBridge;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 1

    const/4 v0, 0x0

    .line 39
    sput-object v0, Lcom/gunes/tv/HostedInterstitialAdBridge;->pendingAd:Lcom/gunes/tv/HostedInterstitialAd;

    return-void
.end method

.method public final consume()Lcom/gunes/tv/HostedInterstitialAd;
    .locals 2

    .line 33
    sget-object v0, Lcom/gunes/tv/HostedInterstitialAdBridge;->pendingAd:Lcom/gunes/tv/HostedInterstitialAd;

    const/4 v1, 0x0

    .line 34
    sput-object v1, Lcom/gunes/tv/HostedInterstitialAdBridge;->pendingAd:Lcom/gunes/tv/HostedInterstitialAd;

    return-object v0
.end method

.method public final offer(Lcom/gunes/tv/HostedInterstitialAd;)V
    .locals 1

    const-string v0, "ad"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    sput-object p1, Lcom/gunes/tv/HostedInterstitialAdBridge;->pendingAd:Lcom/gunes/tv/HostedInterstitialAd;

    return-void
.end method
