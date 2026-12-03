package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzevz implements zzilu {
    private final zzimd zza;

    private zzevz(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzevz zzc(zzimd zzimdVar) {
        return new zzevz(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzevy zzb() {
        return new zzevy((zzfgj) this.zza.zzb());
    }
}
