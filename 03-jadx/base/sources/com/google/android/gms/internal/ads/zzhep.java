package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhep {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhen.zza, zzhem.class, zzhch.class);
    private static final zzhcp zzc = zzhla.zze("type.googleapis.com/google.crypto.tink.AesEaxKey", zzhch.class, zzhrq.SYMMETRIC, zzhqb.zzg());
    private static final zzhkq zzd = zzheo.zza;

    public static void zza(boolean z) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Registering AES EAX is not supported in FIPS mode");
        }
        int i = zzhhw.zza;
        zzhhw.zza(zzhlv.zza());
        zzhls.zza().zzb(zzb);
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        map.put("AES128_EAX", zzhgz.zzc);
        zzheq zzheqVar = new zzheq(null);
        zzheqVar.zzb(16);
        zzheqVar.zza(16);
        zzheqVar.zzc(16);
        zzher zzherVar = zzher.zzc;
        zzheqVar.zzd(zzherVar);
        map.put("AES128_EAX_RAW", zzheqVar.zze());
        map.put("AES256_EAX", zzhgz.zzd);
        zzheq zzheqVar2 = new zzheq(null);
        zzheqVar2.zzb(16);
        zzheqVar2.zza(32);
        zzheqVar2.zzc(16);
        zzheqVar2.zzd(zzherVar);
        map.put("AES256_EAX_RAW", zzheqVar2.zze());
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhlm.zza().zzb(zzd, zzhes.class);
        zzhkr.zza().zzb(zzc, true);
    }
}
