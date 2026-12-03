package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.KeyFactory;
import java.security.NoSuchProviderException;
import java.security.interfaces.RSAPrivateCrtKey;
import java.security.spec.RSAPrivateCrtKeySpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhzs implements zzhdg {
    private static final byte[] zza = new byte[0];
    private static final byte[] zzb = {0};

    public static zzhdg zzb(zzhwf zzhwfVar) throws GeneralSecurityException {
        try {
            return zzhya.zzb(zzhwfVar);
        } catch (NoSuchProviderException unused) {
            RSAPrivateCrtKey rSAPrivateCrtKey = (RSAPrivateCrtKey) ((KeyFactory) zzhyy.zzf.zzb("RSA")).generatePrivate(new RSAPrivateCrtKeySpec(zzhwfVar.zze().zzd(), zzhwfVar.zzd().zzd(), zzhwfVar.zzi().zzb(zzhcm.zza()), zzhwfVar.zzf().zzb(zzhcm.zza()), zzhwfVar.zzh().zzb(zzhcm.zza()), zzhwfVar.zzj().zzb(zzhcm.zza()), zzhwfVar.zzk().zzb(zzhcm.zza()), zzhwfVar.zzl().zzb(zzhcm.zza())));
            zzhwd zzhwdVarZzd = zzhwfVar.zzd();
            zzhkj zzhkjVar = zzhzu.zza;
            return new zzhzr(rSAPrivateCrtKey, (zzhzh) zzhkjVar.zzb(zzhwdVarZzd.zzf()), (zzhzh) zzhkjVar.zzb(zzhwdVarZzd.zzg()), zzhwdVarZzd.zzh(), zzhwfVar.zze().zze().zzc(), zzhwfVar.zzd().zze().equals(zzhwc.zzc) ? zzb : zza, null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhdg
    public final byte[] zza(byte[] bArr) throws GeneralSecurityException {
        throw null;
    }
}
