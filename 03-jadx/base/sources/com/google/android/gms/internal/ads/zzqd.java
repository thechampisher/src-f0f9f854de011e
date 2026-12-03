package com.google.android.gms.internal.ads;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzqd extends BroadcastReceiver {
    final /* synthetic */ zzqf zza;

    /* synthetic */ zzqd(zzqf zzqfVar, byte[] bArr) {
        Objects.requireNonNull(zzqfVar);
        this.zza = zzqfVar;
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        if (isInitialStickyBroadcast()) {
            return;
        }
        zzqf zzqfVar = this.zza;
        zzqfVar.zzf(zzqa.zzb(context, intent, zzqfVar.zzj(), zzqfVar.zzh()));
    }
}
