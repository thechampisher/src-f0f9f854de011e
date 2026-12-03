package com.google.android.gms.internal.ads;

import java.util.List;
import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzext implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;

    private zzext(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
    }

    public static zzext zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzext(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzfab zzfabVar;
        zzeza zzezaVarZzb = ((zzezc) this.zza).zzb();
        zzewd zzewdVar = (zzewd) this.zzb.zzb();
        List list = (List) this.zzc.zzb();
        ScheduledExecutorService scheduledExecutorService = (ScheduledExecutorService) this.zzd.zzb();
        if (list.contains("60")) {
            zzfabVar = new zzfab(zzewdVar, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzom)).intValue(), scheduledExecutorService);
        } else {
            zzfabVar = new zzfab(zzezaVarZzb, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzom)).intValue(), scheduledExecutorService);
        }
        return zzfabVar;
    }
}
