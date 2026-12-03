package com.google.android.gms.internal.ads;

import java.util.concurrent.ExecutionException;
import java.util.concurrent.Future;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhat implements Runnable {
    final Future zza;
    final zzhas zzb;

    zzhat(Future future, zzhas zzhasVar) {
        this.zza = future;
        this.zzb = zzhasVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.lang.Runnable
    public final void run() {
        Throwable thZza;
        Future future = this.zza;
        if ((future instanceof zzhbx) && (thZza = zzhby.zza((zzhbx) future)) != null) {
            this.zzb.zza(thZza);
            return;
        }
        try {
            this.zzb.zzb(zzhav.zzs(future));
        } catch (ExecutionException e) {
            this.zzb.zza(e.getCause());
        } catch (Throwable th) {
            this.zzb.zza(th);
        }
    }

    public final String toString() {
        zzgsf zzgsfVarZzb = zzgsg.zzb(this);
        zzgsfVarZzb.zza(this.zzb);
        return zzgsfVarZzb.toString();
    }
}
