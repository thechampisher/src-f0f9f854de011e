package com.google.android.gms.internal.ads;

import android.content.pm.ApplicationInfo;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcmw implements zzilu {
    private final zzimd zza;

    private zzcmw(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcmw zza(zzimd zzimdVar) {
        return new zzcmw(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        ApplicationInfo applicationInfo = ((zzcmx) this.zza).zza().getApplicationInfo();
        zzimc.zzb(applicationInfo);
        return applicationInfo;
    }
}
