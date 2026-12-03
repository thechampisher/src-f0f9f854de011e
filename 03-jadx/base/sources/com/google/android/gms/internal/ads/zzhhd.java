package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhhd {
    private static final zzhkq zza = zzhhc.zza;
    private static final zzhmj zzb = zzhmj.zzd(zzhhb.zza, zzhha.class, zzhch.class);

    public static void zza(boolean z) throws GeneralSecurityException {
        int i = zzhjf.zza;
        zzhjf.zza(zzhlv.zza());
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        map.put("XAES_256_GCM_192_BIT_NONCE", zzhgz.zzg);
        map.put("XAES_256_GCM_192_BIT_NONCE_NO_PREFIX", zzhgz.zzh);
        map.put("XAES_256_GCM_160_BIT_NONCE_NO_PREFIX", zzhgz.zzi);
        map.put("X_AES_GCM_8_BYTE_SALT_NO_PREFIX", zzhgz.zzj);
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhls.zza().zzb(zzb);
        zzhlm.zza().zzb(zza, zzhhf.class);
    }
}
