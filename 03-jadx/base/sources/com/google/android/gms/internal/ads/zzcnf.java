package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcnf implements zzilu {
    private final zzimd zza;

    private zzcnf(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
    }

    public static zzcnf zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzcnf(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Set setSingleton = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzco)).booleanValue() ? Collections.singleton(new zzdjv((zzebd) this.zza.zzb(), zzfnf.zzc())) : Collections.EMPTY_SET;
        zzimc.zzb(setSingleton);
        return setSingleton;
    }
}
