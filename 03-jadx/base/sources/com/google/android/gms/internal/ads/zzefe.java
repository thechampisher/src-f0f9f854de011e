package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzefe implements zzhas {
    final /* synthetic */ Context zza;

    zzefe(Context context) {
        this.zza = context;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        if (((Boolean) zzbjn.zzh.zze()).booleanValue() && (th instanceof com.google.android.gms.ads.internal.util.zzaz)) {
            zzbhg.zze(this.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        if (((Boolean) zzbjn.zzj.zze()).booleanValue()) {
            zzbhg.zze(this.zza);
        }
    }
}
