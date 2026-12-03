package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.util.Base64;
import java.util.ArrayDeque;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzezy implements zzfbn {
    private final Map zza;

    public zzezy(Map map) {
        this.zza = map;
    }

    @Override // com.google.android.gms.internal.ads.zzfbn
    public final /* bridge */ /* synthetic */ void zza(Object obj) {
        Bundle bundle = (Bundle) obj;
        Map map = this.zza;
        if (map.isEmpty()) {
            return;
        }
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziN)).booleanValue()) {
            JSONArray jSONArray = new JSONArray();
            for (Map.Entry entry : map.entrySet()) {
                ArrayDeque arrayDeque = (ArrayDeque) entry.getValue();
                if (!arrayDeque.isEmpty()) {
                    zzdzw zzdzwVar = (zzdzw) entry.getKey();
                    JSONObject jSONObject = new JSONObject();
                    try {
                        jSONObject.put("id", zzdzwVar.zza());
                        jSONObject.put("event_type", zzdzwVar.zzb());
                        JSONArray jSONArray2 = new JSONArray();
                        Iterator it = arrayDeque.iterator();
                        while (it.hasNext()) {
                            jSONArray2.put((Long) it.next());
                        }
                        jSONObject.put("timestamps", jSONArray2);
                        jSONArray.put(jSONObject);
                    } catch (JSONException e) {
                        com.google.android.gms.ads.internal.util.zze.zzb("Failed putting the on-device storage record.", e);
                    }
                }
            }
            if (jSONArray.length() > 0) {
                bundle.putString("on_device_storage_records", jSONArray.toString());
                return;
            }
            return;
        }
        Map map2 = this.zza;
        zzhcd zzhcdVarZzb = zzhcg.zzb();
        for (Map.Entry entry2 : map2.entrySet()) {
            ArrayDeque arrayDeque2 = (ArrayDeque) entry2.getValue();
            if (!arrayDeque2.isEmpty()) {
                zzdzw zzdzwVar2 = (zzdzw) entry2.getKey();
                int iZza = zzhca.zza(zzdzwVar2.zzb());
                if (iZza != 0) {
                    zzhcb zzhcbVarZza = zzhcc.zza();
                    zzhcbVarZza.zza(zzdzwVar2.zza());
                    zzhcbVarZza.zzb(iZza);
                    zzhcc zzhccVar = (zzhcc) zzhcbVarZza.zzbu();
                    zzhce zzhceVarZza = zzhcf.zza();
                    zzhceVarZza.zza(zzhccVar);
                    zzhceVarZza.zzb(arrayDeque2);
                    zzhcdVarZzb.zza(zzhceVarZza);
                }
            }
        }
        zzhcg zzhcgVar = (zzhcg) zzhcdVarZzb.zzbu();
        if (zzhcgVar.zza() > 0) {
            bundle.putString("ods", Base64.encodeToString(zzhcgVar.zzaN(), 11));
        }
    }
}
