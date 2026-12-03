package com.google.android.gms.internal.ads;

import android.content.Intent;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzezc implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzezc(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzezc zzc(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzezc(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzeza zzb() {
        return new zzeza(((zzcmx) this.zza).zza(), (Intent) this.zzb.zzb());
    }
}
