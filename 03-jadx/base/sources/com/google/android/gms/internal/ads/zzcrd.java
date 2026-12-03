package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcrd implements zzilu {
    private final zzimd zza;

    private zzcrd(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcrd zza(zzimd zzimdVar) {
        return new zzcrd(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzcrc(((zzcmr) this.zza).zzb());
    }
}
