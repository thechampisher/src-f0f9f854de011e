package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzimh implements zzimd {
    private static final Object zza = new Object();
    private volatile zzimd zzb;
    private volatile Object zzc = zza;

    private zzimh(zzimd zzimdVar) {
        this.zzb = zzimdVar;
    }

    public static zzimd zza(zzimd zzimdVar) {
        return ((zzimdVar instanceof zzimh) || (zzimdVar instanceof zzilt)) ? zzimdVar : new zzimh(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final Object zzb() {
        Object obj = this.zzc;
        if (obj != zza) {
            return obj;
        }
        zzimd zzimdVar = this.zzb;
        if (zzimdVar == null) {
            return this.zzc;
        }
        Object objZzb = zzimdVar.zzb();
        this.zzc = objZzb;
        this.zzb = null;
        return objZzb;
    }
}
