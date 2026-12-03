package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzabu extends Executor {
    static zzabu zzb(Executor executor, zzds zzdsVar) {
        return new zzabt(executor, zzdsVar);
    }

    void zza();
}
