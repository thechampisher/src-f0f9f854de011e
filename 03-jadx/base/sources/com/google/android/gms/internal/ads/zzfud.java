package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfud implements Runnable {
    final /* synthetic */ float zza;
    final /* synthetic */ zzfue zzb;

    zzfud(zzfue zzfueVar, float f) {
        this.zza = f;
        Objects.requireNonNull(zzfueVar);
        this.zzb = zzfueVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zzb.zza.zzg().zzf(this.zza);
    }
}
