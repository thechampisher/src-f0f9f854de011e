package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdkt implements zzilu {
    private final zzimd zza;

    private zzdkt(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdkt zza(zzimd zzimdVar) {
        return new zzdkt(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdks(((zzimg) this.zza).zzb());
    }
}
