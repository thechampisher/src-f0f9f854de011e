package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzheb {

    @Nullable
    private zzhek zza = null;

    @Nullable
    private zziaa zzb = null;

    @Nullable
    private zziaa zzc = null;

    @Nullable
    private Integer zzd = null;

    private zzheb() {
    }

    /* synthetic */ zzheb(byte[] bArr) {
    }

    public final zzheb zza(zzhek zzhekVar) {
        this.zza = zzhekVar;
        return this;
    }

    public final zzheb zzb(zziaa zziaaVar) {
        this.zzb = zziaaVar;
        return this;
    }

    public final zzheb zzc(zziaa zziaaVar) {
        this.zzc = zziaaVar;
        return this;
    }

    public final zzheb zzd(@Nullable Integer num) {
        this.zzd = num;
        return this;
    }

    public final zzhec zze() throws GeneralSecurityException {
        zzhzy zzhzyVarZzb;
        zzhek zzhekVar = this.zza;
        if (zzhekVar == null) {
            throw new GeneralSecurityException("Cannot build without parameters");
        }
        zziaa zziaaVar = this.zzb;
        if (zziaaVar == null || this.zzc == null) {
            throw new GeneralSecurityException("Cannot build without key material");
        }
        if (zzhekVar.zzc() != zziaaVar.zzd()) {
            throw new GeneralSecurityException("AES key size mismatch");
        }
        if (zzhekVar.zzd() != this.zzc.zzd()) {
            throw new GeneralSecurityException("HMAC key size mismatch");
        }
        if (this.zza.zza() && this.zzd == null) {
            throw new GeneralSecurityException("Cannot create key without ID requirement with parameters with ID requirement");
        }
        if (!this.zza.zza() && this.zzd != null) {
            throw new GeneralSecurityException("Cannot create key with ID requirement with parameters without ID requirement");
        }
        if (this.zza.zzg() == zzhej.zzc) {
            zzhzyVarZzb = zzhlw.zza;
        } else if (this.zza.zzg() == zzhej.zzb) {
            zzhzyVarZzb = zzhlw.zza(this.zzd.intValue());
        } else {
            if (this.zza.zzg() != zzhej.zza) {
                String strValueOf = String.valueOf(this.zza.zzg());
                String.valueOf(strValueOf);
                throw new IllegalStateException("Unknown AesCtrHmacAeadParameters.Variant: ".concat(String.valueOf(strValueOf)));
            }
            zzhzyVarZzb = zzhlw.zzb(this.zzd.intValue());
        }
        return new zzhec(this.zza, this.zzb, this.zzc, zzhzyVarZzb, this.zzd, null);
    }
}
