package com.google.android.gms.internal.ads;

import android.net.TrafficStats;
import android.os.Process;
import android.os.SystemClock;
import java.util.concurrent.BlockingQueue;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzasi extends Thread {
    private final BlockingQueue zza;
    private final zzash zzb;
    private final zzary zzc;
    private volatile boolean zzd = false;
    private final zzasf zze;

    public zzasi(BlockingQueue blockingQueue, zzash zzashVar, zzary zzaryVar, zzasf zzasfVar) {
        this.zza = blockingQueue;
        this.zzb = zzashVar;
        this.zzc = zzaryVar;
        this.zze = zzasfVar;
    }

    private void zzb() throws InterruptedException {
        zzaso zzasoVar = (zzaso) this.zza.take();
        SystemClock.elapsedRealtime();
        zzasoVar.zze(3);
        try {
            try {
                try {
                    zzasoVar.zzc("network-queue-take");
                    zzasoVar.zzl();
                    TrafficStats.setThreadStatsTag(zzasoVar.zzb());
                    zzask zzaskVarZza = this.zzb.zza(zzasoVar);
                    zzasoVar.zzc("network-http-complete");
                    if (zzaskVarZza.zze && zzasoVar.zzq()) {
                        zzasoVar.zzd("not-modified");
                        zzasoVar.zzw();
                    } else {
                        zzasu zzasuVarZzr = zzasoVar.zzr(zzaskVarZza);
                        zzasoVar.zzc("network-parse-complete");
                        zzarx zzarxVar = zzasuVarZzr.zzb;
                        if (zzarxVar != null) {
                            this.zzc.zzb(zzasoVar.zzi(), zzarxVar);
                            zzasoVar.zzc("network-cache-written");
                        }
                        zzasoVar.zzp();
                        this.zze.zza(zzasoVar, zzasuVarZzr, null);
                        zzasoVar.zzv(zzasuVarZzr);
                    }
                } catch (Exception e) {
                    zzata.zzd(e, "Unhandled exception %s", e.toString());
                    zzasx zzasxVar = new zzasx(e);
                    SystemClock.elapsedRealtime();
                    this.zze.zzb(zzasoVar, zzasxVar);
                    zzasoVar.zzw();
                }
            } catch (zzasx e2) {
                SystemClock.elapsedRealtime();
                this.zze.zzb(zzasoVar, e2);
                zzasoVar.zzw();
            }
        } finally {
            zzasoVar.zze(4);
        }
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        Process.setThreadPriority(10);
        while (true) {
            try {
                zzb();
            } catch (InterruptedException unused) {
                if (this.zzd) {
                    Thread.currentThread().interrupt();
                    return;
                }
                zzata.zzc("Ignoring spurious interrupt of NetworkDispatcher thread; use quit() to terminate it", new Object[0]);
            }
        }
    }

    public final void zza() {
        this.zzd = true;
        interrupt();
    }
}
