package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcyv implements zzilu {
    private final zzimd zza;

    private zzcyv(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
    }

    public static zzcyv zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzcyv(zzimdVar, zzimdVar2);
    }

    public static zzdjv zzc(zzcta zzctaVar, Executor executor) {
        return new zzdjv(zzctaVar, executor);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return zzc((zzcta) this.zza.zzb(), zzfnf.zzc());
    }
}
