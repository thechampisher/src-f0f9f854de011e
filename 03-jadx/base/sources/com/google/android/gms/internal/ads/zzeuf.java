package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeuf implements zzilu {
    private final zzimd zza;

    private zzeuf(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzeuf zza(zzimd zzimdVar) {
        return new zzeuf(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzeue((Set) this.zza.zzb());
    }
}
