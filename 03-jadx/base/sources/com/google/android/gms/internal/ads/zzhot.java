package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.NoSuchAlgorithmException;
import java.security.Provider;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhot implements zzhnm {
    private zzhot(zzhne zzhneVar, Provider provider) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Cannot use AES-CMAC in FIPS-mode.");
        }
        try {
            Mac.getInstance("AESCMAC", provider);
            zzhneVar.zze().zzc();
            zzhneVar.zzf();
            new SecretKeySpec(zzhneVar.zzd().zzc(zzhcm.zza()), "AES");
        } catch (NoSuchAlgorithmException e) {
            throw new GeneralSecurityException("AES-CMAC not available.", e);
        }
    }

    public static zzhnm zza(zzhne zzhneVar, Provider provider) throws GeneralSecurityException {
        return new zzhot(zzhneVar, provider);
    }
}
