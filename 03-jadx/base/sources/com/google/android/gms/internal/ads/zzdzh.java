package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdzh implements zzilu {
    private final zzimd zza;

    private zzdzh(zzdzf zzdzfVar, zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
    }

    public static zzdzh zza(zzdzf zzdzfVar, zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzdzh(zzdzfVar, zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Set setZzb = zzdzf.zzb((zzdzp) this.zza.zzb(), zzfnf.zzc());
        zzimc.zzb(setZzb);
        return setZzb;
    }
}
