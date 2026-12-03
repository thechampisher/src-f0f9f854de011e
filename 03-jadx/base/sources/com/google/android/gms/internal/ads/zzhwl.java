package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhwl {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhwi.zza, zzhwf.class, zzhdg.class);
    private static final zzhmj zzc = zzhmj.zzd(zzhwk.zza, zzhwh.class, zzhdh.class);
    private static final zzhdf zzd = zzhla.zzf("type.googleapis.com/google.crypto.tink.RsaSsaPssPrivateKey", zzhdg.class, zzhtd.zzl());
    private static final zzhcp zze = zzhla.zze("type.googleapis.com/google.crypto.tink.RsaSsaPssPublicKey", zzhdh.class, zzhrq.ASYMMETRIC_PUBLIC, zzhtf.zzi());
    private static final zzhkq zzf = zzhwj.zza;
    private static final int zzg = 2;

    public static void zza(boolean z) throws GeneralSecurityException {
        int i = zzg;
        if (!zzhjs.zza(i)) {
            throw new GeneralSecurityException("Can not use RSA SSA PSS in FIPS-mode, as BoringCrypto module is not available.");
        }
        int i2 = zzhxz.zza;
        zzhxz.zza(zzhlv.zza());
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        BigInteger bigInteger = zzhwd.zza;
        zzhwa zzhwaVar = new zzhwa(null);
        zzhwb zzhwbVar = zzhwb.zza;
        zzhwaVar.zzd(zzhwbVar);
        zzhwaVar.zze(zzhwbVar);
        zzhwaVar.zzf(32);
        zzhwaVar.zza(3072);
        BigInteger bigInteger2 = zzhwd.zza;
        zzhwaVar.zzb(bigInteger2);
        zzhwc zzhwcVar = zzhwc.zza;
        zzhwaVar.zzc(zzhwcVar);
        map.put("RSA_SSA_PSS_3072_SHA256_F4", zzhwaVar.zzg());
        zzhwa zzhwaVar2 = new zzhwa(null);
        zzhwaVar2.zzd(zzhwbVar);
        zzhwaVar2.zze(zzhwbVar);
        zzhwaVar2.zzf(32);
        zzhwaVar2.zza(3072);
        zzhwaVar2.zzb(bigInteger2);
        zzhwc zzhwcVar2 = zzhwc.zzd;
        zzhwaVar2.zzc(zzhwcVar2);
        map.put("RSA_SSA_PSS_3072_SHA256_F4_RAW", zzhwaVar2.zzg());
        map.put("RSA_SSA_PSS_3072_SHA256_SHA256_32_F4", zzhvf.zzk);
        zzhwa zzhwaVar3 = new zzhwa(null);
        zzhwb zzhwbVar2 = zzhwb.zzc;
        zzhwaVar3.zzd(zzhwbVar2);
        zzhwaVar3.zze(zzhwbVar2);
        zzhwaVar3.zzf(64);
        zzhwaVar3.zza(4096);
        zzhwaVar3.zzb(bigInteger2);
        zzhwaVar3.zzc(zzhwcVar);
        map.put("RSA_SSA_PSS_4096_SHA512_F4", zzhwaVar3.zzg());
        zzhwa zzhwaVar4 = new zzhwa(null);
        zzhwaVar4.zzd(zzhwbVar2);
        zzhwaVar4.zze(zzhwbVar2);
        zzhwaVar4.zzf(64);
        zzhwaVar4.zza(4096);
        zzhwaVar4.zzb(bigInteger2);
        zzhwaVar4.zzc(zzhwcVar2);
        map.put("RSA_SSA_PSS_4096_SHA512_F4_RAW", zzhwaVar4.zzg());
        map.put("RSA_SSA_PSS_4096_SHA512_SHA512_64_F4", zzhvf.zzl);
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhls.zza().zzb(zzb);
        zzhls.zza().zzb(zzc);
        zzhlm.zza().zzb(zzf, zzhwd.class);
        zzhkr.zza().zzf(zzd, i, true);
        zzhkr.zza().zzf(zze, i, false);
    }
}
