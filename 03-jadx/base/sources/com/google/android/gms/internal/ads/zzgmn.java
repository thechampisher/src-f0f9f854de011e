package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgmn implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;

    private zzgmn(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
    }

    public static zzgmn zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzgmn(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzimd zzimdVar = this.zzc;
        zzimd zzimdVar2 = this.zzb;
        zzilo zziloVarZzc = zzilt.zzc(this.zza);
        zzilo zziloVarZzc2 = zzilt.zzc(zzimdVar2);
        if (true == ((zzgcf) zzimdVar.zzb()).zzu()) {
            zziloVarZzc = zziloVarZzc2;
        }
        zzgma zzgmaVar = (zzgma) zziloVarZzc.zzb();
        zzimc.zzb(zzgmaVar);
        return zzgmaVar;
    }
}
