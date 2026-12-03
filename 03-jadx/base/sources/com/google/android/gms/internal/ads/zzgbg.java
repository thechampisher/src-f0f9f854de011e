package com.google.android.gms.internal.ads;

import androidx.datastore.core.DataStore;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgbg implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzgbg(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar3;
    }

    public static zzgbg zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzgbg(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzgbf zzb() {
        return new zzgbf((DataStore) this.zza.zzb(), zzcmz.zzc(), (zzdwb) this.zzb.zzb(), new zzgae());
    }
}
