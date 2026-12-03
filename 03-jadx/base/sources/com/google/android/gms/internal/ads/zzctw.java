package com.google.android.gms.internal.ads;

import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzctw implements zzilu {
    private final zzimd zza;

    private zzctw(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzctw zza(zzimd zzimdVar) {
        return new zzctw(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        try {
            return new JSONObject(((zzcxp) this.zza).zza().zzz);
        } catch (JSONException unused) {
            return null;
        }
    }
}
