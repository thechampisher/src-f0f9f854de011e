package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdgx implements zzilu {
    private final zzimd zza;

    private zzdgx(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdgx zza(zzimd zzimdVar) {
        return new zzdgx(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdgw(((zzimg) this.zza).zzb());
    }
}
