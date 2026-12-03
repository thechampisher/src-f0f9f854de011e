package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdlr implements zzilu {
    private final zzimd zza;

    private zzdlr(zzdli zzdliVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdlr zza(zzdli zzdliVar, zzimd zzimdVar) {
        return new zzdlr(zzdliVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv((zzdlb) this.zza.zzb(), zzcew.zzf);
    }
}
