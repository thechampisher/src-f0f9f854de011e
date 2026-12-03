package com.google.android.gms.internal.ads;

import androidx.media3.exoplayer.rtsp.SessionDescription;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcvs implements zzdcq {
    private final zzcjz zza;
    private final zzdyq zzb;
    private final zzfjk zzc;

    zzcvs(zzcjz zzcjzVar, zzdyq zzdyqVar, zzfjk zzfjkVar) {
        this.zza = zzcjzVar;
        this.zzb = zzdyqVar;
        this.zzc = zzfjkVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final void zzdr() {
        zzcjz zzcjzVar;
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzor)).booleanValue() || (zzcjzVar = this.zza) == null) {
            return;
        }
        String str = true != com.google.android.gms.ads.internal.util.zzab.zza(zzcjzVar.zzE()) ? SessionDescription.SUPPORTED_SDP_VERSION : "1";
        zzdyp zzdypVarZza = this.zzb.zza();
        zzdypVarZza.zzc("action", "hcp");
        zzdypVarZza.zzc("hcp", str);
        zzdypVarZza.zzb(this.zzc);
        zzdypVarZza.zzd();
    }
}
