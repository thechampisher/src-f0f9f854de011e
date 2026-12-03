package com.google.android.gms.internal.ads;

import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgdu implements zzilu {
    private final zzimd zza;

    private zzgdu(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzgdu zza(zzimd zzimdVar) {
        return new zzgdu(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzgec((ExecutorService) this.zza.zzb());
    }
}
