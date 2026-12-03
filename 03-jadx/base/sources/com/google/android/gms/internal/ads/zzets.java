package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzets implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzets(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar2;
        this.zzb = zzimdVar3;
    }

    public static zzets zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzets(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzetq zzb() {
        return new zzetq(zzfnf.zzc(), ((zzdbn) this.zza).zza(), (zzfkt) this.zzb.zzb());
    }
}
