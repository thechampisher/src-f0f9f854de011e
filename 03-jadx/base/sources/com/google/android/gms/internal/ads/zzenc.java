package com.google.android.gms.internal.ads;

import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzenc implements zzekz {
    private final zzdwh zza;

    public zzenc(zzdwh zzdwhVar) {
        this.zza = zzdwhVar;
    }

    @Override // com.google.android.gms.internal.ads.zzekz
    public final zzela zza(String str, JSONObject jSONObject) throws zzfkk {
        return new zzela(this.zza.zza(str, jSONObject), new zzemm(), str);
    }
}
