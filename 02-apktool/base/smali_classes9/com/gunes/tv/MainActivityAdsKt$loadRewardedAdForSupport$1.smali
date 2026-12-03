.class public final Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1;
.super Lcom/google/android/gms/ads/rewarded/RewardedAdLoadCallback;
.source "MainActivityAds.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityAdsKt;->loadRewardedAdForSupport(Lcom/gunes/tv/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1",
        "Lcom/google/android/gms/ads/rewarded/RewardedAdLoadCallback;",
        "onAdLoaded",
        "",
        "ad",
        "Lcom/google/android/gms/ads/rewarded/RewardedAd;",
        "onAdFailedToLoad",
        "error",
        "Lcom/google/android/gms/ads/LoadAdError;",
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

    iput-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1;->$this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;

    .line 445
    invoke-direct {p0}, Lcom/google/android/gms/ads/rewarded/RewardedAdLoadCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdFailedToLoad(Lcom/google/android/gms/ads/LoadAdError;)V
    .locals 1

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 465
    invoke-static {p1}, Lcom/gunes/tv/MainActivityAdsKt;->access$setRewardedSupportLoading$p(Z)V

    .line 466
    iget-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1;->$this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/MainActivity;->setRewardedAdForSupport$app_release(Lcom/google/android/gms/ads/rewarded/RewardedAd;)V

    return-void
.end method

.method public onAdLoaded(Lcom/google/android/gms/ads/rewarded/RewardedAd;)V
    .locals 2

    const-string v0, "ad"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 447
    invoke-static {v0}, Lcom/gunes/tv/MainActivityAdsKt;->access$setRewardedSupportLoading$p(Z)V

    .line 448
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1;->$this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/MainActivity;->setRewardedAdForSupport$app_release(Lcom/google/android/gms/ads/rewarded/RewardedAd;)V

    .line 449
    iget-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1;->$this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getRewardedAdForSupport$app_release()Lcom/google/android/gms/ads/rewarded/RewardedAd;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1$onAdLoaded$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1;->$this_loadRewardedAdForSupport:Lcom/gunes/tv/MainActivity;

    invoke-direct {v0, v1}, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1$onAdLoaded$1;-><init>(Lcom/gunes/tv/MainActivity;)V

    check-cast v0, Lcom/google/android/gms/ads/FullScreenContentCallback;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/ads/rewarded/RewardedAd;->setFullScreenContentCallback(Lcom/google/android/gms/ads/FullScreenContentCallback;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onAdLoaded(Ljava/lang/Object;)V
    .locals 0

    .line 445
    check-cast p1, Lcom/google/android/gms/ads/rewarded/RewardedAd;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/MainActivityAdsKt$loadRewardedAdForSupport$1;->onAdLoaded(Lcom/google/android/gms/ads/rewarded/RewardedAd;)V

    return-void
.end method
