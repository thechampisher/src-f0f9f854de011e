package com.google.android.gms.internal.ads;

import java.util.concurrent.Callable;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhbl extends zzhbh implements zzhbg {
    final ScheduledExecutorService zza;

    zzhbl(ScheduledExecutorService scheduledExecutorService) {
        super(scheduledExecutorService);
        scheduledExecutorService.getClass();
        this.zza = scheduledExecutorService;
    }

    @Override // com.google.android.gms.internal.ads.zzhbg, java.util.concurrent.ScheduledExecutorService
    /* JADX INFO: renamed from: zzd */
    public final zzhbe schedule(Runnable runnable, long j, TimeUnit timeUnit) {
        ScheduledExecutorService scheduledExecutorService = this.zza;
        zzhbu zzhbuVarZze = zzhbu.zze(runnable, null);
        return new zzhbj(zzhbuVarZze, scheduledExecutorService.schedule(zzhbuVarZze, j, timeUnit));
    }

    @Override // com.google.android.gms.internal.ads.zzhbg, java.util.concurrent.ScheduledExecutorService
    /* JADX INFO: renamed from: zze */
    public final zzhbe schedule(Callable callable, long j, TimeUnit timeUnit) {
        zzhbu zzhbuVar = new zzhbu(callable);
        return new zzhbj(zzhbuVar, this.zza.schedule(zzhbuVar, j, timeUnit));
    }

    @Override // com.google.android.gms.internal.ads.zzhbg, java.util.concurrent.ScheduledExecutorService
    /* JADX INFO: renamed from: zzf */
    public final zzhbe scheduleAtFixedRate(Runnable runnable, long j, long j2, TimeUnit timeUnit) {
        zzhbk zzhbkVar = new zzhbk(runnable);
        return new zzhbj(zzhbkVar, this.zza.scheduleAtFixedRate(zzhbkVar, j, j2, timeUnit));
    }

    @Override // com.google.android.gms.internal.ads.zzhbg, java.util.concurrent.ScheduledExecutorService
    /* JADX INFO: renamed from: zzg */
    public final zzhbe scheduleWithFixedDelay(Runnable runnable, long j, long j2, TimeUnit timeUnit) {
        zzhbk zzhbkVar = new zzhbk(runnable);
        return new zzhbj(zzhbkVar, this.zza.scheduleWithFixedDelay(zzhbkVar, j, j2, timeUnit));
    }
}
