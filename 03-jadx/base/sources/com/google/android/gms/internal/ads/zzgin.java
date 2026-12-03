package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgin implements zzilu {
    private final zzimd zza;

    private zzgin(zzgim zzgimVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzgin zza(zzgim zzgimVar, zzimd zzimdVar) {
        return new zzgin(zzgimVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzgev zzgevVarZza = ((zzgiq) this.zza.zzb()).zza().zza();
        zzimc.zzb(zzgevVarZza);
        return zzgevVarZza;
    }
}
