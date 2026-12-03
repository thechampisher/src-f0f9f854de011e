package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdue implements zzilu {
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

    private zzdue(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10, zzimd zzimdVar11) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
        this.zze = zzimdVar5;
        this.zzf = zzimdVar7;
        this.zzg = zzimdVar8;
        this.zzh = zzimdVar9;
        this.zzi = zzimdVar10;
        this.zzj = zzimdVar11;
    }

    public static zzdue zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10, zzimd zzimdVar11) {
        return new zzdue(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6, zzimdVar7, zzimdVar8, zzimdVar9, zzimdVar10, zzimdVar11);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdua(((zzcmx) this.zza).zza(), (Executor) this.zzb.zzb(), (zzazz) this.zzc.zzb(), ((zzcnn) this.zzd).zza(), ((zzcpl) this.zze).zza(), zzcqe.zza(), (zzejl) this.zzf.zzb(), (zzfrf) this.zzg.zzb(), (zzdyq) this.zzh.zzb(), (zzejw) this.zzi.zzb(), (zzfkh) this.zzj.zzb());
    }
}
