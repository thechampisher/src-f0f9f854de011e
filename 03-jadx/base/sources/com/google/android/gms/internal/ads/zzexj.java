package com.google.android.gms.internal.ads;

import java.util.List;
import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzexj implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;

    private zzexj(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
    }

    public static zzexj zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzexj(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzfab zzfabVar;
        zzevj zzevjVarZzb = ((zzevl) this.zza).zzb();
        zzewd zzewdVar = (zzewd) this.zzb.zzb();
        List list = (List) this.zzc.zzb();
        ScheduledExecutorService scheduledExecutorService = (ScheduledExecutorService) this.zzd.zzb();
        if (list.contains("54")) {
            zzfabVar = new zzfab(zzewdVar, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznM)).intValue(), scheduledExecutorService);
        } else {
            zzfabVar = new zzfab(zzevjVarZzb, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznM)).intValue(), scheduledExecutorService);
        }
        return zzfabVar;
    }
}
