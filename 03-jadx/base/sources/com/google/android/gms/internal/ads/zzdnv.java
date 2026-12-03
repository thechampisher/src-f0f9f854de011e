package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdnv implements zzilu {
    private final zzimd zza;

    private zzdnv(zzdnu zzdnuVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdnv zza(zzdnu zzdnuVar, zzimd zzimdVar) {
        return new zzdnv(zzdnuVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return ((zzdnx) this.zza).zzb().zza();
    }
}
