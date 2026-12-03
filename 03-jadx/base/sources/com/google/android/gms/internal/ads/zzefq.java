package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzefq implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzefq(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzefq zzc(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzefq(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzefp zzb() {
        return new zzefp(((zzcmx) this.zza).zza(), (zzcde) this.zzb.zzb());
    }
}
