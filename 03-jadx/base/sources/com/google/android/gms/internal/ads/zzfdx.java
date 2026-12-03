package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfdx implements zzilu {
    private final zzfdu zza;

    private zzfdx(zzfdu zzfduVar) {
        this.zza = zzfduVar;
    }

    public static zzfdx zzc(zzfdu zzfduVar) {
        return new zzfdx(zzfduVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final Boolean zzb() {
        return Boolean.valueOf(this.zza.zzh());
    }
}
