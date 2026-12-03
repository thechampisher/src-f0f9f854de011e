package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcmr implements zzilu {
    private final zzimd zza;

    private zzcmr(zzcmq zzcmqVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcmr zzc(zzcmq zzcmqVar, zzimd zzimdVar) {
        return new zzcmr(zzcmqVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final com.google.android.gms.ads.internal.util.zzg zzb() {
        return ((zzcei) this.zza.zzb()).zzo();
    }
}
