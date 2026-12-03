package com.google.android.gms.internal.ads;

import android.os.Handler;
import android.os.Looper;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.concurrent.PriorityBlockingQueue;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzasr {
    private final AtomicInteger zza;
    private final Set zzb;
    private final PriorityBlockingQueue zzc;
    private final PriorityBlockingQueue zzd;
    private final zzary zze;
    private final zzash zzf;
    private final zzasi[] zzg;
    private zzasa zzh;
    private final List zzi;
    private final List zzj;
    private final zzasf zzk;

    public zzasr(zzary zzaryVar, zzash zzashVar, int i) {
        zzasf zzasfVar = new zzasf(new Handler(Looper.getMainLooper()));
        this.zza = new AtomicInteger();
        this.zzb = new HashSet();
        this.zzc = new PriorityBlockingQueue();
        this.zzd = new PriorityBlockingQueue();
        this.zzi = new ArrayList();
        this.zzj = new ArrayList();
        this.zze = zzaryVar;
        this.zzf = zzashVar;
        this.zzg = new zzasi[4];
        this.zzk = zzasfVar;
    }

    public final void zza() {
        zzasa zzasaVar = this.zzh;
        if (zzasaVar != null) {
            zzasaVar.zza();
        }
        zzasi[] zzasiVarArr = this.zzg;
        for (int i = 0; i < 4; i++) {
            zzasi zzasiVar = zzasiVarArr[i];
            if (zzasiVar != null) {
                zzasiVar.zza();
            }
        }
        PriorityBlockingQueue priorityBlockingQueue = this.zzc;
        PriorityBlockingQueue priorityBlockingQueue2 = this.zzd;
        zzary zzaryVar = this.zze;
        zzasf zzasfVar = this.zzk;
        zzasa zzasaVar2 = new zzasa(priorityBlockingQueue, priorityBlockingQueue2, zzaryVar, zzasfVar);
        this.zzh = zzasaVar2;
        zzasaVar2.start();
        for (int i2 = 0; i2 < 4; i2++) {
            zzasi zzasiVar2 = new zzasi(priorityBlockingQueue2, this.zzf, zzaryVar, zzasfVar);
            zzasiVarArr[i2] = zzasiVar2;
            zzasiVar2.start();
        }
    }

    public final zzaso zzb(zzaso zzasoVar) {
        zzasoVar.zzf(this);
        Set set = this.zzb;
        synchronized (set) {
            set.add(zzasoVar);
        }
        zzasoVar.zzg(this.zza.incrementAndGet());
        zzasoVar.zzc("add-to-queue");
        zzd(zzasoVar, 0);
        this.zzc.add(zzasoVar);
        return zzasoVar;
    }

    final void zzc(zzaso zzasoVar) {
        Set set = this.zzb;
        synchronized (set) {
            set.remove(zzasoVar);
        }
        List list = this.zzi;
        synchronized (list) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                ((zzasq) it.next()).zza();
            }
        }
        zzd(zzasoVar, 5);
    }

    final void zzd(zzaso zzasoVar, int i) {
        List list = this.zzj;
        synchronized (list) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                ((zzasp) it.next()).zza();
            }
        }
    }
}
