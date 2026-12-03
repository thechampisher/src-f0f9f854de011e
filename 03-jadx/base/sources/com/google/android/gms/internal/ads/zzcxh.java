package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcxh implements zzhas {
    final /* synthetic */ zzhas zza;
    final /* synthetic */ zzcxn zzb;

    zzcxh(zzcxn zzcxnVar, zzhas zzhasVar) {
        this.zza = zzhasVar;
        Objects.requireNonNull(zzcxnVar);
        this.zzb = zzcxnVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        this.zza.zza(th);
        this.zzb.zzf();
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        this.zzb.zze(((zzcxg) obj).zza, this.zza);
    }
}
