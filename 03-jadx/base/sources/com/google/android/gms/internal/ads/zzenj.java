package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.common.util.PlatformVersion;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.concurrent.Callable;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzenj implements zzend {
    private final zzdnh zza;
    private final zzhbf zzb;
    private final zzdrs zzc;
    private final zzflc zzd;
    private final zzdui zze;
    private final zzdyl zzf;
    private final VersionInfoParcel zzg;
    private final Context zzh;
    private final zzcco zzi;

    public zzenj(zzdnh zzdnhVar, zzhbf zzhbfVar, zzdrs zzdrsVar, zzflc zzflcVar, zzdui zzduiVar, zzdyl zzdylVar, VersionInfoParcel versionInfoParcel, Context context, zzcco zzccoVar) {
        this.zzg = versionInfoParcel;
        this.zzh = context;
        this.zzi = zzccoVar;
        this.zza = zzdnhVar;
        this.zzb = zzhbfVar;
        this.zzc = zzdrsVar;
        this.zzd = zzflcVar;
        this.zze = zzduiVar;
        this.zzf = zzdylVar;
    }

    private final ListenableFuture zzg(final zzfjv zzfjvVar, final zzfjk zzfjkVar, final JSONObject jSONObject) {
        com.google.android.gms.ads.internal.zzb zzbVar;
        zzccs zzccsVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcQ)).booleanValue()) {
            this.zzf.zzf(zzdxz.RENDERING_WEBVIEW_CREATION_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        final ListenableFuture listenableFutureZzb = this.zzd.zzb();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpe)).booleanValue()) {
            Context context = this.zzh;
            zzccs zzccsVarZza = zzdbr.zza(context, this.zzg, zzfjkVar, this.zzi);
            zzbVar = new com.google.android.gms.ads.internal.zzb(context, zzccsVarZza, null);
            zzccsVar = zzccsVarZza;
        } else {
            zzbVar = new com.google.android.gms.ads.internal.zzb(this.zzh, null, null);
            zzccsVar = null;
        }
        final com.google.android.gms.ads.internal.zzb zzbVar2 = zzbVar;
        final zzccs zzccsVar2 = zzccsVar;
        final ListenableFuture listenableFutureZza = this.zzc.zza(zzfjvVar, zzfjkVar, jSONObject, zzbVar2, zzccsVar2);
        return zzhav.zzo(listenableFutureZzb, listenableFutureZza).zza(new Callable() { // from class: com.google.android.gms.internal.ads.zzenh
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzf(listenableFutureZza, listenableFutureZzb, zzfjvVar, zzfjkVar, jSONObject, zzbVar2, zzccsVar2);
            }
        }, this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final boolean zza(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        zzfjp zzfjpVar = zzfjkVar.zzs;
        return (zzfjpVar == null || zzfjpVar.zzc == null) ? false : true;
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final ListenableFuture zzb(final zzfjv zzfjvVar, final zzfjk zzfjkVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcP)).booleanValue()) {
            this.zzf.zzf(zzdxz.RENDERING_NATIVE_ADS_NATIVE_JS_WEBVIEW_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        ListenableFuture listenableFutureZzb = this.zzd.zzb();
        zzhad zzhadVar = new zzhad() { // from class: com.google.android.gms.internal.ads.zzeni
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc(zzfjkVar, (zzduc) obj);
            }
        };
        zzhbf zzhbfVar = this.zzb;
        return zzhav.zzj(zzhav.zzj(listenableFutureZzb, zzhadVar, zzhbfVar), new zzhad() { // from class: com.google.android.gms.internal.ads.zzene
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzd(zzfjvVar, zzfjkVar, (JSONArray) obj);
            }
        }, zzhbfVar);
    }

    final /* synthetic */ ListenableFuture zzc(zzfjk zzfjkVar, final zzduc zzducVar) throws JSONException {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcP)).booleanValue()) {
            this.zzf.zzf(zzdxz.RENDERING_NATIVE_ADS_PREPROCESS_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("isNonagon", true);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjT)).booleanValue() && PlatformVersion.isAtLeastR()) {
            jSONObject.put("skipDeepLinkValidation", true);
        }
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("response", zzfjkVar.zzs.zzc);
        jSONObject2.put("sdk_params", jSONObject);
        return zzhav.zzj(zzducVar.zzc("google.afma.nativeAds.preProcessJson", jSONObject2), new zzhad() { // from class: com.google.android.gms.internal.ads.zzenf
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zze(zzducVar, (JSONObject) obj);
            }
        }, this.zzb);
    }

    final /* synthetic */ ListenableFuture zzd(zzfjv zzfjvVar, zzfjk zzfjkVar, JSONArray jSONArray) {
        if (jSONArray.length() == 0) {
            return zzhav.zzc(new zzedi(3));
        }
        int i = zzfjvVar.zza.zza.zzl;
        if (i <= 1) {
            return zzhav.zzk(zzg(zzfjvVar, zzfjkVar, jSONArray.getJSONObject(0)), zzeng.zza, this.zzb);
        }
        int length = jSONArray.length();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcR)).booleanValue()) {
            this.zzf.zzd("nsl", String.valueOf(length));
        }
        this.zzd.zza(Math.min(length, i));
        ArrayList arrayList = new ArrayList(i);
        for (int i2 = 0; i2 < i; i2++) {
            if (i2 < length) {
                arrayList.add(zzg(zzfjvVar, zzfjkVar, jSONArray.getJSONObject(i2)));
            } else {
                arrayList.add(zzhav.zzc(new zzedi(3)));
            }
        }
        return zzhav.zza(arrayList);
    }

    final /* synthetic */ ListenableFuture zze(zzduc zzducVar, JSONObject jSONObject) throws zzbtc {
        this.zzd.zzc(zzhav.zza(zzducVar));
        if (!jSONObject.optBoolean(FirebaseAnalytics.Param.SUCCESS)) {
            throw new zzbtc("process json failed");
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcP)).booleanValue()) {
            this.zzf.zzf(zzdxz.RENDERING_NATIVE_ADS_PREPROCESS_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        return zzhav.zza(jSONObject.getJSONObject("json").getJSONArray("ads"));
    }

    /* JADX WARN: Multi-variable type inference failed */
    final /* synthetic */ zzdot zzf(ListenableFuture listenableFuture, ListenableFuture listenableFuture2, zzfjv zzfjvVar, zzfjk zzfjkVar, JSONObject jSONObject, com.google.android.gms.ads.internal.zzb zzbVar, zzccs zzccsVar) throws Throwable {
        zzdoy zzdoyVar = (zzdoy) listenableFuture.get();
        zzduc zzducVar = (zzduc) listenableFuture2.get();
        zzbhm zzbhmVar = zzbhv.zzcQ;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzf.zzf(zzdxz.RENDERING_WEBVIEW_CREATION_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzdoz zzdozVarZzd = this.zza.zzd(new zzcxo(zzfjvVar, zzfjkVar, null), new zzdpj(zzdoyVar), new zzdnu(jSONObject, zzducVar, zzbVar, zzccsVar));
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            long jCurrentTimeMillis = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis();
            zzdyl zzdylVar = this.zzf;
            zzdylVar.zzf(zzdxz.RENDERING_AD_COMPONENT_CREATION_END.zza(), jCurrentTimeMillis);
            zzdylVar.zzf(zzdxz.RENDERING_CONFIGURE_WEBVIEW_START.zza(), jCurrentTimeMillis);
        }
        zzdozVarZzd.zzi().zzb();
        zzdozVarZzd.zzj().zza(zzducVar);
        zzdozVarZzd.zzk().zza(zzdoyVar.zzT());
        zzdozVarZzd.zzl().zza(this.zze, zzdoyVar.zzU());
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzf.zzf(zzdxz.RENDERING_CONFIGURE_WEBVIEW_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        return zzdozVarZzd.zzh();
    }
}
