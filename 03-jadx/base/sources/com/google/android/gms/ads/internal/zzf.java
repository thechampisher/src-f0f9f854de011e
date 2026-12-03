package com.google.android.gms.ads.internal;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import com.google.android.gms.ads.internal.client.zzba;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.common.wrappers.Wrappers;
import com.google.android.gms.internal.ads.zzbhm;
import com.google.android.gms.internal.ads.zzbhv;
import com.google.android.gms.internal.ads.zzbtd;
import com.google.android.gms.internal.ads.zzbth;
import com.google.android.gms.internal.ads.zzbtk;
import com.google.android.gms.internal.ads.zzbtn;
import com.google.android.gms.internal.ads.zzced;
import com.google.android.gms.internal.ads.zzcew;
import com.google.android.gms.internal.ads.zzcez;
import com.google.android.gms.internal.ads.zzdyp;
import com.google.android.gms.internal.ads.zzdyq;
import com.google.android.gms.internal.ads.zzfoz;
import com.google.android.gms.internal.ads.zzfpm;
import com.google.android.gms.internal.ads.zzhad;
import com.google.android.gms.internal.ads.zzhav;
import com.google.android.gms.internal.ads.zzhbf;
import com.google.common.util.concurrent.ListenableFuture;
import javax.annotation.ParametersAreNonnullByDefault;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzf {
    private Context zza;
    private long zzb = 0;

    static final /* synthetic */ ListenableFuture zzd(Long l, zzdyq zzdyqVar, zzfoz zzfozVar, zzfpm zzfpmVar, JSONObject jSONObject) throws JSONException {
        boolean zOptBoolean = jSONObject.optBoolean("isSuccessful", false);
        if (zOptBoolean) {
            zzt.zzh().zzo().zzh(jSONObject.getString("appSettingsJson"));
            if (l != null) {
                zzf(zzdyqVar, "cld_s", zzt.zzk().elapsedRealtime() - l.longValue());
            }
        }
        String strOptString = jSONObject.optString("errorReason", "");
        if (!TextUtils.isEmpty(strOptString)) {
            zzfozVar.zzk(strOptString);
        }
        zzfozVar.zzd(zOptBoolean);
        zzfpmVar.zzb(zzfozVar.zzm());
        return zzhav.zza(null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void zzf(zzdyq zzdyqVar, String str, long j) {
        if (zzdyqVar != null) {
            if (((Boolean) zzba.zzc().zzd(zzbhv.zzod)).booleanValue()) {
                zzdyp zzdypVarZza = zzdyqVar.zza();
                zzdypVarZza.zzc("action", "lat_init");
                zzdypVarZza.zzc(str, Long.toString(j));
                zzdypVarZza.zzd();
            }
        }
    }

    public final void zza(Context context, VersionInfoParcel versionInfoParcel, String str, Runnable runnable, zzfpm zzfpmVar, zzdyq zzdyqVar, Long l, boolean z) {
        zzc(context, versionInfoParcel, true, null, str, null, runnable, zzfpmVar, zzdyqVar, l, z);
    }

    public final void zzb(Context context, VersionInfoParcel versionInfoParcel, String str, zzced zzcedVar, zzfpm zzfpmVar, boolean z) {
        zzc(context, versionInfoParcel, false, zzcedVar, zzcedVar != null ? zzcedVar.zze() : null, str, null, zzfpmVar, null, null, z);
    }

    final void zzc(Context context, VersionInfoParcel versionInfoParcel, boolean z, zzced zzcedVar, String str, String str2, Runnable runnable, final zzfpm zzfpmVar, final zzdyq zzdyqVar, final Long l, boolean z2) {
        zzfoz zzfozVar;
        Exception exc;
        PackageInfo packageInfo;
        if (zzt.zzk().elapsedRealtime() - this.zzb < 5000) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Not retrying to fetch app settings");
            return;
        }
        this.zzb = zzt.zzk().elapsedRealtime();
        if (zzcedVar != null && !TextUtils.isEmpty(zzcedVar.zzd())) {
            if (zzt.zzk().currentTimeMillis() - zzcedVar.zzb() <= ((Long) zzba.zzc().zzd(zzbhv.zzfb)).longValue() && zzcedVar.zzc()) {
                return;
            }
        }
        if (context == null) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Context not provided to fetch application settings");
            return;
        }
        if (TextUtils.isEmpty(str) && TextUtils.isEmpty(str2)) {
            int i3 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("App settings could not be fetched. Required parameters missing");
            return;
        }
        Context applicationContext = context.getApplicationContext();
        if (applicationContext == null) {
            applicationContext = context;
        }
        this.zza = applicationContext;
        final zzfoz zzfozVarZzn = zzfoz.zzn(context, 4);
        zzfozVarZzn.zza();
        zzbtn zzbtnVarZzb = zzt.zzr().zzb(this.zza, versionInfoParcel, zzfpmVar);
        zzbth zzbthVar = zzbtk.zza;
        zzbtd zzbtdVarZza = zzbtnVarZzb.zza("google.afma.config.fetchAppSettings", zzbthVar, zzbthVar);
        try {
            JSONObject jSONObject = new JSONObject();
            try {
                if (!TextUtils.isEmpty(str)) {
                    jSONObject.put("app_id", str);
                } else if (!TextUtils.isEmpty(str2)) {
                    jSONObject.put("ad_unit_id", str2);
                }
                jSONObject.put("is_init", z);
                jSONObject.put("pn", context.getPackageName());
                zzbhm zzbhmVar = zzbhv.zza;
                jSONObject.put("experiment_ids", TextUtils.join(",", zzba.zzb().zze()));
                jSONObject.put("js", versionInfoParcel.afmaVersion);
                if (((Boolean) zzba.zzc().zzd(zzbhv.zzkS)).booleanValue()) {
                    jSONObject.put("inspector_enabled", z2);
                }
                try {
                    ApplicationInfo applicationInfo = this.zza.getApplicationInfo();
                    if (applicationInfo != null && (packageInfo = Wrappers.packageManager(context).getPackageInfo(applicationInfo.packageName, 0)) != null) {
                        jSONObject.put("version", packageInfo.versionCode);
                    }
                } catch (PackageManager.NameNotFoundException unused) {
                    com.google.android.gms.ads.internal.util.zze.zza("Error fetching PackageInfo.");
                }
                ListenableFuture listenableFutureZzb = zzbtdVarZza.zzb(jSONObject);
                try {
                    zzhad zzhadVar = new zzhad(this) { // from class: com.google.android.gms.ads.internal.zzd
                        @Override // com.google.android.gms.internal.ads.zzhad
                        public final /* synthetic */ ListenableFuture zza(Object obj) {
                            return zzf.zzd(l, zzdyqVar, zzfozVarZzn, zzfpmVar, (JSONObject) obj);
                        }
                    };
                    zzfozVar = zzfozVarZzn;
                    try {
                        zzhbf zzhbfVar = zzcew.zzh;
                        ListenableFuture listenableFutureZzj = zzhav.zzj(listenableFutureZzb, zzhadVar, zzhbfVar);
                        if (runnable != null) {
                            listenableFutureZzb.addListener(runnable, zzhbfVar);
                        }
                        if (l != null) {
                            listenableFutureZzb.addListener(new Runnable(this) { // from class: com.google.android.gms.ads.internal.zze
                                @Override // java.lang.Runnable
                                public final /* synthetic */ void run() {
                                    zzf.zzf(zzdyqVar, "cld_r", zzt.zzk().elapsedRealtime() - l.longValue());
                                }
                            }, zzhbfVar);
                        }
                        if (((Boolean) zzba.zzc().zzd(zzbhv.zziG)).booleanValue()) {
                            zzcez.zzb(listenableFutureZzj, "ConfigLoader.maybeFetchNewAppSettings");
                        } else {
                            zzcez.zza(listenableFutureZzj, "ConfigLoader.maybeFetchNewAppSettings", zzhbfVar);
                        }
                    } catch (Exception e) {
                        e = e;
                        exc = e;
                        int i4 = com.google.android.gms.ads.internal.util.zze.zza;
                        com.google.android.gms.ads.internal.util.client.zzo.zzg("Error requesting application settings", exc);
                        zzfozVar.zzj(exc);
                        zzfozVar.zzd(false);
                        zzfpmVar.zzb(zzfozVar.zzm());
                    }
                } catch (Exception e2) {
                    e = e2;
                    zzfozVar = zzfozVarZzn;
                }
            } catch (Exception e3) {
                exc = e3;
                zzfozVar = zzfozVarZzn;
                int i5 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzg("Error requesting application settings", exc);
                zzfozVar.zzj(exc);
                zzfozVar.zzd(false);
                zzfpmVar.zzb(zzfozVar.zzm());
            }
        } catch (Exception e4) {
            e = e4;
            zzfozVar = zzfozVarZzn;
        }
    }
}
