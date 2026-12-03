package com.google.android.gms.internal.ads;

import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeuj {
    private final AtomicBoolean zza = new AtomicBoolean(false);
    private zzeui zzb;

    public final void zza(boolean z) {
        this.zza.set(true);
    }

    public final boolean zzb() {
        return this.zza.get();
    }

    final void zzc(zzeui zzeuiVar) {
        this.zzb = zzeuiVar;
    }

    final zzeui zzd() {
        return this.zzb;
    }
}
