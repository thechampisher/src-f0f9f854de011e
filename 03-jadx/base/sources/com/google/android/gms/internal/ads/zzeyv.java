package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeyv implements zzilu {
    private final zzimd zza;

    private zzeyv(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar2;
    }

    public static zzeyv zzc(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzeyv(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzeyt zzb() {
        return new zzeyt(zzfnf.zzc(), ((zzdbn) this.zza).zza());
    }
}
