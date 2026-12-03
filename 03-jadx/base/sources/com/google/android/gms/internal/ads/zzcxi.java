package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcxi implements zzhas {
    final /* synthetic */ zzhas zza;
    final /* synthetic */ zzcxn zzb;

    zzcxi(zzcxn zzcxnVar, zzhas zzhasVar) {
        this.zza = zzhasVar;
        Objects.requireNonNull(zzcxnVar);
        this.zzb = zzcxnVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        this.zzb.zzf();
        this.zza.zza(th);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        this.zzb.zzf();
        this.zza.zzb((zzcwy) obj);
    }
}
