package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;
import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcms implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;

    private zzcms(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
    }

    public static zzcms zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzcms(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        com.google.android.gms.ads.internal.util.zzg zzgVarZzb = ((zzcmr) this.zza).zzb();
        ScheduledExecutorService scheduledExecutorService = (ScheduledExecutorService) this.zzb.zzb();
        zzfsg zzfsgVarZzb = ((zzfsh) this.zzc).zzb();
        Clock clock = (Clock) this.zzd.zzb();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzN)).booleanValue()) {
            return new zzfrq(zzgVarZzb, scheduledExecutorService, zzfsgVarZzb, clock);
        }
        return null;
    }
}
