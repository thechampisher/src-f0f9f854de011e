package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbaz implements Runnable {
    final /* synthetic */ zzbbc zza;

    zzbaz(zzbbc zzbbcVar) {
        Objects.requireNonNull(zzbbcVar);
        this.zza = zzbbcVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zza.zzr();
    }
}
