package com.google.android.gms.internal.ads;

import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdbc implements zzilu {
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
    private final zzimd zzk;

    private zzdbc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10, zzimd zzimdVar11, zzimd zzimdVar12) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
        this.zze = zzimdVar6;
        this.zzf = zzimdVar7;
        this.zzg = zzimdVar8;
        this.zzh = zzimdVar9;
        this.zzi = zzimdVar10;
        this.zzj = zzimdVar11;
        this.zzk = zzimdVar12;
    }

    public static zzdbc zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10, zzimd zzimdVar11, zzimd zzimdVar12) {
        return new zzdbc(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6, zzimdVar7, zzimdVar8, zzimdVar9, zzimdVar10, zzimdVar11, zzimdVar12);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzdbb zzb() {
        return new zzdbb((zzfop) this.zza.zzb(), ((zzcnn) this.zzb).zza(), (ApplicationInfo) this.zzc.zzb(), ((zzeed) this.zzd).zzb(), zzeww.zzc(), (PackageInfo) this.zze.zzb(), zzilt.zzc(this.zzf), ((zzcmr) this.zzg).zzb(), (String) this.zzh.zzb(), ((zzfbt) this.zzi).zzb(), ((zzdbn) this.zzj).zza(), (zzdhp) this.zzk.zzb());
    }
}
