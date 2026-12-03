package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgjc implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;
    private final zzimd zzf;

    private zzgjc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
        this.zze = zzimdVar5;
        this.zzf = zzimdVar6;
    }

    public static zzgjc zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6) {
        return new zzgjc(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzgnx zzgnxVar = (zzgnx) this.zza.zzb();
        zzgli zzgliVar = (zzgli) this.zzb.zzb();
        zzglz zzglzVar = (zzglz) this.zzc.zzb();
        zzgph zzgphVar = (zzgph) this.zzd.zzb();
        zzgdl zzgdlVar = (zzgdl) this.zze.zzb();
        zzgcf zzgcfVar = (zzgcf) this.zzf.zzb();
        return new zzgjs(zzgnxVar, zzgliVar, zzglzVar, zzgphVar, zzgdlVar, zzgcfVar.zzk().zze(), zzgcfVar.zzk().zzg(), zzgcfVar.zzk().zzh());
    }
}
