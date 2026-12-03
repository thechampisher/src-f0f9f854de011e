package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcpd implements zzfje {
    final zzimd zza;
    final zzimd zzb;
    final zzimd zzc;
    final zzimd zzd;
    final zzimd zze;
    final zzimd zzf;
    final zzimd zzg;
    final zzimd zzh;
    private final zzcoc zzi;

    zzcpd(zzcoc zzcocVar, Context context, String str) {
        this.zzi = zzcocVar;
        zzilu zziluVarZza = zzilv.zza(context);
        this.zza = zziluVarZza;
        zzimd zzimdVar = zzcocVar.zzby;
        zzfhe zzfheVarZzc = zzfhe.zzc(zziluVarZza, zzimdVar, zzcocVar.zzbz);
        this.zzb = zzfheVarZzc;
        zzimd zzimdVarZza = zzilt.zza(zzfip.zza(zzimdVar));
        this.zzc = zzimdVarZza;
        zzimd zzimdVarZza2 = zzilt.zza(zzfkb.zza());
        this.zzd = zzimdVarZza2;
        zzimd zzimdVarZza3 = zzilt.zza(zzfiy.zza(zziluVarZza, zzcocVar.zza, zzcocVar.zzaf, zzfheVarZzc, zzimdVarZza, zzfkf.zza(), zzimdVarZza2));
        this.zze = zzimdVarZza3;
        this.zzf = zzilt.zza(zzfji.zza(zzimdVarZza3, zzimdVarZza, zzimdVarZza2));
        zzilu zziluVarZzc = zzilv.zzc(str);
        this.zzg = zziluVarZzc;
        this.zzh = zzilt.zza(zzfjc.zza(zziluVarZzc, zzimdVarZza3, zziluVarZza, zzimdVarZza, zzimdVarZza2, zzcocVar.zzi, zzcocVar.zzai, zzcocVar.zzp));
    }

    @Override // com.google.android.gms.internal.ads.zzfje
    public final zzfjh zza() {
        return (zzfjh) this.zzf.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzfje
    public final zzfjb zzb() {
        return (zzfjb) this.zzh.zzb();
    }
}
