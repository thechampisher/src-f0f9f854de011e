package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzccu implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzccu(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzccu zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzccu(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzcct((Context) this.zza.zzb(), (com.google.android.gms.ads.internal.util.zzg) this.zzb.zzb());
    }
}
