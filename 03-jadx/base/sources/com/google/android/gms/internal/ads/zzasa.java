package com.google.android.gms.internal.ads;

import android.os.Process;
import java.util.concurrent.BlockingQueue;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzasa extends Thread {
    private static final boolean zza = zzata.zzb;
    private final BlockingQueue zzb;
    private final BlockingQueue zzc;
    private final zzary zzd;
    private volatile boolean zze = false;
    private final zzatb zzf;
    private final zzasf zzg;

    public zzasa(BlockingQueue blockingQueue, BlockingQueue blockingQueue2, zzary zzaryVar, zzasf zzasfVar) {
        this.zzb = blockingQueue;
        this.zzc = blockingQueue2;
        this.zzd = zzaryVar;
        this.zzg = zzasfVar;
        this.zzf = new zzatb(this, blockingQueue2, zzasfVar);
    }

    private void zzc() throws InterruptedException {
        zzaso zzasoVar = (zzaso) this.zzb.take();
        zzasoVar.zzc("cache-queue-take");
        zzasoVar.zze(1);
        try {
            zzasoVar.zzl();
            zzary zzaryVar = this.zzd;
            zzarx zzarxVarZza = zzaryVar.zza(zzasoVar.zzi());
            if (zzarxVarZza == null) {
                zzasoVar.zzc("cache-miss");
                if (!this.zzf.zzc(zzasoVar)) {
                    this.zzc.put(zzasoVar);
                }
            } else {
                long jCurrentTimeMillis = System.currentTimeMillis();
                if (zzarxVarZza.zza(jCurrentTimeMillis)) {
                    zzasoVar.zzc("cache-hit-expired");
                    zzasoVar.zzj(zzarxVarZza);
                    if (!this.zzf.zzc(zzasoVar)) {
                        this.zzc.put(zzasoVar);
                    }
                } else {
                    zzasoVar.zzc("cache-hit");
                    zzasu zzasuVarZzr = zzasoVar.zzr(new zzask(zzarxVarZza.zza, zzarxVarZza.zzg));
                    zzasoVar.zzc("cache-hit-parsed");
                    if (!zzasuVarZzr.zzc()) {
                        zzasoVar.zzc("cache-parsing-failed");
                        zzaryVar.zzd(zzasoVar.zzi(), true);
                        zzasoVar.zzj(null);
                        if (!this.zzf.zzc(zzasoVar)) {
                            this.zzc.put(zzasoVar);
                        }
                    } else if (zzarxVarZza.zzf < jCurrentTimeMillis) {
                        zzasoVar.zzc("cache-hit-refresh-needed");
                        zzasoVar.zzj(zzarxVarZza);
                        zzasuVarZzr.zzd = true;
                        if (this.zzf.zzc(zzasoVar)) {
                            this.zzg.zza(zzasoVar, zzasuVarZzr, null);
                        } else {
                            this.zzg.zza(zzasoVar, zzasuVarZzr, new zzarz(this, zzasoVar));
                        }
                    } else {
                        this.zzg.zza(zzasoVar, zzasuVarZzr, null);
                    }
                }
            }
        } finally {
            zzasoVar.zze(2);
        }
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        if (zza) {
            zzata.zza("start new dispatcher", new Object[0]);
        }
        Process.setThreadPriority(10);
        this.zzd.zzc();
        while (true) {
            try {
                zzc();
            } catch (InterruptedException unused) {
                if (this.zze) {
                    Thread.currentThread().interrupt();
                    return;
                }
                zzata.zzc("Ignoring spurious interrupt of CacheDispatcher thread; use quit() to terminate it", new Object[0]);
            }
        }
    }

    public final void zza() {
        this.zze = true;
        interrupt();
    }

    final /* synthetic */ BlockingQueue zzb() {
        return this.zzc;
    }
}
