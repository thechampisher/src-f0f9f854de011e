package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzewz implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzewz(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzewz zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzewz(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzfjj((Clock) this.zza.zzb(), (zzdyq) this.zzb.zzb());
    }
}
