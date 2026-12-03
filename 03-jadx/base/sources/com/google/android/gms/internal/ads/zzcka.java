package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcka implements View.OnAttachStateChangeListener {
    final /* synthetic */ zzccs zza;
    final /* synthetic */ zzckk zzb;

    zzcka(zzckk zzckkVar, zzccs zzccsVar) {
        this.zza = zzccsVar;
        Objects.requireNonNull(zzckkVar);
        this.zzb = zzckkVar;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        this.zzb.zzZ(view, this.zza, 10);
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
    }
}
