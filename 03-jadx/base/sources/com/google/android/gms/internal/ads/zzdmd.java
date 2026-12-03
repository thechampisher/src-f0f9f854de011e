package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdmd implements zzilu {
    private final zzimd zza;

    private zzdmd(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdmd zza(zzimd zzimdVar) {
        return new zzdmd(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Set setSingleton = Collections.singleton(new zzdjv((zzdmw) this.zza.zzb(), zzcew.zzh));
        zzimc.zzb(setSingleton);
        return setSingleton;
    }
}
