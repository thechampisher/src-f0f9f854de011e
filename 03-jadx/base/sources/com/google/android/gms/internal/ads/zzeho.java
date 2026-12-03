package com.google.android.gms.internal.ads;

import java.util.ArrayDeque;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeho implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;

    private zzeho(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar4;
        this.zzc = zzimdVar5;
        this.zzd = zzimdVar6;
        this.zze = zzimdVar8;
    }

    public static zzeho zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8) {
        return new zzeho(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6, zzimdVar7, zzimdVar8);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzehn(((zzcmx) this.zza).zza(), zzfnf.zzc(), zzcnx.zza(), ((zzcnj) this.zzb).zzb(), ((zzehw) this.zzc).zzb(), (ArrayDeque) this.zzd.zzb(), zzcnu.zza(), (zzfpm) this.zze.zzb());
    }
}
