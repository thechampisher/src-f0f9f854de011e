package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhtq {
    private zzhtt zza = null;
    private zzhtr zzb = null;
    private zzhts zzc = null;
    private zzhtu zzd = zzhtu.zzd;

    private zzhtq() {
    }

    /* synthetic */ zzhtq(byte[] bArr) {
    }

    public final zzhtq zza(zzhtt zzhttVar) {
        this.zza = zzhttVar;
        return this;
    }

    public final zzhtq zzb(zzhtr zzhtrVar) {
        this.zzb = zzhtrVar;
        return this;
    }

    public final zzhtq zzc(zzhts zzhtsVar) {
        this.zzc = zzhtsVar;
        return this;
    }

    public final zzhtq zzd(zzhtu zzhtuVar) {
        this.zzd = zzhtuVar;
        return this;
    }

    public final zzhtv zze() throws GeneralSecurityException {
        zzhtt zzhttVar = this.zza;
        if (zzhttVar == null) {
            throw new GeneralSecurityException("signature encoding is not set");
        }
        zzhtr zzhtrVar = this.zzb;
        if (zzhtrVar == null) {
            throw new GeneralSecurityException("EC curve type is not set");
        }
        zzhts zzhtsVar = this.zzc;
        if (zzhtsVar == null) {
            throw new GeneralSecurityException("hash type is not set");
        }
        zzhtu zzhtuVar = this.zzd;
        if (zzhtuVar == null) {
            throw new GeneralSecurityException("variant is not set");
        }
        if (zzhtrVar == zzhtr.zza && zzhtsVar != zzhts.zza) {
            throw new GeneralSecurityException("NIST_P256 requires SHA256");
        }
        if (zzhtrVar == zzhtr.zzb && zzhtsVar != zzhts.zzb && zzhtsVar != zzhts.zzc) {
            throw new GeneralSecurityException("NIST_P384 requires SHA384 or SHA512");
        }
        if (zzhtrVar != zzhtr.zzc || zzhtsVar == zzhts.zzc) {
            return new zzhtv(zzhttVar, zzhtrVar, zzhtsVar, zzhtuVar, null);
        }
        throw new GeneralSecurityException("NIST_P521 requires SHA512");
    }
}
