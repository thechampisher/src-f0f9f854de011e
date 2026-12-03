package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhzv {
    public static String zza(zzhzh zzhzhVar) throws GeneralSecurityException {
        zzhzw.zzb(zzhzhVar);
        return zzhzhVar.toString().concat("withECDSA");
    }

    public static String zzb(zzhzh zzhzhVar) throws GeneralSecurityException {
        int iOrdinal = zzhzhVar.ordinal();
        if (iOrdinal == 0) {
            return "SHA-1";
        }
        if (iOrdinal == 1) {
            return "SHA-224";
        }
        if (iOrdinal == 2) {
            return "SHA-256";
        }
        if (iOrdinal == 3) {
            return "SHA-384";
        }
        if (iOrdinal == 4) {
            return "SHA-512";
        }
        throw new GeneralSecurityException("Unsupported hash ".concat(zzhzhVar.toString()));
    }
}
