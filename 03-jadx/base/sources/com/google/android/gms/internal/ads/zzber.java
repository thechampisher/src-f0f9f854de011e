package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzber implements Runnable {
    final /* synthetic */ View zza;
    final /* synthetic */ zzbev zzb;

    zzber(zzbev zzbevVar, View view) {
        this.zza = view;
        Objects.requireNonNull(zzbevVar);
        this.zzb = zzbevVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zzb.zzb(this.zza);
    }
}
