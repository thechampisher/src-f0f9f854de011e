package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhud {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhua.zza, zzhtx.class, zzhdg.class);
    private static final zzhmj zzc = zzhmj.zzd(zzhuc.zza, zzhtz.class, zzhdh.class);
    private static final zzhdf zzd = zzhla.zzf("type.googleapis.com/google.crypto.tink.EcdsaPrivateKey", zzhdg.class, zzhqx.zzg());
    private static final zzhcp zze = zzhla.zze("type.googleapis.com/google.crypto.tink.EcdsaPublicKey", zzhdh.class, zzhrq.ASYMMETRIC_PUBLIC, zzhqz.zzi());
    private static final zzhkq zzf = zzhub.zza;
    private static final int zzg = 2;

    public static void zza(boolean z) throws GeneralSecurityException {
        int i = zzg;
        if (!zzhjs.zza(i)) {
            throw new GeneralSecurityException("Can not use ECDSA in FIPS-mode, as BoringCrypto module is not available.");
        }
        int i2 = zzhww.zza;
        zzhww.zza(zzhlv.zza());
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        map.put("ECDSA_P256", zzhvf.zza);
        map.put("ECDSA_P256_IEEE_P1363", zzhvf.zzd);
        zzhtq zzhtqVar = new zzhtq(null);
        zzhtqVar.zzc(zzhts.zza);
        zzhtqVar.zzb(zzhtr.zza);
        zzhtqVar.zza(zzhtt.zza);
        zzhtqVar.zzd(zzhtu.zzd);
        map.put("ECDSA_P256_RAW", zzhtqVar.zze());
        map.put("ECDSA_P256_IEEE_P1363_WITHOUT_PREFIX", zzhvf.zzf);
        map.put("ECDSA_P384", zzhvf.zzb);
        map.put("ECDSA_P384_IEEE_P1363", zzhvf.zze);
        zzhtq zzhtqVar2 = new zzhtq(null);
        zzhtqVar2.zzc(zzhts.zzc);
        zzhtr zzhtrVar = zzhtr.zzb;
        zzhtqVar2.zzb(zzhtrVar);
        zzhtt zzhttVar = zzhtt.zzb;
        zzhtqVar2.zza(zzhttVar);
        zzhtu zzhtuVar = zzhtu.zza;
        zzhtqVar2.zzd(zzhtuVar);
        map.put("ECDSA_P384_SHA512", zzhtqVar2.zze());
        zzhtq zzhtqVar3 = new zzhtq(null);
        zzhtqVar3.zzc(zzhts.zzb);
        zzhtqVar3.zzb(zzhtrVar);
        zzhtqVar3.zza(zzhttVar);
        zzhtqVar3.zzd(zzhtuVar);
        map.put("ECDSA_P384_SHA384", zzhtqVar3.zze());
        map.put("ECDSA_P521", zzhvf.zzc);
        map.put("ECDSA_P521_IEEE_P1363", zzhvf.zzg);
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhls.zza().zzb(zzb);
        zzhls.zza().zzb(zzc);
        zzhlm.zza().zzb(zzf, zzhtv.class);
        zzhkr.zza().zzf(zzd, i, true);
        zzhkr.zza().zzf(zze, i, false);
    }
}
