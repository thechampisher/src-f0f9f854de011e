package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdny implements zzilu {
    private final zzimd zza;

    private zzdny(zzdnu zzdnuVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdny zzc(zzdnu zzdnuVar, zzimd zzimdVar) {
        return new zzdny(zzdnuVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzdpg zzb() {
        zzdns zzdnsVar = (zzdns) this.zza.zzb();
        zzimc.zzb(zzdnsVar);
        return zzdnsVar;
    }
}
