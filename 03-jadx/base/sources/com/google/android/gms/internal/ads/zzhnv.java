package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhnv {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhnr.zza, zzhnq.class, zzhnm.class);
    private static final zzhmj zzc = zzhmj.zzd(zzhnu.zza, zzhnq.class, zzhdd.class);
    private static final zzhcp zzd = zzhla.zze("type.googleapis.com/google.crypto.tink.HmacKey", zzhdd.class, zzhrq.SYMMETRIC, zzhrk.zzh());
    private static final zzhln zze = zzhnt.zza;
    private static final zzhkq zzf = zzhns.zza;
    private static final int zzg = 2;

    public static void zza(boolean z) throws GeneralSecurityException {
        int i = zzg;
        if (!zzhjs.zza(i)) {
            throw new GeneralSecurityException("Can not use HMAC in FIPS-mode, as BoringCrypto module is not available.");
        }
        int i2 = zzhpa.zza;
        zzhpa.zza(zzhlv.zza());
        zzhls.zza().zzb(zzb);
        zzhls.zza().zzb(zzc);
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        map.put("HMAC_SHA256_128BITTAG", zzhom.zza);
        zzhnw zzhnwVar = new zzhnw(null);
        zzhnwVar.zza(32);
        zzhnwVar.zzb(16);
        zzhny zzhnyVar = zzhny.zzd;
        zzhnwVar.zzc(zzhnyVar);
        zzhnx zzhnxVar = zzhnx.zzc;
        zzhnwVar.zzd(zzhnxVar);
        map.put("HMAC_SHA256_128BITTAG_RAW", zzhnwVar.zze());
        zzhnw zzhnwVar2 = new zzhnw(null);
        zzhnwVar2.zza(32);
        zzhnwVar2.zzb(32);
        zzhny zzhnyVar2 = zzhny.zza;
        zzhnwVar2.zzc(zzhnyVar2);
        zzhnwVar2.zzd(zzhnxVar);
        map.put("HMAC_SHA256_256BITTAG", zzhnwVar2.zze());
        zzhnw zzhnwVar3 = new zzhnw(null);
        zzhnwVar3.zza(32);
        zzhnwVar3.zzb(32);
        zzhnwVar3.zzc(zzhnyVar);
        zzhnwVar3.zzd(zzhnxVar);
        map.put("HMAC_SHA256_256BITTAG_RAW", zzhnwVar3.zze());
        zzhnw zzhnwVar4 = new zzhnw(null);
        zzhnwVar4.zza(64);
        zzhnwVar4.zzb(16);
        zzhnwVar4.zzc(zzhnyVar2);
        zzhnx zzhnxVar2 = zzhnx.zze;
        zzhnwVar4.zzd(zzhnxVar2);
        map.put("HMAC_SHA512_128BITTAG", zzhnwVar4.zze());
        zzhnw zzhnwVar5 = new zzhnw(null);
        zzhnwVar5.zza(64);
        zzhnwVar5.zzb(16);
        zzhnwVar5.zzc(zzhnyVar);
        zzhnwVar5.zzd(zzhnxVar2);
        map.put("HMAC_SHA512_128BITTAG_RAW", zzhnwVar5.zze());
        zzhnw zzhnwVar6 = new zzhnw(null);
        zzhnwVar6.zza(64);
        zzhnwVar6.zzb(32);
        zzhnwVar6.zzc(zzhnyVar2);
        zzhnwVar6.zzd(zzhnxVar2);
        map.put("HMAC_SHA512_256BITTAG", zzhnwVar6.zze());
        zzhnw zzhnwVar7 = new zzhnw(null);
        zzhnwVar7.zza(64);
        zzhnwVar7.zzb(32);
        zzhnwVar7.zzc(zzhnyVar);
        zzhnwVar7.zzd(zzhnxVar2);
        map.put("HMAC_SHA512_256BITTAG_RAW", zzhnwVar7.zze());
        map.put("HMAC_SHA512_512BITTAG", zzhom.zzb);
        zzhnw zzhnwVar8 = new zzhnw(null);
        zzhnwVar8.zza(64);
        zzhnwVar8.zzb(64);
        zzhnwVar8.zzc(zzhnyVar);
        zzhnwVar8.zzd(zzhnxVar2);
        map.put("HMAC_SHA512_512BITTAG_RAW", zzhnwVar8.zze());
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhlm.zza().zzb(zzf, zzhnz.class);
        zzhlo.zza().zzb(zze, zzhnz.class);
        zzhkr.zza().zzf(zzd, i, true);
    }
}
