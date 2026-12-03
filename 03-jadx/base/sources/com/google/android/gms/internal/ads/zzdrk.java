package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdrk implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzdrk(zzdrc zzdrcVar, zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzdrk zza(zzdrc zzdrcVar, zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzdrk(zzdrcVar, zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv(((zzdun) this.zza).zzb(), (Executor) this.zzb.zzb());
    }
}
