package com.google.android.gms.internal.ads;

import android.media.Spatializer;
import android.media.Spatializer$OnSpatializerStateChangedListener;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzzw implements Spatializer$OnSpatializerStateChangedListener {
    final /* synthetic */ zzaaj zza;

    zzzw(zzzy zzzyVar, zzaaj zzaajVar) {
        this.zza = zzaajVar;
        Objects.requireNonNull(zzzyVar);
    }

    public final void onSpatializerAvailableChanged(Spatializer spatializer, boolean z) {
        this.zza.zzl();
    }

    public final void onSpatializerEnabledChanged(Spatializer spatializer, boolean z) {
        this.zza.zzl();
    }
}
