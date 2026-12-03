package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdzl implements zzilu {
    private final zzimd zza;

    private zzdzl(zzdzf zzdzfVar, zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
    }

    public static zzdzl zza(zzdzf zzdzfVar, zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzdzl(zzdzfVar, zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Set setZzf = zzdzf.zzf((zzdzp) this.zza.zzb(), zzfnf.zzc());
        zzimc.zzb(setZzf);
        return setZzf;
    }
}
