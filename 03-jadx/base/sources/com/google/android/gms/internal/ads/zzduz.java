package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzduz implements zzilu {
    private final zzimd zza;

    private zzduz(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzduz zza(zzimd zzimdVar) {
        return new zzduz(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzbha.zza.EnumC0105zza enumC0105zza = ((zzdbn) this.zza).zza().zzp.zza == 3 ? zzbha.zza.EnumC0105zza.REWARDED_INTERSTITIAL : zzbha.zza.EnumC0105zza.REWARD_BASED_VIDEO_AD;
        zzimc.zzb(enumC0105zza);
        return enumC0105zza;
    }
}
