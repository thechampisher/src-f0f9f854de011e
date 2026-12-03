package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeoz implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzeoz(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzeoz zzc(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzeoz(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzeoy zzb() {
        return new zzeoy((Context) this.zza.zzb(), (zzduw) this.zzb.zzb());
    }
}
