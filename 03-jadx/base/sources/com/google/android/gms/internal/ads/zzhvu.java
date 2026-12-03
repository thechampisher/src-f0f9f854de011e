package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhvu {

    @Nullable
    private zzhvr zza = null;

    @Nullable
    private BigInteger zzb = null;

    @Nullable
    private Integer zzc = null;

    private zzhvu() {
    }

    /* synthetic */ zzhvu(byte[] bArr) {
    }

    public final zzhvu zza(zzhvr zzhvrVar) {
        this.zza = zzhvrVar;
        return this;
    }

    public final zzhvu zzb(BigInteger bigInteger) {
        this.zzb = bigInteger;
        return this;
    }

    public final zzhvu zzc(@Nullable Integer num) {
        this.zzc = num;
        return this;
    }

    public final zzhvv zzd() throws GeneralSecurityException {
        zzhzy zzhzyVarZza;
        if (this.zza == null) {
            throw new GeneralSecurityException("Cannot build without parameters");
        }
        BigInteger bigInteger = this.zzb;
        if (bigInteger == null) {
            throw new GeneralSecurityException("Cannot build without modulus");
        }
        int iBitLength = bigInteger.bitLength();
        int iZzc = this.zza.zzc();
        if (iBitLength != iZzc) {
            StringBuilder sb = new StringBuilder(String.valueOf(iBitLength).length() + 56 + String.valueOf(iZzc).length());
            sb.append("Got modulus size ");
            sb.append(iBitLength);
            sb.append(", but parameters requires modulus size ");
            sb.append(iZzc);
            throw new GeneralSecurityException(sb.toString());
        }
        if (this.zza.zza() && this.zzc == null) {
            throw new GeneralSecurityException("Cannot create key without ID requirement with parameters with ID requirement");
        }
        if (!this.zza.zza() && this.zzc != null) {
            throw new GeneralSecurityException("Cannot create key with ID requirement with parameters without ID requirement");
        }
        if (this.zza.zze() == zzhvq.zzd) {
            zzhzyVarZza = zzhlw.zza;
        } else if (this.zza.zze() == zzhvq.zzc || this.zza.zze() == zzhvq.zzb) {
            zzhzyVarZza = zzhlw.zza(this.zzc.intValue());
        } else {
            if (this.zza.zze() != zzhvq.zza) {
                String strValueOf = String.valueOf(this.zza.zze());
                String.valueOf(strValueOf);
                throw new IllegalStateException("Unknown RsaSsaPkcs1Parameters.Variant: ".concat(String.valueOf(strValueOf)));
            }
            zzhzyVarZza = zzhlw.zzb(this.zzc.intValue());
        }
        return new zzhvv(this.zza, this.zzb, zzhzyVarZza, this.zzc, null);
    }
}
