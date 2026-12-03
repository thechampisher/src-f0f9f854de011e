package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcng implements zzilu {
    private final zzimd zza;

    private zzcng(zzcmq zzcmqVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcng zza(zzcmq zzcmqVar, zzimd zzimdVar) {
        return new zzcng(zzcmqVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzenc((zzdwh) this.zza.zzb());
    }
}
