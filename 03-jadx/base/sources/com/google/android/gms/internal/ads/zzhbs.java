package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhbs extends zzhbc {
    final /* synthetic */ zzhbu zza;
    private final zzhac zzb;

    zzhbs(zzhbu zzhbuVar, zzhac zzhacVar) {
        Objects.requireNonNull(zzhbuVar);
        this.zza = zzhbuVar;
        this.zzb = zzhacVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhbc
    final /* bridge */ /* synthetic */ Object zza() throws Exception {
        zzhac zzhacVar = this.zzb;
        ListenableFuture listenableFutureZza = zzhacVar.zza();
        zzgsj.zzl(listenableFutureZza, "AsyncCallable.call returned null instead of a Future. Did you mean to return immediateFuture(null)? %s", zzhacVar);
        return listenableFutureZza;
    }

    @Override // com.google.android.gms.internal.ads.zzhbc
    final String zzc() {
        return this.zzb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhbc
    final boolean zzd() {
        return this.zza.isDone();
    }

    @Override // com.google.android.gms.internal.ads.zzhbc
    final /* synthetic */ void zzf(Object obj) {
        this.zza.zzk((ListenableFuture) obj);
    }

    @Override // com.google.android.gms.internal.ads.zzhbc
    final void zzg(Throwable th) {
        this.zza.zzb(th);
    }
}
