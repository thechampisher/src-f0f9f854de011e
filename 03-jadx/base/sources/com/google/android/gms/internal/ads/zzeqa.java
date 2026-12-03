package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeqa implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;

    private zzeqa(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
    }

    public static zzeqa zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzeqa(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzepz zzb() {
        return new zzepz((zzfop) this.zza.zzb(), (zzhbf) this.zzb.zzb(), (zzekz) this.zzc.zzb(), (zzeld) this.zzd.zzb());
    }
}
