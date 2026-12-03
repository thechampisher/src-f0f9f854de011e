package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcnd implements zzilu {
    private final zzimd zza;

    private zzcnd(zzcmq zzcmqVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcnd zzc(zzcmq zzcmqVar, zzimd zzimdVar) {
        return new zzcnd(zzcmqVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final String zzb() {
        return zzfkz.zza(((zzcmx) this.zza).zza()).zze();
    }
}
