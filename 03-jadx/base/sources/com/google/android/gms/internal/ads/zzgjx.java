package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgjx implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzgjx(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzgjx zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzgjx(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzbcy zzbcyVarZzb = zzfxe.zzb((Context) this.zza.zzb(), (zzfwh) this.zzb.zzb());
        zzimc.zzb(zzbcyVarZzb);
        return zzbcyVarZzb;
    }
}
