package com.google.android.gms.internal.ads;

import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcqw {
    private final Map zza;
    private final Map zzb;

    zzcqw(Map map, Map map2) {
        this.zza = map;
        this.zzb = map2;
    }

    public final void zza(zzfjv zzfjvVar) throws Exception {
        JSONObject jSONObject;
        JSONObject jSONObject2;
        for (zzfjt zzfjtVar : zzfjvVar.zzb.zzc) {
            Map map = this.zza;
            String str = zzfjtVar.zza;
            if (!map.containsKey(str) || (jSONObject2 = zzfjtVar.zzb) == null) {
                Map map2 = this.zzb;
                if (map2.containsKey(str) && (jSONObject = zzfjtVar.zzb) != null) {
                    zzcqy zzcqyVar = (zzcqy) map2.get(str);
                    HashMap map3 = new HashMap();
                    Iterator<String> itKeys = jSONObject.keys();
                    while (itKeys.hasNext()) {
                        String next = itKeys.next();
                        String strOptString = jSONObject.optString(next);
                        if (strOptString != null) {
                            map3.put(next, strOptString);
                        }
                    }
                    zzcqyVar.zza(map3);
                }
            } else {
                ((zzcqz) map.get(str)).zza(jSONObject2);
            }
        }
    }
}
