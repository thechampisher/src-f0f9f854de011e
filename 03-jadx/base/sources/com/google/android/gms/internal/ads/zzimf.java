package com.google.android.gms.internal.ads;

import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzimf {
    private final List zza;
    private final List zzb;

    /* synthetic */ zzimf(int i, int i2, zzime zzimeVar) {
        this.zza = zzilr.zza(i);
        this.zzb = zzilr.zza(i2);
    }

    public final zzimf zza(zzimd zzimdVar) {
        this.zza.add(zzimdVar);
        return this;
    }

    public final zzimf zzb(zzimd zzimdVar) {
        this.zzb.add(zzimdVar);
        return this;
    }

    public final zzimg zzc() {
        return new zzimg(this.zza, this.zzb, null);
    }
}
