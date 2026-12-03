.class public final Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1$onAdLoaded$1;
.super Lcom/google/android/gms/ads/FullScreenContentCallback;
.source "MainActivityAds.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1;->onAdLoaded(Lcom/google/android/gms/ads/rewarded/RewardedAd;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0010\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0003H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1$onAdLoaded$1",
        "Lcom/google/android/gms/ads/FullScreenContentCallback;",
        "onAdDismissedFullScreenContent",
        "",
        "onAdFailedToShowFullScreenContent",
        "adError",
        "Lcom/google/android/gms/ads/AdError;",
        "onAdShowedFullScreenContent",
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
.field final synthetic $this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1$onAdLoaded$1;->$this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;

    .line 449
    invoke-direct {p0}, Lcom/google/android/gms/ads/FullScreenContentCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdDismissedFullScreenContent()V
    .locals 2

    .line 451
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1$onAdLoaded$1;->$this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity;->setRewardedAdForSupport$app_release(Lcom/google/android/gms/ads/rewarded/RewardedAd;)V

    .line 452
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1$onAdLoaded$1;->$this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;

    invoke-static {v0}, Lcom/gunes/tv/MainActivityAdsKt;->loadRewardedAdForSupport(Lcom/gunes/tv/MainActivity;)V

    return-void
.end method

.method public onAdFailedToShowFullScreenContent(Lcom/google/android/gms/ads/AdError;)V
    .locals 1

    const-string v0, "adError"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 456
    iget-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1$onAdLoaded$1;->$this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/MainActivity;->setRewardedAdForSupport$app_release(Lcom/google/android/gms/ads/rewarded/RewardedAd;)V

    .line 457
    iget-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1$onAdLoaded$1;->$this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;

    invoke-static {p1}, Lcom/gunes/tv/MainActivityAdsKt;->loadRewardedAdForSupport(Lcom/gunes/tv/MainActivity;)V

    return-void
.end method

.method public onAdShowedFullScreenContent()V
    .locals 0

    return-void
.end method
