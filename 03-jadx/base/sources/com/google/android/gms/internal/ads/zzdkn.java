package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdkn implements zzilu {
    private final zzimd zza;

    private zzdkn(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdkn zza(zzimd zzimdVar) {
        return new zzdkn(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdkm(((zzimg) this.zza).zzb());
    }
}
