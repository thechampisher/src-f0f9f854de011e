package com.google.android.gms.internal.ads;

import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhjp implements zzhjr {
    private final AtomicBoolean zza = new AtomicBoolean(false);

    zzhjp(boolean z) {
    }

    @Override // com.google.android.gms.internal.ads.zzhjr
    public final boolean zza() {
        return this.zza.get();
    }
}
