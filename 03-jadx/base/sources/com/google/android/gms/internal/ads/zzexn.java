package com.google.android.gms.internal.ads;

import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzexn implements zzilu {
    private final zzimd zza;

    private zzexn(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar2;
    }

    public static zzexn zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzexn(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzgvw zzgvwVarZzh;
        zzewf zzewfVarZzc = zzewh.zzc();
        ScheduledExecutorService scheduledExecutorService = (ScheduledExecutorService) this.zza.zzb();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeY)).booleanValue()) {
            zzgvwVarZzh = zzgvw.zzi(new zzfab(zzewfVarZzc, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeZ)).intValue(), scheduledExecutorService));
        } else {
            zzgvwVarZzh = zzgvw.zzh();
        }
        zzimc.zzb(zzgvwVarZzh);
        return zzgvwVarZzh;
    }
}
