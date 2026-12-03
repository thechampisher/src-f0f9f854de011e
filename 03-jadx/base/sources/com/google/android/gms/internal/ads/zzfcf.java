package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfcf implements zzilu {
    private final zzimd zza;

    private zzfcf(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar2;
    }

    public static zzfcf zzc(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzfcf(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzfce zzb() {
        return new zzfce(zzfnf.zzc(), ((zzcmx) this.zza).zza());
    }
}
