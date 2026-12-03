package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhzl implements zzhpe {
    public static zzhpe zzb(zzhpc zzhpcVar) throws GeneralSecurityException {
        zzhpe zzhpeVarZzb = zzhpi.zzb(zzhpcVar);
        try {
            return new zzhzk(zzhpeVarZzb, zzhpj.zzb(zzhpcVar), null);
        } catch (GeneralSecurityException unused) {
            return zzhpeVarZzb;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhpe
    public final byte[] zza(byte[] bArr, int i) throws GeneralSecurityException {
        throw null;
    }
}
