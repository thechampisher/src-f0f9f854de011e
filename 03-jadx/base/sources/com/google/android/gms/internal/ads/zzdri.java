package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdri implements zzilu {
    private final zzimd zza;

    private zzdri(zzdrc zzdrcVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdri zza(zzdrc zzdrcVar, zzimd zzimdVar) {
        return new zzdri(zzdrcVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return zzgvw.zzi(new zzdjv((zzdra) this.zza.zzb(), zzcew.zzh));
    }
}
