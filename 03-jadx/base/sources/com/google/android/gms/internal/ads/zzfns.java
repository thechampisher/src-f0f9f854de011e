package com.google.android.gms.internal.ads;

import java.util.Objects;
import java.util.concurrent.ScheduledFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfns {
    final Runnable zza;
    final long zzb;
    ScheduledFuture zzc;
    final /* synthetic */ zzfnt zzd;

    zzfns(zzfnt zzfntVar, Runnable runnable, long j) {
        Objects.requireNonNull(zzfntVar);
        this.zzd = zzfntVar;
        this.zza = runnable;
        this.zzb = j;
    }
}
