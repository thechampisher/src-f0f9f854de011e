package com.google.android.gms.internal.ads;

import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcig implements zzbov {
    private static final Integer zzb(Map map, String str) {
        if (!map.containsKey(str)) {
            return null;
        }
        try {
            return Integer.valueOf(Integer.parseInt((String) map.get(str)));
        } catch (NumberFormatException unused) {
            String str2 = (String) map.get(str);
            StringBuilder sb = new StringBuilder(str.length() + 39 + String.valueOf(str2).length());
            sb.append("Precache invalid numeric parameter '");
            sb.append(str);
            sb.append("': ");
            sb.append(str2);
            String string = sb.toString();
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi(string);
            return null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final /* bridge */ /* synthetic */ void zza(Object obj, Map map) {
        zzcif zzciiVar;
        int i;
        zzcgs zzcgsVar = (zzcgs) obj;
        if (com.google.android.gms.ads.internal.util.zze.zzm(3)) {
            JSONObject jSONObject = new JSONObject(map);
            jSONObject.remove("google.afma.Notify_dt");
            com.google.android.gms.ads.internal.util.client.zzo.zzd("Precache GMSG: ".concat(jSONObject.toString()));
        }
        zzchy<zzchx> zzchyVarZzB = com.google.android.gms.ads.internal.zzt.zzB();
        if (map.containsKey("abort")) {
            if (zzchyVarZzB.zza(zzcgsVar)) {
                return;
            }
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Precache abort but no precache task running.");
            return;
        }
        String str = (String) map.get("src");
        Integer numZzb = zzb(map, "periodicReportIntervalMs");
        Integer numZzb2 = zzb(map, "exoPlayerRenderingIntervalMs");
        Integer numZzb3 = zzb(map, "exoPlayerIdleIntervalMs");
        zzcgr zzcgrVar = new zzcgr((String) map.get("flags"));
        boolean z = zzcgrVar.zzk;
        if (str != null) {
            String[] strArr = {str};
            String str2 = (String) map.get("demuxed");
            zzchx zzchxVarZzb = null;
            if (str2 != null) {
                try {
                    JSONArray jSONArray = new JSONArray(str2);
                    String[] strArr2 = new String[jSONArray.length()];
                    i = 0;
                    for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                        try {
                            strArr2[i2] = jSONArray.getString(i2);
                        } catch (JSONException unused) {
                            com.google.android.gms.ads.internal.util.client.zzo.zzi("Malformed demuxed URL list for precache: ".concat(str2));
                            strArr = null;
                        }
                    }
                    strArr = strArr2;
                } catch (JSONException unused2) {
                    i = 0;
                }
            } else {
                i = 0;
            }
            if (strArr == null) {
                strArr = new String[1];
                strArr[i] = str;
            }
            if (z) {
                for (zzchx zzchxVar : zzchyVarZzB) {
                    if (zzchxVar.zza == zzcgsVar && str.equals(zzchxVar.zzd())) {
                        zzchxVarZzb = zzchxVar;
                        break;
                    }
                }
            } else {
                zzchxVarZzb = zzchyVarZzB.zzb(zzcgsVar);
            }
            if (zzchxVarZzb != null) {
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Precache task is already running.");
                return;
            }
            if (zzcgsVar.zzk() == null) {
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Precache requires a dependency provider.");
                return;
            }
            Integer numZzb4 = zzb(map, "player");
            if (numZzb4 == null) {
                numZzb4 = Integer.valueOf(i);
            }
            if (numZzb != null) {
                zzcgsVar.zzo(numZzb.intValue());
            }
            if (numZzb2 != null) {
                zzcgsVar.zzA(numZzb2.intValue());
            }
            if (numZzb3 != null) {
                zzcgsVar.zzB(numZzb3.intValue());
            }
            int iIntValue = numZzb4.intValue();
            zzchp zzchpVar = zzcgsVar.zzk().zzb;
            if (iIntValue > 0) {
                int i3 = zzcgrVar.zzg;
                int iZzQ = zzcgj.zzQ();
                if (iZzQ < i3) {
                    zzciiVar = new zzcio(zzcgsVar, zzcgrVar);
                } else {
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzr)).booleanValue()) {
                        iZzQ = zzcil.zzr();
                    }
                    zzciiVar = iZzQ < zzcgrVar.zzb ? new zzcil(zzcgsVar, zzcgrVar) : new zzcij(zzcgsVar);
                }
            } else {
                zzciiVar = new zzcii(zzcgsVar);
            }
            new zzchx(zzcgsVar, zzciiVar, str, strArr).zzb();
        } else {
            zzchx zzchxVarZzb2 = zzchyVarZzB.zzb(zzcgsVar);
            if (zzchxVarZzb2 == null) {
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Precache must specify a source.");
                return;
            }
            zzciiVar = zzchxVarZzb2.zzb;
        }
        Integer numZzb5 = zzb(map, "minBufferMs");
        if (numZzb5 != null) {
            zzciiVar.zzi(numZzb5.intValue());
        }
        Integer numZzb6 = zzb(map, "maxBufferMs");
        if (numZzb6 != null) {
            zzciiVar.zzh(numZzb6.intValue());
        }
        Integer numZzb7 = zzb(map, "bufferForPlaybackMs");
        if (numZzb7 != null) {
            zzciiVar.zzj(numZzb7.intValue());
        }
        Integer numZzb8 = zzb(map, "bufferForPlaybackAfterRebufferMs");
        if (numZzb8 != null) {
            zzciiVar.zzk(numZzb8.intValue());
        }
    }
}
