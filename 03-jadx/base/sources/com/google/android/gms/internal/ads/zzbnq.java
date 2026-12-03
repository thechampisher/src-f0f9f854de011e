package com.google.android.gms.internal.ads;

import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbnq implements zzbov {
    zzbnq() {
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final /* bridge */ /* synthetic */ void zza(Object obj, Map map) {
        JSONObject jSONObjectZzc;
        zzcjz zzcjzVar = (zzcjz) obj;
        zzbkw zzbkwVarZzar = zzcjzVar.zzar();
        if (zzbkwVarZzar == null || (jSONObjectZzc = zzbkwVarZzar.zzc()) == null) {
            zzcjzVar.zzd("nativeAdViewSignalsReady", new JSONObject());
        } else {
            zzcjzVar.zzd("nativeAdViewSignalsReady", jSONObjectZzc);
        }
    }
}
