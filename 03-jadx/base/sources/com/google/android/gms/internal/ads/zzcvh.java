package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcvh implements zzilu {
    private final zzcux zza;
    private final zzimd zzb;

    private zzcvh(zzcux zzcuxVar, zzimd zzimdVar) {
        this.zza = zzcuxVar;
        this.zzb = zzimdVar;
    }

    public static zzcvh zza(zzcux zzcuxVar, zzimd zzimdVar) {
        return new zzcvh(zzcuxVar, zzimdVar);
    }

    public static Set zzc(zzcux zzcuxVar, zzcwn zzcwnVar) {
        Set setSingleton = Collections.singleton(new zzdjv(zzcwnVar, zzcew.zzh));
        zzimc.zzb(setSingleton);
        return setSingleton;
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return zzc(this.zza, (zzcwn) this.zzb.zzb());
    }
}
