.class public final Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;
.super Lcom/google/android/gms/ads/FullScreenContentCallback;
.source "InterstitialAdHostActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/InterstitialAdHostActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0003H\u0016J\u0010\u0010\u0005\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/gunes/tv/InterstitialAdHostActivity$onResume$1",
        "Lcom/google/android/gms/ads/FullScreenContentCallback;",
        "onAdShowedFullScreenContent",
        "",
        "onAdDismissedFullScreenContent",
        "onAdFailedToShowFullScreenContent",
        "adError",
        "Lcom/google/android/gms/ads/AdError;",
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


# instance fields
.field final synthetic $hostedAd:Lcom/gunes/tv/HostedInterstitialAd;

.field final synthetic this$0:Lcom/gunes/tv/InterstitialAdHostActivity;


# direct methods
.method constructor <init>(Lcom/gunes/tv/HostedInterstitialAd;Lcom/gunes/tv/InterstitialAdHostActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;->$hostedAd:Lcom/gunes/tv/HostedInterstitialAd;

    iput-object p2, p0, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;->this$0:Lcom/gunes/tv/InterstitialAdHostActivity;

    .line 70
    invoke-direct {p0}, Lcom/google/android/gms/ads/FullScreenContentCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdDismissedFullScreenContent()V
    .locals 2

    .line 77
    const-string v0, "InterstitialAdHost"

    const-string v1, "Host reklam kapandi"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object v0, p0, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;->$hostedAd:Lcom/gunes/tv/HostedInterstitialAd;

    invoke-virtual {v0}, Lcom/gunes/tv/HostedInterstitialAd;->getOnAdDismissed()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 79
    iget-object v0, p0, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;->this$0:Lcom/gunes/tv/InterstitialAdHostActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gunes/tv/InterstitialAdHostActivity;->access$setActiveAd$p(Lcom/gunes/tv/InterstitialAdHostActivity;Lcom/gunes/tv/HostedInterstitialAd;)V

    .line 80
    iget-object v0, p0, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;->this$0:Lcom/gunes/tv/InterstitialAdHostActivity;

    invoke-static {v0}, Lcom/gunes/tv/InterstitialAdHostActivity;->access$finishAndReturnToPlayer(Lcom/gunes/tv/InterstitialAdHostActivity;)V

    return-void
.end method

.method public onAdFailedToShowFullScreenContent(Lcom/google/android/gms/ads/AdError;)V
    .locals 3

    const-string v0, "adError"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    invoke-virtual {p1}, Lcom/google/android/gms/ads/AdError;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Host reklam gosteremedi: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InterstitialAdHost"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    iget-object v0, p0, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;->$hostedAd:Lcom/gunes/tv/HostedInterstitialAd;

    invoke-virtual {v0}, Lcom/gunes/tv/HostedInterstitialAd;->getOnAdFailedToShow()Lkotlin/jvm/functions/Function1;

    move-result-object v0

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    iget-object p1, p0, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;->this$0:Lcom/gunes/tv/InterstitialAdHostActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/gunes/tv/InterstitialAdHostActivity;->access$setActiveAd$p(Lcom/gunes/tv/InterstitialAdHostActivity;Lcom/gunes/tv/HostedInterstitialAd;)V

    .line 87
    iget-object p1, p0, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;->this$0:Lcom/gunes/tv/InterstitialAdHostActivity;

    invoke-static {p1}, Lcom/gunes/tv/InterstitialAdHostActivity;->access$finishAndReturnToPlayer(Lcom/gunes/tv/InterstitialAdHostActivity;)V

    return-void
.end method

.method public onAdShowedFullScreenContent()V
    .locals 2

    .line 72
    const-string v0, "InterstitialAdHost"

    const-string v1, "Host reklam gosterdi"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    iget-object v0, p0, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;->$hostedAd:Lcom/gunes/tv/HostedInterstitialAd;

    invoke-virtual {v0}, Lcom/gunes/tv/HostedInterstitialAd;->getOnAdShowed()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method
