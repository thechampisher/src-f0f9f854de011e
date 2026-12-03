package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzesr implements zzesw {
    final /* synthetic */ zzess zza;

    zzesr(zzess zzessVar) {
        Objects.requireNonNull(zzessVar);
        this.zza = zzessVar;
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final void zza() {
        synchronized (this.zza) {
        }
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzcwy zzcwyVar = (zzcwy) obj;
        zzess zzessVar = this.zza;
        synchronized (zzessVar) {
            zzessVar.zze(zzcwyVar.zzn());
            zzcwyVar.zzj();
        }
    }
}
