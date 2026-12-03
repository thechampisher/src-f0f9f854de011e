package com.google.android.gms.ads.nonagon.signalgeneration;

import com.google.android.gms.internal.ads.zzdyv;
import com.google.android.gms.internal.ads.zzilu;
import com.google.android.gms.internal.ads.zzimd;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzt implements zzilu {
    private final zzimd zza;

    private zzt(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzt zza(zzimd zzimdVar) {
        return new zzt(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzq((zzdyv) this.zza.zzb());
    }
}
