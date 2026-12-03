package com.google.android.gms.ads.nonagon.signalgeneration;

import com.google.android.gms.internal.ads.zzdks;
import com.google.android.gms.internal.ads.zzhas;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzar implements zzhas {
    final /* synthetic */ zzdks zza;

    zzar(zzdks zzdksVar) {
        this.zza = zzdksVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        this.zza.zzb(th.getMessage());
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* synthetic */ void zzb(Object obj) {
        this.zza.zza((zzbc) obj);
    }
}
