package com.google.android.gms.internal.ads;

import android.media.AudioTrack$StreamEventCallback;
import android.os.Handler;
import java.util.Objects;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzsk {
    final /* synthetic */ zzsl zza;
    private final Handler zzb;
    private final AudioTrack$StreamEventCallback zzc;

    /* synthetic */ zzsk(zzsl zzslVar, byte[] bArr) {
        Objects.requireNonNull(zzslVar);
        this.zza = zzslVar;
        final Handler handlerZzc = zzfk.zzc(null);
        this.zzb = handlerZzc;
        zzsi zzsiVar = new zzsi(this);
        this.zzc = zzsiVar;
        Objects.requireNonNull(handlerZzc);
        zzslVar.zzr().registerStreamEventCallback(new Executor() { // from class: com.google.android.gms.internal.ads.zzsj
            @Override // java.util.concurrent.Executor
            public final /* synthetic */ void execute(Runnable runnable) {
                handlerZzc.post(runnable);
            }
        }, zzsiVar);
    }

    final /* synthetic */ void zza() {
        this.zza.zzr().unregisterStreamEventCallback(this.zzc);
        this.zzb.removeCallbacksAndMessages(null);
    }
}
