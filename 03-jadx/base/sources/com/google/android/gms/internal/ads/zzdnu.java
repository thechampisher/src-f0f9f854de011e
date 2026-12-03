package com.google.android.gms.internal.ads;

import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdnu {
    private final JSONObject zza;
    private final zzduc zzb;
    private final com.google.android.gms.ads.internal.zzb zzc;
    private final zzccs zzd;

    public zzdnu(JSONObject jSONObject, zzduc zzducVar, com.google.android.gms.ads.internal.zzb zzbVar, zzccs zzccsVar) {
        this.zza = jSONObject;
        this.zzb = zzducVar;
        this.zzc = zzbVar;
        this.zzd = zzccsVar;
    }

    final com.google.android.gms.ads.internal.zzb zza() {
        return this.zzc;
    }

    final zzccs zzb() {
        return this.zzd;
    }

    public final JSONObject zzc() {
        return this.zza;
    }

    public final zzduc zzd() {
        return this.zzb;
    }
}
