package com.google.android.gms.internal.ads;

import java.util.HashMap;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzepc implements zzekz {
    private final Map zza = new HashMap();
    private final zzdwh zzb;

    public zzepc(zzdwh zzdwhVar) {
        this.zzb = zzdwhVar;
    }

    @Override // com.google.android.gms.internal.ads.zzekz
    public final zzela zza(String str, JSONObject jSONObject) throws zzfkk {
        zzela zzelaVar;
        synchronized (this) {
            Map map = this.zza;
            zzelaVar = (zzela) map.get(str);
            if (zzelaVar == null) {
                zzelaVar = new zzela(this.zzb.zza(str, jSONObject), new zzemn(), str);
                map.put(str, zzelaVar);
            }
        }
        return zzelaVar;
    }
}
