package com.google.android.gms.internal.ads;

import java.util.Objects;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;
import java.util.concurrent.RejectedExecutionException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
abstract class zzhai extends zzhbc {
    private final Executor zza;
    final /* synthetic */ zzhaj zzb;

    zzhai(zzhaj zzhajVar, Executor executor) {
        Objects.requireNonNull(zzhajVar);
        this.zzb = zzhajVar;
        executor.getClass();
        this.zza = executor;
    }

    abstract void zzb(Object obj);

    @Override // com.google.android.gms.internal.ads.zzhbc
    final boolean zzd() {
        return this.zzb.isDone();
    }

    final void zze() {
        try {
            this.zza.execute(this);
        } catch (RejectedExecutionException e) {
            this.zzb.zzb(e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhbc
    final void zzf(Object obj) {
        this.zzb.zzD(null);
        zzb(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzhbc
    final void zzg(Throwable th) {
        zzhaj zzhajVar = this.zzb;
        zzhajVar.zzD(null);
        if (th instanceof ExecutionException) {
            zzhajVar.zzb(((ExecutionException) th).getCause());
        } else if (th instanceof CancellationException) {
            zzhajVar.cancel(false);
        } else {
            zzhajVar.zzb(th);
        }
    }
}
