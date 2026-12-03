package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcea {
    public final ListenableFuture zza(Context context, int i) {
        zzcfb zzcfbVar = new zzcfb();
        com.google.android.gms.ads.internal.client.zzay.zza();
        if (com.google.android.gms.ads.internal.util.client.zzf.zzA(context)) {
            zzcew.zza.execute(new zzcdz(this, context, zzcfbVar));
        }
        return zzcfbVar;
    }
}
