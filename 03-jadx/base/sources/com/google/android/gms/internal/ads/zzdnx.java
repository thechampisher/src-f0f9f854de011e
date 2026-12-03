package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdnx implements zzilu {
    private final zzimd zza;

    private zzdnx(zzdnu zzdnuVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdnx zzc(zzdnu zzdnuVar, zzimd zzimdVar) {
        return new zzdnx(zzdnuVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzdpd zzb() {
        zzdpc zzdpcVar = (zzdpc) this.zza.zzb();
        zzimc.zzb(zzdpcVar);
        return zzdpcVar;
    }
}
