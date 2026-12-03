package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgil implements zzilu {
    private final zzimd zza;

    private zzgil(zzgik zzgikVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzgil zza(zzgik zzgikVar, zzimd zzimdVar) {
        return new zzgil(zzgikVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzgev zzgevVarZza = ((zzgfm) this.zza.zzb()).zza().zza();
        zzimc.zzb(zzgevVarZza);
        return zzgevVarZza;
    }
}
