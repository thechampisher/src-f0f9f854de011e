package com.google.android.gms.internal.ads;

import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzenu implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;

    private zzenu(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5) {
        this.zza = zzimdVar2;
        this.zzb = zzimdVar3;
        this.zzc = zzimdVar4;
        this.zzd = zzimdVar5;
    }

    public static zzenu zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5) {
        return new zzenu(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzens zzb() {
        return new zzens(zzfnf.zzc(), (ScheduledExecutorService) this.zza.zzb(), (zzcxb) this.zzb.zzb(), (zzeoi) this.zzc.zzb(), (zzfrb) this.zzd.zzb());
    }
}
