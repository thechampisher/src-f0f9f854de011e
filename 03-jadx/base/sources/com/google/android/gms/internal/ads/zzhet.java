package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhet {

    @Nullable
    private zzhfb zza = null;

    @Nullable
    private zziaa zzb = null;

    @Nullable
    private Integer zzc = null;

    private zzhet() {
    }

    /* synthetic */ zzhet(byte[] bArr) {
    }

    public final zzhet zza(zzhfb zzhfbVar) {
        this.zza = zzhfbVar;
        return this;
    }

    public final zzhet zzb(zziaa zziaaVar) {
        this.zzb = zziaaVar;
        return this;
    }

    public final zzhet zzc(@Nullable Integer num) {
        this.zzc = num;
        return this;
    }

    public final zzheu zzd() throws GeneralSecurityException {
        zziaa zziaaVar;
        zzhzy zzhzyVarZzb;
        zzhfb zzhfbVar = this.zza;
        if (zzhfbVar == null || (zziaaVar = this.zzb) == null) {
            throw new GeneralSecurityException("Cannot build without parameters and/or key material");
        }
        if (zzhfbVar.zzc() != zziaaVar.zzd()) {
            throw new GeneralSecurityException("Key size mismatch");
        }
        if (zzhfbVar.zza() && this.zzc == null) {
            throw new GeneralSecurityException("Cannot create key without ID requirement with parameters with ID requirement");
        }
        if (!this.zza.zza() && this.zzc != null) {
            throw new GeneralSecurityException("Cannot create key with ID requirement with parameters without ID requirement");
        }
        if (this.zza.zzd() == zzhfa.zzc) {
            zzhzyVarZzb = zzhlw.zza;
        } else if (this.zza.zzd() == zzhfa.zzb) {
            zzhzyVarZzb = zzhlw.zza(this.zzc.intValue());
        } else {
            if (this.zza.zzd() != zzhfa.zza) {
                String strValueOf = String.valueOf(this.zza.zzd());
                String.valueOf(strValueOf);
                throw new IllegalStateException("Unknown AesGcmParameters.Variant: ".concat(String.valueOf(strValueOf)));
            }
            zzhzyVarZzb = zzhlw.zzb(this.zzc.intValue());
        }
        return new zzheu(this.zza, this.zzb, zzhzyVarZzb, this.zzc, null);
    }
}
