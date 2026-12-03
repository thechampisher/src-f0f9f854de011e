package com.google.android.gms.internal.ads;

import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbnr implements zzbov {
    zzbnr() {
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final /* bridge */ /* synthetic */ void zza(Object obj, Map map) {
        JSONObject jSONObjectZzd;
        zzcjz zzcjzVar = (zzcjz) obj;
        zzbkw zzbkwVarZzar = zzcjzVar.zzar();
        if (zzbkwVarZzar == null || (jSONObjectZzd = zzbkwVarZzar.zzd()) == null) {
            zzcjzVar.zzd("nativeClickMetaReady", new JSONObject());
        } else {
            zzcjzVar.zzd("nativeClickMetaReady", jSONObjectZzd);
        }
    }
}
