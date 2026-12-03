package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhni {
    private static final zzhkq zza = zzhnh.zza;
    private static final zzhmj zzb = zzhmj.zzd(zzhnf.zza, zzhne.class, zzhnm.class);
    private static final zzhmj zzc = zzhmj.zzd(zzhng.zza, zzhne.class, zzhdd.class);
    private static final zzhcp zzd = zzhla.zze("type.googleapis.com/google.crypto.tink.AesCmacKey", zzhdd.class, zzhrq.SYMMETRIC, zzhpl.zzg());

    public static void zza(boolean z) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Registering AES CMAC is not supported in FIPS mode");
        }
        int i = zzhor.zza;
        zzhor.zza(zzhlv.zza());
        zzhlm.zza().zzb(zza, zzhnl.class);
        zzhls.zza().zzb(zzb);
        zzhls.zza().zzb(zzc);
        zzhlr zzhlrVarZza = zzhlr.zza();
        HashMap map = new HashMap();
        zzhnl zzhnlVar = zzhom.zzc;
        map.put("AES_CMAC", zzhnlVar);
        map.put("AES256_CMAC", zzhnlVar);
        zzhnj zzhnjVar = new zzhnj(null);
        zzhnjVar.zza(32);
        zzhnjVar.zzb(16);
        zzhnjVar.zzc(zzhnk.zzd);
        map.put("AES256_CMAC_RAW", zzhnjVar.zzd());
        zzhlrVarZza.zzd(Collections.unmodifiableMap(map));
        zzhkr.zza().zzb(zzd, true);
    }

    static /* synthetic */ zzhne zzb(zzhnl zzhnlVar, Integer num) throws GeneralSecurityException {
        zze(zzhnlVar);
        zzhnd zzhndVar = new zzhnd(null);
        zzhndVar.zza(zzhnlVar);
        zzhndVar.zzb(zziaa.zzb(zzhnlVar.zzc()));
        zzhndVar.zzc(num);
        return zzhndVar.zzd();
    }

    static /* synthetic */ zzhnm zzc(zzhne zzhneVar) throws GeneralSecurityException {
        zze(zzhneVar.zzf());
        return zzhou.zza(zzhneVar);
    }

    static /* synthetic */ zzhdd zzd(zzhne zzhneVar) throws GeneralSecurityException {
        zze(zzhneVar.zzf());
        return zzhzo.zza(zzhneVar);
    }

    private static void zze(zzhnl zzhnlVar) throws GeneralSecurityException {
        if (zzhnlVar.zzc() != 32) {
            throw new GeneralSecurityException("AesCmacKey size wrong, must be 32 bytes");
        }
    }
}
