package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzhan extends zzhaw {
    zzhan() {
    }

    public static zzhan zzw(ListenableFuture listenableFuture) {
        return listenableFuture instanceof zzhan ? (zzhan) listenableFuture : new zzhao(listenableFuture);
    }
}
