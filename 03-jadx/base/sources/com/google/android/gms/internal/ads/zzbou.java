package com.google.android.gms.internal.ads;

import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.text.TextUtils;
import androidx.media3.exoplayer.upstream.CmcdData;
import com.google.common.util.concurrent.ListenableFuture;
import java.net.URISyntaxException;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbou {
    public static final zzbov zza = zzbot.zza;
    public static final zzbov zzb = zzbok.zza;
    public static final zzbov zzc = zzbol.zza;
    public static final zzbov zzd = new zzboc();
    public static final zzbov zze = new zzbod();
    public static final zzbov zzf = zzboq.zza;
    public static final zzbov zzg = new zzboe();
    public static final zzbov zzh = new zzbof();
    public static final zzbov zzi = zzbor.zza;
    public static final zzbov zzj = new zzbog();
    public static final zzbov zzk = new zzboh();
    public static final zzbov zzl = new zzcht();
    public static final zzbov zzm = new zzchu();
    public static final zzbov zzn = new zzbno();
    public static final zzbpm zzo = new zzbpm();
    public static final zzbov zzp = new zzboi();
    public static final zzbov zzq = new zzboj();
    public static final zzbov zzr = new zzbnp();
    public static final zzbov zzs = new zzbnq();
    public static final zzbov zzt = new zzbnr();
    public static final zzbov zzu = new zzbns();
    public static final zzbov zzv = new zzbnt();
    public static final zzbov zzw = new zzbnu();
    public static final zzbov zzx = new zzbnv();
    public static final zzbov zzy = new zzbnw();
    public static final zzbov zzz = new zzbnx();
    public static final zzbov zzA = new zzbny();
    public static final zzbov zzB = new zzboa();
    public static final zzbov zzC = new zzbob();

    public static ListenableFuture zza(zzcjz zzcjzVar, String str) {
        Uri uriZzd = Uri.parse(str);
        try {
            zzazz zzazzVarZzS = zzcjzVar.zzS();
            zzfkh zzfkhVarZzT = zzcjzVar.zzT();
            if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznu)).booleanValue() || zzfkhVarZzT == null) {
                if (zzazzVarZzS != null && zzazzVarZzS.zza(uriZzd)) {
                    uriZzd = zzazzVarZzS.zzd(uriZzd, zzcjzVar.getContext(), zzcjzVar.zzE(), zzcjzVar.zzj());
                }
            } else if (zzazzVarZzS != null && zzazzVarZzS.zza(uriZzd)) {
                uriZzd = zzfkhVarZzT.zza(uriZzd, zzcjzVar.getContext(), zzcjzVar.zzE(), zzcjzVar.zzj());
            }
        } catch (zzbaa unused) {
            String strConcat = "Unable to append parameter to URL: ".concat(str);
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi(strConcat);
        }
        Map map = new HashMap();
        if (zzcjzVar.zzC() != null) {
            map = zzcjzVar.zzC().zzaw;
        }
        final String strZzb = zzcdg.zzb(uriZzd, zzcjzVar.getContext(), map);
        long jLongValue = ((Long) zzbju.zze.zze()).longValue();
        if (jLongValue <= 0 || jLongValue > 260480000) {
            return zzhav.zza(strZzb);
        }
        zzhan zzhanVarZzw = zzhan.zzw(zzcjzVar.zzaF());
        zzbom zzbomVar = zzbom.zza;
        zzhbf zzhbfVar = zzcew.zzh;
        return (zzhan) zzhav.zzg((zzhan) zzhav.zzk((zzhan) zzhav.zzg(zzhanVarZzw, Throwable.class, zzbomVar, zzhbfVar), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzbon
            /* JADX WARN: Code duplicated, block: B:16:0x004f  */
            /* JADX WARN: Code duplicated, block: B:19:0x0059  */
            /* JADX WARN: Code duplicated, block: B:21:0x0067  */
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                String str2;
                String str3;
                Uri uri;
                String str4 = (String) obj;
                zzbov zzbovVar = zzbou.zza;
                String strReplace = strZzb;
                if (str4 != null) {
                    if (((Boolean) zzbju.zzf.zze()).booleanValue()) {
                        String[] strArr = {".doubleclick.net", ".googleadservices.com", ".googlesyndication.com"};
                        String host = Uri.parse(strReplace).getHost();
                        for (int i2 = 0; i2 < 3; i2++) {
                            if (host.endsWith(strArr[i2])) {
                                str2 = (String) zzbju.zza.zze();
                                str3 = (String) zzbju.zzb.zze();
                                if (!TextUtils.isEmpty(str2)) {
                                    strReplace = strReplace.replace(str2, str4);
                                }
                                if (!TextUtils.isEmpty(str3)) {
                                    uri = Uri.parse(strReplace);
                                    if (!TextUtils.isEmpty(uri.getQueryParameter(str3))) {
                                        break;
                                    }
                                    return uri.buildUpon().appendQueryParameter(str3, str4).toString();
                                }
                                break;
                            }
                        }
                    } else {
                        str2 = (String) zzbju.zza.zze();
                        str3 = (String) zzbju.zzb.zze();
                        if (!TextUtils.isEmpty(str2)) {
                            strReplace = strReplace.replace(str2, str4);
                        }
                        if (!TextUtils.isEmpty(str3)) {
                            uri = Uri.parse(strReplace);
                            if (!TextUtils.isEmpty(uri.getQueryParameter(str3))) {
                                return uri.buildUpon().appendQueryParameter(str3, str4).toString();
                            }
                        }
                    }
                }
                return strReplace;
            }
        }, zzhbfVar), Throwable.class, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzboo
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                Throwable th = (Throwable) obj;
                zzbov zzbovVar = zzbou.zza;
                if (((Boolean) zzbju.zzi.zze()).booleanValue()) {
                    com.google.android.gms.ads.internal.zzt.zzh().zzg(th, "prepareClickUrl.attestation2");
                }
                return strZzb;
            }
        }, zzhbfVar);
    }

    public static zzbov zzb(final zzdkd zzdkdVar, final zzcso zzcsoVar) {
        return new zzbov() { // from class: com.google.android.gms.internal.ads.zzbop
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, Map map) {
                zzcjz zzcjzVar = (zzcjz) obj;
                zzbou.zzc(map, zzdkdVar);
                final String str = (String) map.get("u");
                if (str == null) {
                    int i = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("URL missing from click GMSG.");
                    return;
                }
                final zzcso zzcsoVar2 = zzcsoVar;
                zzhan zzhanVarZzw = zzhan.zzw(zzbou.zza(zzcjzVar, str));
                zzhad zzhadVar = new zzhad() { // from class: com.google.android.gms.internal.ads.zzbos
                    @Override // com.google.android.gms.internal.ads.zzhad
                    public final /* synthetic */ ListenableFuture zza(Object obj2) {
                        zzcso zzcsoVar3;
                        String str2 = (String) obj2;
                        zzbov zzbovVar = zzbou.zza;
                        return (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlu)).booleanValue() && (zzcsoVar3 = zzcsoVar2) != null && zzcso.zzc(str)) ? zzcsoVar3.zzb(str2, com.google.android.gms.ads.internal.client.zzay.zzh()) : zzhav.zza(str2);
                    }
                };
                zzhbf zzhbfVar = zzcew.zza;
                zzhav.zzr((zzhan) zzhav.zzj(zzhanVarZzw, zzhadVar, zzhbfVar), new zzbnz(zzcjzVar), zzhbfVar);
            }
        };
    }

    public static void zzc(Map map, zzdkd zzdkdVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzme)).booleanValue() && map.containsKey("sc") && ((String) map.get("sc")).equals("1") && zzdkdVar != null) {
            zzdkdVar.zzdu();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void zze(zzcll zzcllVar, Map map) {
        Intent uri;
        PackageManager packageManager = zzcllVar.getContext().getPackageManager();
        try {
            try {
                JSONArray jSONArray = new JSONObject((String) map.get("data")).getJSONArray("intents");
                JSONObject jSONObject = new JSONObject();
                for (int i = 0; i < jSONArray.length(); i++) {
                    try {
                        JSONObject jSONObject2 = jSONArray.getJSONObject(i);
                        String strOptString = jSONObject2.optString("id");
                        String strOptString2 = jSONObject2.optString("u");
                        String strOptString3 = jSONObject2.optString(CmcdData.OBJECT_TYPE_INIT_SEGMENT);
                        String strOptString4 = jSONObject2.optString(CmcdData.OBJECT_TYPE_MANIFEST);
                        String strOptString5 = jSONObject2.optString("p");
                        String strOptString6 = jSONObject2.optString("c");
                        String strOptString7 = jSONObject2.optString("intent_url");
                        ResolveInfo resolveInfoResolveActivity = null;
                        if (TextUtils.isEmpty(strOptString7)) {
                            uri = null;
                        } else {
                            try {
                                uri = Intent.parseUri(strOptString7, 0);
                            } catch (URISyntaxException e) {
                                String.valueOf(strOptString7);
                                String strValueOf = String.valueOf(strOptString7);
                                int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                                com.google.android.gms.ads.internal.util.client.zzo.zzg("Error parsing the url: ".concat(strValueOf), e);
                                uri = null;
                            }
                        }
                        if (uri == null) {
                            uri = new Intent();
                            if (!TextUtils.isEmpty(strOptString2)) {
                                uri.setData(Uri.parse(strOptString2));
                            }
                            if (!TextUtils.isEmpty(strOptString3)) {
                                uri.setAction(strOptString3);
                            }
                            if (!TextUtils.isEmpty(strOptString4)) {
                                uri.setType(strOptString4);
                            }
                            if (!TextUtils.isEmpty(strOptString5)) {
                                uri.setPackage(strOptString5);
                            }
                            if (!TextUtils.isEmpty(strOptString6)) {
                                String[] strArrSplit = strOptString6.split("/", 2);
                                if (strArrSplit.length == 2) {
                                    uri.setComponent(new ComponentName(strArrSplit[0], strArrSplit[1]));
                                }
                            }
                        }
                        Intent intent = uri;
                        try {
                            resolveInfoResolveActivity = packageManager.resolveActivity(intent, 65536);
                        } catch (NullPointerException e2) {
                            com.google.android.gms.ads.internal.zzt.zzh().zzg(e2, intent.toString());
                        }
                        try {
                            jSONObject.put(strOptString, resolveInfoResolveActivity != null);
                        } catch (JSONException e3) {
                            int i3 = com.google.android.gms.ads.internal.util.zze.zza;
                            com.google.android.gms.ads.internal.util.client.zzo.zzg("Error constructing openable urls response.", e3);
                        }
                    } catch (JSONException e4) {
                        int i4 = com.google.android.gms.ads.internal.util.zze.zza;
                        com.google.android.gms.ads.internal.util.client.zzo.zzg("Error parsing the intent data.", e4);
                    }
                }
                ((zzbrr) zzcllVar).zzd("openableIntents", jSONObject);
            } catch (JSONException unused) {
                ((zzbrr) zzcllVar).zzd("openableIntents", new JSONObject());
            }
        } catch (JSONException unused2) {
            ((zzbrr) zzcllVar).zzd("openableIntents", new JSONObject());
        }
    }
}
