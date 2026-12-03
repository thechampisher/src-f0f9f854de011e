package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhul {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhuj.zza, zzhug.class, zzhdg.class);
    private static final zzhmj zzc = zzhmj.zzd(zzhuk.zza, zzhum.class, zzhdh.class);
    private static final zzhdf zzd = zzhla.zzf("type.googleapis.com/google.crypto.tink.Ed25519PrivateKey", zzhdg.class, zzhre.zzg());
    private static final zzhcp zze = zzhla.zze("type.googleapis.com/google.crypto.tink.Ed25519PublicKey", zzhdh.class, zzhrq.ASYMMETRIC_PUBLIC, zzhrg.zzg());
    private static final zzhln zzf = zzhui.zza;
    private static final zzhkq zzg = zzhuh.zza;

    public static void zza(boolean z) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Registering AES GCM SIV is not supported in FIPS mode");
        }
        int i = zzhxf.zza;
        zzhxf.zza(zzhlv.zza());
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        map.put("ED25519", zzhuf.zzb(zzhue.zza));
        zzhue zzhueVar = zzhue.zzd;
        map.put("ED25519_RAW", zzhuf.zzb(zzhueVar));
        map.put("ED25519WithRawOutput", zzhuf.zzb(zzhueVar));
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhlm.zza().zzb(zzg, zzhuf.class);
        zzhlo.zza().zzb(zzf, zzhuf.class);
        zzhls.zza().zzb(zzb);
        zzhls.zza().zzb(zzc);
        zzhkr.zza().zzb(zzd, true);
        zzhkr.zza().zzb(zze, false);
    }
}
