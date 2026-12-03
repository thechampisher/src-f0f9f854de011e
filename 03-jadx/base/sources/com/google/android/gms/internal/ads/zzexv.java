package com.google.android.gms.internal.ads;

import java.util.List;
import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzexv implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;

    private zzexv(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar2;
        this.zzb = zzimdVar3;
        this.zzc = zzimdVar4;
    }

    public static zzexv zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzexv(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzfab zzfabVar;
        zzezi zzeziVarZzc = zzezk.zzc();
        zzewd zzewdVar = (zzewd) this.zza.zzb();
        List list = (List) this.zzb.zzb();
        ScheduledExecutorService scheduledExecutorService = (ScheduledExecutorService) this.zzc.zzb();
        if (list.contains("24")) {
            zzfabVar = new zzfab(zzewdVar, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznE)).intValue(), scheduledExecutorService);
        } else {
            zzfabVar = new zzfab(zzeziVarZzc, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznE)).intValue(), scheduledExecutorService);
        }
        return zzfabVar;
    }
}
