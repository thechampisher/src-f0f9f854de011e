package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdmx implements zzilu {
    private final zzimd zza;

    private zzdmx(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdmx zza(zzimd zzimdVar) {
        return new zzdmx(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdmw((zzdcv) this.zza.zzb());
    }
}
