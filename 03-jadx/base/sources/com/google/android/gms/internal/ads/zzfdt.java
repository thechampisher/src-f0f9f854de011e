package com.google.android.gms.internal.ads;

import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfdt implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzfdt(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar2;
        this.zzb = zzimdVar3;
    }

    public static zzfdt zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzfdt(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzfdr zzb() {
        return new zzfdr(zzcqp.zza(), (ScheduledExecutorService) this.zza.zzb(), ((zzcmx) this.zzb).zza());
    }
}
