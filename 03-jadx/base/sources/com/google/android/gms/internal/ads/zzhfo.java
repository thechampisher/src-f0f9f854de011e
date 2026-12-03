package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhfo {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhfn.zza, zzhfl.class, zzhch.class);
    private static final zzhkq zzc = zzhfm.zza;
    private static final zzhcp zzd = zzhla.zze("type.googleapis.com/google.crypto.tink.ChaCha20Poly1305Key", zzhch.class, zzhrq.SYMMETRIC, zzhqp.zze());

    public static void zza(boolean z) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Registering ChaCha20Poly1305 is not supported in FIPS mode");
        }
        int i = zzhiq.zza;
        zzhiq.zza(zzhlv.zza());
        zzhls.zza().zzb(zzb);
        zzhlm.zza().zzb(zzc, zzhfq.class);
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        map.put("CHACHA20_POLY1305", zzhfq.zzb(zzhfp.zza));
        map.put("CHACHA20_POLY1305_RAW", zzhfq.zzb(zzhfp.zzc));
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhkr.zza().zzb(zzd, true);
    }
}
