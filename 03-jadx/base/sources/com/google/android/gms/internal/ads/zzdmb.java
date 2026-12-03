package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdmb implements zzilu {
    private final zzimd zza;

    private zzdmb(zzdli zzdliVar, zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
    }

    public static zzdmb zza(zzdli zzdliVar, zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzdmb(zzdliVar, zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv((zzdmy) this.zza.zzb(), zzfnf.zzc());
    }
}
