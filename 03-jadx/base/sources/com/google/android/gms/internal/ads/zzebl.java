package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzebl implements zzilu {
    private final zzimd zza;

    private zzebl(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
    }

    public static zzebl zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzebl(zzimdVar, zzimdVar2);
    }

    public static zzdjv zzc(zzebk zzebkVar, Executor executor) {
        return new zzdjv(zzebkVar, executor);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return zzc((zzebk) this.zza.zzb(), zzfnf.zzc());
    }
}
