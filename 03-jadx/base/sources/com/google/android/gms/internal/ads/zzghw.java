package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Build;
import com.google.common.util.concurrent.ListenableFuture;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Map;
import java.util.concurrent.ExecutionException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzghw extends zzgib {
    private final Context zza;
    private final Map zzb;

    zzghw(zzaww zzawwVar, zzggx zzggxVar, Map map, Context context, zzgph zzgphVar) {
        super("tzRSHsK4qGvWhYybcqu0clV8H8bSyOtff0wwUusJISzDFPa88XnwaxMV/c9WMpiA", "dpDcULoWEoU7w/NE3IGh278ZUxnqZJwq9sHq+8etkKE=", zzawwVar, zzggxVar, zzgphVar.zza(120));
        this.zza = context;
        this.zzb = map;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        Long lValueOf = -1L;
        try {
            if (Build.VERSION.SDK_INT >= 30) {
                Long l = (Long) method.invoke("", this.zza);
                if (l == null) {
                    throw null;
                }
                lValueOf = l;
            } else {
                ListenableFuture listenableFuture = (ListenableFuture) this.zzb.get("gs");
                if (listenableFuture != null && listenableFuture.isDone()) {
                    lValueOf = Long.valueOf(((zzaxw) listenableFuture.get()).zze());
                }
            }
        } catch (InterruptedException | ExecutionException unused) {
        }
        synchronized (zzawwVar) {
            zzawwVar.zzR(lValueOf.longValue());
        }
    }
}
