package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzetm implements zzfbp {
    private final Clock zza;
    private final zzfkd zzb;
    private final long zzc;

    zzetm(Clock clock, zzfkd zzfkdVar, long j) {
        this.zza = clock;
        this.zzb = zzfkdVar;
        this.zzc = j;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return zzhav.zza(new zzetn(this.zzb, this.zza.currentTimeMillis(), this.zzc));
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 4;
    }
}
