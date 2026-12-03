package com.google.android.gms.internal.ads;

import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzehj implements zzbtg {
    zzehj() {
    }

    @Override // com.google.android.gms.internal.ads.zzbtg
    public final /* bridge */ /* synthetic */ JSONObject zzb(Object obj) throws JSONException {
        zzehk zzehkVar = (zzehk) obj;
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        JSONObject jSONObject3 = new JSONObject();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkF)).booleanValue()) {
            zzcak zzcakVar = zzehkVar.zzc;
            jSONObject2.put("ad_request_url", zzcakVar.zze());
            jSONObject2.put("ad_request_post_body", zzcakVar.zzd());
        }
        zzcak zzcakVar2 = zzehkVar.zzc;
        jSONObject2.put("base_url", zzcakVar2.zzc());
        jSONObject2.put("signals", zzehkVar.zzb);
        zzehq zzehqVar = zzehkVar.zza;
        jSONObject3.put("body", zzehqVar.zzc);
        jSONObject3.put("headers", com.google.android.gms.ads.internal.client.zzay.zza().zzm(zzehqVar.zzb));
        jSONObject3.put("response_code", zzehqVar.zza);
        jSONObject3.put("latency", zzehqVar.zzd);
        jSONObject.put("request", jSONObject2);
        jSONObject.put("response", jSONObject3);
        jSONObject.put("flags", zzcakVar2.zzh());
        return jSONObject;
    }
}
