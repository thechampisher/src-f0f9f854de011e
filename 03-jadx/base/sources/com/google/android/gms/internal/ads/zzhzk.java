package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhzk implements zzhpe {
    final zzhpe zza;
    final zzhpe zzb;

    /* synthetic */ zzhzk(zzhpe zzhpeVar, zzhpe zzhpeVar2, byte[] bArr) {
        this.zza = zzhpeVar;
        this.zzb = zzhpeVar2;
    }

    @Override // com.google.android.gms.internal.ads.zzhpe
    public final byte[] zza(byte[] bArr, int i) throws GeneralSecurityException {
        return bArr.length <= 64 ? this.zza.zza(bArr, i) : this.zzb.zza(bArr, i);
    }
}
