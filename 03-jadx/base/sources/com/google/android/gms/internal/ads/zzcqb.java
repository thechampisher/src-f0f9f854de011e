package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcqb implements zzilu {
    private final zzimd zza;

    private zzcqb(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcqb zza(zzimd zzimdVar) {
        return new zzcqb(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new com.google.android.gms.ads.internal.util.zzbl(((zzcmx) this.zza).zza());
    }
}
