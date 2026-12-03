package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcsb implements zzilu {
    private final zzimd zza;

    private zzcsb(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcsb zza(zzimd zzimdVar) {
        return new zzcsb(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzcsa((Context) this.zza.zzb());
    }
}
