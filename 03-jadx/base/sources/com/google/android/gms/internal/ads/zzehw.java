package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzehw implements zzilu {
    private final zzimd zza;

    private zzehw(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzehw zzc(zzimd zzimdVar) {
        return new zzehw(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzehv zzb() {
        return new zzehv(((zzcnv) this.zza).zzb());
    }
}
