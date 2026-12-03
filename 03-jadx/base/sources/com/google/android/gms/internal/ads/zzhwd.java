package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhwd extends zzhwn {
    public static final BigInteger zza = BigInteger.valueOf(65537);
    private final int zzb;
    private final BigInteger zzc;
    private final zzhwc zzd;
    private final zzhwb zze;
    private final zzhwb zzf;
    private final int zzg;

    /* synthetic */ zzhwd(int i, BigInteger bigInteger, zzhwc zzhwcVar, zzhwb zzhwbVar, zzhwb zzhwbVar2, int i2, byte[] bArr) {
        this.zzb = i;
        this.zzc = bigInteger;
        this.zzd = zzhwcVar;
        this.zze = zzhwbVar;
        this.zzf = zzhwbVar2;
        this.zzg = i2;
    }

    public static zzhwa zzb() {
        return new zzhwa(null);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzhwd)) {
            return false;
        }
        zzhwd zzhwdVar = (zzhwd) obj;
        return zzhwdVar.zzb == this.zzb && Objects.equals(zzhwdVar.zzc, this.zzc) && Objects.equals(zzhwdVar.zzd, this.zzd) && Objects.equals(zzhwdVar.zze, this.zze) && Objects.equals(zzhwdVar.zzf, this.zzf) && zzhwdVar.zzg == this.zzg;
    }

    public final int hashCode() {
        return Objects.hash(zzhwd.class, Integer.valueOf(this.zzb), this.zzc, this.zzd, this.zze, this.zzf, Integer.valueOf(this.zzg));
    }

    public final String toString() {
        BigInteger bigInteger = this.zzc;
        zzhwb zzhwbVar = this.zzf;
        zzhwb zzhwbVar2 = this.zze;
        String strValueOf = String.valueOf(this.zzd);
        String strValueOf2 = String.valueOf(zzhwbVar2);
        String strValueOf3 = String.valueOf(zzhwbVar);
        String strValueOf4 = String.valueOf(bigInteger);
        int length = String.valueOf(strValueOf).length();
        int length2 = String.valueOf(strValueOf2).length();
        int length3 = String.valueOf(strValueOf3).length();
        int i = this.zzg;
        int length4 = String.valueOf(i).length();
        int length5 = String.valueOf(strValueOf4).length();
        int i2 = this.zzb;
        StringBuilder sb = new StringBuilder(length + 55 + length2 + 17 + length3 + 19 + length4 + 18 + length5 + 6 + String.valueOf(i2).length() + 13);
        sb.append("RSA SSA PSS Parameters (variant: ");
        sb.append(strValueOf);
        sb.append(", signature hashType: ");
        sb.append(strValueOf2);
        sb.append(", mgf1 hashType: ");
        sb.append(strValueOf3);
        sb.append(", saltLengthBytes: ");
        sb.append(i);
        sb.append(", publicExponent: ");
        sb.append(strValueOf4);
        sb.append(", and ");
        sb.append(i2);
        sb.append("-bit modulus)");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zzd != zzhwc.zzd;
    }

    public final int zzc() {
        return this.zzb;
    }

    public final BigInteger zzd() {
        return this.zzc;
    }

    public final zzhwc zze() {
        return this.zzd;
    }

    public final zzhwb zzf() {
        return this.zze;
    }

    public final zzhwb zzg() {
        return this.zzf;
    }

    public final int zzh() {
        return this.zzg;
    }
}
