package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfjf implements zzesw {
    final /* synthetic */ zzfjh zza;

    zzfjf(zzfjh zzfjhVar) {
        Objects.requireNonNull(zzfjhVar);
        this.zza = zzfjhVar;
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final void zza() {
        zzfjh zzfjhVar = this.zza;
        synchronized (zzfjhVar) {
            zzfjhVar.zzx(null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzfjh zzfjhVar = this.zza;
        zzdur zzdurVar = (zzdur) obj;
        synchronized (zzfjhVar) {
            zzfjhVar.zzx(zzdurVar);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeu)).booleanValue()) {
                zzdurVar.zzh().zza = zzfjhVar.zzv();
            }
            zzfjhVar.zzw().zzj();
        }
    }
}
