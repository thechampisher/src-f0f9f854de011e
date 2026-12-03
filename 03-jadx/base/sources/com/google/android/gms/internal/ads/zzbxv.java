package com.google.android.gms.internal.ads;

import com.google.android.gms.ads.nativead.NativeAd;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbxv extends zzbmt {
    private final NativeAd.OnNativeAdLoadedListener zza;

    public zzbxv(NativeAd.OnNativeAdLoadedListener onNativeAdLoadedListener) {
        this.zza = onNativeAdLoadedListener;
    }

    @Override // com.google.android.gms.internal.ads.zzbmu
    public final void zze(zzbna zzbnaVar) {
        this.zza.onNativeAdLoaded(new zzbxq(zzbnaVar));
    }
}
