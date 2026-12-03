package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhey {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhev.zza, zzheu.class, zzhch.class);
    private static final zzhcp zzc = zzhla.zze("type.googleapis.com/google.crypto.tink.AesGcmKey", zzhch.class, zzhrq.SYMMETRIC, zzhqh.zze());
    private static final zzhln zzd = zzhex.zza;
    private static final zzhkq zze = zzhew.zza;
    private static final int zzf = 2;

    public static void zza(boolean z) throws GeneralSecurityException {
        int i = zzf;
        if (!zzhjs.zza(i)) {
            throw new GeneralSecurityException("Can not use AES-GCM in FIPS-mode, as BoringCrypto module is not available.");
        }
        int i2 = zzhid.zza;
        zzhid.zza(zzhlv.zza());
        zzhls.zza().zzb(zzb);
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        map.put("AES128_GCM", zzhgz.zza);
        zzhez zzhezVar = new zzhez(null);
        zzhezVar.zzb(12);
        zzhezVar.zza(16);
        zzhezVar.zzc(16);
        zzhfa zzhfaVar = zzhfa.zzc;
        zzhezVar.zzd(zzhfaVar);
        map.put("AES128_GCM_RAW", zzhezVar.zze());
        map.put("AES256_GCM", zzhgz.zzb);
        zzhez zzhezVar2 = new zzhez(null);
        zzhezVar2.zzb(12);
        zzhezVar2.zza(32);
        zzhezVar2.zzc(16);
        zzhezVar2.zzd(zzhfaVar);
        map.put("AES256_GCM_RAW", zzhezVar2.zze());
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhlo.zza().zzb(zzd, zzhfb.class);
        zzhlm.zza().zzb(zze, zzhfb.class);
        zzhkr.zza().zzf(zzc, i, true);
    }
}
