package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzejz implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;

    private zzejz(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
    }

    public static zzejz zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzejz(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzejw(((zzcmx) this.zza).zza(), (zzejl) this.zzb.zzb(), (com.google.android.gms.ads.internal.util.client.zzu) this.zzc.zzb(), (zzdyq) this.zzd.zzb());
    }
}
