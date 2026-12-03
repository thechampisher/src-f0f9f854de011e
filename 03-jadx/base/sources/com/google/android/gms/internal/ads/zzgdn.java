package com.google.android.gms.internal.ads;

import java.util.Iterator;
import java.util.PriorityQueue;
import java.util.Queue;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgdn implements zzgdl {
    private final Executor zza;
    private final Queue zzb = new PriorityQueue();

    public zzgdn(Executor executor, zzgbo zzgboVar) {
        this.zza = executor;
    }

    @Override // com.google.android.gms.internal.ads.zzgdl
    public final void zza(Runnable runnable, long j) {
        if (j <= 0) {
            this.zza.execute(runnable);
            return;
        }
        zzgdp zzgdpVar = new zzgdp(runnable, System.currentTimeMillis() + j);
        Queue queue = this.zzb;
        synchronized (queue) {
            queue.add(zzgdpVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgdl
    public final void zzb() {
        Queue queue = this.zzb;
        synchronized (queue) {
            if (queue.isEmpty()) {
                return;
            }
            PriorityQueue priorityQueue = new PriorityQueue();
            long jCurrentTimeMillis = System.currentTimeMillis();
            for (zzgdp zzgdpVar = (zzgdp) queue.peek(); zzgdpVar != null && zzgdpVar.zzb <= jCurrentTimeMillis; zzgdpVar = (zzgdp) queue.peek()) {
                priorityQueue.add(zzgdpVar);
            }
            Iterator it = priorityQueue.iterator();
            while (it.hasNext()) {
                try {
                    this.zza.execute(((zzgdp) it.next()).zza);
                } catch (RuntimeException unused) {
                }
            }
        }
    }
}
