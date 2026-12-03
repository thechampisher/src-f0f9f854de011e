package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdze implements zzilu {
    private final zzimd zza;

    private zzdze(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdze zza(zzimd zzimdVar) {
        return new zzdze(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdzd((Clock) this.zza.zzb());
    }
}
