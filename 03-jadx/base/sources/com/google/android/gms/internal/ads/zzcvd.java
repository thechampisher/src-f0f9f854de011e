package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcvd implements zzilu {
    private final zzcux zza;
    private final zzimd zzb;

    private zzcvd(zzcux zzcuxVar, zzimd zzimdVar) {
        this.zza = zzcuxVar;
        this.zzb = zzimdVar;
    }

    public static zzcvd zzc(zzcux zzcuxVar, zzimd zzimdVar) {
        return new zzcvd(zzcuxVar, zzimdVar);
    }

    public static zzcuq zzd(zzcux zzcuxVar, Object obj) {
        return (zzcut) obj;
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzcuq zzb() {
        return ((zzcuu) this.zzb).zzb();
    }
}
