package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzevs implements zzilu {
    private final zzimd zza;

    private zzevs(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzevs zzc(zzimd zzimdVar) {
        return new zzevs(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzevq zzb() {
        return new zzevq(((zzdbn) this.zza).zza());
    }
}
