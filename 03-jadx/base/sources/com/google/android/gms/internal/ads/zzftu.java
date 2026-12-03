package com.google.android.gms.internal.ads;

import java.util.Objects;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzftu extends TimerTask {
    final /* synthetic */ zzftw zza;
    final /* synthetic */ Timer zzb;
    final /* synthetic */ zzftx zzc;

    zzftu(zzftx zzftxVar, zzftw zzftwVar, Timer timer) {
        this.zza = zzftwVar;
        this.zzb = timer;
        Objects.requireNonNull(zzftxVar);
        this.zzc = zzftxVar;
    }

    @Override // java.util.TimerTask, java.lang.Runnable
    public final void run() {
        this.zzc.zze();
        this.zza.zza(true);
        this.zzb.cancel();
    }
}
