package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcfh implements zzhas {
    final /* synthetic */ zzcff zza;
    final /* synthetic */ zzcfd zzb;

    zzcfh(zzcfi zzcfiVar, zzcff zzcffVar, zzcfd zzcfdVar) {
        this.zza = zzcffVar;
        this.zzb = zzcfdVar;
        Objects.requireNonNull(zzcfiVar);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        this.zzb.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zzb(Object obj) {
        this.zza.zza(obj);
    }
}
