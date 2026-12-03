package com.google.android.gms.internal.ads;

import java.io.File;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgmg implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;
    private final zzimd zzf;
    private final zzimd zzg;
    private final zzimd zzh;
    private final zzimd zzi;

    private zzgmg(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
        this.zze = zzimdVar5;
        this.zzf = zzimdVar6;
        this.zzg = zzimdVar7;
        this.zzh = zzimdVar8;
        this.zzi = zzimdVar9;
    }

    public static zzgmg zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9) {
        return new zzgmg(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6, zzimdVar7, zzimdVar8, zzimdVar9);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzgmf((zzgdt) this.zza.zzb(), (zzgdt) this.zzb.zzb(), zzilt.zzc(this.zzc), (zzgdt) this.zzd.zzb(), (zzgdt) this.zze.zzb(), zzilt.zzc(this.zzf), (File) this.zzg.zzb(), (ExecutorService) this.zzh.zzb(), (zzgph) this.zzi.zzb());
    }
}
