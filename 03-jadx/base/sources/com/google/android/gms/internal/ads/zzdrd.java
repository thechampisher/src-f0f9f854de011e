package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdrd implements zzilu {
    private final zzimd zza;

    private zzdrd(zzdrc zzdrcVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdrd zza(zzdrc zzdrcVar, zzimd zzimdVar) {
        return new zzdrd(zzdrcVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzdra zzdraVar = (zzdra) this.zza.zzb();
        zzimc.zzb(zzdraVar);
        return zzdraVar;
    }
}
