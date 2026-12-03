package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzehv {
    private final zzcab zza;

    zzehv(zzcab zzcabVar) {
        this.zza = zzcabVar;
    }

    public final void zza() {
        ListenableFuture listenableFutureZza = this.zza.zza();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziG)).booleanValue()) {
            zzcez.zzb(listenableFutureZza, "persistFlags");
        } else {
            zzcez.zza(listenableFutureZza, "persistFlags", zzcew.zzh);
        }
    }
}
