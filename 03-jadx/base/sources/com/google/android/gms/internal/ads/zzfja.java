package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfja implements zzesw {
    final /* synthetic */ zzfjb zza;

    zzfja(zzfjb zzfjbVar) {
        Objects.requireNonNull(zzfjbVar);
        this.zza = zzfjbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final void zza() {
        zzfjb zzfjbVar = this.zza;
        synchronized (zzfjbVar) {
            zzfjbVar.zzx(null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzfjb zzfjbVar = this.zza;
        zzdur zzdurVar = (zzdur) obj;
        synchronized (zzfjbVar) {
            zzfjbVar.zzx(zzdurVar);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeu)).booleanValue()) {
                zzdurVar.zzh().zza = zzfjbVar.zzv();
            }
            zzfjbVar.zzw().zzj();
        }
    }
}
