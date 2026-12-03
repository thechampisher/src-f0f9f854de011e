package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdkg implements zzilu {
    private final zzimd zza;

    private zzdkg(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdkg zza(zzimd zzimdVar) {
        return new zzdkg(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdkf(((zzimg) this.zza).zzb());
    }
}
