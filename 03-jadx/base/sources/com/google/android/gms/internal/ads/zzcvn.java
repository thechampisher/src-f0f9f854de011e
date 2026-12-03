package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcvn implements zzilu {
    private final zzimd zza;

    private zzcvn(zzcux zzcuxVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcvn zza(zzcux zzcuxVar, zzimd zzimdVar) {
        return new zzcvn(zzcuxVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        final zzdex zzdexVarZza = ((zzcwt) this.zza).zza();
        return new zzdjv(new zzdgt() { // from class: com.google.android.gms.internal.ads.zzcuv
            @Override // com.google.android.gms.internal.ads.zzdgt
            public final /* synthetic */ void zza() {
                zzdexVarZza.zzc();
            }
        }, zzcew.zzh);
    }
}
