package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhvs {

    @Nullable
    private zzhvv zza = null;

    @Nullable
    private zzhzz zzb = null;

    @Nullable
    private zzhzz zzc = null;

    @Nullable
    private zzhzz zzd = null;

    @Nullable
    private zzhzz zze = null;

    @Nullable
    private zzhzz zzf = null;

    @Nullable
    private zzhzz zzg = null;

    private zzhvs() {
    }

    /* synthetic */ zzhvs(byte[] bArr) {
    }

    public final zzhvs zza(zzhvv zzhvvVar) {
        this.zza = zzhvvVar;
        return this;
    }

    public final zzhvs zzb(zzhzz zzhzzVar, zzhzz zzhzzVar2) {
        this.zzc = zzhzzVar;
        this.zzd = zzhzzVar2;
        return this;
    }

    public final zzhvs zzc(zzhzz zzhzzVar) {
        this.zzb = zzhzzVar;
        return this;
    }

    public final zzhvs zzd(zzhzz zzhzzVar, zzhzz zzhzzVar2) {
        this.zze = zzhzzVar;
        this.zzf = zzhzzVar2;
        return this;
    }

    public final zzhvs zze(zzhzz zzhzzVar) {
        this.zzg = zzhzzVar;
        return this;
    }

    public final zzhvt zzf() throws GeneralSecurityException {
        zzhvv zzhvvVar = this.zza;
        if (zzhvvVar == null) {
            throw new GeneralSecurityException("Cannot build without a RSA SSA PKCS1 public key");
        }
        if (this.zzc == null || this.zzd == null) {
            throw new GeneralSecurityException("Cannot build without prime factors");
        }
        if (this.zzb == null) {
            throw new GeneralSecurityException("Cannot build without private exponent");
        }
        if (this.zze == null || this.zzf == null) {
            throw new GeneralSecurityException("Cannot build without prime exponents");
        }
        if (this.zzg == null) {
            throw new GeneralSecurityException("Cannot build without CRT coefficient");
        }
        BigInteger bigIntegerZzd = zzhvvVar.zzf().zzd();
        BigInteger bigIntegerZzd2 = this.zza.zzd();
        BigInteger bigIntegerZzb = this.zzc.zzb(zzhcm.zza());
        BigInteger bigIntegerZzb2 = this.zzd.zzb(zzhcm.zza());
        BigInteger bigIntegerZzb3 = this.zzb.zzb(zzhcm.zza());
        BigInteger bigIntegerZzb4 = this.zze.zzb(zzhcm.zza());
        BigInteger bigIntegerZzb5 = this.zzf.zzb(zzhcm.zza());
        BigInteger bigIntegerZzb6 = this.zzg.zzb(zzhcm.zza());
        if (!bigIntegerZzb.isProbablePrime(10)) {
            throw new GeneralSecurityException("p is not a prime");
        }
        if (!bigIntegerZzb2.isProbablePrime(10)) {
            throw new GeneralSecurityException("q is not a prime");
        }
        if (!bigIntegerZzb.multiply(bigIntegerZzb2).equals(bigIntegerZzd2)) {
            throw new GeneralSecurityException("Prime p times prime q is not equal to the public key's modulus");
        }
        BigInteger bigIntegerSubtract = bigIntegerZzb.subtract(BigInteger.ONE);
        BigInteger bigIntegerSubtract2 = bigIntegerZzb2.subtract(BigInteger.ONE);
        if (!bigIntegerZzd.multiply(bigIntegerZzb3).mod(bigIntegerSubtract.divide(bigIntegerSubtract.gcd(bigIntegerSubtract2)).multiply(bigIntegerSubtract2)).equals(BigInteger.ONE)) {
            throw new GeneralSecurityException("D is invalid.");
        }
        if (!bigIntegerZzd.multiply(bigIntegerZzb4).mod(bigIntegerSubtract).equals(BigInteger.ONE)) {
            throw new GeneralSecurityException("dP is invalid.");
        }
        if (!bigIntegerZzd.multiply(bigIntegerZzb5).mod(bigIntegerSubtract2).equals(BigInteger.ONE)) {
            throw new GeneralSecurityException("dQ is invalid.");
        }
        if (bigIntegerZzb2.multiply(bigIntegerZzb6).mod(bigIntegerZzb).equals(BigInteger.ONE)) {
            return new zzhvt(this.zza, this.zzc, this.zzd, this.zzb, this.zze, this.zzf, this.zzg, null);
        }
        throw new GeneralSecurityException("qInv is invalid.");
    }
}
