package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzens {
    private final Executor zza;
    private final ScheduledExecutorService zzb;
    private final zzcxb zzc;
    private final zzeoi zzd;
    private final zzfrb zze;
    private final zzhbo zzf = zzhbo.zze();
    private final AtomicBoolean zzg = new AtomicBoolean();
    private zzent zzh;
    private zzfjv zzi;

    zzens(Executor executor, ScheduledExecutorService scheduledExecutorService, zzcxb zzcxbVar, zzeoi zzeoiVar, zzfrb zzfrbVar) {
        this.zza = executor;
        this.zzb = scheduledExecutorService;
        this.zzc = zzcxbVar;
        this.zzd = zzeoiVar;
        this.zze = zzfrbVar;
    }

    private final synchronized ListenableFuture zzd(zzfjk zzfjkVar) {
        Iterator it = zzfjkVar.zza.iterator();
        while (it.hasNext()) {
            zzekx zzekxVarZza = this.zzc.zza(zzfjkVar.zzb, (String) it.next());
            if (zzekxVarZza != null && zzekxVarZza.zza(this.zzi, zzfjkVar)) {
                return zzhav.zzi(zzekxVarZza.zzb(this.zzi, zzfjkVar), zzfjkVar.zzR, TimeUnit.MILLISECONDS, this.zzb);
            }
        }
        return zzhav.zzc(new zzedi(3));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zze, reason: merged with bridge method [inline-methods] */
    public final void zzb(zzfjk zzfjkVar) {
        ListenableFuture listenableFutureZzd = zzd(zzfjkVar);
        this.zzd.zze(this.zzi, zzfjkVar, listenableFutureZzd, this.zze);
        zzhav.zzr(listenableFutureZzd, new zzenr(this, zzfjkVar), this.zza);
    }

    public final synchronized ListenableFuture zza(zzfjv zzfjvVar) {
        if (!this.zzg.getAndSet(true)) {
            List list = zzfjvVar.zzb.zza;
            if (list.isEmpty()) {
                this.zzf.zzb(new zzeom(3, zzeop.zzb(zzfjvVar)));
            } else {
                this.zzi = zzfjvVar;
                zzeoi zzeoiVar = this.zzd;
                this.zzh = new zzent(zzfjvVar, zzeoiVar, this.zzf);
                zzeoiVar.zzc(list);
                zzfjk zzfjkVarZza = this.zzh.zza();
                while (zzfjkVarZza != null) {
                    zzb(zzfjkVarZza);
                    zzfjkVarZza = this.zzh.zza();
                }
            }
        }
        return this.zzf;
    }

    final /* synthetic */ zzent zzc() {
        return this.zzh;
    }
}
