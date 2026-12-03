package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzth implements zzro {
    final /* synthetic */ zzti zza;

    /* synthetic */ zzth(zzti zztiVar, byte[] bArr) {
        Objects.requireNonNull(zztiVar);
        this.zza = zztiVar;
    }

    @Override // com.google.android.gms.internal.ads.zzro
    public final void zza(Exception exc) {
        zzef.zzf("MediaCodecAudioRenderer", "Audio sink error", exc);
        this.zza.zzaz().zzi(exc);
    }
}
