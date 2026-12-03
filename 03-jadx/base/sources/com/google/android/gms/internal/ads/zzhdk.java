package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhdk {
    public static byte[] zza(zzhde zzhdeVar) throws GeneralSecurityException {
        return ((zzhmr) zzhlv.zza().zzk(zzhdeVar, zzhmr.class)).zzc().zzaN();
    }

    public static zzhde zzb(byte[] bArr) throws GeneralSecurityException {
        try {
            zzhru zzhruVarZzd = zzhru.zzd(bArr, zzicn.zza());
            zzhlv zzhlvVarZza = zzhlv.zza();
            zzhmr zzhmrVarZzb = zzhmr.zzb(zzhruVarZzd);
            return !zzhlvVarZza.zzi(zzhmrVarZzb) ? new zzhle(zzhmrVarZzb) : zzhlvVarZza.zzj(zzhmrVarZzb);
        } catch (IOException e) {
            throw new GeneralSecurityException("Failed to parse proto", e);
        }
    }
}
