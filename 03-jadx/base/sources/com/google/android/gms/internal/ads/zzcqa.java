package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcqa implements zzilu {
    private final zzimd zza;

    private zzcqa(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcqa zza(zzimd zzimdVar) {
        return new zzcqa(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzfwr(((zzcmx) this.zza).zza(), com.google.android.gms.ads.internal.zzt.zzs().zza());
    }
}
