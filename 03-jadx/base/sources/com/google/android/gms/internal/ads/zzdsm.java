package com.google.android.gms.internal.ads;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.ArrayList;
import java.util.Collections;
import java.util.concurrent.Executor;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdsm {
    private final Executor zza;
    private final zzdsh zzb;
    private final zzdyl zzc;

    zzdsm(Executor executor, zzdsh zzdshVar, zzdyl zzdylVar) {
        this.zza = executor;
        this.zzb = zzdshVar;
        this.zzc = zzdylVar;
    }

    public final ListenableFuture zza(JSONObject jSONObject, String str) {
        ListenableFuture listenableFutureZza;
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("custom_assets");
        if (jSONArrayOptJSONArray == null) {
            return zzhav.zza(Collections.EMPTY_LIST);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcU)).booleanValue()) {
            this.zzc.zzf(zzdxz.NATIVE_ASSETS_LOADING_CUSTOM_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        ArrayList arrayList = new ArrayList();
        int length = jSONArrayOptJSONArray.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject == null) {
                listenableFutureZza = zzhav.zza(null);
            } else {
                final String strOptString = jSONObjectOptJSONObject.optString("name");
                if (strOptString == null) {
                    listenableFutureZza = zzhav.zza(null);
                } else {
                    String strOptString2 = jSONObjectOptJSONObject.optString("type");
                    listenableFutureZza = TypedValues.Custom.S_STRING.equals(strOptString2) ? zzhav.zza(new zzdsj(strOptString, jSONObjectOptJSONObject.optString("string_value"))) : "image".equals(strOptString2) ? zzhav.zzk(this.zzb.zza(jSONObjectOptJSONObject, "image_value", null), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzdsk
                        @Override // com.google.android.gms.internal.ads.zzgsa
                        public final /* synthetic */ Object apply(Object obj) {
                            return new zzdsj(strOptString, (zzbku) obj);
                        }
                    }, this.zza) : zzhav.zza(null);
                }
            }
            arrayList.add(listenableFutureZza);
        }
        return zzhav.zzk(zzhav.zzm(arrayList), zzdsl.zza, this.zza);
    }
}
