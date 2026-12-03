package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcnc implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzcnc(zzcmq zzcmqVar, zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzcnc zza(zzcmq zzcmqVar, zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzcnc(zzcmqVar, zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdI)).booleanValue() ? new zzazz((zzazu) this.zzb.zzb()) : new zzazz((zzazu) this.zza.zzb());
    }
}
