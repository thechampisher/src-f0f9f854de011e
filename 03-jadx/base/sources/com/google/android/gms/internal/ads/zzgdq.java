package com.google.android.gms.internal.ads;

import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgdq implements zzgdl {
    private final ScheduledExecutorService zza = Executors.newSingleThreadScheduledExecutor();

    zzgdq() {
    }

    @Override // com.google.android.gms.internal.ads.zzgdl
    public final void zza(Runnable runnable, long j) {
        this.zza.schedule(runnable, j, TimeUnit.MILLISECONDS);
    }

    @Override // com.google.android.gms.internal.ads.zzgdl
    public final void zzb() {
    }
}
