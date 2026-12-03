package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdoh implements zzilu {
    private final zzimd zza;

    private zzdoh(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdoh zzc(zzimd zzimdVar) {
        return new zzdoh(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzdog zzb() {
        return new zzdog(((zzdpq) this.zza).zza());
    }
}
