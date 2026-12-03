package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzchv implements Runnable {
    final /* synthetic */ zzchx zza;

    zzchv(zzchx zzchxVar) {
        Objects.requireNonNull(zzchxVar);
        this.zza = zzchxVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        com.google.android.gms.ads.internal.zzt.zzB().zzd(this.zza);
    }
}
