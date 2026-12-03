package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdrp implements zzhas {
    final /* synthetic */ zzdxz zza;
    final /* synthetic */ zzdrs zzb;

    zzdrp(zzdrs zzdrsVar, zzdxz zzdxzVar) {
        this.zza = zzdxzVar;
        Objects.requireNonNull(zzdrsVar);
        this.zzb = zzdrsVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zzb(Object obj) {
        this.zzb.zzd().zzf(this.zza.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
    }
}
