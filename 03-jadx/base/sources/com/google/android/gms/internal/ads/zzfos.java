package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfos implements zzilu {
    private final zzimd zza;

    private zzfos(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzfos zzc(zzimd zzimdVar) {
        return new zzfos(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzfoo zzb() {
        return new zzfoo(((zzimg) this.zza).zzb());
    }
}
