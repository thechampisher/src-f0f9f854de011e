package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Map;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzghg implements zzgia {
    private final Map zza;
    private final zzaww zzb;
    private final zzgpf zzc;
    private final long zzd;

    zzghg(zzaww zzawwVar, Map map, zzgcf zzgcfVar, zzgph zzgphVar) {
        this.zza = map;
        this.zzb = zzawwVar;
        this.zzc = zzgphVar.zza(112);
        this.zzd = zzgcfVar.zzl();
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() throws Exception {
        zza();
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final Void zza() throws Exception {
        zzaxw zzaxwVar;
        try {
            try {
                this.zzc.zza();
                ListenableFuture listenableFuture = (ListenableFuture) this.zza.get("gs");
                if (listenableFuture != null && (zzaxwVar = (zzaxw) listenableFuture.get(this.zzd, TimeUnit.MILLISECONDS)) != null) {
                    zzaww zzawwVar = this.zzb;
                    synchronized (zzawwVar) {
                        zzawwVar.zzad(zzaxwVar.zzh());
                        zzawwVar.zzN(zzaxwVar.zzd());
                    }
                }
            } catch (Throwable th) {
                this.zzc.zzc();
                throw th;
            }
        } catch (ClassCastException | InterruptedException | ExecutionException | TimeoutException e) {
            this.zzc.zzb(e);
        }
        this.zzc.zzc();
        return null;
    }
}
