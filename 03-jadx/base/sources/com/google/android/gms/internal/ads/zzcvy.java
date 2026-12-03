package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcvy implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzcvy(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar2;
        this.zzb = zzimdVar3;
    }

    public static zzcvy zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzcvy(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        boolean zBooleanValue = Boolean.valueOf(zzcvw.zza()).booleanValue();
        zzekx zzekxVarZzb = ((zzeob) this.zza).zzb();
        zzepz zzepzVarZzb = ((zzeqa) this.zzb).zzb();
        if (true != zBooleanValue) {
            zzekxVarZzb = zzepzVarZzb;
        }
        return zzekxVarZzb;
    }
}
