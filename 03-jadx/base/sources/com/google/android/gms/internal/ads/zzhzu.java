package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.KeyFactory;
import java.security.NoSuchProviderException;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.RSAPublicKeySpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhzu implements zzhdh {
    static final zzhkj zza;
    private static final byte[] zzb;
    private static final byte[] zzc;

    static {
        zzhki zzhkiVarZza = zzhkj.zza();
        zzhkiVarZza.zza(zzhzh.SHA256, zzhwb.zza);
        zzhkiVarZza.zza(zzhzh.SHA384, zzhwb.zzb);
        zzhkiVarZza.zza(zzhzh.SHA512, zzhwb.zzc);
        zza = zzhkiVarZza.zzb();
        zzb = new byte[0];
        zzc = new byte[]{0};
    }

    public static zzhdh zzb(zzhwh zzhwhVar) throws GeneralSecurityException {
        try {
            return zzhyb.zze(zzhwhVar);
        } catch (NoSuchProviderException unused) {
            RSAPublicKey rSAPublicKey = (RSAPublicKey) ((KeyFactory) zzhyy.zzf.zzb("RSA")).generatePublic(new RSAPublicKeySpec(zzhwhVar.zzd(), zzhwhVar.zzf().zzd()));
            zzhwd zzhwdVarZzf = zzhwhVar.zzf();
            zzhkj zzhkjVar = zza;
            return new zzhzt(rSAPublicKey, (zzhzh) zzhkjVar.zzb(zzhwdVarZzf.zzf()), (zzhzh) zzhkjVar.zzb(zzhwdVarZzf.zzg()), zzhwdVarZzf.zzh(), zzhwhVar.zze().zzc(), zzhwhVar.zzf().zze().equals(zzhwc.zzc) ? zzc : zzb, null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhdh
    public final void zza(byte[] bArr, byte[] bArr2) throws GeneralSecurityException {
        throw null;
    }
}
