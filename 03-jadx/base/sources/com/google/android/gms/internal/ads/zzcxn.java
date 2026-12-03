package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcxn {
    private final Executor zza;
    private final ScheduledExecutorService zzb;
    private final ListenableFuture zzc;
    private volatile boolean zzd = true;

    public zzcxn(Executor executor, ScheduledExecutorService scheduledExecutorService, ListenableFuture listenableFuture) {
        this.zza = executor;
        this.zzb = scheduledExecutorService;
        this.zzc = listenableFuture;
    }

    public final void zza(zzhas zzhasVar) {
        zzhav.zzr(this.zzc, new zzcxh(this, zzhasVar), this.zza);
    }

    public final boolean zzb() {
        return this.zzd;
    }

    final /* synthetic */ ListenableFuture zzc(zzhas zzhasVar, ListenableFuture listenableFuture, zzcwy zzcwyVar) {
        if (zzcwyVar != null) {
            zzhasVar.zzb(zzcwyVar);
        }
        return zzhav.zzi(listenableFuture, ((Long) zzbkj.zza.zze()).longValue(), TimeUnit.MILLISECONDS, this.zzb);
    }

    final /* synthetic */ void zzd() {
        this.zzd = false;
    }

    final /* synthetic */ void zze(List list, final zzhas zzhasVar) {
        if (list == null || list.isEmpty()) {
            this.zza.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcxm
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzhasVar.zza(new zzedi(3));
                }
            });
            return;
        }
        ListenableFuture listenableFutureZza = zzhav.zza(null);
        Iterator it = list.iterator();
        while (it.hasNext()) {
            final ListenableFuture listenableFuture = (ListenableFuture) it.next();
            zzhad zzhadVar = new zzhad() { // from class: com.google.android.gms.internal.ads.zzcxj
                @Override // com.google.android.gms.internal.ads.zzhad
                public final /* synthetic */ ListenableFuture zza(Object obj) {
                    zzhasVar.zza((Throwable) obj);
                    return zzhav.zza(null);
                }
            };
            Executor executor = this.zza;
            listenableFutureZza = zzhav.zzj(zzhav.zzh(listenableFutureZza, Throwable.class, zzhadVar, executor), new zzhad() { // from class: com.google.android.gms.internal.ads.zzcxk
                @Override // com.google.android.gms.internal.ads.zzhad
                public final /* synthetic */ ListenableFuture zza(Object obj) {
                    return this.zza.zzc(zzhasVar, listenableFuture, (zzcwy) obj);
                }
            }, executor);
        }
        zzhav.zzr(listenableFutureZza, new zzcxi(this, zzhasVar), this.zza);
    }

    final /* synthetic */ void zzf() {
        zzcew.zzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcxl
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzd();
            }
        });
    }
}
