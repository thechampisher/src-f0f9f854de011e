package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfdm implements zzilu {
    private final zzimd zza;

    private zzfdm(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar3;
    }

    public static zzfdm zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzfdm(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzfdk zzb() {
        return new zzfdk(zzcqn.zza(), zzfnf.zzc(), ((zzfdv) this.zza).zza());
    }
}
