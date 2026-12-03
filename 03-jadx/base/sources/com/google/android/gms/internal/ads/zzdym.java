package com.google.android.gms.internal.ads;

import com.google.android.gms.ads.nonagon.devicetier.DeviceTierManager;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdym implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;
    private final zzimd zzf;
    private final zzimd zzg;
    private final zzimd zzh;

    private zzdym(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
        this.zze = zzimdVar5;
        this.zzf = zzimdVar6;
        this.zzg = zzimdVar7;
        this.zzh = zzimdVar8;
    }

    public static zzdym zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8) {
        return new zzdym(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6, zzimdVar7, zzimdVar8);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdyl(((zzcmx) this.zza).zza(), (zzdyv) this.zzb.zzb(), ((zzcnq) this.zzc).zzb(), ((zzdbn) this.zzd).zza(), (String) this.zze.zzb(), (String) this.zzf.zzb(), (zzazz) this.zzg.zzb(), (DeviceTierManager) this.zzh.zzb());
    }
}
