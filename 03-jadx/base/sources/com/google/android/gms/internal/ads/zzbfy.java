package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbfy implements Runnable {
    final /* synthetic */ zzbgc zza;

    zzbfy(zzbgc zzbgcVar) {
        Objects.requireNonNull(zzbgcVar);
        this.zza = zzbgcVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zza.zzg();
    }
}
