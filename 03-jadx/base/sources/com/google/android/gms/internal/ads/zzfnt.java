package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfnt implements zzbep {
    private final ScheduledExecutorService zza;
    private final Executor zzb;
    private final Map zzc = new HashMap();
    private boolean zzd = false;

    zzfnt(ScheduledExecutorService scheduledExecutorService, Executor executor) {
        this.zza = scheduledExecutorService;
        this.zzb = executor;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzf, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzc() {
        Map map = this.zzc;
        ArrayList arrayList = new ArrayList(map.keySet());
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            ScheduledFuture scheduledFuture = (ScheduledFuture) arrayList.get(i);
            zzfns zzfnsVar = (zzfns) map.get(scheduledFuture);
            if (zzfnsVar != null && scheduledFuture != null && !scheduledFuture.isDone()) {
                scheduledFuture.cancel(false);
                map.remove(scheduledFuture);
                zzb(zzfnsVar.zza, Math.max(0L, zzfnsVar.zzb - com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis()), TimeUnit.MILLISECONDS);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbep
    public final void zza(boolean z) {
        if (z) {
            this.zzb.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfnr
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzc();
                }
            });
        }
    }

    public final synchronized void zzb(Runnable runnable, long j, TimeUnit timeUnit) {
        if (!this.zzd) {
            com.google.android.gms.ads.internal.zzt.zzg().zzb(this);
            this.zzd = true;
        }
        final zzfns zzfnsVar = new zzfns(this, runnable, com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis() + timeUnit.toMillis(j));
        zzfnsVar.zzc = this.zza.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfnq
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                zzfns zzfnsVar2;
                zzfns zzfnsVar3 = zzfnsVar;
                zzfnt zzfntVar = zzfnsVar3.zzd;
                synchronized (zzfntVar) {
                    ScheduledFuture scheduledFuture = zzfnsVar3.zzc;
                    zzfnsVar2 = scheduledFuture != null ? (zzfns) zzfntVar.zze().remove(scheduledFuture) : null;
                }
                if (zzfnsVar2 != null) {
                    zzfnsVar3.zzd.zzd().execute(zzfnsVar3.zza);
                }
            }
        }, j, timeUnit);
        this.zzc.put(zzfnsVar.zzc, zzfnsVar);
    }

    final /* synthetic */ Executor zzd() {
        return this.zzb;
    }

    final /* synthetic */ Map zze() {
        return this.zzc;
    }
}
