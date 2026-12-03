package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcfs implements Runnable {
    final /* synthetic */ zzcfw zza;

    zzcfs(zzcfw zzcfwVar) {
        Objects.requireNonNull(zzcfwVar);
        this.zza = zzcfwVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzcfw zzcfwVar = this.zza;
        if (zzcfwVar.zzt() != null) {
            zzcfwVar.zzt().zzd();
            zzcfwVar.zzt().zzh();
        }
    }
}
