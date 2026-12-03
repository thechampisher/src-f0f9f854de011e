package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdfb implements zzilu {
    private final zzimd zza;

    private zzdfb(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdfb zzc(zzimd zzimdVar) {
        return new zzdfb(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzdfa zzb() {
        return new zzdfa(((zzimg) this.zza).zzb());
    }
}
