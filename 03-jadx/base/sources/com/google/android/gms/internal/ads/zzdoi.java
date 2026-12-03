package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdoi implements zzbdv {
    final /* synthetic */ String zza;
    final /* synthetic */ zzdot zzb;

    zzdoi(zzdot zzdotVar, String str) {
        this.zza = str;
        Objects.requireNonNull(zzdotVar);
        this.zzb = zzdotVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbdv
    public final void zzdj(zzbdu zzbduVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcu)).booleanValue()) {
            synchronized (this) {
                if (zzbduVar.zzj) {
                    zzdot zzdotVar = this.zzb;
                    if (zzdotVar.zzaa() != null) {
                        zzdotVar.zzab().put(this.zza, true);
                        if (zzdotVar.zzaa() == null) {
                            return;
                        } else {
                            zzdotVar.zzu(zzdotVar.zzaa().zzdF(), zzdotVar.zzaa().zzi(), zzdotVar.zzaa().zzj(), true);
                        }
                    }
                }
                return;
            }
        }
        if (zzbduVar.zzj) {
            zzdot zzdotVar2 = this.zzb;
            if (zzdotVar2.zzaa() != null) {
                zzdotVar2.zzab().put(this.zza, true);
                if (zzdotVar2.zzaa() == null) {
                    return;
                }
                zzdotVar2.zzu(zzdotVar2.zzaa().zzdF(), zzdotVar2.zzaa().zzi(), zzdotVar2.zzaa().zzj(), true);
            }
        }
    }
}
