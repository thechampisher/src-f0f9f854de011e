package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.KeyFactory;
import java.security.NoSuchProviderException;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.RSAPublicKeySpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhzq implements zzhdh {
    static final zzhkj zza;
    private static final byte[] zzb = new byte[0];
    private static final byte[] zzc = {0};

    static {
        zzhki zzhkiVarZza = zzhkj.zza();
        zzhkiVarZza.zza(zzhzh.SHA256, zzhvp.zza);
        zzhkiVarZza.zza(zzhzh.SHA384, zzhvp.zzb);
        zzhkiVarZza.zza(zzhzh.SHA512, zzhvp.zzc);
        zza = zzhkiVarZza.zzb();
    }

    public static zzhdh zzb(zzhvv zzhvvVar) throws GeneralSecurityException {
        try {
            return zzhxs.zzd(zzhvvVar);
        } catch (NoSuchProviderException unused) {
            return new zzhzp((RSAPublicKey) ((KeyFactory) zzhyy.zzf.zzb("RSA")).generatePublic(new RSAPublicKeySpec(zzhvvVar.zzd(), zzhvvVar.zzf().zzd())), (zzhzh) zza.zzb(zzhvvVar.zzf().zzf()), zzhvvVar.zze().zzc(), zzhvvVar.zzf().zze().equals(zzhvq.zzc) ? zzc : zzb, null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhdh
    public final void zza(byte[] bArr, byte[] bArr2) throws GeneralSecurityException {
        throw null;
    }
}
