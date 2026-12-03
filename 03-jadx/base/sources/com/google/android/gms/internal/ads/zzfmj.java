package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfmj implements zzhas {
    final /* synthetic */ zzfmm zza;
    final /* synthetic */ zzfmo zzb;

    zzfmj(zzfmo zzfmoVar, zzfmm zzfmmVar) {
        this.zza = zzfmmVar;
        Objects.requireNonNull(zzfmoVar);
        this.zzb = zzfmoVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzfmo zzfmoVar = this.zzb;
        synchronized (zzfmoVar) {
            zzfmoVar.zzf(null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzfmo zzfmoVar = this.zzb;
        synchronized (zzfmoVar) {
            zzfmoVar.zzf(null);
            zzfmoVar.zze().addFirst(this.zza);
            if (zzfmoVar.zzg() == 1) {
                zzfmoVar.zzd();
            }
        }
    }
}
