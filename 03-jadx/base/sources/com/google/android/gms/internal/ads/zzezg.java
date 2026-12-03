package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzezg implements zzilu {
    private final zzimd zza;

    private zzezg(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar2;
    }

    public static zzezg zzc(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzezg(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzeze zzb() {
        return new zzeze(zzfnf.zzc(), (zzebw) this.zza.zzb());
    }
}
