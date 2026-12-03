package com.google.android.gms.ads.nonagon.signalgeneration;

import com.google.android.gms.internal.ads.zzdyl;
import com.google.android.gms.internal.ads.zzilu;
import com.google.android.gms.internal.ads.zzimd;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzs implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;

    private zzs(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
    }

    public static zzs zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzs(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzr((zzdyl) this.zza.zzb(), (zzq) this.zzb.zzb(), (String) this.zzc.zzb());
    }
}
