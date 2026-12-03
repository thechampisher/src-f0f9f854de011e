package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhft {
    public static final /* synthetic */ int zza = 0;
    private static final zzhmj zzb = zzhmj.zzd(zzhfs.zza, zzhfy.class, zzhch.class);
    private static final zzhcp zzc = zzhla.zze("type.googleapis.com/google.crypto.tink.KmsAeadKey", zzhch.class, zzhrq.REMOTE, zzhsg.zze());
    private static final zzhkq zzd = zzhfr.zza;

    public static void zza(boolean z) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Registering KMS AEAD is not supported in FIPS mode");
        }
        int i = zzhgf.zza;
        zzhgf.zza(zzhlv.zza());
        zzhls.zza().zzb(zzb);
        zzhlm.zza().zzb(zzd, zzhga.class);
        zzhkr.zza().zzb(zzc, true);
    }
}
