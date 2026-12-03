package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdme implements zzilu {
    private final zzdli zza;
    private final zzimd zzb;

    private zzdme(zzdli zzdliVar, zzimd zzimdVar) {
        this.zza = zzdliVar;
        this.zzb = zzimdVar;
    }

    public static zzdme zza(zzdli zzdliVar, zzimd zzimdVar) {
        return new zzdme(zzdliVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return this.zza.zzg((Executor) this.zzb.zzb());
    }
}
