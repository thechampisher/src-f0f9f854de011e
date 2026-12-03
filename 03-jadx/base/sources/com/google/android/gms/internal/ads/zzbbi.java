package com.google.android.gms.internal.ads;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbbi extends BroadcastReceiver {
    final /* synthetic */ zzbbj zza;

    zzbbi(zzbbj zzbbjVar) {
        Objects.requireNonNull(zzbbjVar);
        this.zza = zzbbjVar;
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        this.zza.zzd();
    }
}
