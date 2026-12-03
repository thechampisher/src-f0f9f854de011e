package com.google.android.gms.internal.ads;

import android.media.MediaCodec;
import android.os.Bundle;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzvq implements zzut {
    private final MediaCodec zza;

    public zzvq(MediaCodec mediaCodec) {
        this.zza = mediaCodec;
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zza() {
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zzb(int i, int i2, int i3, long j, int i4) {
        this.zza.queueInputBuffer(i, 0, i3, j, i4);
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zzc(int i, int i2, zzil zzilVar, long j, int i3) {
        this.zza.queueSecureInputBuffer(i, 0, zzilVar.zzb(), j, i3);
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zzd(Bundle bundle) {
        this.zza.setParameters(bundle);
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zze() {
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zzf() {
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zzg() {
    }
}
