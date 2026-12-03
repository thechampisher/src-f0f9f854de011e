package com.google.android.gms.internal.ads;

import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import java.io.File;
import java.util.Collections;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzclm extends zzckk {
    public zzclm(zzcjz zzcjzVar, zzbgu zzbguVar, boolean z, zzejw zzejwVar) {
        super(zzcjzVar, zzbguVar, z, new zzbxk(zzcjzVar, zzcjzVar.zzK(), new zzbhc(zzcjzVar.getContext())), null, zzejwVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected final WebResourceResponse zzac(WebView webView, String str, Map map) {
        String str2;
        if (!(webView instanceof zzcjz)) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Tried to intercept request from a WebView that wasn't an AdWebView.");
            return null;
        }
        zzcjz zzcjzVar = (zzcjz) webView;
        zzccs zzccsVar = this.zzb;
        if (zzccsVar != null) {
            zzccsVar.zze(str, map, 1);
        }
        zzfyl.zza();
        zzfyq zzfyqVar = zzfyq.zza;
        if (!"mraid.js".equalsIgnoreCase(new File(str).getName())) {
            if (map == null) {
                map = Collections.EMPTY_MAP;
            }
            return super.zzL(str, map);
        }
        if (zzcjzVar.zzP() != null) {
            zzcjzVar.zzP().zzN();
        }
        if (zzcjzVar.zzN().zzg()) {
            str2 = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzaC);
        } else if (zzcjzVar.zzW()) {
            str2 = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzaB);
        } else {
            str2 = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzaA);
        }
        com.google.android.gms.ads.internal.zzt.zzc();
        return com.google.android.gms.ads.internal.util.zzs.zzz(zzcjzVar.getContext(), zzcjzVar.zzs().afmaVersion, str2);
    }
}
