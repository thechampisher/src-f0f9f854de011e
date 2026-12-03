package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcrb implements zzilu {
    private final zzimd zza;

    private zzcrb(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcrb zza(zzimd zzimdVar) {
        return new zzcrb(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzcra(((zzcmr) this.zza).zzb());
    }
}
