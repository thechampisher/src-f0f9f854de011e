package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcnh implements zzilu {
    private final zzimd zza;

    private zzcnh(zzcmq zzcmqVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcnh zza(zzcmq zzcmqVar, zzimd zzimdVar) {
        return new zzcnh(zzcmqVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzepc((zzdwh) this.zza.zzb());
    }
}
