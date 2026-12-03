package com.google.android.gms.internal.ads;

import androidx.media3.exoplayer.upstream.CmcdData;
import com.google.firebase.analytics.FirebaseAnalytics;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcty {
    private final zzdyq zza;
    private final zzfjv zzb;

    zzcty(zzdyq zzdyqVar, zzfjv zzfjvVar) {
        this.zza = zzdyqVar;
        this.zzb = zzfjvVar;
    }

    public final void zza(long j, int i) {
        String str;
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zza(this.zzb.zzb.zzb);
        zzdypVarZza.zzc("action", "ad_closed");
        zzdypVarZza.zzc("show_time", String.valueOf(j));
        zzdypVarZza.zzc(FirebaseAnalytics.Param.AD_FORMAT, "app_open_ad");
        int i2 = i - 1;
        if (i2 == 0) {
            str = CmcdData.STREAMING_FORMAT_HLS;
        } else if (i2 == 1) {
            str = "bb";
        } else if (i2 == 2) {
            str = "cc";
        } else if (i2 != 3) {
            str = i2 != 4 ? "u" : "ac";
        } else {
            str = "cb";
        }
        zzdypVarZza.zzc("acr", str);
        zzdypVarZza.zzd();
    }
}
