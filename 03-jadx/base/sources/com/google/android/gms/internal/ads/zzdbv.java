package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdbv implements zzilu {
    private final zzimd zza;

    private zzdbv(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdbv zza(zzimd zzimdVar) {
        return new zzdbv(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdbu(((zzimg) this.zza).zzb());
    }
}
