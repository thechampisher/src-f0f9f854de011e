package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzecc implements zzilu {
    private final zzimd zza;

    private zzecc(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzecc zza(zzimd zzimdVar) {
        return new zzecc(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzecz(((zzcmx) this.zza).zza());
    }
}
