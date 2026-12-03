package com.google.android.gms.internal.ads;

import android.media.MediaPlayer;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcfn implements Runnable {
    final /* synthetic */ MediaPlayer zza;
    final /* synthetic */ zzcfw zzb;

    zzcfn(zzcfw zzcfwVar, MediaPlayer mediaPlayer) {
        this.zza = mediaPlayer;
        Objects.requireNonNull(zzcfwVar);
        this.zzb = zzcfwVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzcfw zzcfwVar = this.zzb;
        zzcfwVar.zzs(this.zza);
        if (zzcfwVar.zzt() != null) {
            zzcfwVar.zzt().zzb();
        }
    }
}
