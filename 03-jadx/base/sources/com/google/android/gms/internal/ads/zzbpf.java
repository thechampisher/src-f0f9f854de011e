package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbpf implements com.google.android.gms.ads.internal.overlay.zzaa {
    final /* synthetic */ zzbpi zza;

    zzbpf(zzbpi zzbpiVar) {
        Objects.requireNonNull(zzbpiVar);
        this.zza = zzbpiVar;
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzaa
    public final void zza(boolean z) {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzaa
    public final void zzb(int i) {
        this.zza.zzg(i);
    }
}
