package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhdj {
    public static zzhcz zza(String str) throws GeneralSecurityException {
        try {
            try {
                try {
                    zzhsa zzhsaVarZze = zzhsa.zze(zzhcn.zza(str).zzb().zzaN(), zzicn.zza());
                    for (zzhrz zzhrzVar : zzhsaVarZze.zzb()) {
                        if (zzhrzVar.zzb().zzc() == zzhrq.UNKNOWN_KEYMATERIAL || zzhrzVar.zzb().zzc() == zzhrq.SYMMETRIC || zzhrzVar.zzb().zzc() == zzhrq.ASYMMETRIC_PRIVATE) {
                            throw new GeneralSecurityException(String.format("keyset contains key material of type %s for type url %s", zzhrzVar.zzb().zzc().name(), zzhrzVar.zzb().zza()));
                        }
                    }
                    return zzhcz.zza(zzhsaVarZze);
                } catch (zzids unused) {
                    throw new GeneralSecurityException("invalid keyset");
                }
            } catch (zzids unused2) {
                throw new GeneralSecurityException("invalid keyset");
            }
        } catch (IOException unused3) {
            throw new GeneralSecurityException("Parse keyset failed");
        }
    }
}
