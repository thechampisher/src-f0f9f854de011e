package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.KeyFactory;
import java.security.Provider;
import java.security.interfaces.ECPrivateKey;
import java.security.spec.ECPrivateKeySpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhwx implements zzhdg {
    private static final byte[] zza = new byte[0];
    private static final byte[] zzb = {0};

    private zzhwx(ECPrivateKey eCPrivateKey, zzhzh zzhzhVar, zzhyr zzhyrVar, byte[] bArr, byte[] bArr2, Provider provider) throws GeneralSecurityException {
        if (!zzhjs.zza(2)) {
            throw new GeneralSecurityException("Can not use ECDSA in FIPS-mode, as BoringCrypto is not available.");
        }
        zzhzv.zza(zzhzhVar);
    }

    public static zzhdg zzb(zzhtx zzhtxVar) throws GeneralSecurityException {
        Provider providerZza = zzhjw.zza();
        return new zzhwx((ECPrivateKey) (providerZza != null ? KeyFactory.getInstance("EC", providerZza) : (KeyFactory) zzhyy.zzf.zzb("EC")).generatePrivate(new ECPrivateKeySpec(zzhtxVar.zzf().zzb(zzhcm.zza()), zzhys.zzb((zzhyq) zzhwy.zzc.zzb(zzhtxVar.zzd().zzd())))), (zzhzh) zzhwy.zza.zzb(zzhtxVar.zzd().zze()), (zzhyr) zzhwy.zzb.zzb(zzhtxVar.zzd().zzc()), zzhtxVar.zze().zze().zzc(), zzhtxVar.zzd().zzf().equals(zzhtu.zzc) ? zzb : zza, providerZza);
    }

    @Override // com.google.android.gms.internal.ads.zzhdg
    public final byte[] zza(byte[] bArr) throws GeneralSecurityException {
        throw null;
    }
}
