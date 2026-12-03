package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdvy implements zzilu {
    private final zzimd zza;

    private zzdvy(zzdvx zzdvxVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdvy zza(zzdvx zzdvxVar, zzimd zzimdVar) {
        return new zzdvy(zzdvxVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv(((zzdvw) this.zza).zzb(), zzcew.zzf);
    }
}
