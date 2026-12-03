package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdlw implements zzilu {
    private final zzdli zza;
    private final zzimd zzb;

    private zzdlw(zzdli zzdliVar, zzimd zzimdVar) {
        this.zza = zzdliVar;
        this.zzb = zzimdVar;
    }

    public static zzdlw zza(zzdli zzdliVar, zzimd zzimdVar) {
        return new zzdlw(zzdliVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Set setZze = this.zza.zze((zzdap) this.zzb.zzb());
        zzimc.zzb(setZze);
        return setZze;
    }
}
