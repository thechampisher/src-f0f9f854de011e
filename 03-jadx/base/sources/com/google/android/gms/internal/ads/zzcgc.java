package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcgc implements Runnable {
    final /* synthetic */ boolean zza;
    final /* synthetic */ zzcgg zzb;

    zzcgc(zzcgg zzcggVar, boolean z) {
        this.zza = z;
        Objects.requireNonNull(zzcggVar);
        this.zzb = zzcggVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zzb.zzI("windowVisibilityChanged", new String[]{"isVisible", String.valueOf(this.zza)});
    }
}
