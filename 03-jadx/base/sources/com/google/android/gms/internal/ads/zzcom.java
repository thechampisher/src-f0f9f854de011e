package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcom implements zzfga {
    final zzimd zza;
    final zzimd zzb;
    final zzimd zzc;
    final zzimd zzd;
    final zzimd zze;
    final zzimd zzf;
    private final Context zzg;
    private final com.google.android.gms.ads.internal.client.zzr zzh;
    private final String zzi;
    private final zzcoc zzj;

    zzcom(zzcoc zzcocVar, Context context, String str, com.google.android.gms.ads.internal.client.zzr zzrVar) {
        this.zzj = zzcocVar;
        this.zzg = context;
        this.zzh = zzrVar;
        this.zzi = str;
        zzilu zziluVarZza = zzilv.zza(context);
        this.zza = zziluVarZza;
        zzilu zziluVarZza2 = zzilv.zza(zzrVar);
        this.zzb = zziluVarZza2;
        zzimd zzimdVarZza = zzilt.zza(zzesi.zza(zzcocVar.zzp));
        this.zzc = zzimdVarZza;
        zzimd zzimdVarZza2 = zzilt.zza(zzesn.zza());
        this.zzd = zzimdVarZza2;
        zzimd zzimdVarZza3 = zzilt.zza(zzdhe.zza());
        this.zze = zzimdVarZza3;
        this.zzf = zzilt.zza(zzffy.zza(zziluVarZza, zzcocVar.zza, zziluVarZza2, zzcocVar.zzaf, zzimdVarZza, zzimdVarZza2, zzfkf.zza(), zzimdVarZza3));
    }

    @Override // com.google.android.gms.internal.ads.zzfga
    public final zzerl zza() {
        zzffx zzffxVar = (zzffx) this.zzf.zzb();
        zzesh zzeshVar = (zzesh) this.zzc.zzb();
        zzcoc zzcocVar = this.zzj;
        zzimd zzimdVar = zzcocVar.zzp;
        return new zzerl(this.zzg, this.zzh, this.zzi, zzffxVar, zzeshVar, zzcnn.zzd(zzcocVar.zzI()), (zzdyq) zzimdVar.zzb());
    }
}
