package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhfc {

    @Nullable
    private zzhfk zza = null;

    @Nullable
    private zziaa zzb = null;

    @Nullable
    private Integer zzc = null;

    private zzhfc() {
    }

    /* synthetic */ zzhfc(byte[] bArr) {
    }

    public final zzhfc zza(zzhfk zzhfkVar) {
        this.zza = zzhfkVar;
        return this;
    }

    public final zzhfc zzb(zziaa zziaaVar) {
        this.zzb = zziaaVar;
        return this;
    }

    public final zzhfc zzc(@Nullable Integer num) {
        this.zzc = num;
        return this;
    }

    public final zzhfd zzd() throws GeneralSecurityException {
        zziaa zziaaVar;
        zzhzy zzhzyVarZzb;
        zzhfk zzhfkVar = this.zza;
        if (zzhfkVar == null || (zziaaVar = this.zzb) == null) {
            throw new GeneralSecurityException("Cannot build without parameters and/or key material");
        }
        if (zzhfkVar.zzc() != zziaaVar.zzd()) {
            throw new GeneralSecurityException("Key size mismatch");
        }
        if (zzhfkVar.zza() && this.zzc == null) {
            throw new GeneralSecurityException("Cannot create key without ID requirement with parameters with ID requirement");
        }
        if (!this.zza.zza() && this.zzc != null) {
            throw new GeneralSecurityException("Cannot create key with ID requirement with parameters without ID requirement");
        }
        if (this.zza.zzd() == zzhfj.zzc) {
            zzhzyVarZzb = zzhlw.zza;
        } else if (this.zza.zzd() == zzhfj.zzb) {
            zzhzyVarZzb = zzhlw.zza(this.zzc.intValue());
        } else {
            if (this.zza.zzd() != zzhfj.zza) {
                String strValueOf = String.valueOf(this.zza.zzd());
                String.valueOf(strValueOf);
                throw new IllegalStateException("Unknown AesGcmSivParameters.Variant: ".concat(String.valueOf(strValueOf)));
            }
            zzhzyVarZzb = zzhlw.zzb(this.zzc.intValue());
        }
        return new zzhfd(this.zza, this.zzb, zzhzyVarZzb, this.zzc, null);
    }
}
