package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzezn implements zzilu {
    private final zzimd zza;

    private zzezn(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzezn zzc(zzimd zzimdVar) {
        return new zzezn(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzezl zzb() {
        return new zzezl((zzfjj) this.zza.zzb());
    }
}
