package com.google.android.gms.internal.ads;

import android.content.Context;
import androidx.core.content.ContextCompat;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzetf implements zzfbp {
    private final Context zza;

    zzetf(Context context) {
        this.zza = context;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return zzhav.zza(new zzetg(ContextCompat.checkSelfPermission(this.zza, "com.google.android.gms.permission.AD_ID") == 0));
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 2;
    }
}
