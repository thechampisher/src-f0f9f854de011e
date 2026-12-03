package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzffo implements zzesw {
    final /* synthetic */ zzffr zza;

    zzffo(zzffr zzffrVar) {
        Objects.requireNonNull(zzffrVar);
        this.zza = zzffrVar;
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final void zza() {
        zzffr zzffrVar = this.zza;
        synchronized (zzffrVar) {
            zzffrVar.zza = null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzesw
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzcuk zzcukVar = (zzcuk) obj;
        zzffr zzffrVar = this.zza;
        synchronized (zzffrVar) {
            zzcuk zzcukVar2 = zzffrVar.zza;
            if (zzcukVar2 != null) {
                zzcukVar2.zzd();
            }
            zzffrVar.zza = zzcukVar;
            zzcukVar.zza(zzffrVar);
            zzffrVar.zzO().zzt(new zzcul(zzcukVar, zzffrVar, zzffrVar.zzO(), zzffrVar.zzV()));
            zzcukVar.zzj();
        }
    }
}
