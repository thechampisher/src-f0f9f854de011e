package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgzl extends zzgzn {
    zzgzl(ListenableFuture listenableFuture, Class cls, zzhad zzhadVar) {
        super(listenableFuture, cls, zzhadVar);
    }

    @Override // com.google.android.gms.internal.ads.zzgzn
    final /* synthetic */ void zze(Object obj) {
        zzk((ListenableFuture) obj);
    }

    @Override // com.google.android.gms.internal.ads.zzgzn
    final /* bridge */ /* synthetic */ Object zzf(Object obj, Throwable th) throws Exception {
        zzhad zzhadVar = (zzhad) obj;
        ListenableFuture listenableFutureZza = zzhadVar.zza(th);
        zzgsj.zzl(listenableFutureZza, "AsyncFunction.apply returned null instead of a Future. Did you mean to return immediateFuture(null)? %s", zzhadVar);
        return listenableFutureZza;
    }
}
