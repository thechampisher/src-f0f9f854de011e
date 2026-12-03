package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdab implements zzilu {
    private final zzimd zza;

    private zzdab(zzczl zzczlVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdab zza(zzczl zzczlVar, zzimd zzimdVar) {
        return new zzdab(zzczlVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv((zzdau) this.zza.zzb(), zzcew.zzh);
    }
}
