package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbxr extends zzbmj {
    final /* synthetic */ zzbxt zza;

    /* synthetic */ zzbxr(zzbxt zzbxtVar, byte[] bArr) {
        Objects.requireNonNull(zzbxtVar);
        this.zza = zzbxtVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbmk
    public final void zze(zzbma zzbmaVar, String str) {
        zzbxt zzbxtVar = this.zza;
        if (zzbxtVar.zze() == null) {
            return;
        }
        zzbxtVar.zze().onCustomClick(zzbxtVar.zzc(zzbmaVar), str);
    }
}
