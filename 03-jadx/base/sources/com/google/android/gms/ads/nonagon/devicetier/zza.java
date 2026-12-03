package com.google.android.gms.ads.nonagon.devicetier;

import com.google.android.gms.internal.ads.zzcmx;
import com.google.android.gms.internal.ads.zzilu;
import com.google.android.gms.internal.ads.zzimd;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zza implements zzilu {
    private final zzimd zza;

    private zza(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zza zza(zzimd zzimdVar) {
        return new zza(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new DeviceTierManager(((zzcmx) this.zza).zza());
    }
}
