package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbne extends zzbmj {
    final /* synthetic */ zzbng zza;

    /* synthetic */ zzbne(zzbng zzbngVar, byte[] bArr) {
        Objects.requireNonNull(zzbngVar);
        this.zza = zzbngVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbmk
    public final void zze(zzbma zzbmaVar, String str) {
        zzbng zzbngVar = this.zza;
        if (zzbngVar.zzd() == null) {
            return;
        }
        zzbngVar.zzd().zzc(zzbngVar.zze(zzbmaVar), str);
    }
}
