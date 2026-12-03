package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzebc implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;
    private final zzimd zzf;
    private final zzimd zzg;
    private final zzimd zzh;
    private final zzimd zzi;

    private zzebc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar5;
        this.zze = zzimdVar6;
        this.zzf = zzimdVar7;
        this.zzg = zzimdVar8;
        this.zzh = zzimdVar9;
        this.zzi = zzimdVar10;
    }

    public static zzebc zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10) {
        return new zzebc(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6, zzimdVar7, zzimdVar8, zzimdVar9, zzimdVar10);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzebb((Executor) this.zza.zzb(), ((zzcmx) this.zzb).zza(), ((zzcmy) this.zzc).zza(), zzfnf.zzc(), (zzdwh) this.zzd.zzb(), (ScheduledExecutorService) this.zze.zzb(), (zzdzb) this.zzf.zzb(), ((zzcnn) this.zzg).zza(), ((zzdjd) this.zzh).zzb(), (zzfpm) this.zzi.zzb());
    }
}
