package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzarz implements Runnable {
    final /* synthetic */ zzaso zza;
    final /* synthetic */ zzasa zzb;

    zzarz(zzasa zzasaVar, zzaso zzasoVar) {
        this.zza = zzasoVar;
        Objects.requireNonNull(zzasaVar);
        this.zzb = zzasaVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.zzb.zzb().put(this.zza);
        } catch (InterruptedException unused) {
            Thread.currentThread().interrupt();
        }
    }
}
