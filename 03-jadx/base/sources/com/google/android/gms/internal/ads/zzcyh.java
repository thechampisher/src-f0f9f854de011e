package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcyh implements zzilu {
    private final zzimd zza;

    private zzcyh(zzcye zzcyeVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcyh zza(zzcye zzcyeVar, zzimd zzimdVar) {
        return new zzcyh(zzcyeVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdjv((zzcyo) this.zza.zzb(), zzcew.zzh);
    }
}
