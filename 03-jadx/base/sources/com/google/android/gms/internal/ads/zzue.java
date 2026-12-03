package com.google.android.gms.internal.ads;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzue extends Handler {
    final /* synthetic */ zzug zza;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzue(zzug zzugVar, Looper looper) {
        super(looper);
        Objects.requireNonNull(zzugVar);
        this.zza = zzugVar;
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        this.zza.zzh(message);
    }
}
