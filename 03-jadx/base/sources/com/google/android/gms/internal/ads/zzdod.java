package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdod implements zzilu {
    private final zzimd zza;

    private zzdod(zzdnu zzdnuVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdod zza(zzdnu zzdnuVar, zzimd zzimdVar) {
        return new zzdod(zzdnuVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv((zzdqy) this.zza.zzb(), zzcew.zza);
    }
}
