package com.google.android.gms.internal.ads;

import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgbv implements zzilu {
    private final zzimd zza;

    private zzgbv(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzgbv zza(zzimd zzimdVar) {
        return new zzgbv(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzhbf zzhbfVarZzb = zzhbm.zzb((ExecutorService) this.zza.zzb());
        zzimc.zzb(zzhbfVarZzb);
        return zzhbfVarZzb;
    }
}
