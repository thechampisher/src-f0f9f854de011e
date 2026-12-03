package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhvm implements zzhdh {
    private final zzhmg zza;

    public zzhvm(zzhmg zzhmgVar, zzhlh zzhlhVar) {
        this.zza = zzhmgVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhdh
    public final void zza(byte[] bArr, byte[] bArr2) throws GeneralSecurityException {
        for (zzhvl zzhvlVar : this.zza.zza(bArr)) {
            try {
                zzhvlVar.zza.zza(bArr, bArr2);
                int i = zzhvlVar.zzb;
                int length = bArr2.length;
                return;
            } catch (GeneralSecurityException unused) {
            }
        }
        throw new GeneralSecurityException("invalid signature");
    }
}
