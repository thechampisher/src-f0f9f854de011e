package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfei implements zzfbp {
    private final zzhbf zza;

    public zzfei(zzhbf zzhbfVar) {
        this.zza = zzhbfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return this.zza.submit(zzfeh.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 51;
    }
}
