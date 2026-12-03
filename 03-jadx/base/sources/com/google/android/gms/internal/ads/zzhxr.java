package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.KeyFactory;
import java.security.Provider;
import java.security.Signature;
import java.security.interfaces.RSAPrivateCrtKey;
import java.security.spec.RSAPrivateCrtKeySpec;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhxr implements zzhdg {
    private static final byte[] zzb = new byte[0];
    private static final byte[] zzc = {0};
    private static final byte[] zzd = {1, 2, 3};

    @Nullable
    Provider zza;
    private final RSAPrivateCrtKey zze;
    private final String zzf;
    private final byte[] zzg;
    private final byte[] zzh;
    private final zzhdh zzi;

    private zzhxr(RSAPrivateCrtKey rSAPrivateCrtKey, zzhvp zzhvpVar, byte[] bArr, byte[] bArr2, zzhdh zzhdhVar, @Nullable Provider provider) throws GeneralSecurityException {
        if (!zzhjs.zza(2)) {
            throw new GeneralSecurityException("Can not use RSA PKCS1.5 in FIPS-mode, as BoringCrypto module is not available.");
        }
        if (zzhvpVar != zzhvp.zza && zzhvpVar != zzhvp.zzb && zzhvpVar != zzhvp.zzc) {
            String strValueOf = String.valueOf(zzhvpVar);
            String.valueOf(strValueOf);
            throw new GeneralSecurityException("Unsupported hash: ".concat(String.valueOf(strValueOf)));
        }
        zzhzw.zzc(rSAPrivateCrtKey.getModulus().bitLength());
        zzhzw.zzd(rSAPrivateCrtKey.getPublicExponent());
        this.zze = rSAPrivateCrtKey;
        this.zzf = zzhxs.zzc(zzhvpVar);
        this.zzg = bArr;
        this.zzh = bArr2;
        this.zzi = zzhdhVar;
        this.zza = provider;
    }

    public static zzhdg zzb(zzhvt zzhvtVar) throws GeneralSecurityException {
        Provider providerZzb = zzhxs.zzb();
        zzhxr zzhxrVar = new zzhxr((RSAPrivateCrtKey) (providerZzb != null ? KeyFactory.getInstance("RSA", providerZzb) : (KeyFactory) zzhyy.zzf.zzb("RSA")).generatePrivate(new RSAPrivateCrtKeySpec(zzhvtVar.zze().zzd(), zzhvtVar.zzd().zzd(), zzhvtVar.zzi().zzb(zzhcm.zza()), zzhvtVar.zzf().zzb(zzhcm.zza()), zzhvtVar.zzh().zzb(zzhcm.zza()), zzhvtVar.zzj().zzb(zzhcm.zza()), zzhvtVar.zzk().zzb(zzhcm.zza()), zzhvtVar.zzl().zzb(zzhcm.zza()))), zzhvtVar.zzd().zzf(), zzhvtVar.zze().zze().zzc(), zzhvtVar.zzd().zze().equals(zzhvq.zzc) ? zzc : zzb, providerZzb != null ? zzhxs.zze(zzhvtVar.zze(), providerZzb) : zzhzq.zzb(zzhvtVar.zze()), providerZzb);
        zzhxrVar.zza(zzd);
        return zzhxrVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhdg
    public final byte[] zza(byte[] bArr) throws GeneralSecurityException {
        Signature signature;
        Provider provider = this.zza;
        if (provider != null) {
            signature = Signature.getInstance(this.zzf, provider);
        } else {
            signature = (Signature) zzhyy.zzc.zzb(this.zzf);
        }
        signature.initSign(this.zze);
        signature.update(bArr);
        byte[] bArr2 = this.zzh;
        if (bArr2.length > 0) {
            signature.update(bArr2);
        }
        byte[] bArrSign = signature.sign();
        byte[] bArr3 = this.zzg;
        if (bArr3.length > 0) {
            bArrSign = zzhyk.zza(bArr3, bArrSign);
        }
        try {
            this.zzi.zza(bArrSign, bArr);
            return bArrSign;
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException("RSA signature computation error", e);
        }
    }
}
