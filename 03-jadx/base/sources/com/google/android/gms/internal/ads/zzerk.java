package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzerk implements zzesw {
    final /* synthetic */ zzerl zza;

    zzerk(zzerl zzerlVar) {
        Objects.requireNonNull(zzerlVar);
        this.zza = zzerlVar;
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final void zza() {
        zzerl zzerlVar = this.zza;
        synchronized (zzerlVar) {
            zzerlVar.zzN(null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzerl zzerlVar = this.zza;
        zzcuq zzcuqVar = (zzcuq) obj;
        synchronized (zzerlVar) {
            if (zzerlVar.zzM() != null) {
                if (zzcuqVar.zzo() != null && zzerlVar.zzM().zzo() != null) {
                    zzcuqVar.zzo().zzb(zzerlVar.zzM().zzo().zza());
                }
                zzerlVar.zzM().zzd();
            }
            zzerlVar.zzN(zzcuqVar);
            zzerlVar.zzM().zzj();
        }
    }
}
