package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcuy implements zzilu {
    private final zzcux zza;
    private final zzimd zzb;

    private zzcuy(zzcux zzcuxVar, zzimd zzimdVar) {
        this.zza = zzcuxVar;
        this.zzb = zzimdVar;
    }

    public static zzcuy zza(zzcux zzcuxVar, zzimd zzimdVar) {
        return new zzcuy(zzcuxVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return this.zza.zze(((zzimg) this.zzb).zzb());
    }
}
