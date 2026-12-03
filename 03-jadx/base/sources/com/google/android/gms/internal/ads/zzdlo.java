package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdlo implements zzilu {
    private final zzimd zza;

    private zzdlo(zzdli zzdliVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdlo zza(zzdli zzdliVar, zzimd zzimdVar) {
        return new zzdlo(zzdliVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Set setSingleton = Collections.singleton(new zzdjv((zzdap) this.zza.zzb(), zzcew.zzh));
        zzimc.zzb(setSingleton);
        return setSingleton;
    }
}
