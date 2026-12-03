package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfvo implements Runnable {
    final /* synthetic */ zzfvt zza;

    zzfvo(zzfvt zzfvtVar) {
        Objects.requireNonNull(zzfvtVar);
        this.zza = zzfvtVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zza.zzh().zzc();
    }
}
