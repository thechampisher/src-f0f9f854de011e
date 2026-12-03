package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhel {

    @Nullable
    private zzhes zza = null;

    @Nullable
    private zziaa zzb = null;

    @Nullable
    private Integer zzc = null;

    private zzhel() {
    }

    /* synthetic */ zzhel(byte[] bArr) {
    }

    public final zzhel zza(zzhes zzhesVar) {
        this.zza = zzhesVar;
        return this;
    }

    public final zzhel zzb(zziaa zziaaVar) {
        this.zzb = zziaaVar;
        return this;
    }

    public final zzhel zzc(@Nullable Integer num) {
        this.zzc = num;
        return this;
    }

    public final zzhem zzd() throws GeneralSecurityException {
        zziaa zziaaVar;
        zzhzy zzhzyVarZzb;
        zzhes zzhesVar = this.zza;
        if (zzhesVar == null || (zziaaVar = this.zzb) == null) {
            throw new GeneralSecurityException("Cannot build without parameters and/or key material");
        }
        if (zzhesVar.zzc() != zziaaVar.zzd()) {
            throw new GeneralSecurityException("Key size mismatch");
        }
        if (zzhesVar.zza() && this.zzc == null) {
            throw new GeneralSecurityException("Cannot create key without ID requirement with parameters with ID requirement");
        }
        if (!this.zza.zza() && this.zzc != null) {
            throw new GeneralSecurityException("Cannot create key with ID requirement with parameters without ID requirement");
        }
        if (this.zza.zze() == zzher.zzc) {
            zzhzyVarZzb = zzhlw.zza;
        } else if (this.zza.zze() == zzher.zzb) {
            zzhzyVarZzb = zzhlw.zza(this.zzc.intValue());
        } else {
            if (this.zza.zze() != zzher.zza) {
                String strValueOf = String.valueOf(this.zza.zze());
                String.valueOf(strValueOf);
                throw new IllegalStateException("Unknown AesEaxParameters.Variant: ".concat(String.valueOf(strValueOf)));
            }
            zzhzyVarZzb = zzhlw.zzb(this.zzc.intValue());
        }
        return new zzhem(this.zza, this.zzb, zzhzyVarZzb, this.zzc, null);
    }
}
