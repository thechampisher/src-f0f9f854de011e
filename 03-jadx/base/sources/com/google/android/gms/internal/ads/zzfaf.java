package com.google.android.gms.internal.ads;

import android.os.Bundle;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfaf implements zzfbp {
    private final Bundle zza;

    zzfaf(Bundle bundle) {
        this.zza = bundle;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return zzhav.zza(new zzfag(this.zza));
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 30;
    }
}
