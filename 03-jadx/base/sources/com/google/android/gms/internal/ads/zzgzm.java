package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgzm extends zzgzn {
    zzgzm(ListenableFuture listenableFuture, Class cls, zzgsa zzgsaVar) {
        super(listenableFuture, cls, zzgsaVar);
    }

    @Override // com.google.android.gms.internal.ads.zzgzn
    final void zze(Object obj) {
        zza(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzgzn
    final /* synthetic */ Object zzf(Object obj, Throwable th) throws Exception {
        return ((zzgsa) obj).apply(th);
    }
}
