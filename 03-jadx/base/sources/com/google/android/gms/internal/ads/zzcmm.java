package com.google.android.gms.internal.ads;

import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcmm implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzcmm(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzcmm zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzcmm(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzcml((zzcly) this.zza.zzb(), (ScheduledExecutorService) this.zzb.zzb());
    }
}
