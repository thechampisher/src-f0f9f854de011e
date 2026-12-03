package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgcr implements zzgfn {
    final zzimd zza;
    final zzimd zzb;
    final zzimd zzc;
    final zzimd zzd;
    final zzimd zze;
    private final zzgcl zzf;
    private final zzgcr zzg = this;

    zzgcr(zzgcl zzgclVar) {
        this.zzf = zzgclVar;
        zzimd zzimdVarZza = zzilt.zza(zzgfq.zza());
        this.zza = zzimdVarZza;
        zzimd zzimdVarZza2 = zzilt.zza(zzgha.zza(zzgclVar.zza, zzgclVar.zzc, zzgclVar.zzG, zzimdVarZza, zzgclVar.zzJ, zzgclVar.zzu, zzgclVar.zzj, zzghd.zza()));
        this.zzb = zzimdVarZza2;
        zzimd zzimdVarZza3 = zzilt.zza(zzgfv.zza());
        this.zzc = zzimdVarZza3;
        zzgcq zzgcqVar = new zzgcq(this);
        this.zzd = zzgcqVar;
        this.zze = zzilt.zza(zzgfo.zza(zzgclVar.zzc, zzimdVarZza2, zzgclVar.zzG, zzgclVar.zzF, zzimdVarZza3, zzgcqVar, zzgclVar.zzj));
    }

    @Override // com.google.android.gms.internal.ads.zzgfn
    public final zzgev zza() {
        return (zzgev) this.zze.zzb();
    }

    final /* synthetic */ zzgcl zzb() {
        return this.zzf;
    }

    final /* synthetic */ zzgcr zzc() {
        return this.zzg;
    }
}
