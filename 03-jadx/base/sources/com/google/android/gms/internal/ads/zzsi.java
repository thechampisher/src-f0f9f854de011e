package com.google.android.gms.internal.ads;

import android.media.AudioTrack;
import android.media.AudioTrack$StreamEventCallback;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzsi extends AudioTrack$StreamEventCallback {
    final /* synthetic */ zzsk zza;

    zzsi(zzsk zzskVar) {
        Objects.requireNonNull(zzskVar);
        this.zza = zzskVar;
    }

    public final void onDataRequest(AudioTrack audioTrack, int i) {
        zzee zzeeVarZzs = this.zza.zza.zzs();
        zzeeVarZzs.zzd(-1, zzsh.zza);
        zzeeVarZzs.zze();
    }

    public final void onPresentationEnded(AudioTrack audioTrack) {
        zzee zzeeVarZzs = this.zza.zza.zzs();
        zzeeVarZzs.zzd(-1, zzsf.zza);
        zzeeVarZzs.zze();
    }

    public final void onTearDown(AudioTrack audioTrack) {
        zzee zzeeVarZzs = this.zza.zza.zzs();
        zzeeVarZzs.zzd(-1, zzsg.zza);
        zzeeVarZzs.zze();
    }
}
