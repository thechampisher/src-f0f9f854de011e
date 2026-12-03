package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Set;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcts implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzcts(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar3;
    }

    public static zzcts zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzcts(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Set setSingleton = ((JSONObject) this.zzb.zzb()) == null ? Collections.EMPTY_SET : Collections.singleton(new zzdjv((zzctl) this.zza.zzb(), zzfnf.zzc()));
        zzimc.zzb(setSingleton);
        return setSingleton;
    }
}
