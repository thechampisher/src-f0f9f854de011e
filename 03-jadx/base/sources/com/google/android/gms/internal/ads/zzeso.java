package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeso implements zzesw {
    final /* synthetic */ zzesp zza;

    zzeso(zzesp zzespVar) {
        Objects.requireNonNull(zzespVar);
        this.zza = zzespVar;
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final void zza() {
        zzesp zzespVar = this.zza;
        synchronized (zzespVar) {
            zzespVar.zzN(null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzesp zzespVar = this.zza;
        zzdle zzdleVar = (zzdle) obj;
        synchronized (zzespVar) {
            zzespVar.zzN(zzdleVar);
            zzespVar.zzM().zzj();
        }
    }
}
