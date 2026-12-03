package com.gunes.tv;

import com.google.android.gms.ads.AdError;
import com.google.android.gms.ads.interstitial.InterstitialAd;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: InterstitialAdHostActivity.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0081\b\u0018\u00002\u00020\u0001BS\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u00060\t\u0012\u0012\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\u00060\t¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J\u000f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J\u0015\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u00060\tHÆ\u0003J\u0015\u0010\u001b\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\u00060\tHÆ\u0003J_\u0010\u001c\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u000e\b\u0002\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u0014\b\u0002\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u00060\t2\u0014\b\u0002\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\u00060\tHÆ\u0001J\u0013\u0010\u001d\u001a\u00020\u001e2\b\u0010\u001f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010 \u001a\u00020!HÖ\u0001J\t\u0010\"\u001a\u00020#HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0017\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u001d\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u00060\t¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u001d\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\u00060\t¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0015¨\u0006$"}, d2 = {"Lcom/gunes/tv/HostedInterstitialAd;", "", "ad", "Lcom/google/android/gms/ads/interstitial/InterstitialAd;", "onAdShowed", "Lkotlin/Function0;", "", "onAdDismissed", "onAdFailedToShow", "Lkotlin/Function1;", "Lcom/google/android/gms/ads/AdError;", "onShowCallFailed", "", "<init>", "(Lcom/google/android/gms/ads/interstitial/InterstitialAd;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "getAd", "()Lcom/google/android/gms/ads/interstitial/InterstitialAd;", "getOnAdShowed", "()Lkotlin/jvm/functions/Function0;", "getOnAdDismissed", "getOnAdFailedToShow", "()Lkotlin/jvm/functions/Function1;", "getOnShowCallFailed", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class HostedInterstitialAd {
    public static final int $stable = 8;
    private final InterstitialAd ad;
    private final Function0<Unit> onAdDismissed;
    private final Function1<AdError, Unit> onAdFailedToShow;
    private final Function0<Unit> onAdShowed;
    private final Function1<Throwable, Unit> onShowCallFailed;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ HostedInterstitialAd copy$default(HostedInterstitialAd hostedInterstitialAd, InterstitialAd interstitialAd, Function0 function0, Function0 function1, Function1 function2, Function1 function3, int i, Object obj) {
        if ((i & 1) != 0) {
            interstitialAd = hostedInterstitialAd.ad;
        }
        if ((i & 2) != 0) {
            function0 = hostedInterstitialAd.onAdShowed;
        }
        if ((i & 4) != 0) {
            function1 = hostedInterstitialAd.onAdDismissed;
        }
        if ((i & 8) != 0) {
            function2 = hostedInterstitialAd.onAdFailedToShow;
        }
        if ((i & 16) != 0) {
            function3 = hostedInterstitialAd.onShowCallFailed;
        }
        Function1 function4 = function3;
        Function0 function5 = function1;
        return hostedInterstitialAd.copy(interstitialAd, function0, function5, function2, function4);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final InterstitialAd getAd() {
        return this.ad;
    }

    public final Function0<Unit> component2() {
        return this.onAdShowed;
    }

    public final Function0<Unit> component3() {
        return this.onAdDismissed;
    }

    public final Function1<AdError, Unit> component4() {
        return this.onAdFailedToShow;
    }

    public final Function1<Throwable, Unit> component5() {
        return this.onShowCallFailed;
    }

    public final HostedInterstitialAd copy(InterstitialAd ad, Function0<Unit> onAdShowed, Function0<Unit> onAdDismissed, Function1<? super AdError, Unit> onAdFailedToShow, Function1<? super Throwable, Unit> onShowCallFailed) {
        Intrinsics.checkNotNullParameter(ad, "ad");
        Intrinsics.checkNotNullParameter(onAdShowed, "onAdShowed");
        Intrinsics.checkNotNullParameter(onAdDismissed, "onAdDismissed");
        Intrinsics.checkNotNullParameter(onAdFailedToShow, "onAdFailedToShow");
        Intrinsics.checkNotNullParameter(onShowCallFailed, "onShowCallFailed");
        return new HostedInterstitialAd(ad, onAdShowed, onAdDismissed, onAdFailedToShow, onShowCallFailed);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof HostedInterstitialAd)) {
            return false;
        }
        HostedInterstitialAd hostedInterstitialAd = (HostedInterstitialAd) other;
        return Intrinsics.areEqual(this.ad, hostedInterstitialAd.ad) && Intrinsics.areEqual(this.onAdShowed, hostedInterstitialAd.onAdShowed) && Intrinsics.areEqual(this.onAdDismissed, hostedInterstitialAd.onAdDismissed) && Intrinsics.areEqual(this.onAdFailedToShow, hostedInterstitialAd.onAdFailedToShow) && Intrinsics.areEqual(this.onShowCallFailed, hostedInterstitialAd.onShowCallFailed);
    }

    public int hashCode() {
        return (((((((this.ad.hashCode() * 31) + this.onAdShowed.hashCode()) * 31) + this.onAdDismissed.hashCode()) * 31) + this.onAdFailedToShow.hashCode()) * 31) + this.onShowCallFailed.hashCode();
    }

    public String toString() {
        return "HostedInterstitialAd(ad=" + this.ad + ", onAdShowed=" + this.onAdShowed + ", onAdDismissed=" + this.onAdDismissed + ", onAdFailedToShow=" + this.onAdFailedToShow + ", onShowCallFailed=" + this.onShowCallFailed + ")";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public HostedInterstitialAd(InterstitialAd ad, Function0<Unit> onAdShowed, Function0<Unit> onAdDismissed, Function1<? super AdError, Unit> onAdFailedToShow, Function1<? super Throwable, Unit> onShowCallFailed) {
        Intrinsics.checkNotNullParameter(ad, "ad");
        Intrinsics.checkNotNullParameter(onAdShowed, "onAdShowed");
        Intrinsics.checkNotNullParameter(onAdDismissed, "onAdDismissed");
        Intrinsics.checkNotNullParameter(onAdFailedToShow, "onAdFailedToShow");
        Intrinsics.checkNotNullParameter(onShowCallFailed, "onShowCallFailed");
        this.ad = ad;
        this.onAdShowed = onAdShowed;
        this.onAdDismissed = onAdDismissed;
        this.onAdFailedToShow = onAdFailedToShow;
        this.onShowCallFailed = onShowCallFailed;
    }

    public final InterstitialAd getAd() {
        return this.ad;
    }

    public final Function0<Unit> getOnAdShowed() {
        return this.onAdShowed;
    }

    public final Function0<Unit> getOnAdDismissed() {
        return this.onAdDismissed;
    }

    public final Function1<AdError, Unit> getOnAdFailedToShow() {
        return this.onAdFailedToShow;
    }

    public final Function1<Throwable, Unit> getOnShowCallFailed() {
        return this.onShowCallFailed;
    }
}
