package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzedr implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzedr(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar3;
        this.zzb = zzimdVar4;
    }

    public static zzedr zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzedr(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzedq zzb() {
        return new zzedq(zzfnl.zzc(), zzfnf.zzc(), ((zzeee) this.zza).zzb(), zzilt.zzc(this.zzb));
    }
}
