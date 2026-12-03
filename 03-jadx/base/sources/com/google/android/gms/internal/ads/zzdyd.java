package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdyd implements zzilu {
    private final zzimd zza;

    private zzdyd(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
    }

    public static zzdyd zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzdyd(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv((zzdxx) this.zza.zzb(), zzfnf.zzc());
    }
}
