package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdjd implements zzilu {
    private final zzimd zza;

    private zzdjd(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdjd zzc(zzimd zzimdVar) {
        return new zzdjd(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzdjc zzb() {
        return new zzdjc(((zzimg) this.zza).zzb());
    }
}
