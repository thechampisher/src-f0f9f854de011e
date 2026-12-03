package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgzt extends zzgzu {
    zzgzt(ListenableFuture listenableFuture, zzgsa zzgsaVar) {
        super(listenableFuture, zzgsaVar);
    }

    @Override // com.google.android.gms.internal.ads.zzgzu
    final void zze(Object obj) {
        zza(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzgzu
    final /* synthetic */ Object zzf(Object obj, Object obj2) throws Exception {
        return ((zzgsa) obj).apply(obj2);
    }
}
