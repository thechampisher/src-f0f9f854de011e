package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzetv implements zzfbp {
    private final ListenableFuture zza;
    private final Executor zzb;
    private final ScheduledExecutorService zzc;

    zzetv(ListenableFuture listenableFuture, Executor executor, ScheduledExecutorService scheduledExecutorService) {
        this.zza = listenableFuture;
        this.zzb = executor;
        this.zzc = scheduledExecutorService;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        ListenableFuture listenableFuture = this.zza;
        zzetu zzetuVar = zzetu.zza;
        Executor executor = this.zzb;
        ListenableFuture listenableFutureZzj = zzhav.zzj(listenableFuture, zzetuVar, executor);
        zzbhm zzbhmVar = zzbhv.zznU;
        if (((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).intValue() > 0) {
            listenableFutureZzj = zzhav.zzi(listenableFutureZzj, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).intValue(), TimeUnit.MILLISECONDS, this.zzc);
        }
        return zzhav.zzh(listenableFutureZzj, Throwable.class, zzett.zza, executor);
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 6;
    }
}
