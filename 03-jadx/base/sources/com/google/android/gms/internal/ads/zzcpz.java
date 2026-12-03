package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcpz implements zzilu {
    private final zzimd zza;

    private zzcpz(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcpz zzc(zzimd zzimdVar) {
        return new zzcpz(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzccx zzb() {
        return zzccx.zza(((zzcmx) this.zza).zza());
    }
}
