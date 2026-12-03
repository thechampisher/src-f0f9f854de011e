package com.google.android.gms.internal.ads;

import java.util.Set;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdzj implements zzilu {
    private final zzdzf zza;
    private final zzimd zzb;

    private zzdzj(zzdzf zzdzfVar, zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzdzfVar;
        this.zzb = zzimdVar;
    }

    public static zzdzj zza(zzdzf zzdzfVar, zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzdzj(zzdzfVar, zzimdVar, zzimdVar2);
    }

    public static Set zzc(zzdzf zzdzfVar, zzdzp zzdzpVar, Executor executor) {
        Set setZzd = zzdzf.zzd(zzdzpVar, executor);
        zzimc.zzb(setZzd);
        return setZzd;
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return zzc(this.zza, (zzdzp) this.zzb.zzb(), zzfnf.zzc());
    }
}
