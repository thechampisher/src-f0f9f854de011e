package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcez {
    public static void zza(ListenableFuture listenableFuture, String str, Executor executor) {
        zzhav.zzr(listenableFuture, new zzcex(str), executor);
    }

    public static void zzb(ListenableFuture listenableFuture, String str) {
        zzhav.zzr(listenableFuture, new zzcey(str), zzcew.zzh);
    }
}
