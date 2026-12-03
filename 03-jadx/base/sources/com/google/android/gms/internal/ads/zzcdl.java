package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcdl implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzcdl(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzcdl zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzcdl(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzcdk((Context) this.zza.zzb(), ((zzccy) this.zzb).zzb());
    }
}
