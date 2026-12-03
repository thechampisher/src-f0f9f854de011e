package com.google.android.gms.internal.ads;

import java.util.HashMap;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzix implements zzaaw {
    final /* synthetic */ zziz zza;
    private final HashMap zzb;
    private final zzpy zzc;

    public zzix(zziz zzizVar, zzpy zzpyVar) {
        Objects.requireNonNull(zzizVar);
        this.zza = zzizVar;
        this.zzb = new HashMap();
        this.zzc = zzpyVar;
    }

    private final void zze(zzaau zzaauVar) {
        zzpy zzpyVar = (zzpy) this.zzb.remove(zzaauVar);
        zzpyVar.getClass();
        zziy zziyVar = (zziy) this.zza.zzl().get(zzpyVar);
        if (zziyVar != null) {
            zziyVar.zzb();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaaw
    public final synchronized zzaau zza() {
        zzaau zzaauVarZza;
        zziz zzizVar = this.zza;
        zzabc zzabcVarZzk = zzizVar.zzk();
        HashMap map = this.zzb;
        zzaauVarZza = zzabcVarZzk.zza();
        zzpy zzpyVar = this.zzc;
        map.put(zzaauVarZza, zzpyVar);
        zziy zziyVar = (zziy) zzizVar.zzl().get(zzpyVar);
        if (zziyVar != null) {
            zziyVar.zza();
        }
        return zzaauVarZza;
    }

    @Override // com.google.android.gms.internal.ads.zzaaw
    public final synchronized void zzb(zzaau zzaauVar) {
        this.zza.zzk().zzb(zzaauVar);
        zze(zzaauVar);
    }

    @Override // com.google.android.gms.internal.ads.zzaaw
    public final synchronized void zzc(zzaav zzaavVar) {
        this.zza.zzk().zzc(zzaavVar);
        while (zzaavVar != null) {
            zze(zzaavVar.zzd());
            zzaavVar = zzaavVar.zze();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaaw
    public final synchronized void zzd() {
        this.zza.zzk().zzd();
    }
}
