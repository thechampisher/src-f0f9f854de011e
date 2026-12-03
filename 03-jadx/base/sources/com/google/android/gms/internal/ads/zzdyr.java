package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdyr implements zzilu {
    private final zzimd zza;

    private zzdyr(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
    }

    public static zzdyr zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzdyr(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdyq((zzdyv) this.zza.zzb(), zzfnf.zzc());
    }
}
