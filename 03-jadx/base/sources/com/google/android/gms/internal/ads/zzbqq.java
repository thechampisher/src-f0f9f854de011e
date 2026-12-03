package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbqq implements Runnable {
    final /* synthetic */ zzbqt zza;

    zzbqq(zzbqt zzbqtVar) {
        Objects.requireNonNull(zzbqtVar);
        this.zza = zzbqtVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zza.zzb();
    }
}
