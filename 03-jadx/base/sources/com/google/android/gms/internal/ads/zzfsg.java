package com.google.android.gms.internal.ads;

import android.content.Context;
import androidx.exifinterface.media.ExifInterface;
import com.google.android.gms.ads.AdFormat;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfsg {
    private final zzdyq zza;

    zzfsg(zzdyq zzdyqVar, Context context) {
        this.zza = zzdyqVar;
    }

    private final void zzt(String str, long j, String str2, String str3, AdFormat adFormat, int i, int i2, int i3, String str4) {
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc("action", str);
        zzdypVarZza.zzc("pat", Long.toString(j));
        zzdypVarZza.zzc(FirebaseAnalytics.Param.AD_FORMAT, adFormat.name().toLowerCase(Locale.ENGLISH));
        zzdypVarZza.zzc("max_ads", Integer.toString(i));
        zzdypVarZza.zzc("cache_size", Integer.toString(i2));
        zzdypVarZza.zzc("pas", Integer.toString(i3));
        zzdypVarZza.zzc("pv", ExifInterface.GPS_MEASUREMENT_2D);
        zzdypVarZza.zzc("ad_unit_id", str3);
        zzdypVarZza.zzc("pid", str2);
        zzdypVarZza.zzd();
    }

    private final void zzu(String str, String str2, long j, int i, int i2, String str3, zzfsn zzfsnVar, String str4) {
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc(str2, Long.toString(j));
        if (zzfsnVar != null) {
            zzdypVarZza.zzc("ad_unit_id", zzfsnVar.zza());
            zzdypVarZza.zzc(FirebaseAnalytics.Param.AD_FORMAT, zzfsnVar.zzb());
            zzdypVarZza.zzc("pid", zzfsnVar.zzc());
        }
        zzdypVarZza.zzc("action", str);
        if (str3 != null) {
            zzdypVarZza.zzc("gqi", str3);
        }
        if (i >= 0) {
            zzdypVarZza.zzc("max_ads", Integer.toString(i));
        }
        if (i2 >= 0) {
            zzdypVarZza.zzc("cache_size", Integer.toString(i2));
        }
        zzdypVarZza.zzc("pv", str4);
        zzdypVarZza.zzd();
    }

    private final void zzv(String str, long j, String str2, String str3, AdFormat adFormat, int i, int i2, int i3, int i4, int i5) {
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc("action", str);
        zzdypVarZza.zzc("pat", Long.toString(j));
        zzdypVarZza.zzc("pid", str2);
        zzdypVarZza.zzc("ad_unit_id", str3);
        zzdypVarZza.zzc("max_ads", Integer.toString(i));
        zzdypVarZza.zzc("cache_size", Integer.toString(i2));
        zzdypVarZza.zzc("tpcnt", Integer.toString(i4));
        zzdypVarZza.zzc("mpl", Integer.toString(i5));
        if (adFormat != null) {
            zzdypVarZza.zzc(FirebaseAnalytics.Param.AD_FORMAT, adFormat.name().toLowerCase(Locale.ENGLISH));
        }
        if (i3 > 0) {
            zzdypVarZza.zzc("nptr", Integer.toString(i3));
        }
        zzdypVarZza.zzd();
    }

    public final void zza(int i, long j, zzfsn zzfsnVar, String str) {
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc("action", "start_preload");
        zzdypVarZza.zzc("sp_ts", Long.toString(j));
        zzdypVarZza.zzc(FirebaseAnalytics.Param.AD_FORMAT, zzfsnVar.zzb());
        zzdypVarZza.zzc("ad_unit_id", zzfsnVar.zza());
        zzdypVarZza.zzc("pid", zzfsnVar.zzc());
        zzdypVarZza.zzc("max_ads", Integer.toString(i));
        zzdypVarZza.zzc("pv", str);
        zzdypVarZza.zzd();
    }

    public final void zzb(Map map, long j, String str) {
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc("action", "start_preload");
        zzdypVarZza.zzc("sp_ts", Long.toString(j));
        zzdypVarZza.zzc("pv", "1");
        for (AdFormat adFormat : map.keySet()) {
            String lowerCase = adFormat.name().toLowerCase(Locale.ENGLISH);
            String.valueOf(lowerCase);
            String strValueOf = String.valueOf(lowerCase);
            zzdypVarZza.zzc(strValueOf.concat("_count"), Integer.toString(((Integer) map.get(adFormat)).intValue()));
        }
        zzdypVarZza.zzd();
    }

    public final void zzc(int i, int i2, long j, zzfsn zzfsnVar) {
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc("action", "cache_resize");
        zzdypVarZza.zzc("cs_ts", Long.toString(j));
        zzdypVarZza.zzc("orig_ma", Integer.toString(i));
        zzdypVarZza.zzc("max_ads", Integer.toString(i2));
        zzdypVarZza.zzc(FirebaseAnalytics.Param.AD_FORMAT, zzfsnVar.zzb());
        zzdypVarZza.zzc("ad_unit_id", zzfsnVar.zza());
        zzdypVarZza.zzc("pid", zzfsnVar.zzc());
        zzdypVarZza.zzc("pv", "1");
        zzdypVarZza.zzd();
    }

    public final void zzd(int i, int i2, long j, Long l, String str, zzfsn zzfsnVar, String str2) {
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc("plaac_ts", Long.toString(j));
        zzdypVarZza.zzc("max_ads", Integer.toString(i));
        zzdypVarZza.zzc("cache_size", Integer.toString(i2));
        zzdypVarZza.zzc("action", "is_ad_available");
        if (zzfsnVar != null) {
            zzdypVarZza.zzc("ad_unit_id", zzfsnVar.zza());
            zzdypVarZza.zzc("pid", zzfsnVar.zzc());
            zzdypVarZza.zzc(FirebaseAnalytics.Param.AD_FORMAT, zzfsnVar.zzb());
        }
        if (l != null) {
            zzdypVarZza.zzc("plaay_ts", Long.toString(l.longValue()));
        }
        if (str != null) {
            zzdypVarZza.zzc("gqi", str);
        }
        zzdypVarZza.zzc("pv", str2);
        zzdypVarZza.zzd();
    }

    public final void zze(long j, String str) {
        zzu("poll_ad", "ppacwe_ts", j, -1, -1, null, null, ExifInterface.GPS_MEASUREMENT_2D);
    }

    public final void zzf(long j, zzfsn zzfsnVar, int i, int i2, String str) {
        zzu("poll_ad", "ppac_ts", j, i, i2, null, zzfsnVar, str);
    }

    public final void zzg(long j, int i, int i2, String str, zzfsn zzfsnVar, String str2) {
        zzu("poll_ad", "psvroc_ts", j, i, i2, str, zzfsnVar, str2);
    }

    public final void zzh(long j, int i, int i2, String str, zzfsn zzfsnVar, String str2) {
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc("ppla_ts", Long.toString(j));
        zzdypVarZza.zzc(FirebaseAnalytics.Param.AD_FORMAT, zzfsnVar.zzb());
        zzdypVarZza.zzc("ad_unit_id", zzfsnVar.zza());
        zzdypVarZza.zzc("pid", zzfsnVar.zzc());
        zzdypVarZza.zzc("max_ads", Integer.toString(i));
        zzdypVarZza.zzc("cache_size", Integer.toString(i2));
        zzdypVarZza.zzc("action", "poll_ad");
        if (str != null) {
            zzdypVarZza.zzc("gqi", str);
        }
        zzdypVarZza.zzc("pv", str2);
        zzdypVarZza.zzd();
    }

    public final void zzi(long j, String str, zzfsn zzfsnVar, int i, int i2, String str2) {
        zzu("paa", "pano_ts", j, i, i2, str, zzfsnVar, str2);
    }

    public final void zzj(long j, zzfsn zzfsnVar, int i, String str) {
        zzu("pae", "paeo_ts", j, i, 0, null, zzfsnVar, str);
    }

    public final void zzk(long j, zzfsn zzfsnVar, com.google.android.gms.ads.internal.client.zze zzeVar, int i, int i2, String str) {
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc("action", "pftla");
        zzdypVarZza.zzc("pftlat_ts", Long.toString(j));
        zzdypVarZza.zzc("pftlaec", Integer.toString(zzeVar.zza));
        zzdypVarZza.zzc(FirebaseAnalytics.Param.AD_FORMAT, zzfsnVar.zzb());
        zzdypVarZza.zzc("max_ads", Integer.toString(i));
        zzdypVarZza.zzc("cache_size", Integer.toString(i2));
        zzdypVarZza.zzc("ad_unit_id", zzfsnVar.zza());
        zzdypVarZza.zzc("pid", zzfsnVar.zzc());
        zzdypVarZza.zzc("pv", str);
        zzdypVarZza.zzd();
    }

    public final void zzl(long j, AdFormat adFormat, int i) {
        zzt("pda", j, null, null, adFormat, -1, -1, i, ExifInterface.GPS_MEASUREMENT_2D);
    }

    public final void zzm(long j, String str, String str2, AdFormat adFormat, int i, int i2) {
        zzt("pd", j, str, str2, adFormat, i, i2, 1, ExifInterface.GPS_MEASUREMENT_2D);
    }

    public final void zzn(AdFormat adFormat, long j, int i) {
        zzt("pgcs", j, null, null, adFormat, -1, -1, i, ExifInterface.GPS_MEASUREMENT_2D);
    }

    public final void zzo(long j, String str, String str2, AdFormat adFormat, int i, int i2) {
        zzt("pgc", j, str, str2, adFormat, i, i2, 1, ExifInterface.GPS_MEASUREMENT_2D);
    }

    public final void zzp(int i, long j, String str, String str2, AdFormat adFormat, int i2) {
        zzt("pnav", j, str, str2, adFormat, i2, i, 1, ExifInterface.GPS_MEASUREMENT_2D);
    }

    public final void zzq(long j, String str, String str2, AdFormat adFormat, int i, int i2, int i3, int i4) {
        zzv("acmpa", j, str, str2, adFormat, i, i2, 0, i3, i4);
    }

    public final void zzr(long j, String str, String str2, AdFormat adFormat, int i, int i2, int i3, int i4, int i5) {
        zzv("acmpr", j, str, str2, adFormat, i, i2, i3, i4, i5);
    }

    public final void zzs(long j, int i, int i2) {
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc("action", "acmlr");
        zzdypVarZza.zzc("pat", Long.toString(j));
        zzdypVarZza.zzc("mpl", Integer.toString(i));
        zzdypVarZza.zzc("pas", Integer.toString(i2));
        zzdypVarZza.zzd();
    }
}
