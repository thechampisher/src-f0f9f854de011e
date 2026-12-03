package com.google.android.gms.internal.ads;

import com.google.android.gms.ads.nonagon.devicetier.DeviceTierManager;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcrt implements zzilu {
    private final zzimd zza;

    private zzcrt(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcrt zza(zzimd zzimdVar) {
        return new zzcrt(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzcrs((DeviceTierManager) this.zza.zzb());
    }
}
