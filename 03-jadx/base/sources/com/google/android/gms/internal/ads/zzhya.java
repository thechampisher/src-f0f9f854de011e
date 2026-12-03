package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.KeyFactory;
import java.security.NoSuchProviderException;
import java.security.Provider;
import java.security.interfaces.RSAPrivateCrtKey;
import java.security.spec.RSAPrivateCrtKeySpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhya implements zzhdg {
    private static final byte[] zza = new byte[0];
    private static final byte[] zzb = {0};

    private zzhya(RSAPrivateCrtKey rSAPrivateCrtKey, zzhwb zzhwbVar, zzhwb zzhwbVar2, int i, byte[] bArr, byte[] bArr2, Provider provider) throws GeneralSecurityException {
        if (!zzhjs.zza(2)) {
            throw new GeneralSecurityException("Cannot use RSA PSS in FIPS-mode, as BoringCrypto module is not available.");
        }
        zzhzw.zzc(rSAPrivateCrtKey.getModulus().bitLength());
        zzhzw.zzd(rSAPrivateCrtKey.getPublicExponent());
        zzhyb.zzc(zzhwbVar);
        zzhyb.zzd(zzhwbVar, zzhwbVar2, i);
    }

    public static zzhdg zzb(zzhwf zzhwfVar) throws GeneralSecurityException {
        Provider providerZzb = zzhyb.zzb();
        if (providerZzb == null) {
            throw new NoSuchProviderException("RSA SSA PSS using Conscrypt is not supported.");
        }
        KeyFactory keyFactory = KeyFactory.getInstance("RSA", providerZzb);
        zzhwd zzhwdVarZzd = zzhwfVar.zzd();
        return new zzhya((RSAPrivateCrtKey) keyFactory.generatePrivate(new RSAPrivateCrtKeySpec(zzhwfVar.zze().zzd(), zzhwdVarZzd.zzd(), zzhwfVar.zzi().zzb(zzhcm.zza()), zzhwfVar.zzf().zzb(zzhcm.zza()), zzhwfVar.zzh().zzb(zzhcm.zza()), zzhwfVar.zzj().zzb(zzhcm.zza()), zzhwfVar.zzk().zzb(zzhcm.zza()), zzhwfVar.zzl().zzb(zzhcm.zza()))), zzhwdVarZzd.zzf(), zzhwdVarZzd.zzg(), zzhwdVarZzd.zzh(), zzhwfVar.zze().zze().zzc(), zzhwdVarZzd.zze().equals(zzhwc.zzc) ? zzb : zza, providerZzb);
    }

    @Override // com.google.android.gms.internal.ads.zzhdg
    public final byte[] zza(byte[] bArr) throws GeneralSecurityException {
        throw null;
    }
}
