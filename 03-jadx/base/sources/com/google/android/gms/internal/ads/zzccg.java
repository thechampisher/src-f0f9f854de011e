package com.google.android.gms.internal.ads;

import com.google.android.gms.ads.rewardedinterstitial.RewardedInterstitialAdLoadCallback;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzccg extends zzcbt {
    private final RewardedInterstitialAdLoadCallback zza;
    private final zzcch zzb;

    public zzccg(RewardedInterstitialAdLoadCallback rewardedInterstitialAdLoadCallback, zzcch zzcchVar) {
        this.zza = rewardedInterstitialAdLoadCallback;
        this.zzb = zzcchVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcbu
    public final void zze() {
        zzcch zzcchVar;
        RewardedInterstitialAdLoadCallback rewardedInterstitialAdLoadCallback = this.zza;
        if (rewardedInterstitialAdLoadCallback == null || (zzcchVar = this.zzb) == null) {
            return;
        }
        rewardedInterstitialAdLoadCallback.onAdLoaded(zzcchVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcbu
    public final void zzf(int i) {
    }

    @Override // com.google.android.gms.internal.ads.zzcbu
    public final void zzg(com.google.android.gms.ads.internal.client.zze zzeVar) {
        RewardedInterstitialAdLoadCallback rewardedInterstitialAdLoadCallback = this.zza;
        if (rewardedInterstitialAdLoadCallback != null) {
            rewardedInterstitialAdLoadCallback.onAdFailedToLoad(zzeVar.zzb());
        }
    }
}
