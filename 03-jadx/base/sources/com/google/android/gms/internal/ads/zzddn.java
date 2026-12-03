package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzddn implements zzilu {
    private final zzimd zza;

    private zzddn(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzddn zzc(zzimd zzimdVar) {
        return new zzddn(zzimdVar);
    }

    public static zzddm zzd(Set set) {
        return new zzddm(set);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzddm zzb() {
        return new zzddm(((zzimg) this.zza).zzb());
    }
}
