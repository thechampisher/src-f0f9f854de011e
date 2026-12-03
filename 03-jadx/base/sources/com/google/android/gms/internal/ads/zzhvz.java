package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.security.GeneralSecurityException;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhvz {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhvw.zza, zzhvt.class, zzhdg.class);
    private static final zzhmj zzc = zzhmj.zzd(zzhvy.zza, zzhvv.class, zzhdh.class);
    private static final zzhdf zzd = zzhla.zzf("type.googleapis.com/google.crypto.tink.RsaSsaPkcs1PrivateKey", zzhdg.class, zzhsv.zzl());
    private static final zzhcp zze = zzhla.zze("type.googleapis.com/google.crypto.tink.RsaSsaPkcs1PublicKey", zzhdh.class, zzhrq.ASYMMETRIC_PUBLIC, zzhsx.zzi());
    private static final zzhkq zzf = zzhvx.zza;
    private static final int zzg = 2;

    public static void zza(boolean z) throws GeneralSecurityException {
        int i = zzg;
        if (!zzhjs.zza(i)) {
            throw new GeneralSecurityException("Can not use RSA SSA PKCS1 in FIPS-mode, as BoringCrypto module is not available.");
        }
        int i2 = zzhxq.zza;
        zzhxq.zza(zzhlv.zza());
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        map.put("RSA_SSA_PKCS1_3072_SHA256_F4", zzhvf.zzh);
        BigInteger bigInteger = zzhvr.zza;
        zzhvo zzhvoVar = new zzhvo(null);
        zzhvoVar.zzd(zzhvp.zza);
        zzhvoVar.zza(3072);
        BigInteger bigInteger2 = zzhvr.zza;
        zzhvoVar.zzb(bigInteger2);
        zzhvq zzhvqVar = zzhvq.zzd;
        zzhvoVar.zzc(zzhvqVar);
        map.put("RSA_SSA_PKCS1_3072_SHA256_F4_RAW", zzhvoVar.zze());
        map.put("RSA_SSA_PKCS1_3072_SHA256_F4_WITHOUT_PREFIX", zzhvf.zzi);
        map.put("RSA_SSA_PKCS1_4096_SHA512_F4", zzhvf.zzj);
        zzhvo zzhvoVar2 = new zzhvo(null);
        zzhvoVar2.zzd(zzhvp.zzc);
        zzhvoVar2.zza(4096);
        zzhvoVar2.zzb(bigInteger2);
        zzhvoVar2.zzc(zzhvqVar);
        map.put("RSA_SSA_PKCS1_4096_SHA512_F4_RAW", zzhvoVar2.zze());
        zzhlrVarZza.zzd(map);
        zzhls.zza().zzb(zzb);
        zzhls.zza().zzb(zzc);
        zzhlm.zza().zzb(zzf, zzhvr.class);
        zzhkr.zza().zzf(zzd, i, true);
        zzhkr.zza().zzf(zze, i, false);
    }
}
