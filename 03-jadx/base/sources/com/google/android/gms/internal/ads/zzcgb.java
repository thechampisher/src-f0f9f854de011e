package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcgb implements Runnable {
    final /* synthetic */ zzcgg zza;

    zzcgb(zzcgg zzcggVar) {
        Objects.requireNonNull(zzcggVar);
        this.zza = zzcggVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zza.zzI("surfaceDestroyed", new String[0]);
    }
}
