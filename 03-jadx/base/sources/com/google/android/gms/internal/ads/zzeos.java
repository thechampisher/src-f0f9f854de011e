package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeos implements zzilu {
    private final zzeor zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;

    private zzeos(zzeor zzeorVar, zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzeorVar;
        this.zzb = zzimdVar;
        this.zzc = zzimdVar2;
        this.zzd = zzimdVar3;
        this.zze = zzimdVar4;
    }

    public static zzeos zza(zzeor zzeorVar, zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzeos(zzeorVar, zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return this.zza.zzb((Clock) this.zzb.zzb(), ((zzeol) this.zzc).zzb(), (zzelc) this.zzd.zzb(), (zzfrf) this.zze.zzb());
    }
}
