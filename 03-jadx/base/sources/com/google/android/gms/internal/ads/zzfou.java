package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfou implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;

    private zzfou(zzfot zzfotVar, zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
    }

    public static zzfou zza(zzfot zzfotVar, zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzfou(zzfotVar, zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzbtn zzbtnVarZzb = new zzbte().zzb(((zzcmx) this.zza).zza(), ((zzcnn) this.zzb).zza(), (zzfpm) this.zzc.zzb());
        zzimc.zzb(zzbtnVarZzb);
        return zzbtnVarZzb;
    }
}
