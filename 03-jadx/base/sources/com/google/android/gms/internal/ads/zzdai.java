package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdai implements zzilu {
    private final zzimd zza;

    private zzdai(zzdaf zzdafVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdai zza(zzdaf zzdafVar, zzimd zzimdVar) {
        return new zzdai(zzdafVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv((zzdad) this.zza.zzb(), zzcew.zzh);
    }
}
