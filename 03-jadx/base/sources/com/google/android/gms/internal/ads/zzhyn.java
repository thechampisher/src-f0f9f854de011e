package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhyn implements zzhdg {
    private final byte[] zza;

    private zzhyn(byte[] bArr, byte[] bArr2, byte[] bArr3) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Can not use Ed25519 in FIPS-mode.");
        }
        if (bArr.length != 32) {
            throw new IllegalArgumentException(String.format("Given private key's length is not %s", 32));
        }
        byte[] bArrZzb = zzhkd.zzb(bArr);
        this.zza = bArrZzb;
        zzhkd.zza(bArrZzb);
    }

    public static zzhdg zzb(zzhug zzhugVar) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Can not use Ed25519 in FIPS-mode.");
        }
        try {
            return zzhxg.zzb(zzhugVar);
        } catch (GeneralSecurityException unused) {
            return new zzhyn(zzhugVar.zzf().zzc(zzhcm.zza()), zzhugVar.zze().zze().zzc(), zzhugVar.zzd().zzc().equals(zzhue.zzc) ? new byte[]{0} : new byte[0]);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhdg
    public final byte[] zza(byte[] bArr) throws GeneralSecurityException {
        throw null;
    }
}
