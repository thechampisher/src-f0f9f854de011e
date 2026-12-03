package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzvz implements zzxe, zzts {
    final /* synthetic */ zzwb zza;
    private final Object zzb;
    private zzxd zzc;
    private zztr zzd;

    public zzvz(zzwb zzwbVar, Object obj) {
        Objects.requireNonNull(zzwbVar);
        this.zza = zzwbVar;
        this.zzc = zzwbVar.zzf(null);
        this.zzd = zzwbVar.zzh(null);
        this.zzb = obj;
    }

    private final boolean zzf(int i, zzwt zzwtVar) {
        zzwt zzwtVarZzx;
        if (zzwtVar != null) {
            zzwtVarZzx = this.zza.zzx(this.zzb, zzwtVar);
            if (zzwtVarZzx == null) {
                return false;
            }
        } else {
            zzwtVarZzx = null;
        }
        zzwb zzwbVar = this.zza;
        zzwbVar.zzw(this.zzb, 0);
        zzxd zzxdVar = this.zzc;
        int i2 = zzxdVar.zza;
        if (!Objects.equals(zzxdVar.zzb, zzwtVarZzx)) {
            this.zzc = zzwbVar.zzg(0, zzwtVarZzx);
        }
        zztr zztrVar = this.zzd;
        int i3 = zztrVar.zza;
        if (Objects.equals(zztrVar.zzb, zzwtVarZzx)) {
            return true;
        }
        this.zzd = zzwbVar.zzi(0, zzwtVarZzx);
        return true;
    }

    private final zzwp zzg(zzwp zzwpVar, zzwt zzwtVar) {
        zzwb zzwbVar = this.zza;
        Object obj = this.zzb;
        zzwbVar.zzy(obj, zzwpVar.zzc, zzwtVar);
        zzwbVar.zzy(obj, zzwpVar.zzd, zzwtVar);
        return zzwpVar;
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzai(int i, zzwt zzwtVar, zzwk zzwkVar, zzwp zzwpVar, int i2) {
        if (zzf(0, zzwtVar)) {
            zzxd zzxdVar = this.zzc;
            zzg(zzwpVar, zzwtVar);
            zzxdVar.zzd(zzwkVar, zzwpVar, i2);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzaj(int i, zzwt zzwtVar, zzwk zzwkVar, zzwp zzwpVar) {
        if (zzf(0, zzwtVar)) {
            zzxd zzxdVar = this.zzc;
            zzg(zzwpVar, zzwtVar);
            zzxdVar.zze(zzwkVar, zzwpVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzak(int i, zzwt zzwtVar, zzwk zzwkVar, zzwp zzwpVar) {
        if (zzf(0, zzwtVar)) {
            zzxd zzxdVar = this.zzc;
            zzg(zzwpVar, zzwtVar);
            zzxdVar.zzf(zzwkVar, zzwpVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzal(int i, zzwt zzwtVar, zzwk zzwkVar, zzwp zzwpVar, IOException iOException, boolean z) {
        if (zzf(0, zzwtVar)) {
            zzxd zzxdVar = this.zzc;
            zzg(zzwpVar, zzwtVar);
            zzxdVar.zzg(zzwkVar, zzwpVar, iOException, z);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzam(int i, zzwt zzwtVar, zzwp zzwpVar) {
        if (zzf(0, zzwtVar)) {
            zzxd zzxdVar = this.zzc;
            zzg(zzwpVar, zzwtVar);
            zzxdVar.zzh(zzwpVar);
        }
    }
}
