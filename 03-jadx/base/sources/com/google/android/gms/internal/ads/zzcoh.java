package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcoh implements zzfem {
    final zzimd zza;
    final zzimd zzb;
    final zzimd zzc;
    final zzimd zzd;
    final zzimd zze;
    final zzimd zzf;
    private final zzcoc zzg;

    zzcoh(zzcoc zzcocVar, Context context, String str) {
        this.zzg = zzcocVar;
        zzilu zziluVarZza = zzilv.zza(context);
        this.zza = zziluVarZza;
        zzilu zziluVarZza2 = zzilv.zza(str);
        this.zzb = zziluVarZza2;
        zzimd zzimdVar = zzcocVar.zzby;
        zzfhd zzfhdVarZzc = zzfhd.zzc(zziluVarZza, zzimdVar, zzcocVar.zzbz);
        this.zzc = zzfhdVarZzc;
        zzimd zzimdVarZza = zzilt.zza(zzffk.zza(zzimdVar));
        this.zzd = zzimdVarZza;
        zzimd zzimdVar2 = zzcocVar.zza;
        zzimd zzimdVar3 = zzcocVar.zzaf;
        zzfkf zzfkfVarZza = zzfkf.zza();
        zzimd zzimdVar4 = zzcocVar.zzi;
        zzimd zzimdVarZza2 = zzilt.zza(zzffm.zza(zziluVarZza, zzimdVar2, zzimdVar3, zzfhdVarZzc, zzimdVarZza, zzfkfVarZza, zzimdVar4));
        this.zze = zzimdVarZza2;
        this.zzf = zzilt.zza(zzffs.zza(zzimdVar3, zziluVarZza, zziluVarZza2, zzimdVarZza2, zzimdVarZza, zzimdVar4, zzcocVar.zzp));
    }

    @Override // com.google.android.gms.internal.ads.zzfem
    public final zzffr zza() {
        return (zzffr) this.zzf.zzb();
    }
}
