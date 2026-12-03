package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfam implements zzfbp {
    private final String zza;

    zzfam(String str) {
        this.zza = str;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return zzhav.zza(new zzfan(this.zza));
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 31;
    }
}
