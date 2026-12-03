package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhdu {
    public static final /* synthetic */ int zza = 0;
    private static final zzhkm zzb = zzb();

    public static zzhcl zza() throws GeneralSecurityException {
        if (zzhjt.zza()) {
            throw new GeneralSecurityException("Cannot use non-FIPS-compliant AeadConfigurationV1 in FIPS mode");
        }
        return zzb;
    }

    private static zzhkm zzb() {
        try {
            zzhmk zzhmkVarZza = zzhmn.zza();
            zzhea.zzd(zzhmkVarZza);
            zzhmkVarZza.zza(zzhmj.zzd(zzhds.zza, zzhec.class, zzhch.class));
            zzhmkVarZza.zza(zzhmj.zzd(zzhdq.zza, zzheu.class, zzhch.class));
            zzhmkVarZza.zza(zzhmj.zzd(zzhdr.zza, zzhfd.class, zzhch.class));
            zzhmkVarZza.zza(zzhmj.zzd(zzhdp.zza, zzhem.class, zzhch.class));
            zzhmkVarZza.zza(zzhmj.zzd(zzhdo.zza, zzhfl.class, zzhch.class));
            zzhmkVarZza.zza(zzhmj.zzd(zzhdn.zza, zzhhg.class, zzhch.class));
            zzhmkVarZza.zza(zzhmj.zzd(zzhdt.zza, zzhha.class, zzhch.class));
            return zzhkm.zzb(zzhmkVarZza.zzc());
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException(e);
        }
    }
}
