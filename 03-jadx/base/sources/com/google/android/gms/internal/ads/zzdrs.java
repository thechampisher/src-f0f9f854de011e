package com.google.android.gms.internal.ads;

import android.os.Bundle;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdrs {
    private final zzhbf zza;
    private final zzdsh zzb;
    private final zzdsm zzc;
    private final zzdyl zzd;

    zzdrs(zzhbf zzhbfVar, zzdsh zzdshVar, zzdsm zzdsmVar, zzdyl zzdylVar) {
        this.zza = zzhbfVar;
        this.zzb = zzdshVar;
        this.zzc = zzdsmVar;
        this.zzd = zzdylVar;
    }

    private final ListenableFuture zze(ListenableFuture listenableFuture, zzdxz zzdxzVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcU)).booleanValue()) {
            zzhav.zzr(listenableFuture, new zzdrp(this, zzdxzVar), this.zza);
        }
        return listenableFuture;
    }

    private static final boolean zzf(JSONObject jSONObject) {
        return jSONObject.optInt("template_id") == 3;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x00fa  */
    public final ListenableFuture zza(final zzfjv zzfjvVar, final zzfjk zzfjkVar, final JSONObject jSONObject, com.google.android.gms.ads.internal.zzb zzbVar, zzccs zzccsVar) {
        ListenableFuture listenableFutureZza;
        JSONArray jSONArrayOptJSONArray;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcP)).booleanValue()) {
            this.zzd.zzf(zzdxz.RENDERING_NATIVE_ASSETS_LOADING_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        final ListenableFuture listenableFutureSubmit = this.zza.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzdrr
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzb(zzfjvVar, zzfjkVar, jSONObject);
            }
        });
        zze(listenableFutureSubmit, zzdxz.NATIVE_ASSETS_LOADING_BASIC_END);
        zzdsh zzdshVar = this.zzb;
        final ListenableFuture listenableFutureZzb = zzdshVar.zzb(jSONObject, "images", zzdxz.NATIVE_ASSETS_LOADING_IMAGE_START);
        zze(listenableFutureZzb, zzdxz.NATIVE_ASSETS_LOADING_IMAGE_END);
        zzfjn zzfjnVar = zzfjvVar.zzb.zzb;
        final ListenableFuture listenableFutureZzc = zzdshVar.zzc(jSONObject, "images", zzfjkVar, zzfjnVar, zzbVar, zzccsVar);
        zze(listenableFutureZzc, zzdxz.NATIVE_ASSETS_LOADING_IMAGE_COMPOSITION_END);
        final ListenableFuture listenableFutureZza2 = zzdshVar.zza(jSONObject, "secondary_image", zzdxz.NATIVE_ASSETS_LOADING_LOGO_START);
        zze(listenableFutureZza2, zzdxz.NATIVE_ASSETS_LOADING_LOGO_END);
        final ListenableFuture listenableFutureZza3 = zzdshVar.zza(jSONObject, "app_icon", zzdxz.NATIVE_ASSETS_LOADING_ICON_START);
        zze(listenableFutureZza3, zzdxz.NATIVE_ASSETS_LOADING_ICON_END);
        final ListenableFuture listenableFutureZzd = zzdshVar.zzd(jSONObject, "attribution", zzdxz.NATIVE_ASSETS_LOADING_ATTRIBUTION_START);
        zze(listenableFutureZzd, zzdxz.NATIVE_ASSETS_LOADING_ATTRIBUTION_END);
        final ListenableFuture listenableFutureZzg = zzdshVar.zzg(jSONObject, zzfjkVar, zzfjnVar, zzbVar, zzccsVar);
        zze(listenableFutureZzg, zzdxz.NATIVE_ASSETS_LOADING_VIDEO_END);
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzov)).booleanValue() || !jSONObject.has("video")) {
            listenableFutureZza = zzhav.zza(new Bundle());
            break;
        }
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("video");
        if (jSONObjectOptJSONObject.has("flags") && (jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("flags")) != null) {
            int i = 0;
            while (true) {
                if (i < jSONArrayOptJSONArray.length()) {
                    JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject2 == null || !jSONObjectOptJSONObject2.optString("key").equals("afma_video_player_type")) {
                        i++;
                    } else {
                        try {
                            if (Integer.parseInt(jSONObjectOptJSONObject2.optString("value")) == 3) {
                                listenableFutureZza = this.zzb.zzf(listenableFutureZzg);
                                zze(listenableFutureZza, zzdxz.NATIVE_ASSETS_LOADING_MEDIA_END);
                                break;
                            }
                        } catch (NumberFormatException unused) {
                        }
                    }
                }
                listenableFutureZza = zzhav.zza(new Bundle());
                break;
            }
        }
        listenableFutureZza = zzhav.zza(new Bundle());
        break;
        final ListenableFuture listenableFutureZza4 = this.zzc.zza(jSONObject, "custom_assets");
        zze(listenableFutureZza4, zzdxz.NATIVE_ASSETS_LOADING_CUSTOM_END);
        final ListenableFuture listenableFutureZze = this.zzb.zze(jSONObject, zzbVar, zzccsVar);
        zze(listenableFutureZze, zzdxz.NATIVE_ASSETS_LOADING_OMID_END);
        ArrayList arrayList = new ArrayList();
        arrayList.add(listenableFutureSubmit);
        arrayList.add(listenableFutureZzb);
        arrayList.add(listenableFutureZzc);
        arrayList.add(listenableFutureZza2);
        arrayList.add(listenableFutureZza3);
        arrayList.add(listenableFutureZzd);
        arrayList.add(listenableFutureZzg);
        arrayList.add(listenableFutureZza);
        arrayList.add(listenableFutureZza4);
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgr)).booleanValue() || zzf(jSONObject)) {
            arrayList.add(listenableFutureZze);
        }
        final ListenableFuture listenableFuture = listenableFutureZza;
        return zzhav.zzn(arrayList).zza(new Callable() { // from class: com.google.android.gms.internal.ads.zzdrq
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc(listenableFutureSubmit, listenableFutureZzb, listenableFutureZza3, listenableFutureZza2, listenableFutureZzd, jSONObject, listenableFutureZzg, listenableFuture, listenableFutureZzc, listenableFutureZze, listenableFutureZza4);
            }
        }, this.zza);
    }

    final /* synthetic */ zzdoy zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, JSONObject jSONObject) throws zzeom {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcU)).booleanValue()) {
            this.zzd.zzf(zzdxz.NATIVE_ASSETS_LOADING_BASIC_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzdoy zzdoyVar = new zzdoy();
        zzdoyVar.zza(jSONObject.optInt("template_id", -1));
        zzdoyVar.zzl(jSONObject.optString("custom_template_id"));
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("omid_settings");
        zzdoyVar.zzv(jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("omid_partner_name") : null);
        zzfkd zzfkdVar = zzfjvVar.zza.zza;
        if (!zzfkdVar.zzh.contains(Integer.toString(zzdoyVar.zzx()))) {
            int iZzx = zzdoyVar.zzx();
            StringBuilder sb = new StringBuilder(String.valueOf(iZzx).length() + 21);
            sb.append("Invalid template ID: ");
            sb.append(iZzx);
            throw new zzeom(1, sb.toString());
        }
        if (zzdoyVar.zzx() == 3) {
            if (zzdoyVar.zzS() == null) {
                throw new zzeom(1, "No custom template id for custom template ad response.");
            }
            if (!zzfkdVar.zzi.contains(zzdoyVar.zzS())) {
                throw new zzeom(1, "Unexpected custom template id in the response.");
            }
        }
        zzdoyVar.zzi(jSONObject.optDouble("rating", -1.0d));
        String strOptString = jSONObject.optString("headline", null);
        if (zzfjkVar.zzM) {
            com.google.android.gms.ads.internal.zzt.zzc();
            String strZzB = com.google.android.gms.ads.internal.util.zzs.zzB();
            StringBuilder sb2 = new StringBuilder(String.valueOf(strZzB).length() + 3 + String.valueOf(strOptString).length());
            sb2.append(strZzB);
            sb2.append(" : ");
            sb2.append(strOptString);
            strOptString = sb2.toString();
        }
        zzdoyVar.zzs("headline", strOptString);
        zzdoyVar.zzs("body", jSONObject.optString("body", null));
        zzdoyVar.zzs("call_to_action", jSONObject.optString("call_to_action", null));
        zzdoyVar.zzs("store", jSONObject.optString("store", null));
        zzdoyVar.zzs(FirebaseAnalytics.Param.PRICE, jSONObject.optString(FirebaseAnalytics.Param.PRICE, null));
        zzdoyVar.zzs("advertiser", jSONObject.optString("advertiser", null));
        return zzdoyVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    final /* synthetic */ zzdoy zzc(ListenableFuture listenableFuture, ListenableFuture listenableFuture2, ListenableFuture listenableFuture3, ListenableFuture listenableFuture4, ListenableFuture listenableFuture5, JSONObject jSONObject, ListenableFuture listenableFuture6, ListenableFuture listenableFuture7, ListenableFuture listenableFuture8, ListenableFuture listenableFuture9, ListenableFuture listenableFuture10) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcP)).booleanValue()) {
            this.zzd.zzf(zzdxz.RENDERING_NATIVE_ASSETS_LOADING_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzdoy zzdoyVar = (zzdoy) listenableFuture.get();
        zzdoyVar.zzd((List) listenableFuture2.get());
        zzdoyVar.zzj((zzblj) listenableFuture3.get());
        zzdoyVar.zzk((zzblj) listenableFuture4.get());
        zzdoyVar.zzc((zzblc) listenableFuture5.get());
        zzdoyVar.zze(zzdsh.zzl(jSONObject));
        zzdoyVar.zzf(zzdsh.zzk(jSONObject));
        zzcjz zzcjzVar = (zzcjz) listenableFuture6.get();
        if (zzcjzVar != null) {
            zzdoyVar.zzm(zzcjzVar);
            zzdoyVar.zzg(zzcjzVar.zzE());
            zzdoyVar.zzb(zzcjzVar.zzh());
        }
        zzdoyVar.zzH().putAll((Bundle) listenableFuture7.get());
        zzcjz zzcjzVar2 = (zzcjz) listenableFuture8.get();
        if (zzcjzVar2 != null) {
            zzdoyVar.zzn(zzcjzVar2);
            zzdoyVar.zzh(zzcjzVar2.zzE());
        }
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgr)).booleanValue() || zzf(jSONObject)) {
            zzcjz zzcjzVar3 = (zzcjz) listenableFuture9.get();
            if (zzcjzVar3 != null) {
                zzdoyVar.zzo(zzcjzVar3);
            }
        } else {
            zzdoyVar.zzp(listenableFuture9);
            zzdoyVar.zzr(new zzcfb());
        }
        for (zzdsj zzdsjVar : (List) listenableFuture10.get()) {
            if (zzdsjVar.zza != 1) {
                zzdoyVar.zzt(zzdsjVar.zzb, zzdsjVar.zzd);
            } else {
                zzdoyVar.zzs(zzdsjVar.zzb, zzdsjVar.zzc);
            }
        }
        return zzdoyVar;
    }

    final /* synthetic */ zzdyl zzd() {
        return this.zzd;
    }
}
