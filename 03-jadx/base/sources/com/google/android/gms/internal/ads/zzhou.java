package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.Provider;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhou implements zzhnm {
    public zzhou(zzhne zzhneVar) {
    }

    public static zzhnm zza(zzhne zzhneVar) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Cannot use AES-CMAC in FIPS-mode.");
        }
        Provider providerZza = zzhjw.zza();
        if (providerZza != null) {
            try {
                return zzhot.zza(zzhneVar, providerZza);
            } catch (GeneralSecurityException unused) {
            }
        }
        return new zzhou(zzhneVar);
    }
}
