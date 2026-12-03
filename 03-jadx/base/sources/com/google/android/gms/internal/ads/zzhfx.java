package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhfx {
    public static final /* synthetic */ int zza = 0;
    private static final zzhcp zzb = zzhla.zze("type.googleapis.com/google.crypto.tink.KmsEnvelopeAeadKey", zzhch.class, zzhrq.SYMMETRIC, zzhsk.zze());
    private static final zzhkq zzc = zzhfw.zza;
    private static final zzhmj zzd = zzhmj.zzd(zzhfv.zza, zzhgg.class, zzhch.class);

    public static void zza(boolean z) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Registering KMS Envelope AEAD is not supported in FIPS mode");
        }
        int i = zzhgp.zza;
        zzhgp.zza(zzhlv.zza());
        zzhlm.zza().zzb(zzc, zzhgk.class);
        zzhls.zza().zzb(zzd);
        zzhkr.zza().zzb(zzb, true);
    }
}
