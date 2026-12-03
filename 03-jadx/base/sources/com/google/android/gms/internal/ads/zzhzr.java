package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.interfaces.RSAPrivateCrtKey;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhzr implements zzhdg {
    /* synthetic */ zzhzr(RSAPrivateCrtKey rSAPrivateCrtKey, zzhzh zzhzhVar, zzhzh zzhzhVar2, int i, byte[] bArr, byte[] bArr2, byte[] bArr3) throws GeneralSecurityException {
        if (zzhjt.zza()) {
            throw new GeneralSecurityException("Can not use RSA PSS in FIPS-mode, as BoringCrypto module is not available.");
        }
        zzhzw.zzb(zzhzhVar);
        if (!zzhzhVar.equals(zzhzhVar2)) {
            throw new GeneralSecurityException("sigHash and mgf1Hash must be the same");
        }
        zzhzw.zzc(rSAPrivateCrtKey.getModulus().bitLength());
        zzhzw.zzd(rSAPrivateCrtKey.getPublicExponent());
    }

    @Override // com.google.android.gms.internal.ads.zzhdg
    public final byte[] zza(byte[] bArr) throws GeneralSecurityException {
        throw null;
    }
}
