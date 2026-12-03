package com.google.android.gms.internal.ads;

import java.nio.ByteBuffer;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.util.Arrays;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhyt implements zzhch {
    private final zzhzj zza;
    private final zzhdd zzb;
    private final int zzc;
    private final byte[] zzd;

    private zzhyt(zzhzj zzhzjVar, zzhdd zzhddVar, int i, byte[] bArr) {
        this.zza = zzhzjVar;
        this.zzb = zzhddVar;
        this.zzc = i;
        this.zzd = bArr;
    }

    public static zzhch zzb(zzhec zzhecVar) throws GeneralSecurityException {
        zzhyd zzhydVar = new zzhyd(zzhecVar.zze().zzc(zzhcm.zza()), zzhecVar.zzg().zzf());
        String strValueOf = String.valueOf(zzhecVar.zzg().zzh());
        String.valueOf(strValueOf);
        String strValueOf2 = String.valueOf(strValueOf);
        return new zzhyt(zzhydVar, new zzhzo(new zzhzn("HMAC".concat(strValueOf2), new SecretKeySpec(zzhecVar.zzf().zzc(zzhcm.zza()), "HMAC")), zzhecVar.zzg().zze()), zzhecVar.zzg().zze(), zzhecVar.zzc().zzc());
    }

    @Override // com.google.android.gms.internal.ads.zzhch
    public final byte[] zza(byte[] bArr, byte[] bArr2) throws GeneralSecurityException {
        byte[] bArr3 = this.zzd;
        int length = bArr.length;
        int i = this.zzc;
        int length2 = bArr3.length;
        if (length < i + length2) {
            throw new GeneralSecurityException("Decryption failed (ciphertext too short).");
        }
        if (!zzhnc.zze(bArr3, bArr)) {
            throw new GeneralSecurityException("Decryption failed (OutputPrefix mismatch).");
        }
        int i2 = length - i;
        byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, length2, i2);
        byte[] bArrCopyOfRange2 = Arrays.copyOfRange(bArr, i2, length);
        if (bArr2 == null) {
            bArr2 = new byte[0];
        }
        byte[] bArrCopyOf = Arrays.copyOf(ByteBuffer.allocate(8).putLong(((long) bArr2.length) * 8).array(), 8);
        if (MessageDigest.isEqual(((zzhzo) this.zzb).zzc(zzhyk.zza(bArr2, bArrCopyOfRange, bArrCopyOf)), bArrCopyOfRange2)) {
            return this.zza.zza(bArrCopyOfRange);
        }
        throw new GeneralSecurityException("invalid MAC");
    }
}
