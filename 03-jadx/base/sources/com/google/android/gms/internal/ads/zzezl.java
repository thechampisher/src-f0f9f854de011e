package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzezl implements zzfbp {
    private final zzfjj zza;

    zzezl(zzfjj zzfjjVar) {
        this.zza = zzfjjVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return zzhav.zza(new zzezm(this.zza));
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 25;
    }
}
