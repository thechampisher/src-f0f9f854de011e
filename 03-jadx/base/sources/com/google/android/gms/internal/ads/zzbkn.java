package com.google.android.gms.internal.ads;

import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbkn {
    private static final AtomicReference zza = new AtomicReference();
    private static final AtomicReference zzb = new AtomicReference();

    static {
        new AtomicBoolean();
    }

    static zzbkl zza() {
        return (zzbkl) zza.get();
    }

    static zzbkm zzb() {
        return (zzbkm) zzb.get();
    }

    public static void zzc(zzbkl zzbklVar) {
        zza.set(zzbklVar);
    }
}
