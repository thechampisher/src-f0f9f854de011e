package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzheg {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhef.zza, zzhec.class, zzhch.class);
    private static final zzhcp zzc = zzhla.zze("type.googleapis.com/google.crypto.tink.AesCtrHmacAeadKey", zzhch.class, zzhrq.SYMMETRIC, zzhpr.zzg());
    private static final zzhln zzd = zzhee.zza;
    private static final zzhkq zze = zzhed.zza;
    private static final int zzf = 2;

    public static void zza(boolean z) throws GeneralSecurityException {
        int i = zzf;
        if (!zzhjs.zza(i)) {
            throw new GeneralSecurityException("Can not use AES-CTR-HMAC in FIPS-mode, as BoringCrypto module is not available.");
        }
        int i2 = zzhhr.zza;
        zzhhr.zza(zzhlv.zza());
        zzhls.zza().zzb(zzb);
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        map.put("AES128_CTR_HMAC_SHA256", zzhgz.zze);
        zzheh zzhehVar = new zzheh(null);
        zzhehVar.zza(16);
        zzhehVar.zzb(32);
        zzhehVar.zzd(16);
        zzhehVar.zzc(16);
        zzhei zzheiVar = zzhei.zzc;
        zzhehVar.zzf(zzheiVar);
        zzhej zzhejVar = zzhej.zzc;
        zzhehVar.zze(zzhejVar);
        map.put("AES128_CTR_HMAC_SHA256_RAW", zzhehVar.zzg());
        map.put("AES256_CTR_HMAC_SHA256", zzhgz.zzf);
        zzheh zzhehVar2 = new zzheh(null);
        zzhehVar2.zza(32);
        zzhehVar2.zzb(32);
        zzhehVar2.zzd(32);
        zzhehVar2.zzc(16);
        zzhehVar2.zzf(zzheiVar);
        zzhehVar2.zze(zzhejVar);
        map.put("AES256_CTR_HMAC_SHA256_RAW", zzhehVar2.zzg());
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhlo.zza().zzb(zzd, zzhek.class);
        zzhlm.zza().zzb(zze, zzhek.class);
        zzhkr.zza().zzf(zzc, i, true);
    }
}
