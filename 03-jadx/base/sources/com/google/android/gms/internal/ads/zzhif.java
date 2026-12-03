package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import javax.crypto.Cipher;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhif implements zzhch {
    private static final byte[] zza = zzhzi.zza("7a806c");
    private static final byte[] zzb = zzhzi.zza("46bb91c3c5");
    private static final byte[] zzc = zzhzi.zza("36864200e0eaf5284d884a0e77d31646");
    private static final byte[] zzd = zzhzi.zza("bae8e37fc83441b16034566b");
    private static final byte[] zze = zzhzi.zza("af60eb711bd85bc1e4d3e0a462e074eea428a8");
    private final zzhie zzf;
    private final SecretKey zzg;
    private final byte[] zzh;

    private zzhif(byte[] bArr, byte[] bArr2, zzhie zzhieVar) throws GeneralSecurityException {
        this.zzh = bArr2;
        zzhzw.zza(bArr.length);
        this.zzg = new SecretKeySpec(bArr, "AES");
        this.zzf = zzhieVar;
    }

    public static boolean zzb(Cipher cipher) {
        try {
            byte[] bArr = zzd;
            cipher.init(2, new SecretKeySpec(zzc, "AES"), new GCMParameterSpec(128, bArr, 0, bArr.length));
            cipher.updateAAD(zzb);
            byte[] bArr2 = zze;
            return MessageDigest.isEqual(cipher.doFinal(bArr2, 0, bArr2.length), zza);
        } catch (GeneralSecurityException unused) {
            return false;
        }
    }

    public static zzhch zzc(zzhfd zzhfdVar, zzhie zzhieVar) throws GeneralSecurityException {
        if (zzb((Cipher) zzhieVar.zza())) {
            return new zzhif(zzhfdVar.zze().zzc(zzhcm.zza()), zzhfdVar.zzc().zzc(), zzhieVar);
        }
        throw new IllegalStateException("Cipher does not implement AES GCM SIV.");
    }

    @Override // com.google.android.gms.internal.ads.zzhch
    public final byte[] zza(byte[] bArr, byte[] bArr2) throws GeneralSecurityException {
        int length = bArr.length;
        byte[] bArr3 = this.zzh;
        int length2 = bArr3.length;
        if (length < length2 + 28) {
            throw new GeneralSecurityException("ciphertext too short");
        }
        if (!zzhnc.zze(bArr3, bArr)) {
            throw new GeneralSecurityException("Decryption failed (OutputPrefix mismatch).");
        }
        Cipher cipher = (Cipher) this.zzf.zza();
        cipher.init(2, this.zzg, new GCMParameterSpec(128, bArr, length2, 12));
        if (bArr2 != null && bArr2.length != 0) {
            cipher.updateAAD(bArr2);
        }
        return cipher.doFinal(bArr, length2 + 12, (length - length2) - 12);
    }
}
