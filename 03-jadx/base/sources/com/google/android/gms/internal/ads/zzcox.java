package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcox implements zzfhq {
    final zzimd zza;
    final zzimd zzb;
    final zzimd zzc;
    final zzimd zzd;
    final zzimd zze;
    final zzimd zzf;
    final zzimd zzg;
    private final zzcoc zzh;

    zzcox(zzcoc zzcocVar, Context context, String str, com.google.android.gms.ads.internal.client.zzr zzrVar) {
        this.zzh = zzcocVar;
        zzilu zziluVarZza = zzilv.zza(context);
        this.zza = zziluVarZza;
        zzilu zziluVarZza2 = zzilv.zza(zzrVar);
        this.zzb = zziluVarZza2;
        zzilu zziluVarZza3 = zzilv.zza(str);
        this.zzc = zziluVarZza3;
        zzimd zzimdVar = zzcocVar.zzp;
        zzimd zzimdVarZza = zzilt.zza(zzesi.zza(zzimdVar));
        this.zzd = zzimdVarZza;
        zzimd zzimdVarZza2 = zzilt.zza(zzfip.zza(zzcocVar.zzby));
        this.zze = zzimdVarZza2;
        zzimd zzimdVarZza3 = zzilt.zza(zzfho.zza(zziluVarZza, zzcocVar.zza, zzcocVar.zzaf, zzimdVarZza, zzimdVarZza2, zzfkf.zza()));
        this.zzf = zzimdVarZza3;
        this.zzg = zzilt.zza(zzesq.zza(zziluVarZza, zziluVarZza2, zziluVarZza3, zzimdVarZza3, zzimdVarZza, zzimdVarZza2, zzcocVar.zzi, zzcocVar.zzai, zzimdVar));
    }

    @Override // com.google.android.gms.internal.ads.zzfhq
    public final zzesp zza() {
        return (zzesp) this.zzg.zzb();
    }
}
