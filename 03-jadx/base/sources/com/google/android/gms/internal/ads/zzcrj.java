package com.google.android.gms.internal.ads;

import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcrj implements zzcqz {
    private final zzebw zza;

    zzcrj(zzebw zzebwVar) {
        this.zza = zzebwVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcqz
    public final void zza(JSONObject jSONObject) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkC)).booleanValue()) {
            this.zza.zzp(jSONObject);
        }
    }
}
