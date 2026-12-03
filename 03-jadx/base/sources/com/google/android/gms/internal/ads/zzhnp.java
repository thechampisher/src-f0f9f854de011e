package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhnp {

    @Nullable
    private zzhnz zza = null;

    @Nullable
    private zziaa zzb = null;

    @Nullable
    private Integer zzc = null;

    private zzhnp() {
    }

    /* synthetic */ zzhnp(byte[] bArr) {
    }

    public final zzhnp zza(zzhnz zzhnzVar) {
        this.zza = zzhnzVar;
        return this;
    }

    public final zzhnp zzb(zziaa zziaaVar) {
        this.zzb = zziaaVar;
        return this;
    }

    public final zzhnp zzc(@Nullable Integer num) {
        this.zzc = num;
        return this;
    }

    public final zzhnq zzd() throws GeneralSecurityException {
        zziaa zziaaVar;
        zzhzy zzhzyVarZza;
        zzhnz zzhnzVar = this.zza;
        if (zzhnzVar == null || (zziaaVar = this.zzb) == null) {
            throw new GeneralSecurityException("Cannot build without parameters and/or key material");
        }
        if (zzhnzVar.zzc() != zziaaVar.zzd()) {
            throw new GeneralSecurityException("Key size mismatch");
        }
        if (zzhnzVar.zza() && this.zzc == null) {
            throw new GeneralSecurityException("Cannot create key without ID requirement with parameters with ID requirement");
        }
        if (!this.zza.zza() && this.zzc != null) {
            throw new GeneralSecurityException("Cannot create key with ID requirement with parameters without ID requirement");
        }
        if (this.zza.zzf() == zzhny.zzd) {
            zzhzyVarZza = zzhlw.zza;
        } else if (this.zza.zzf() == zzhny.zzc || this.zza.zzf() == zzhny.zzb) {
            zzhzyVarZza = zzhlw.zza(this.zzc.intValue());
        } else {
            if (this.zza.zzf() != zzhny.zza) {
                String strValueOf = String.valueOf(this.zza.zzf());
                String.valueOf(strValueOf);
                throw new IllegalStateException("Unknown HmacParameters.Variant: ".concat(String.valueOf(strValueOf)));
            }
            zzhzyVarZza = zzhlw.zzb(this.zzc.intValue());
        }
        return new zzhnq(this.zza, this.zzb, zzhzyVarZza, this.zzc, null);
    }
}
