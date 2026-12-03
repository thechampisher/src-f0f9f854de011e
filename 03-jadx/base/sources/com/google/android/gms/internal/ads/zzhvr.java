package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhvr extends zzhwn {
    public static final BigInteger zza = BigInteger.valueOf(65537);
    private final int zzb;
    private final BigInteger zzc;
    private final zzhvq zzd;
    private final zzhvp zze;

    /* synthetic */ zzhvr(int i, BigInteger bigInteger, zzhvq zzhvqVar, zzhvp zzhvpVar, byte[] bArr) {
        this.zzb = i;
        this.zzc = bigInteger;
        this.zzd = zzhvqVar;
        this.zze = zzhvpVar;
    }

    public static zzhvo zzb() {
        return new zzhvo(null);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzhvr)) {
            return false;
        }
        zzhvr zzhvrVar = (zzhvr) obj;
        return zzhvrVar.zzb == this.zzb && Objects.equals(zzhvrVar.zzc, this.zzc) && zzhvrVar.zzd == this.zzd && zzhvrVar.zze == this.zze;
    }

    public final int hashCode() {
        return Objects.hash(zzhvr.class, Integer.valueOf(this.zzb), this.zzc, this.zzd, this.zze);
    }

    public final String toString() {
        BigInteger bigInteger = this.zzc;
        zzhvp zzhvpVar = this.zze;
        String strValueOf = String.valueOf(this.zzd);
        String strValueOf2 = String.valueOf(zzhvpVar);
        String strValueOf3 = String.valueOf(bigInteger);
        int length = String.valueOf(strValueOf).length();
        int length2 = String.valueOf(strValueOf2).length();
        int length3 = String.valueOf(strValueOf3).length();
        int i = this.zzb;
        StringBuilder sb = new StringBuilder(length + 47 + length2 + 18 + length3 + 6 + String.valueOf(i).length() + 13);
        sb.append("RSA SSA PKCS1 Parameters (variant: ");
        sb.append(strValueOf);
        sb.append(", hashType: ");
        sb.append(strValueOf2);
        sb.append(", publicExponent: ");
        sb.append(strValueOf3);
        sb.append(", and ");
        sb.append(i);
        sb.append("-bit modulus)");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zzd != zzhvq.zzd;
    }

    public final int zzc() {
        return this.zzb;
    }

    public final BigInteger zzd() {
        return this.zzc;
    }

    public final zzhvq zze() {
        return this.zzd;
    }

    public final zzhvp zzf() {
        return this.zze;
    }
}
