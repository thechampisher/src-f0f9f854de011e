package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcvj implements zzilu {
    private final zzcux zza;
    private final zzimd zzb;

    private zzcvj(zzcux zzcuxVar, zzimd zzimdVar) {
        this.zza = zzcuxVar;
        this.zzb = zzimdVar;
    }

    public static zzcvj zza(zzcux zzcuxVar, zzimd zzimdVar) {
        return new zzcvj(zzcuxVar, zzimdVar);
    }

    public static zzdjv zzc(zzcux zzcuxVar, zzcwl zzcwlVar) {
        return new zzdjv(zzcwlVar, zzcew.zzf);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return zzc(this.zza, (zzcwl) this.zzb.zzb());
    }
}
