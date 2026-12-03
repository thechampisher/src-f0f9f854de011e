package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbxs extends zzbmm {
    final /* synthetic */ zzbxt zza;

    /* synthetic */ zzbxs(zzbxt zzbxtVar, byte[] bArr) {
        Objects.requireNonNull(zzbxtVar);
        this.zza = zzbxtVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbmn
    public final void zze(zzbma zzbmaVar) {
        zzbxt zzbxtVar = this.zza;
        zzbxtVar.zzd().onCustomFormatAdLoaded(zzbxtVar.zzc(zzbmaVar));
    }
}
