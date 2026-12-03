package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfsw implements Runnable {
    final /* synthetic */ zzftc zza;

    zzfsw(zzftc zzftcVar) {
        Objects.requireNonNull(zzftcVar);
        this.zza = zzftcVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zza.zzH();
    }
}
