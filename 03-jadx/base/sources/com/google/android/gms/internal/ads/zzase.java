package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzase implements Runnable {
    private final zzaso zza;
    private final zzasu zzb;
    private final Runnable zzc;

    public zzase(zzaso zzasoVar, zzasu zzasuVar, Runnable runnable) {
        this.zza = zzasoVar;
        this.zzb = zzasuVar;
        this.zzc = runnable;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzaso zzasoVar = this.zza;
        zzasoVar.zzl();
        zzasu zzasuVar = this.zzb;
        if (zzasuVar.zzc()) {
            zzasoVar.zzs(zzasuVar.zza);
        } else {
            zzasoVar.zzt(zzasuVar.zzc);
        }
        if (zzasuVar.zzd) {
            zzasoVar.zzc("intermediate-response");
        } else {
            zzasoVar.zzd("done");
        }
        Runnable runnable = this.zzc;
        if (runnable != null) {
            runnable.run();
        }
    }
}
