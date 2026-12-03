package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzczh implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzczh(zzczg zzczgVar, zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzczh zza(zzczg zzczgVar, zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzczh(zzczgVar, zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new com.google.android.gms.ads.internal.zzb((Context) this.zza.zzb(), (zzccs) this.zzb.zzb(), null);
    }
}
