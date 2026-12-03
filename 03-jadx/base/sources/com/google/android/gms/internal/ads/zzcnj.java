package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcnj implements zzilu {
    private final zzimd zza;

    private zzcnj(zzcmq zzcmqVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcnj zzc(zzcmq zzcmqVar, zzimd zzimdVar) {
        return new zzcnj(zzcmqVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzcqv zzb() {
        zzcmo zzcmoVar = (zzcmo) this.zza.zzb();
        zzimc.zzb(zzcmoVar);
        return zzcmoVar;
    }
}
