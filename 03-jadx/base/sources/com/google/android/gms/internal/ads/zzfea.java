package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfea implements zzilu {
    private final zzfdu zza;

    private zzfea(zzfdu zzfduVar) {
        this.zza = zzfduVar;
    }

    public static zzfea zzc(zzfdu zzfduVar) {
        return new zzfea(zzfduVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final Integer zzb() {
        return Integer.valueOf(this.zza.zzi());
    }
}
