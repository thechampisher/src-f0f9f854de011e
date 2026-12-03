package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeob implements zzilu {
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

    private zzeob(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
        this.zze = zzimdVar5;
        this.zzf = zzimdVar6;
        this.zzg = zzimdVar7;
        this.zzh = zzimdVar8;
        this.zzi = zzimdVar9;
        this.zzj = zzimdVar10;
    }

    public static zzeob zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10) {
        return new zzeob(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6, zzimdVar7, zzimdVar8, zzimdVar9, zzimdVar10);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzeoa zzb() {
        return new zzeoa((zzcmo) this.zza.zzb(), ((zzdbo) this.zzb).zza(), ((zzeqp) this.zzc).zza(), ((zzdir) this.zzd).zza(), ((zzdne) this.zze).zza(), ((zzcwt) this.zzf).zza(), ((zzcuo) this.zzg).zza(), (zzdhc) this.zzh.zzb(), (zzeoi) this.zzi.zzb(), (zzelc) this.zzj.zzb());
    }
}
