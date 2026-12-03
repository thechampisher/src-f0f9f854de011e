package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzczt implements zzilu {
    private final zzimd zza;

    private zzczt(zzczl zzczlVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzczt zza(zzczl zzczlVar, zzimd zzimdVar) {
        return new zzczt(zzczlVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv((zzcxt) this.zza.zzb(), zzcew.zzh);
    }
}
