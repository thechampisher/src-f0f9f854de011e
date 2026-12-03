package com.google.android.gms.internal.ads;

import android.view.View;
import androidx.media3.exoplayer.rtsp.SessionDescription;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdpz {
    private final zzdyq zza;

    zzdpz(zzdyq zzdyqVar) {
        this.zza = zzdyqVar;
    }

    public final void zza(View view, zzfjk zzfjkVar) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzor)).booleanValue() || view == null) {
            return;
        }
        String str = true != com.google.android.gms.ads.internal.util.zzab.zza(view) ? SessionDescription.SUPPORTED_SDP_VERSION : "1";
        zzdyp zzdypVarZza = this.zza.zza();
        zzdypVarZza.zzc("action", "hcp");
        zzdypVarZza.zzc("hcp", str);
        zzdypVarZza.zzb(zzfjkVar);
        zzdypVarZza.zzd();
    }
}
