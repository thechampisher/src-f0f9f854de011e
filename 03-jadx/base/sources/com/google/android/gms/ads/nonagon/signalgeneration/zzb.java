package com.google.android.gms.ads.nonagon.signalgeneration;

import com.google.android.gms.internal.ads.zzcmx;
import com.google.android.gms.internal.ads.zzcnn;
import com.google.android.gms.internal.ads.zzcqg;
import com.google.android.gms.internal.ads.zzeww;
import com.google.android.gms.internal.ads.zzilu;
import com.google.android.gms.internal.ads.zzimd;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzb implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzb(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar4;
    }

    public static zzb zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzb(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zza(((zzcmx) this.zza).zza(), zzcqg.zza(), zzeww.zzc(), ((zzcnn) this.zzb).zza());
    }
}
