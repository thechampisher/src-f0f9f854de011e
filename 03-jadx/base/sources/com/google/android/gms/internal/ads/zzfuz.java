package com.google.android.gms.internal.ads;

import android.os.Build;
import android.webkit.WebView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.gunes.tv.SearchKeyboardPreference;
import java.util.Date;
import java.util.Iterator;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzfuz {
    private final String zza;
    private zzfwb zzb;
    private long zzc;
    private int zzd;

    public zzfuz(String str) {
        zzp();
        this.zza = str;
        this.zzb = new zzfwb(null);
    }

    public void zza() {
    }

    public void zzb() {
        this.zzb.clear();
    }

    final void zzc(WebView webView) {
        this.zzb = new zzfwb(webView);
    }

    public final WebView zzd() {
        return (WebView) this.zzb.get();
    }

    public final boolean zze() {
        return this.zzb.get() != null;
    }

    public final void zzf(boolean z) {
        if (zze()) {
            zzfuq.zza().zzf(zzd(), this.zza, true != z ? "backgrounded" : "foregrounded");
        }
    }

    public final void zzg(boolean z) {
        if (zze()) {
            zzfuq.zza().zzg(zzd(), this.zza, true != z ? "unlocked" : TvContractCompat.Channels.COLUMN_LOCKED);
        }
    }

    public final void zzh(String str, long j) {
        if (j >= this.zzc) {
            this.zzd = 2;
            zzfuq.zza().zze(zzd(), this.zza, str);
        }
    }

    public final void zzi(String str, long j) {
        if (j < this.zzc || this.zzd == 3) {
            return;
        }
        this.zzd = 3;
        zzfuq.zza().zze(zzd(), this.zza, str);
    }

    public final void zzj(zzftm zzftmVar) {
        zzfuq.zza().zzb(zzd(), this.zza, zzftmVar.zzb());
    }

    public void zzk(zzftp zzftpVar, zzftn zzftnVar) {
        zzl(zzftpVar, zzftnVar, null);
    }

    protected final void zzl(zzftp zzftpVar, zzftn zzftnVar, JSONObject jSONObject) {
        String strZzh = zzftpVar.zzh();
        JSONObject jSONObject2 = new JSONObject();
        zzfvf.zzc(jSONObject2, "environment", SearchKeyboardPreference.TYPE_APP);
        zzfvf.zzc(jSONObject2, "adSessionType", zzftnVar.zzi());
        JSONObject jSONObject3 = new JSONObject();
        String str = Build.MANUFACTURER;
        String str2 = Build.MODEL;
        StringBuilder sb = new StringBuilder(String.valueOf(str).length() + 2 + String.valueOf(str2).length());
        sb.append(str);
        sb.append("; ");
        sb.append(str2);
        zzfvf.zzc(jSONObject3, "deviceType", sb.toString());
        zzfvf.zzc(jSONObject3, "osVersion", Integer.toString(Build.VERSION.SDK_INT));
        zzfvf.zzc(jSONObject3, "os", "Android");
        zzfvf.zzc(jSONObject2, "deviceInfo", jSONObject3);
        zzfvf.zzc(jSONObject2, "deviceCategory", zzfve.zzb().toString());
        JSONArray jSONArray = new JSONArray();
        jSONArray.put("clid");
        jSONArray.put("vlid");
        zzfvf.zzc(jSONObject2, "supports", jSONArray);
        JSONObject jSONObject4 = new JSONObject();
        zzfvf.zzc(jSONObject4, "partnerName", zzftnVar.zzc().zzb());
        zzfvf.zzc(jSONObject4, "partnerVersion", zzftnVar.zzc().zzc());
        zzfvf.zzc(jSONObject2, "omidNativeInfo", jSONObject4);
        JSONObject jSONObject5 = new JSONObject();
        zzfvf.zzc(jSONObject5, "libraryVersion", "1.5.2-google_20241009");
        zzfvf.zzc(jSONObject5, RemoteConfigConstants.RequestFieldKey.APP_ID, zzfuo.zza().zzb().getApplicationContext().getPackageName());
        zzfvf.zzc(jSONObject2, SearchKeyboardPreference.TYPE_APP, jSONObject5);
        if (zzftnVar.zzg() != null) {
            zzfvf.zzc(jSONObject2, "contentUrl", zzftnVar.zzg());
        }
        if (zzftnVar.zzh() != null) {
            zzfvf.zzc(jSONObject2, "customReferenceData", zzftnVar.zzh());
        }
        JSONObject jSONObject6 = new JSONObject();
        Iterator it = zzftnVar.zzd().iterator();
        if (it.hasNext()) {
            throw null;
        }
        zzfuq.zza().zzc(zzd(), strZzh, jSONObject2, jSONObject6, jSONObject);
    }

    public final void zzm() {
        zzfuq.zza().zzd(zzd(), this.zza);
    }

    public final void zzn(Date date) {
        if (date == null) {
            return;
        }
        JSONObject jSONObject = new JSONObject();
        zzfvf.zzc(jSONObject, "timestamp", Long.valueOf(date.getTime()));
        zzfuq.zza().zzi(zzd(), jSONObject);
    }

    public final void zzo(float f) {
        zzfuq.zza().zzh(zzd(), this.zza, f);
    }

    public final void zzp() {
        this.zzc = System.nanoTime();
        this.zzd = 1;
    }
}
