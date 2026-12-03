package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdde implements zzilu {
    private final zzimd zza;

    private zzdde(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdde zza(zzimd zzimdVar) {
        return new zzdde(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzddd(((zzimg) this.zza).zzb());
    }
}
