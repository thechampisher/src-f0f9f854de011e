package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdxb implements zzilu {
    private final zzimd zza;

    private zzdxb(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar2;
    }

    public static zzdxb zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzdxb(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzhbf zzhbfVarZzc = zzfnf.zzc();
        Set setSingleton = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzge)).booleanValue() ? Collections.singleton(new zzdjv(((zzdxu) this.zza).zzb(), zzhbfVarZzc)) : Collections.EMPTY_SET;
        zzimc.zzb(setSingleton);
        return setSingleton;
    }
}
