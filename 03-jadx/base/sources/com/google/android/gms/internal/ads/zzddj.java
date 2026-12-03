package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzddj implements zzilu {
    private final zzimd zza;

    private zzddj(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzddj zza(zzimd zzimdVar) {
        return new zzddj(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzddi(((zzimg) this.zza).zzb());
    }
}
