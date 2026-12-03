package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdts implements zzhas {
    final /* synthetic */ String zza;
    final /* synthetic */ zzbov zzb;

    zzdts(zzduc zzducVar, String str, zzbov zzbovVar) {
        this.zza = str;
        this.zzb = zzbovVar;
        Objects.requireNonNull(zzducVar);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        ((zzcjz) obj).zzab(this.zza, this.zzb);
    }
}
