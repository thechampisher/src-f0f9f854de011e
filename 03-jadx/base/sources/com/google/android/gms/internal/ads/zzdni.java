package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdni implements zzilu {
    private final zzimd zza;

    private zzdni(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdni zza(zzimd zzimdVar) {
        return new zzdni(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Set setSingleton = ((zzdnf) this.zza).zza().zzd() != null ? Collections.singleton("banner") : Collections.EMPTY_SET;
        zzimc.zzb(setSingleton);
        return setSingleton;
    }
}
