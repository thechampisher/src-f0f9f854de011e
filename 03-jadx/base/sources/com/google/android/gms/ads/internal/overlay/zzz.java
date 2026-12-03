package com.google.android.gms.ads.internal.overlay;

import android.content.Context;
import android.text.TextUtils;
import com.google.android.gms.ads.internal.client.zzba;
import com.google.android.gms.internal.ads.zzbhv;
import com.google.android.gms.internal.ads.zzcew;
import com.google.android.gms.internal.ads.zzcjz;
import com.google.android.gms.internal.ads.zzgpx;
import com.google.android.gms.internal.ads.zzgpy;
import com.google.android.gms.internal.ads.zzgpz;
import com.google.android.gms.internal.ads.zzgqa;
import com.google.android.gms.internal.ads.zzgqt;
import com.google.android.gms.internal.ads.zzgqv;
import com.google.android.gms.internal.ads.zzgqw;
import com.google.android.gms.internal.ads.zzgqx;
import com.google.android.gms.internal.ads.zzgqy;
import com.google.android.gms.internal.ads.zzgrl;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzz {
    private zzgqw zzf;
    private zzcjz zzc = null;
    private boolean zze = false;
    private String zza = null;
    private zzgpz zzd = null;
    private String zzb = null;

    private final void zzl() {
        if (this.zzf == null) {
            this.zzf = new zzx(this);
        }
    }

    private final zzgqy zzm() {
        zzgqx zzgqxVarZzc = zzgqy.zzc();
        if (!((Boolean) zzba.zzc().zzd(zzbhv.zzmU)).booleanValue() || TextUtils.isEmpty(this.zzb)) {
            String str = this.zza;
            if (str != null) {
                zzgqxVarZzc.zza(str);
            } else {
                zzg("Missing session token and/or appId", "onLMDupdate");
            }
        } else {
            zzgqxVarZzc.zzb(this.zzb);
        }
        return zzgqxVarZzc.zzc();
    }

    public final synchronized void zza(zzcjz zzcjzVar, Context context) {
        this.zzc = zzcjzVar;
        if (!zzb(context)) {
            zzg("Unable to bind", "on_play_store_bind");
            return;
        }
        HashMap map = new HashMap();
        map.put("action", "fetch_completed");
        zzi("on_play_store_bind", map);
    }

    public final synchronized boolean zzb(Context context) {
        if (!zzgrl.zza(context)) {
            return false;
        }
        try {
            this.zzd = zzgqa.zza(context);
        } catch (NullPointerException e) {
            com.google.android.gms.ads.internal.util.zze.zza("Error connecting LMD Overlay service");
            com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "LastMileDeliveryOverlay.bindLastMileDeliveryService");
        }
        if (this.zzd == null) {
            this.zze = false;
            return false;
        }
        zzl();
        this.zze = true;
        return true;
    }

    public final void zzc(zzcjz zzcjzVar, zzgqt zzgqtVar) {
        if (zzcjzVar == null) {
            zzg("adWebview missing", "onLMDShow");
            return;
        }
        this.zzc = zzcjzVar;
        if (!this.zze && !zzb(zzcjzVar.getContext())) {
            zzg("LMDOverlay not bound", "on_play_store_bind");
            return;
        }
        if (((Boolean) zzba.zzc().zzd(zzbhv.zzmU)).booleanValue()) {
            this.zzb = zzgqtVar.zzb();
        }
        zzl();
        zzgpz zzgpzVar = this.zzd;
        if (zzgpzVar != null) {
            zzgpzVar.zza(zzgqtVar, this.zzf);
        }
    }

    final void zzg(String str, String str2) {
        com.google.android.gms.ads.internal.util.zze.zza(str);
        if (this.zzc != null) {
            HashMap map = new HashMap();
            map.put("message", str);
            map.put("action", str2);
            zzi("onError", map);
        }
    }

    final void zzh(String str) {
        zzi(str, new HashMap());
    }

    final void zzi(final String str, final Map map) {
        zzcew.zzf.execute(new Runnable() { // from class: com.google.android.gms.ads.internal.overlay.zzy
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzk(str, map);
            }
        });
    }

    final void zzj(zzgqv zzgqvVar) {
        if (!TextUtils.isEmpty(zzgqvVar.zzb())) {
            if (!((Boolean) zzba.zzc().zzd(zzbhv.zzmU)).booleanValue()) {
                this.zza = zzgqvVar.zzb();
            }
        }
        switch (zzgqvVar.zza()) {
            case 8152:
                zzh("onLMDOverlayOpened");
                break;
            case 8153:
                zzh("onLMDOverlayClicked");
                break;
            case 8155:
                zzh("onLMDOverlayClose");
                break;
            case 8157:
                this.zza = null;
                this.zzb = null;
                this.zze = false;
                break;
            case 8160:
            case 8161:
            case 8162:
                HashMap map = new HashMap();
                map.put("error", String.valueOf(zzgqvVar.zza()));
                zzi("onLMDOverlayFailedToOpen", map);
                break;
        }
    }

    final /* synthetic */ void zzk(String str, Map map) {
        zzcjz zzcjzVar = this.zzc;
        if (zzcjzVar != null) {
            zzcjzVar.zze(str, map);
        }
    }

    public final void zzd() {
        zzgpz zzgpzVar;
        if (!this.zze || (zzgpzVar = this.zzd) == null) {
            com.google.android.gms.ads.internal.util.zze.zza("LastMileDelivery not connected");
        } else {
            zzgpzVar.zzd(zzm(), this.zzf);
            zzh("onLMDOverlayExpand");
        }
    }

    public final void zze() {
        zzgpz zzgpzVar;
        if (!this.zze || (zzgpzVar = this.zzd) == null) {
            com.google.android.gms.ads.internal.util.zze.zza("LastMileDelivery not connected");
        } else {
            zzgpzVar.zzc(zzm(), this.zzf);
            zzh("onLMDOverlayCollapse");
        }
    }

    public final void zzf() {
        zzgpz zzgpzVar;
        if (!this.zze || (zzgpzVar = this.zzd) == null) {
            com.google.android.gms.ads.internal.util.zze.zza("LastMileDelivery not connected");
            return;
        }
        zzgpx zzgpxVarZzc = zzgpy.zzc();
        if (!((Boolean) zzba.zzc().zzd(zzbhv.zzmU)).booleanValue() || TextUtils.isEmpty(this.zzb)) {
            String str = this.zza;
            if (str != null) {
                zzgpxVarZzc.zza(str);
            } else {
                zzg("Missing session token and/or appId", "onLMDupdate");
            }
        } else {
            zzgpxVarZzc.zzb(this.zzb);
        }
        zzgpzVar.zzb(zzgpxVarZzc.zzc(), this.zzf);
    }
}
