package com.google.android.gms.internal.ads;

import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeey implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;
    private final zzimd zzf;
    private final zzimd zzg;
    private final zzimd zzh;
    private final zzimd zzi;
    private final zzimd zzj;

    private zzeey(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10, zzimd zzimdVar11, zzimd zzimdVar12, zzimd zzimdVar13) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
        this.zze = zzimdVar6;
        this.zzf = zzimdVar7;
        this.zzg = zzimdVar8;
        this.zzh = zzimdVar11;
        this.zzi = zzimdVar12;
        this.zzj = zzimdVar13;
    }

    public static zzeey zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10, zzimd zzimdVar11, zzimd zzimdVar12, zzimd zzimdVar13) {
        return new zzeey(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6, zzimdVar7, zzimdVar8, zzimdVar9, zzimdVar10, zzimdVar11, zzimdVar12, zzimdVar13);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzeex zzb() {
        return new zzeex((zzcmo) this.zza.zzb(), ((zzcmx) this.zzb).zza(), ((zzcnn) this.zzc).zza(), ((zzdbn) this.zzd).zza(), zzfnf.zzc(), (String) this.zze.zzb(), (zzfpj) this.zzf.zzb(), (zzdyl) this.zzg.zzb(), zzcnx.zza(), zzcnu.zza(), (ScheduledExecutorService) this.zzh.zzb(), (zzfrf) this.zzi.zzb(), ((zzdfb) this.zzj).zzb());
    }
}
