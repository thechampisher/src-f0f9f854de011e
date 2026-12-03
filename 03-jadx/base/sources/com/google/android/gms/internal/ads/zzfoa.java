package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Collections;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfoa {
    public static final zzfog zza(ListenableFuture listenableFuture, Object obj, zzfoh zzfohVar) {
        return new zzfog(zzfohVar, obj, null, zzfoh.zza, Collections.EMPTY_LIST, listenableFuture, null);
    }

    public static final zzfog zzb(Callable callable, Object obj, zzfoh zzfohVar) {
        return zzc(callable, zzfohVar.zze(), obj, zzfohVar);
    }

    public static final zzfog zzc(Callable callable, zzhbf zzhbfVar, Object obj, zzfoh zzfohVar) {
        return new zzfog(zzfohVar, obj, null, zzfoh.zza, Collections.EMPTY_LIST, zzhbfVar.submit(callable), null);
    }

    public static final zzfog zzd(final zzfnv zzfnvVar, zzhbf zzhbfVar, Object obj, zzfoh zzfohVar) {
        return zzc(new Callable() { // from class: com.google.android.gms.internal.ads.zzfnz
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() throws Exception {
                zzfnvVar.zza();
                return null;
            }
        }, zzhbfVar, obj, zzfohVar);
    }
}
