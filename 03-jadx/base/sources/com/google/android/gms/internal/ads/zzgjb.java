package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgjb implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;

    private zzgjb(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
    }

    public static zzgjb zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzgjb(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzimd zzimdVar = this.zzd;
        zzimd zzimdVar2 = this.zzc;
        zzimd zzimdVar3 = this.zzb;
        zzilo zziloVarZzc = zzilt.zzc(this.zza);
        zzilo zziloVarZzc2 = zzilt.zzc(zzimdVar3);
        zzilo zziloVarZzc3 = zzilt.zzc(zzimdVar2);
        zzgcf zzgcfVar = (zzgcf) zzimdVar.zzb();
        return new zzgja(zziloVarZzc, zziloVarZzc2, zziloVarZzc3, zzgcfVar.zzk().zza(), zzgcfVar.zzk().zzd());
    }
}
