package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhwm {
    static {
        int i = zzhsp.zza;
        try {
            zza();
        } catch (GeneralSecurityException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    public static void zza() throws GeneralSecurityException {
        zzhvj.zzc();
        zzhvn.zzc();
        zzhud.zza(true);
        zzhvz.zza(true);
        zzhwl.zza(true);
        if (zzhjt.zza()) {
            return;
        }
        zzhul.zza(true);
    }
}
