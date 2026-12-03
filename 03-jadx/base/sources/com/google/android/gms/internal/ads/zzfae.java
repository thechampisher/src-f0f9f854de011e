package com.google.android.gms.internal.ads;

import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfae implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;

    private zzfae(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
    }

    public static zzfae zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzfae(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzfac zzb() {
        return new zzfac((ApplicationInfo) this.zza.zzb(), (PackageInfo) this.zzb.zzb(), ((zzcmx) this.zzc).zza());
    }
}
