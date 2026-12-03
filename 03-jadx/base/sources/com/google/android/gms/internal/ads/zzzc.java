package com.google.android.gms.internal.ads;

import androidx.media3.exoplayer.trackselection.AdaptiveTrackSelection;
import com.gunes.tv.LiveStreamQualityMonitor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzzc {
    private final zzdo zza = zzdo.zza;

    protected final zzzd zza(zzbg zzbgVar, int[] iArr, int i, zzabb zzabbVar, zzgvm zzgvmVar) {
        return new zzzd(zzbgVar, iArr, 0, zzabbVar, 10000L, LiveStreamQualityMonitor.AUTO_SWITCH_COOLDOWN_MS, LiveStreamQualityMonitor.AUTO_SWITCH_COOLDOWN_MS, AdaptiveTrackSelection.DEFAULT_MAX_WIDTH_TO_DISCARD, AdaptiveTrackSelection.DEFAULT_MAX_HEIGHT_TO_DISCARD, 0.7f, 0.75f, zzgvmVar, this.zza);
    }
}
