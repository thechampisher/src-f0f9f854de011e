package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.View;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzekq {
    private final Context zza;
    private final VersionInfoParcel zzb;
    private final zzfjk zzc;
    private final zzcjz zzd;
    private final zzdyq zze;
    private zzftx zzf;

    zzekq(Context context, VersionInfoParcel versionInfoParcel, zzfjk zzfjkVar, zzcjz zzcjzVar, zzdyq zzdyqVar) {
        this.zza = context;
        this.zzb = versionInfoParcel;
        this.zzc = zzfjkVar;
        this.zzd = zzcjzVar;
        this.zze = zzdyqVar;
    }

    public final synchronized boolean zza(boolean z) {
        zzcjz zzcjzVar;
        zzfjk zzfjkVar = this.zzc;
        if (zzfjkVar.zzT) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgk)).booleanValue()) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgn)).booleanValue() && (zzcjzVar = this.zzd) != null) {
                    if (this.zzf != null) {
                        int i = com.google.android.gms.ads.internal.util.zze.zza;
                        com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid javascript session service already started for ad.");
                        return false;
                    }
                    if (!com.google.android.gms.ads.internal.zzt.zzu().zza(this.zza)) {
                        int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                        com.google.android.gms.ads.internal.util.client.zzo.zzi("Unable to initialize omid.");
                        return false;
                    }
                    if (zzfjkVar.zzV.zzb()) {
                        zzftx zzftxVarZzi = com.google.android.gms.ads.internal.zzt.zzu().zzi(this.zzb, zzcjzVar.zzD(), true);
                        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgo)).booleanValue()) {
                            zzdyq zzdyqVar = this.zze;
                            String str = zzftxVarZzi != null ? "1" : SessionDescription.SUPPORTED_SDP_VERSION;
                            zzdyp zzdypVarZza = zzdyqVar.zza();
                            zzdypVarZza.zzc("omid_js_session_success", str);
                            zzdypVarZza.zzd();
                        }
                        if (zzftxVarZzi == null) {
                            int i3 = com.google.android.gms.ads.internal.util.zze.zza;
                            com.google.android.gms.ads.internal.util.client.zzo.zzi("Unable to create javascript session service.");
                            return false;
                        }
                        int i4 = com.google.android.gms.ads.internal.util.zze.zza;
                        com.google.android.gms.ads.internal.util.client.zzo.zzh("Created omid javascript session service.");
                        this.zzf = zzftxVarZzi;
                        zzcjzVar.zzal(this);
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public final synchronized boolean zzb() {
        return this.zzf != null;
    }

    public final synchronized void zzc() {
        zzcjz zzcjzVar;
        zzftx zzftxVar = this.zzf;
        if (zzftxVar == null || (zzcjzVar = this.zzd) == null) {
            return;
        }
        Iterator it = zzcjzVar.zzF().iterator();
        while (it.hasNext()) {
            com.google.android.gms.ads.internal.zzt.zzu().zzk(zzftxVar, (View) it.next());
        }
        zzcjzVar.zze("onSdkLoaded", zzgvp.zza());
    }

    public final synchronized void zzd() {
        zzcjz zzcjzVar;
        if (this.zzf == null || (zzcjzVar = this.zzd) == null) {
            return;
        }
        zzcjzVar.zze("onSdkImpression", zzgvp.zza());
    }

    public final synchronized void zze(zzftw zzftwVar) {
        zzcjz zzcjzVar;
        zzftx zzftxVar = this.zzf;
        if (zzftxVar == null || (zzcjzVar = this.zzd) == null) {
            return;
        }
        com.google.android.gms.ads.internal.zzt.zzu().zzj(zzftxVar, zzftwVar);
        this.zzf = null;
        zzcjzVar.zzal(null);
    }

    public final synchronized void zzf(View view) {
        zzftx zzftxVar = this.zzf;
        if (zzftxVar != null) {
            com.google.android.gms.ads.internal.zzt.zzu().zzk(zzftxVar, view);
        }
    }
}
