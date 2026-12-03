package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhbm {
    public static Executor zza() {
        return zzhak.INSTANCE;
    }

    public static zzhbf zzb(ExecutorService executorService) {
        if (executorService instanceof zzhbf) {
            return (zzhbf) executorService;
        }
        return executorService instanceof ScheduledExecutorService ? new zzhbl((ScheduledExecutorService) executorService) : new zzhbh(executorService);
    }

    public static zzhbg zzc(ScheduledExecutorService scheduledExecutorService) {
        return new zzhbl(scheduledExecutorService);
    }

    static Executor zzd(final Executor executor, final zzgzo zzgzoVar) {
        executor.getClass();
        return executor == zzhak.INSTANCE ? executor : new Executor() { // from class: com.google.android.gms.internal.ads.zzhbi
            @Override // java.util.concurrent.Executor
            public final /* synthetic */ void execute(Runnable runnable) {
                zzhbm.zzf(executor, zzgzoVar, runnable);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void zzf(Executor executor, zzgzo zzgzoVar, Runnable runnable) {
        try {
            executor.execute(runnable);
        } catch (RejectedExecutionException e) {
            zzgzoVar.zzb(e);
        }
    }
}
