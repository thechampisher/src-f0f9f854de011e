package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdsn implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzdsn(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar2;
        this.zzb = zzimdVar3;
    }

    public static zzdsn zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzdsn(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzdsm zzb() {
        return new zzdsm(zzfnf.zzc(), ((zzdsi) this.zza).zzb(), (zzdyl) this.zzb.zzb());
    }
}
