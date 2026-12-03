package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcqh implements zzilu {
    private final zzimd zza;

    private zzcqh(zzcpy zzcpyVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcqh zzc(zzcpy zzcpyVar, zzimd zzimdVar) {
        return new zzcqh(zzcpyVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzfkz zzb() {
        zzfkz zzfkzVarZza = zzfkz.zza(((zzcmx) this.zza).zza());
        zzimc.zzb(zzfkzVarZza);
        return zzfkzVarZza;
    }
}
