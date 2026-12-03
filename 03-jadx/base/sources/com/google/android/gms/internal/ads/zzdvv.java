package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdvv implements zzdcr {
    private final zzcjz zza;

    zzdvv(zzcjz zzcjzVar) {
        this.zza = zzcjzVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zza(Context context) {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzcjzVar.onPause();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zzb(Context context) {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzcjzVar.onResume();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zzc(Context context) {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzcjzVar.destroy();
        }
    }
}
