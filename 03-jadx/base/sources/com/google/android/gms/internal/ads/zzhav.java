package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;
import java.util.concurrent.Future;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhav extends zzhax {
    public static ListenableFuture zza(Object obj) {
        return obj == null ? zzhaz.zza : new zzhaz(obj);
    }

    public static ListenableFuture zzb() {
        return zzhaz.zza;
    }

    public static ListenableFuture zzd(Callable callable, Executor executor) {
        zzhbu zzhbuVar = new zzhbu(callable);
        executor.execute(zzhbuVar);
        return zzhbuVar;
    }

    public static ListenableFuture zze(Runnable runnable, Executor executor) {
        zzhbu zzhbuVarZze = zzhbu.zze(runnable, null);
        executor.execute(zzhbuVarZze);
        return zzhbuVarZze;
    }

    public static ListenableFuture zzf(zzhac zzhacVar, Executor executor) {
        zzhbu zzhbuVar = new zzhbu(zzhacVar);
        executor.execute(zzhbuVar);
        return zzhbuVar;
    }

    public static ListenableFuture zzg(ListenableFuture listenableFuture, Class cls, zzgsa zzgsaVar, Executor executor) {
        int i = zzgzn.zzd;
        zzgzm zzgzmVar = new zzgzm(listenableFuture, cls, zzgsaVar);
        listenableFuture.addListener(zzgzmVar, zzhbm.zzd(executor, zzgzmVar));
        return zzgzmVar;
    }

    public static ListenableFuture zzh(ListenableFuture listenableFuture, Class cls, zzhad zzhadVar, Executor executor) {
        int i = zzgzn.zzd;
        zzgzl zzgzlVar = new zzgzl(listenableFuture, cls, zzhadVar);
        listenableFuture.addListener(zzgzlVar, zzhbm.zzd(executor, zzgzlVar));
        return zzgzlVar;
    }

    public static ListenableFuture zzi(ListenableFuture listenableFuture, long j, TimeUnit timeUnit, ScheduledExecutorService scheduledExecutorService) {
        return listenableFuture.isDone() ? listenableFuture : zzhbr.zze(listenableFuture, j, timeUnit, scheduledExecutorService);
    }

    public static ListenableFuture zzj(ListenableFuture listenableFuture, zzhad zzhadVar, Executor executor) {
        int i = zzgzu.zzc;
        zzgzs zzgzsVar = new zzgzs(listenableFuture, zzhadVar);
        listenableFuture.addListener(zzgzsVar, zzhbm.zzd(executor, zzgzsVar));
        return zzgzsVar;
    }

    public static ListenableFuture zzk(ListenableFuture listenableFuture, zzgsa zzgsaVar, Executor executor) {
        int i = zzgzu.zzc;
        zzgzt zzgztVar = new zzgzt(listenableFuture, zzgsaVar);
        listenableFuture.addListener(zzgztVar, zzhbm.zzd(executor, zzgztVar));
        return zzgztVar;
    }

    @SafeVarargs
    public static ListenableFuture zzl(ListenableFuture... listenableFutureArr) {
        return new zzhae(zzgvm.zzr(listenableFutureArr), true);
    }

    public static ListenableFuture zzm(Iterable iterable) {
        return new zzhae(zzgvm.zzp(iterable), true);
    }

    public static zzhau zzn(Iterable iterable) {
        return new zzhau(false, zzgvm.zzp(iterable), null);
    }

    @SafeVarargs
    public static zzhau zzo(ListenableFuture... listenableFutureArr) {
        return new zzhau(true, zzgvm.zzr(listenableFutureArr), null);
    }

    public static zzhau zzp(Iterable iterable) {
        return new zzhau(true, zzgvm.zzp(iterable), null);
    }

    @SafeVarargs
    public static ListenableFuture zzq(ListenableFuture... listenableFutureArr) {
        return new zzhae(zzgvm.zzr(listenableFutureArr), false);
    }

    public static Object zzs(Future future) throws ExecutionException {
        if (future.isDone()) {
            return zzhbw.zza(future);
        }
        throw new IllegalStateException(zzgta.zzd("Future was expected to be done: %s", future));
    }

    public static Object zzt(Future future) {
        try {
            return zzhbw.zza(future);
        } catch (ExecutionException e) {
            if (e.getCause() instanceof Error) {
                throw new zzhal((Error) e.getCause());
            }
            throw new zzhbv(e.getCause());
        }
    }

    public static ListenableFuture zzc(Throwable th) {
        th.getClass();
        return new zzhay(th);
    }

    public static void zzr(ListenableFuture listenableFuture, zzhas zzhasVar, Executor executor) {
        zzhasVar.getClass();
        listenableFuture.addListener(new zzhat(listenableFuture, zzhasVar), executor);
    }
}
