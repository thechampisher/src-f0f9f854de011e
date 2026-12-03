package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeyz implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;

    private zzeyz(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar2;
        this.zzb = zzimdVar3;
        this.zzc = zzimdVar4;
    }

    public static zzeyz zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzeyz(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzeyx zzb() {
        return new zzeyx(zzfnf.zzc(), ((zzcuo) this.zza).zza(), (Context) this.zzb.zzb(), ((zzimg) this.zzc).zzb());
    }
}
