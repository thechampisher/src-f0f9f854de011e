package com.google.android.gms.internal.ads;

import java.lang.reflect.Array;
import java.math.BigInteger;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhkf {
    static final long[] zza;
    static final long[] zzb;
    static final long[] zzc;
    static final zzhjy[][] zzd;
    static final zzhjy[] zze;
    private static final BigInteger zzf;
    private static final BigInteger zzg;
    private static final BigInteger zzh;
    private static final BigInteger zzi;

    static {
        BigInteger bigIntegerSubtract = BigInteger.valueOf(2L).pow(255).subtract(BigInteger.valueOf(19L));
        zzf = bigIntegerSubtract;
        BigInteger bigIntegerMod = BigInteger.valueOf(-121665L).multiply(BigInteger.valueOf(121666L).modInverse(bigIntegerSubtract)).mod(bigIntegerSubtract);
        zzg = bigIntegerMod;
        BigInteger bigIntegerMod2 = BigInteger.valueOf(2L).multiply(bigIntegerMod).mod(bigIntegerSubtract);
        zzh = bigIntegerMod2;
        BigInteger bigIntegerModPow = BigInteger.valueOf(2L).modPow(bigIntegerSubtract.subtract(BigInteger.ONE).divide(BigInteger.valueOf(4L)), bigIntegerSubtract);
        zzi = bigIntegerModPow;
        zzhke zzhkeVar = new zzhke(null);
        zzhkeVar.zzd(BigInteger.valueOf(4L).multiply(BigInteger.valueOf(5L).modInverse(bigIntegerSubtract)).mod(bigIntegerSubtract));
        BigInteger bigIntegerZzc = zzhkeVar.zzc();
        BigInteger bigIntegerMultiply = bigIntegerZzc.pow(2).subtract(BigInteger.ONE).multiply(bigIntegerMod.multiply(bigIntegerZzc.pow(2)).add(BigInteger.ONE).modInverse(bigIntegerSubtract));
        BigInteger bigIntegerModPow2 = bigIntegerMultiply.modPow(bigIntegerSubtract.add(BigInteger.valueOf(3L)).divide(BigInteger.valueOf(8L)), bigIntegerSubtract);
        if (!bigIntegerModPow2.pow(2).subtract(bigIntegerMultiply).mod(bigIntegerSubtract).equals(BigInteger.ZERO)) {
            bigIntegerModPow2 = bigIntegerModPow2.multiply(bigIntegerModPow).mod(bigIntegerSubtract);
        }
        if (bigIntegerModPow2.testBit(0)) {
            bigIntegerModPow2 = bigIntegerSubtract.subtract(bigIntegerModPow2);
        }
        zzhkeVar.zzb(bigIntegerModPow2);
        zza = zzhkk.zzg(zzb(bigIntegerMod));
        zzb = zzhkk.zzg(zzb(bigIntegerMod2));
        zzc = zzhkk.zzg(zzb(bigIntegerModPow));
        zzd = (zzhjy[][]) Array.newInstance((Class<?>) zzhjy.class, 32, 8);
        zzhke zzhkeVarZza = zzhkeVar;
        for (int i = 0; i < 32; i++) {
            zzhke zzhkeVarZza2 = zzhkeVarZza;
            for (int i2 = 0; i2 < 8; i2++) {
                zzd[i][i2] = zzc(zzhkeVarZza2);
                zzhkeVarZza2 = zza(zzhkeVarZza2, zzhkeVarZza);
            }
            for (int i3 = 0; i3 < 8; i3++) {
                zzhkeVarZza = zza(zzhkeVarZza, zzhkeVarZza);
            }
        }
        zzhke zzhkeVarZza3 = zza(zzhkeVar, zzhkeVar);
        zze = new zzhjy[8];
        for (int i4 = 0; i4 < 8; i4++) {
            zze[i4] = zzc(zzhkeVar);
            zzhkeVar = zza(zzhkeVar, zzhkeVarZza3);
        }
    }

    private static zzhke zza(zzhke zzhkeVar, zzhke zzhkeVar2) {
        zzhke zzhkeVar3 = new zzhke(null);
        BigInteger bigIntegerMultiply = zzg.multiply(zzhkeVar.zza().multiply(zzhkeVar2.zza()).multiply(zzhkeVar.zzc()).multiply(zzhkeVar2.zzc()));
        BigInteger bigInteger = zzf;
        BigInteger bigIntegerMod = bigIntegerMultiply.mod(bigInteger);
        zzhkeVar3.zzb(zzhkeVar.zza().multiply(zzhkeVar2.zzc()).add(zzhkeVar2.zza().multiply(zzhkeVar.zzc())).multiply(BigInteger.ONE.add(bigIntegerMod).modInverse(bigInteger)).mod(bigInteger));
        zzhkeVar3.zzd(zzhkeVar.zzc().multiply(zzhkeVar2.zzc()).add(zzhkeVar.zza().multiply(zzhkeVar2.zza())).multiply(BigInteger.ONE.subtract(bigIntegerMod).modInverse(bigInteger)).mod(bigInteger));
        return zzhkeVar3;
    }

    private static byte[] zzb(BigInteger bigInteger) {
        byte[] bArr = new byte[32];
        byte[] byteArray = bigInteger.toByteArray();
        int length = byteArray.length;
        System.arraycopy(byteArray, 0, bArr, 32 - length, length);
        for (int i = 0; i < 16; i++) {
            byte b = bArr[i];
            int i2 = 31 - i;
            bArr[i] = bArr[i2];
            bArr[i2] = b;
        }
        return bArr;
    }

    private static zzhjy zzc(zzhke zzhkeVar) {
        BigInteger bigIntegerAdd = zzhkeVar.zzc().add(zzhkeVar.zza());
        BigInteger bigInteger = zzf;
        return new zzhjy(zzhkk.zzg(zzb(bigIntegerAdd.mod(bigInteger))), zzhkk.zzg(zzb(zzhkeVar.zzc().subtract(zzhkeVar.zza()).mod(bigInteger))), zzhkk.zzg(zzb(zzh.multiply(zzhkeVar.zza()).multiply(zzhkeVar.zzc()).mod(bigInteger))));
    }
}
