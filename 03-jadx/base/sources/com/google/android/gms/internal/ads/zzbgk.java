package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbgk extends zzcfb {
    final /* synthetic */ zzbgq zza;

    zzbgk(zzbgq zzbgqVar) {
        Objects.requireNonNull(zzbgqVar);
        this.zza = zzbgqVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcfb, java.util.concurrent.Future
    public final boolean cancel(boolean z) {
        this.zza.zzb();
        return super.cancel(z);
    }
}
