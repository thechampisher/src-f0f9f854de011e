.class public final Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;
.super Lcom/google/android/gms/ads/interstitial/InterstitialAdLoadCallback;
.source "MainActivityAds.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityAdsKt;->loadInterstitialAd(Lcom/gunes/tv/MainActivity;Z)V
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
        "com/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1",
        "Lcom/google/android/gms/ads/interstitial/InterstitialAdLoadCallback;",
        "onAdLoaded",
        "",
        "ad",
        "Lcom/google/android/gms/ads/interstitial/InterstitialAd;",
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
.field final synthetic $this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    .line 414
    invoke-direct {p0}, Lcom/google/android/gms/ads/interstitial/InterstitialAdLoadCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdFailedToLoad(Lcom/google/android/gms/ads/LoadAdError;)V
    .locals 3

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 428
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity;->setAdLoading$app_release(Z)V

    .line 429
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity;->setInterstitialAd$app_release(Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V

    .line 430
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/MainActivity;->setAdLoadedAt$app_release(J)V

    .line 431
    invoke-virtual {p1}, Lcom/google/android/gms/ads/LoadAdError;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Interstitial yuklenemedi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdMob"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    iget-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->isAdPending$app_release()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 433
    const-string p1, "Pending korunuyor, sonraki etkilesimde tekrar denenecek"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public onAdLoaded(Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V
    .locals 2

    const-string v0, "ad"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 416
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity;->setAdLoading$app_release(Z)V

    .line 417
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/MainActivity;->setInterstitialAd$app_release(Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V

    .line 418
    iget-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/MainActivity;->setAdLoadedAt$app_release(J)V

    .line 419
    iget-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->isAdPending$app_release()Z

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Interstitial yuklendi. Pending: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdMob"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    iget-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->isAdPending$app_release()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 422
    const-string p1, "Askidaki reklam yuklendi, hemen gosteriliyor"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    iget-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->$this_loadInterstitialAd:Lcom/gunes/tv/MainActivity;

    invoke-static {p1}, Lcom/gunes/tv/MainActivityAdsKt;->access$showInterstitialAdWithHost(Lcom/gunes/tv/MainActivity;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onAdLoaded(Ljava/lang/Object;)V
    .locals 0

    .line 414
    check-cast p1, Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/MainActivityAdsKt$loadInterstitialAd$1;->onAdLoaded(Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V

    return-void
.end method
