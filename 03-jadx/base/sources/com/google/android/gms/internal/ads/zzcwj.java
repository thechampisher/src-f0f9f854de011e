package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcwj implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzcwj(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzcwj zzc(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzcwj(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzcwi zzb() {
        return new zzcwi(((zzcvo) this.zza).zza(), (Executor) this.zzb.zzb());
    }
}
