package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcyl implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;

    private zzcyl(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
    }

    public static zzcyl zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzcyl(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return ((zzcnq) this.zzb).zzb().zzk((Clock) this.zza.zzb(), ((zzdbn) this.zzc).zza().zzg);
    }
}
