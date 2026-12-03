package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhhk {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhhj.zza, zzhhg.class, zzhch.class);
    private static final zzhcp zzc = zzhla.zze("type.googleapis.com/google.crypto.tink.XChaCha20Poly1305Key", zzhch.class, zzhrq.SYMMETRIC, zzhtn.zze());
    private static final zzhln zzd = zzhhh.zza;
    private static final zzhkq zze = zzhhi.zza;

    public static void zza(boolean z) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Registering XChaCha20Poly1305 is not supported in FIPS mode");
        }
        int i = zzhjl.zza;
        zzhjl.zza(zzhlv.zza());
        zzhls.zza().zzb(zzb);
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        map.put("XCHACHA20_POLY1305", zzhhm.zzb(zzhhl.zza));
        map.put("XCHACHA20_POLY1305_RAW", zzhhm.zzb(zzhhl.zzc));
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhlm.zza().zzb(zze, zzhhm.class);
        zzhlo.zza().zzb(zzd, zzhhm.class);
        zzhkr.zza().zzb(zzc, true);
    }
}
