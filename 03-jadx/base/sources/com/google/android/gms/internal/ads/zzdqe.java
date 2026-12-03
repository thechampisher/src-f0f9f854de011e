package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdqe implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzdqe(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzdqe zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzdqe(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdqd(((zzdnz) this.zza).zza(), (Clock) this.zzb.zzb());
    }
}
