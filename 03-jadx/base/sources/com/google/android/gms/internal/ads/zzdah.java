package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdah implements zzilu {
    private final zzimd zza;

    private zzdah(zzdaf zzdafVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdah zza(zzdaf zzdafVar, zzimd zzimdVar) {
        return new zzdah(zzdafVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv((zzczj) this.zza.zzb(), zzcew.zzh);
    }
}
