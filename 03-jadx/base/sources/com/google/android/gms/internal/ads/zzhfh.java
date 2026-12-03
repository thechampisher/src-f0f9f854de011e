package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhfh {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhfe.zza, zzhfd.class, zzhch.class);
    private static final zzhkq zzc = zzhfg.zza;
    private static final zzhln zzd = zzhff.zza;
    private static final zzhcp zze = zzhla.zze("type.googleapis.com/google.crypto.tink.AesGcmSivKey", zzhch.class, zzhrq.SYMMETRIC, zzhql.zze());

    public static void zza(boolean z) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Registering AES GCM SIV is not supported in FIPS mode");
        }
        int i = zzhik.zza;
        zzhik.zza(zzhlv.zza());
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        zzhfi zzhfiVar = new zzhfi(null);
        zzhfiVar.zza(16);
        zzhfj zzhfjVar = zzhfj.zza;
        zzhfiVar.zzb(zzhfjVar);
        map.put("AES128_GCM_SIV", zzhfiVar.zzc());
        zzhfi zzhfiVar2 = new zzhfi(null);
        zzhfiVar2.zza(16);
        zzhfj zzhfjVar2 = zzhfj.zzc;
        zzhfiVar2.zzb(zzhfjVar2);
        map.put("AES128_GCM_SIV_RAW", zzhfiVar2.zzc());
        zzhfi zzhfiVar3 = new zzhfi(null);
        zzhfiVar3.zza(32);
        zzhfiVar3.zzb(zzhfjVar);
        map.put("AES256_GCM_SIV", zzhfiVar3.zzc());
        zzhfi zzhfiVar4 = new zzhfi(null);
        zzhfiVar4.zza(32);
        zzhfiVar4.zzb(zzhfjVar2);
        map.put("AES256_GCM_SIV_RAW", zzhfiVar4.zzc());
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhlo.zza().zzb(zzd, zzhfk.class);
        zzhlm.zza().zzb(zzc, zzhfk.class);
        zzhls.zza().zzb(zzb);
        zzhkr.zza().zzb(zze, true);
    }
}
