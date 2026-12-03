package com.google.android.gms.internal.ads;

import java.util.concurrent.Callable;
import java.util.concurrent.Executors;
import java.util.concurrent.RunnableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhbu extends zzham implements RunnableFuture {
    private volatile zzhbc zza;

    zzhbu(zzhac zzhacVar) {
        this.zza = new zzhbs(this, zzhacVar);
    }

    static zzhbu zze(Runnable runnable, Object obj) {
        return new zzhbu(Executors.callable(runnable, obj));
    }

    @Override // java.util.concurrent.RunnableFuture, java.lang.Runnable
    public final void run() {
        zzhbc zzhbcVar = this.zza;
        if (zzhbcVar != null) {
            zzhbcVar.run();
        }
        this.zza = null;
    }

    @Override // com.google.android.gms.internal.ads.zzgzo
    protected final void zzc() {
        zzhbc zzhbcVar;
        if (zzj() && (zzhbcVar = this.zza) != null) {
            zzhbcVar.zzh();
        }
        this.zza = null;
    }

    @Override // com.google.android.gms.internal.ads.zzgzo
    protected final String zzd() {
        zzhbc zzhbcVar = this.zza;
        if (zzhbcVar == null) {
            return super.zzd();
        }
        String string = zzhbcVar.toString();
        StringBuilder sb = new StringBuilder(string.length() + 7);
        sb.append("task=[");
        sb.append(string);
        sb.append("]");
        return sb.toString();
    }

    zzhbu(Callable callable) {
        this.zza = new zzhbt(this, callable);
    }
}
