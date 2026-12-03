package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdpf implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzdpf(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzdpf zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzdpf(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdpc(((zzcxp) this.zza).zza(), ((zzdnw) this.zzb).zza());
    }
}
