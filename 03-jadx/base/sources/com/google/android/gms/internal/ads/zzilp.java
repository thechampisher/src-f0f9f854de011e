package com.google.android.gms.internal.ads;

import java.util.LinkedHashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzilp {
    final LinkedHashMap zza;

    zzilp(int i) {
        this.zza = zzilr.zzc(i);
    }

    final zzilp zza(Object obj, zzimd zzimdVar) {
        zzimc.zza(obj, "key");
        zzimc.zza(zzimdVar, "provider");
        this.zza.put(obj, zzimdVar);
        return this;
    }
}
