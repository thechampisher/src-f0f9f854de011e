package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhnd {

    @Nullable
    private zzhnl zza = null;

    @Nullable
    private zziaa zzb = null;

    @Nullable
    private Integer zzc = null;

    private zzhnd() {
    }

    /* synthetic */ zzhnd(byte[] bArr) {
    }

    public final zzhnd zza(zzhnl zzhnlVar) {
        this.zza = zzhnlVar;
        return this;
    }

    public final zzhnd zzb(zziaa zziaaVar) throws GeneralSecurityException {
        this.zzb = zziaaVar;
        return this;
    }

    public final zzhnd zzc(@Nullable Integer num) {
        this.zzc = num;
        return this;
    }

    public final zzhne zzd() throws GeneralSecurityException {
        zziaa zziaaVar;
        zzhzy zzhzyVarZza;
        zzhnl zzhnlVar = this.zza;
        if (zzhnlVar == null || (zziaaVar = this.zzb) == null) {
            throw new GeneralSecurityException("Cannot build without parameters and/or key material");
        }
        if (zzhnlVar.zzc() != zziaaVar.zzd()) {
            throw new GeneralSecurityException("Key size mismatch");
        }
        if (zzhnlVar.zza() && this.zzc == null) {
            throw new GeneralSecurityException("Cannot create key without ID requirement with parameters with ID requirement");
        }
        if (!this.zza.zza() && this.zzc != null) {
            throw new GeneralSecurityException("Cannot create key with ID requirement with parameters without ID requirement");
        }
        if (this.zza.zzf() == zzhnk.zzd) {
            zzhzyVarZza = zzhlw.zza;
        } else if (this.zza.zzf() == zzhnk.zzc || this.zza.zzf() == zzhnk.zzb) {
            zzhzyVarZza = zzhlw.zza(this.zzc.intValue());
        } else {
            if (this.zza.zzf() != zzhnk.zza) {
                String strValueOf = String.valueOf(this.zza.zzf());
                String.valueOf(strValueOf);
                throw new IllegalStateException("Unknown AesCmacParametersParameters.Variant: ".concat(String.valueOf(strValueOf)));
            }
            zzhzyVarZza = zzhlw.zzb(this.zzc.intValue());
        }
        return new zzhne(this.zza, this.zzb, zzhzyVarZza, this.zzc, null);
    }
}
