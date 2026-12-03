package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.TimeoutException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzett implements zzhad {
    static final /* synthetic */ zzett zza = new zzett();

    private /* synthetic */ zzett() {
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final /* synthetic */ ListenableFuture zza(Object obj) {
        return ((Throwable) obj) instanceof TimeoutException ? zzhav.zza(new zzetw(Integer.toString(17))) : zzhav.zza(new zzetw(null));
    }
}
