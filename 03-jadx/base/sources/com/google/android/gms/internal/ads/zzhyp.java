package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhyp implements zzhdh {
    public static zzhdh zzb(zzhum zzhumVar) throws GeneralSecurityException {
        if (!zzhjs.zza(1)) {
            throw new GeneralSecurityException("Can not use Ed25519 in FIPS-mode.");
        }
        try {
            return zzhxh.zzb(zzhumVar);
        } catch (GeneralSecurityException unused) {
            return new zzhyo(zzhumVar.zzd().zzc(), zzhumVar.zze().zzc(), zzhumVar.zzf().zzc().equals(zzhue.zzc) ? new byte[]{0} : new byte[0], null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhdh
    public final void zza(byte[] bArr, byte[] bArr2) throws GeneralSecurityException {
        throw null;
    }
}
