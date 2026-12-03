package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeed implements zzilu {
    private final zzimd zza;

    private zzeed(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzeed zzc(zzimd zzimdVar) {
        return new zzeed(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final String zzb() {
        String packageName = ((zzcmx) this.zza).zza().getPackageName();
        zzimc.zzb(packageName);
        return packageName;
    }
}
