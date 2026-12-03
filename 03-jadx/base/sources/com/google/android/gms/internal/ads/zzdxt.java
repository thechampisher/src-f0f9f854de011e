package com.google.android.gms.internal.ads;

import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdxt implements zzfoq {
    private final Map zza;
    private final zzbgu zzb;

    zzdxt(zzbgu zzbguVar, Map map) {
        this.zza = map;
        this.zzb = zzbguVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdL(zzfoj zzfojVar, String str) {
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdM(zzfoj zzfojVar, String str) {
        Map map = this.zza;
        if (map.containsKey(zzfojVar)) {
            this.zzb.zzc(((zzdxs) map.get(zzfojVar)).zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdN(zzfoj zzfojVar, String str, Throwable th) {
        Map map = this.zza;
        if (map.containsKey(zzfojVar)) {
            this.zzb.zzc(((zzdxs) map.get(zzfojVar)).zzc);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdO(zzfoj zzfojVar, String str) {
        Map map = this.zza;
        if (map.containsKey(zzfojVar)) {
            this.zzb.zzc(((zzdxs) map.get(zzfojVar)).zzb);
        }
    }
}
