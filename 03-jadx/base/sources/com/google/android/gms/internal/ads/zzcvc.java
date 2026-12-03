package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcvc implements zzilu {
    private final zzimd zza;

    private zzcvc(zzcux zzcuxVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcvc zza(zzcux zzcuxVar, zzimd zzimdVar) {
        return new zzcvc(zzcuxVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return zzgvw.zzi(new zzdjv((zzcwn) this.zza.zzb(), zzcew.zzh));
    }
}
