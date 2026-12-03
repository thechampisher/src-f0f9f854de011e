package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfrg implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;
    private final zzimd zzf;

    private zzfrg(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar3;
        this.zzc = zzimdVar4;
        this.zzd = zzimdVar5;
        this.zze = zzimdVar6;
        this.zzf = zzimdVar7;
    }

    public static zzfrg zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7) {
        return new zzfrg(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6, zzimdVar7);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzfrf(((zzcmx) this.zza).zza(), zzfnf.zzc(), (zzhbg) this.zzb.zzb(), (com.google.android.gms.ads.internal.util.client.zzu) this.zzc.zzb(), (zzfqx) this.zzd.zzb(), (zzfpm) this.zze.zzb(), (zzcml) this.zzf.zzb());
    }
}
