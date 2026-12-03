package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgip implements zzilu {
    private final zzimd zza;

    private zzgip(zzgio zzgioVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzgip zza(zzgio zzgioVar, zzimd zzimdVar) {
        return new zzgip(zzgioVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzgev zzgevVarZza = ((zzgis) this.zza.zzb()).zza().zza();
        zzimc.zzb(zzgevVarZza);
        return zzgevVarZza;
    }
}
