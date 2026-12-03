package com.google.android.gms.internal.ads;

import android.net.Uri;
import android.text.TextUtils;
import android.webkit.JavascriptInterface;
import com.google.mlkit.nl.translate.TranslateLanguage;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzclk {
    private final zzclj zza;
    private final zzcll zzb;

    public zzclk(zzcll zzcllVar, zzclj zzcljVar) {
        this.zza = zzcljVar;
        this.zzb = zzcllVar;
    }

    @JavascriptInterface
    public String getClickSignals(String str) {
        if (TextUtils.isEmpty(str)) {
            com.google.android.gms.ads.internal.util.zze.zza("Click string is empty, not proceeding.");
            return "";
        }
        zzcll zzcllVar = this.zzb;
        zzazz zzazzVarZzS = ((zzcls) zzcllVar).zzS();
        if (zzazzVarZzS == null) {
            com.google.android.gms.ads.internal.util.zze.zza("Signal utils is empty, ignoring.");
            return "";
        }
        zzazu zzazuVarZzb = zzazzVarZzS.zzb();
        if (zzazuVarZzb == null) {
            com.google.android.gms.ads.internal.util.zze.zza("Signals object is empty, ignoring.");
            return "";
        }
        if (zzcllVar.getContext() != null) {
            return zzazuVarZzb.zzf(zzcllVar.getContext(), str, ((zzclu) zzcllVar).zzE(), zzcllVar.zzj());
        }
        com.google.android.gms.ads.internal.util.zze.zza("Context is null, ignoring.");
        return "";
    }

    @JavascriptInterface
    public String getViewSignals() {
        zzcll zzcllVar = this.zzb;
        zzazz zzazzVarZzS = ((zzcls) zzcllVar).zzS();
        if (zzazzVarZzS == null) {
            com.google.android.gms.ads.internal.util.zze.zza("Signal utils is empty, ignoring.");
            return "";
        }
        zzazu zzazuVarZzb = zzazzVarZzS.zzb();
        if (zzazuVarZzb == null) {
            com.google.android.gms.ads.internal.util.zze.zza("Signals object is empty, ignoring.");
            return "";
        }
        if (zzcllVar.getContext() != null) {
            return zzazuVarZzb.zzj(zzcllVar.getContext(), ((zzclu) zzcllVar).zzE(), zzcllVar.zzj());
        }
        com.google.android.gms.ads.internal.util.zze.zza("Context is null, ignoring.");
        return "";
    }

    @JavascriptInterface
    public String getViewSignalsJson() {
        zzcll zzcllVar = this.zzb;
        zzbhv.zza(zzcllVar.getContext());
        String viewSignals = getViewSignals();
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzph)).booleanValue()) {
            return viewSignals;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(TranslateLanguage.MALAY, viewSignals);
            zzclx zzclxVarZzP = ((zzcjz) zzcllVar).zzP();
            zzdas zzdasVarZzK = zzclxVarZzP != null ? zzclxVarZzP.zzK() : null;
            if (zzdasVarZzK != null) {
                long jZza = zzdasVarZzK.zza();
                if (jZza > 0) {
                    jSONObject.put("plcmtid", jZza);
                }
            }
            return jSONObject.toString();
        } catch (JSONException e) {
            com.google.android.gms.ads.internal.util.zze.zzb("Error constructing JSON.", e);
            return "";
        }
    }

    @JavascriptInterface
    public void notify(final String str) {
        if (!TextUtils.isEmpty(str)) {
            com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzclh
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zza(str);
                }
            });
        } else {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("URL is empty, ignoring message");
        }
    }

    final /* synthetic */ void zza(String str) {
        this.zza.zza(Uri.parse(str));
    }
}
