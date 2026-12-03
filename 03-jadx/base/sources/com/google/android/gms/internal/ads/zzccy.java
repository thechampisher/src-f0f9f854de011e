package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzccy implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzccy(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzccy zzc(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzccy(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzccx zzb() {
        return new zzccx((Clock) this.zza.zzb(), (zzccv) this.zzb.zzb());
    }
}
