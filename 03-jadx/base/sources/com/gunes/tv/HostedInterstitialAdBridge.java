package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import org.mozilla.geckoview.TranslationsController;

/* JADX INFO: compiled from: InterstitialAdHostActivity.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u0005J\b\u0010\t\u001a\u0004\u0018\u00010\u0005J\u0006\u0010\n\u001a\u00020\u0007R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u000b"}, d2 = {"Lcom/gunes/tv/HostedInterstitialAdBridge;", "", "<init>", "()V", "pendingAd", "Lcom/gunes/tv/HostedInterstitialAd;", TranslationsController.RuntimeTranslation.OFFER, "", "ad", "consume", "clear", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class HostedInterstitialAdBridge {
    private static HostedInterstitialAd pendingAd;
    public static final HostedInterstitialAdBridge INSTANCE = new HostedInterstitialAdBridge();
    public static final int $stable = 8;

    private HostedInterstitialAdBridge() {
    }

    public final void offer(HostedInterstitialAd ad) {
        Intrinsics.checkNotNullParameter(ad, "ad");
        pendingAd = ad;
    }

    public final HostedInterstitialAd consume() {
        HostedInterstitialAd hostedInterstitialAd = pendingAd;
        pendingAd = null;
        return hostedInterstitialAd;
    }

    public final void clear() {
        pendingAd = null;
    }
}
