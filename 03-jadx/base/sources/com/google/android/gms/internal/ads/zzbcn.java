package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbcn implements Runnable {
    final /* synthetic */ zzbco zza;

    zzbcn(zzbco zzbcoVar) {
        Objects.requireNonNull(zzbcoVar);
        this.zza = zzbcoVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zza.zzb();
    }
}
