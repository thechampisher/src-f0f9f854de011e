package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Base64;
import com.google.android.gms.ads.AdSize;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.util.concurrent.ListenableFuture;
import fi.iki.elonen.NanoHTTPD;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdsh {
    private final Context zza;
    private final zzdrn zzb;
    private final zzazz zzc;
    private final VersionInfoParcel zzd;
    private final com.google.android.gms.ads.internal.zza zze;
    private final zzbgu zzf;
    private final Executor zzg;
    private final zzbky zzh;
    private final zzdsz zzi;
    private final zzdvn zzj;
    private final ScheduledExecutorService zzk;
    private final zzdui zzl;
    private final zzdyq zzm;
    private final zzfrf zzn;
    private final zzejl zzo;
    private final zzejw zzp;
    private final zzfkh zzq;
    private final zzdyl zzr;
    private final zzdzt zzs;

    public zzdsh(Context context, zzdrn zzdrnVar, zzazz zzazzVar, VersionInfoParcel versionInfoParcel, com.google.android.gms.ads.internal.zza zzaVar, zzbgu zzbguVar, Executor executor, zzfkd zzfkdVar, zzdsz zzdszVar, zzdvn zzdvnVar, ScheduledExecutorService scheduledExecutorService, zzdyq zzdyqVar, zzfrf zzfrfVar, zzejl zzejlVar, zzdui zzduiVar, zzejw zzejwVar, zzfkh zzfkhVar, zzdyl zzdylVar, zzdzt zzdztVar) {
        this.zza = context;
        this.zzb = zzdrnVar;
        this.zzc = zzazzVar;
        this.zzd = versionInfoParcel;
        this.zze = zzaVar;
        this.zzf = zzbguVar;
        this.zzg = executor;
        this.zzh = zzfkdVar.zzj;
        this.zzi = zzdszVar;
        this.zzj = zzdvnVar;
        this.zzk = scheduledExecutorService;
        this.zzm = zzdyqVar;
        this.zzn = zzfrfVar;
        this.zzo = zzejlVar;
        this.zzl = zzduiVar;
        this.zzp = zzejwVar;
        this.zzq = zzfkhVar;
        this.zzr = zzdylVar;
        this.zzs = zzdztVar;
    }

    public static final com.google.android.gms.ads.internal.client.zzew zzk(JSONObject jSONObject) {
        JSONObject jSONObjectOptJSONObject;
        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("mute");
        if (jSONObjectOptJSONObject2 == null || (jSONObjectOptJSONObject = jSONObjectOptJSONObject2.optJSONObject("default_reason")) == null) {
            return null;
        }
        return zzs(jSONObjectOptJSONObject);
    }

    public static final List zzl(JSONObject jSONObject) {
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("mute");
        if (jSONObjectOptJSONObject == null) {
            return zzgvm.zzi();
        }
        JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("reasons");
        if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0) {
            return zzgvm.zzi();
        }
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            com.google.android.gms.ads.internal.client.zzew zzewVarZzs = zzs(jSONArrayOptJSONArray.optJSONObject(i));
            if (zzewVarZzs != null) {
                arrayList.add(zzewVarZzs);
            }
        }
        return zzgvm.zzq(arrayList);
    }

    private final ListenableFuture zzm(JSONArray jSONArray, boolean z, boolean z2, zzdxz zzdxzVar) {
        if (jSONArray == null || jSONArray.length() <= 0) {
            return zzhav.zza(Collections.EMPTY_LIST);
        }
        ArrayList arrayList = new ArrayList();
        int length = z2 ? jSONArray.length() : 1;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcU)).booleanValue()) {
            this.zzr.zzf(zzdxzVar.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        for (int i = 0; i < length; i++) {
            arrayList.add(zzn(jSONArray.optJSONObject(i), z, null));
        }
        return zzhav.zzk(zzhav.zzm(arrayList), zzdsg.zza, this.zzg);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0055  */
    private final ListenableFuture zzn(JSONObject jSONObject, boolean z, zzdxz zzdxzVar) {
        HashMap map;
        if (jSONObject == null) {
            return zzhav.zza(null);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeP)).booleanValue()) {
            if (jSONObject.has((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeQ))) {
                HashMap map2 = new HashMap();
                for (String str : ((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeR)).split(",")) {
                    try {
                        map2.put(str, jSONObject.getString(str));
                    } catch (JSONException unused) {
                    }
                }
                map = map2;
            } else {
                map = null;
            }
        } else {
            map = null;
        }
        final String strOptString = jSONObject.optString(ImagesContract.URL);
        if (TextUtils.isEmpty(strOptString) && map == null) {
            return zzhav.zza(null);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcU)).booleanValue() && zzdxzVar != null) {
            this.zzr.zzf(zzdxzVar.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        final double dOptDouble = jSONObject.optDouble("scale", 1.0d);
        boolean zOptBoolean = jSONObject.optBoolean("is_transparent", true);
        final int iOptInt = jSONObject.optInt("width", -1);
        final int iOptInt2 = jSONObject.optInt("height", -1);
        if (z || map != null) {
            return zzhav.zza(new zzbku(null, Uri.parse(strOptString), dOptDouble, iOptInt, iOptInt2, map));
        }
        return zzq("NativeAssetsLoader.loadImage", jSONObject.optBoolean("require"), zzhav.zzk(this.zzb.zza(strOptString, dOptDouble, zOptBoolean), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzdrw
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return new zzbku(new BitmapDrawable(Resources.getSystem(), (Bitmap) obj), Uri.parse(strOptString), dOptDouble, iOptInt, iOptInt2, null);
            }
        }, this.zzg), null);
    }

    private static Integer zzo(JSONObject jSONObject, String str) {
        try {
            JSONObject jSONObject2 = jSONObject.getJSONObject(str);
            return Integer.valueOf(Color.rgb(jSONObject2.getInt("r"), jSONObject2.getInt("g"), jSONObject2.getInt("b")));
        } catch (JSONException unused) {
            return null;
        }
    }

    private final ListenableFuture zzp(JSONObject jSONObject, zzfjk zzfjkVar, zzfjn zzfjnVar, com.google.android.gms.ads.internal.zzb zzbVar, zzccs zzccsVar) {
        final ListenableFuture listenableFutureZzb = this.zzi.zzb(jSONObject.optString("base_url"), jSONObject.optString("html"), zzfjkVar, zzfjnVar, zzr(jSONObject.optInt("width", 0), jSONObject.optInt("height", 0)), zzbVar, zzccsVar);
        return zzhav.zzj(listenableFutureZzb, new zzhad() { // from class: com.google.android.gms.internal.ads.zzdsb
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) throws zzeom {
                zzcjz zzcjzVar = (zzcjz) obj;
                if (zzcjzVar == null || zzcjzVar.zzh() == null) {
                    throw new zzeom(1, "Retrieve video view in html5 ad response failed.");
                }
                return listenableFutureZzb;
            }
        }, zzcew.zzh);
    }

    private final ListenableFuture zzq(String str, boolean z, final ListenableFuture listenableFuture, Object obj) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcV)).booleanValue()) {
            zzcez.zza(listenableFuture, str, this.zzg);
        }
        if (z) {
            return zzhav.zzj(listenableFuture, new zzhad() { // from class: com.google.android.gms.internal.ads.zzdsd
                @Override // com.google.android.gms.internal.ads.zzhad
                public final /* synthetic */ ListenableFuture zza(Object obj2) {
                    return obj2 != null ? listenableFuture : zzhav.zzc(new zzeom(1, "Retrieve required value in native ad response failed."));
                }
            }, zzcew.zzh);
        }
        final Object obj2 = null;
        return zzhav.zzh(listenableFuture, Exception.class, new zzhad(obj2) { // from class: com.google.android.gms.internal.ads.zzdsc
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj3) {
                com.google.android.gms.ads.internal.util.zze.zzb("Error during loading assets.", (Exception) obj3);
                return zzhav.zza(null);
            }
        }, zzcew.zzh);
    }

    private static final com.google.android.gms.ads.internal.client.zzew zzs(JSONObject jSONObject) {
        if (jSONObject == null) {
            return null;
        }
        String strOptString = jSONObject.optString("reason");
        String strOptString2 = jSONObject.optString("ping_url");
        if (TextUtils.isEmpty(strOptString) || TextUtils.isEmpty(strOptString2)) {
            return null;
        }
        return new com.google.android.gms.ads.internal.client.zzew(strOptString, strOptString2);
    }

    public final ListenableFuture zza(JSONObject jSONObject, String str, zzdxz zzdxzVar) {
        return zzn(jSONObject.optJSONObject(str), this.zzh.zzb, zzdxzVar);
    }

    public final ListenableFuture zzb(JSONObject jSONObject, String str, zzdxz zzdxzVar) {
        zzbky zzbkyVar = this.zzh;
        return zzm(jSONObject.optJSONArray("images"), zzbkyVar.zzb, zzbkyVar.zzd, zzdxzVar);
    }

    public final ListenableFuture zzc(JSONObject jSONObject, String str, final zzfjk zzfjkVar, final zzfjn zzfjnVar, final com.google.android.gms.ads.internal.zzb zzbVar, final zzccs zzccsVar) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlt)).booleanValue()) {
            return zzhav.zza(null);
        }
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("images");
        if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0) {
            return zzhav.zza(null);
        }
        JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(0);
        if (jSONObjectOptJSONObject == null) {
            return zzhav.zza(null);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeP)).booleanValue()) {
            if (jSONObjectOptJSONObject.has((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeQ))) {
                return zzhav.zza(null);
            }
        }
        final String strOptString = jSONObjectOptJSONObject.optString("base_url");
        final String strOptString2 = jSONObjectOptJSONObject.optString("html");
        final com.google.android.gms.ads.internal.client.zzr zzrVarZzr = zzr(jSONObjectOptJSONObject.optInt("width", 0), jSONObjectOptJSONObject.optInt("height", 0));
        if (TextUtils.isEmpty(strOptString2)) {
            return zzhav.zza(null);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcU)).booleanValue()) {
            this.zzr.zzf(zzdxz.NATIVE_ASSETS_LOADING_IMAGE_COMPOSITION_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        final ListenableFuture listenableFutureZzj = zzhav.zzj(zzhav.zza(null), new zzhad() { // from class: com.google.android.gms.internal.ads.zzdrx
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzh(zzrVarZzr, zzfjkVar, zzfjnVar, zzbVar, zzccsVar, strOptString, strOptString2, obj);
            }
        }, zzcew.zzf);
        ListenableFuture listenableFutureZzj2 = zzhav.zzj(listenableFutureZzj, new zzhad() { // from class: com.google.android.gms.internal.ads.zzdry
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) throws zzeom {
                if (((zzcjz) obj) != null) {
                    return listenableFutureZzj;
                }
                throw new zzeom(1, "Retrieve Web View from image ad response failed.");
            }
        }, zzcew.zzh);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcV)).booleanValue()) {
            zzcez.zza(listenableFutureZzj2, "NativeAssetsLoader.loadImageHtml", this.zzg);
        }
        return listenableFutureZzj2;
    }

    public final ListenableFuture zzd(JSONObject jSONObject, String str, zzdxz zzdxzVar) {
        final JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("attribution");
        if (jSONObjectOptJSONObject == null) {
            return zzhav.zza(null);
        }
        JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("images");
        JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("image");
        if (jSONArrayOptJSONArray == null && jSONObjectOptJSONObject2 != null) {
            jSONArrayOptJSONArray = new JSONArray();
            jSONArrayOptJSONArray.put(jSONObjectOptJSONObject2);
        }
        return zzq("NativeAssetsLoader.loadAttributionInfo", jSONObjectOptJSONObject.optBoolean("require"), zzhav.zzk(zzm(jSONArrayOptJSONArray, false, true, zzdxzVar), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzdrz
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return this.zza.zzi(jSONObjectOptJSONObject, (List) obj);
            }
        }, this.zzg), null);
    }

    public final ListenableFuture zze(JSONObject jSONObject, final com.google.android.gms.ads.internal.zzb zzbVar, final zzccs zzccsVar) {
        if (!jSONObject.optBoolean("enable_omid")) {
            return zzhav.zza(null);
        }
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("omid_settings");
        if (jSONObjectOptJSONObject == null) {
            return zzhav.zza(null);
        }
        final String strOptString = jSONObjectOptJSONObject.optString("omid_html");
        if (TextUtils.isEmpty(strOptString)) {
            return zzhav.zza(null);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcU)).booleanValue()) {
            this.zzr.zzf(zzdxz.NATIVE_ASSETS_LOADING_OMID_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        ListenableFuture listenableFutureZzj = zzhav.zzj(zzhav.zza(null), new zzhad() { // from class: com.google.android.gms.internal.ads.zzdsa
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzj(strOptString, zzccsVar, zzbVar, obj);
            }
        }, zzcew.zzf);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcV)).booleanValue()) {
            zzcez.zza(listenableFutureZzj, "NativeAssetsLoader.omidWebView", this.zzg);
        }
        return listenableFutureZzj;
    }

    public final ListenableFuture zzf(ListenableFuture listenableFuture) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcU)).booleanValue()) {
            this.zzr.zzf(zzdxz.NATIVE_ASSETS_LOADING_MEDIA_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzcfb zzcfbVar = new zzcfb();
        zzhav.zzr(listenableFuture, new zzdrv(this, zzcfbVar), zzcew.zzf);
        return zzcfbVar;
    }

    public final ListenableFuture zzg(JSONObject jSONObject, zzfjk zzfjkVar, zzfjn zzfjnVar, com.google.android.gms.ads.internal.zzb zzbVar, zzccs zzccsVar) {
        zzdsh zzdshVar;
        ListenableFuture listenableFutureZza;
        JSONObject jSONObjectZzi = com.google.android.gms.ads.internal.util.zzbp.zzi(jSONObject, "html_containers", "instream");
        if (jSONObjectZzi != null) {
            return zzp(jSONObjectZzi, zzfjkVar, zzfjnVar, zzbVar, zzccsVar);
        }
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("video");
        if (jSONObjectOptJSONObject == null) {
            return zzhav.zza(null);
        }
        String strOptString = jSONObjectOptJSONObject.optString("vast_xml");
        boolean z = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzls)).booleanValue() && jSONObjectOptJSONObject.has("html");
        if (TextUtils.isEmpty(strOptString) && !z) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Required field 'vast_xml' or 'html' is missing");
            return zzhav.zza(null);
        }
        if (z) {
            zzdshVar = this;
            listenableFutureZza = zzdshVar.zzp(jSONObjectOptJSONObject, zzfjkVar, zzfjnVar, zzbVar, zzccsVar);
        } else {
            zzdshVar = this;
            listenableFutureZza = zzdshVar.zzi.zza(jSONObjectOptJSONObject, zzbVar, zzccsVar);
        }
        return zzq(true != z ? "NativeAssetsLoader.loadVideoView" : "NativeAssetsLoader.loadVideoHtml", false, zzhav.zzi(listenableFutureZza, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeH)).intValue(), TimeUnit.SECONDS, zzdshVar.zzk), null);
    }

    final /* synthetic */ ListenableFuture zzh(com.google.android.gms.ads.internal.client.zzr zzrVar, zzfjk zzfjkVar, zzfjn zzfjnVar, com.google.android.gms.ads.internal.zzb zzbVar, zzccs zzccsVar, String str, String str2, Object obj) throws zzcko {
        zzdzt zzdztVar;
        zzcjz zzcjzVarZza = this.zzj.zza(zzrVar, zzfjkVar, zzfjnVar);
        final zzcfa zzcfaVarZza = zzcfa.zza(zzcjzVarZza);
        zzduf zzdufVarZza = this.zzl.zza();
        zzclx zzclxVarZzP = zzcjzVarZza.zzP();
        zzbhm zzbhmVar = zzbhv.zzpe;
        zzclxVarZzP.zzab(zzdufVarZza, zzdufVarZza, zzdufVarZza, zzdufVarZza, zzdufVarZza, false, null, !((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue() ? new com.google.android.gms.ads.internal.zzb(this.zza, null, null) : zzbVar, null, true != ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue() ? null : zzccsVar, this.zzo, this.zzn, this.zzm, null, zzdufVarZza, null, null, null, null, null, null, null);
        zzcjzVarZza.zzab("/getNativeAdViewSignals", zzbou.zzs);
        zzcjzVarZza.zzab("/getNativeClickMeta", zzbou.zzt);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziK)).booleanValue()) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziM)).booleanValue() && (zzdztVar = this.zzs) != null) {
                zzcjzVarZza.zzab("/onDeviceStorageEvent", new zzbpd(zzdztVar));
            }
        }
        zzcjzVarZza.zzP().zzS(true);
        zzcjzVarZza.zzP().zzG(new zzclv() { // from class: com.google.android.gms.internal.ads.zzdsf
            @Override // com.google.android.gms.internal.ads.zzclv
            public final /* synthetic */ void zza(boolean z, int i, String str3, String str4) {
                zzcfa zzcfaVar = zzcfaVarZza;
                if (z) {
                    zzcfaVar.zzb();
                    return;
                }
                int length = String.valueOf(i).length();
                StringBuilder sb = new StringBuilder(length + 58 + String.valueOf(str3).length() + 15 + String.valueOf(str4).length());
                sb.append("Image Web View failed to load. Error code: ");
                sb.append(i);
                sb.append(", Description: ");
                sb.append(str3);
                sb.append(", Failing URL: ");
                sb.append(str4);
                zzcfaVar.zzd(new zzeom(1, sb.toString()));
            }
        });
        zzcjzVarZza.zzau(str, str2, null);
        return zzcfaVarZza;
    }

    final /* synthetic */ zzbkr zzi(JSONObject jSONObject, List list) {
        if (list == null || list.isEmpty()) {
            return null;
        }
        String strOptString = jSONObject.optString("text");
        Integer numZzo = zzo(jSONObject, "bg_color");
        Integer numZzo2 = zzo(jSONObject, "text_color");
        int iOptInt = jSONObject.optInt("text_size", -1);
        boolean zOptBoolean = jSONObject.optBoolean("allow_pub_rendering");
        int iOptInt2 = jSONObject.optInt("animation_ms", 1000);
        return new zzbkr(strOptString, list, numZzo, numZzo2, iOptInt > 0 ? Integer.valueOf(iOptInt) : null, jSONObject.optInt("presentation_ms", 4000) + iOptInt2, this.zzh.zze, zOptBoolean);
    }

    final /* synthetic */ ListenableFuture zzj(String str, zzccs zzccsVar, com.google.android.gms.ads.internal.zzb zzbVar, Object obj) throws zzcko {
        com.google.android.gms.ads.internal.zzt.zzd();
        Context context = this.zza;
        zzejw zzejwVar = this.zzp;
        zzcjz zzcjzVarZza = zzckp.zza(context, zzcmj.zzb(), "native-omid", false, false, this.zzc, null, this.zzd, null, null, this.zze, this.zzf, null, null, zzejwVar, this.zzq, this.zzm);
        final zzcfa zzcfaVarZza = zzcfa.zza(zzcjzVarZza);
        zzcjzVarZza.zzP().zzG(new zzclv() { // from class: com.google.android.gms.internal.ads.zzdse
            @Override // com.google.android.gms.internal.ads.zzclv
            public final /* synthetic */ void zza(boolean z, int i, String str2, String str3) {
                zzcfaVarZza.zzb();
            }
        });
        zzcjzVarZza.loadData(Base64.encodeToString(str.getBytes(), 1), NanoHTTPD.MIME_HTML, "base64");
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpe)).booleanValue()) {
            if (zzccsVar != null) {
                zzcjzVarZza.zzP().zzj(zzccsVar);
            }
            zzcjzVarZza.zzP().zzi(zzbVar);
        }
        return zzcfaVarZza;
    }

    private final com.google.android.gms.ads.internal.client.zzr zzr(int i, int i2) {
        if (i == 0) {
            if (i2 == 0) {
                return com.google.android.gms.ads.internal.client.zzr.zzb();
            }
            i = 0;
        }
        return new com.google.android.gms.ads.internal.client.zzr(this.zza, new AdSize(i, i2));
    }
}
