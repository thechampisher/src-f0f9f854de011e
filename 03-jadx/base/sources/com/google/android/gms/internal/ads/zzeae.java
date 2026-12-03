package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeae implements zzilu {
    private final zzimd zza;

    private zzeae(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzeae zzc(zzimd zzimdVar) {
        return new zzeae(zzimdVar);
    }

    public static zzead zzd(zzbpv zzbpvVar) {
        return new zzead(zzbpvVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzead zzb() {
        return new zzead((zzbpv) this.zza.zzb());
    }
}
