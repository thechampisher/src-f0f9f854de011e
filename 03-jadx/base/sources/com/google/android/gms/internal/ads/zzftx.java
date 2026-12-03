package com.google.android.gms.internal.ads;

import android.view.View;
import android.webkit.WebView;
import androidx.webkit.ProxyConfig;
import androidx.webkit.WebViewCompat;
import androidx.webkit.WebViewFeature;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Timer;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzftx {
    private final zzftz zza;
    private final WebView zzb;
    private zzfwa zzc;
    private final HashMap zzd;
    private final zzfun zze;

    private zzftx(zzftz zzftzVar, WebView webView, boolean z) {
        HashMap map = new HashMap();
        this.zzd = map;
        this.zze = new zzfun();
        zzfvj.zza();
        this.zza = zzftzVar;
        this.zzb = webView;
        if (zzc() != webView) {
            Iterator it = map.values().iterator();
            while (it.hasNext()) {
                ((zzftl) it.next()).zzb(webView);
            }
            this.zzc = new zzfwa(webView);
        }
        if (!WebViewFeature.isFeatureSupported("WEB_MESSAGE_LISTENER")) {
            throw new UnsupportedOperationException("The JavaScriptSessionService cannot be supported in this WebView version.");
        }
        zze();
        WebViewCompat.addWebMessageListener(this.zzb, "omidJsSessionService", new HashSet(Arrays.asList(ProxyConfig.MATCH_ALL_SCHEMES)), new zzftv(this));
    }

    public static zzftx zza(zzftz zzftzVar, WebView webView, boolean z) {
        return new zzftx(zzftzVar, webView, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzh, reason: merged with bridge method [inline-methods] */
    public final void zze() {
        WebViewCompat.removeWebMessageListener(this.zzb, "omidJsSessionService");
    }

    public final void zzb(zzftw zzftwVar) {
        Iterator it = this.zzd.values().iterator();
        while (it.hasNext()) {
            ((zzftl) it.next()).zzc();
        }
        Timer timer = new Timer();
        timer.schedule(new zzftu(this, zzftwVar, timer), 1000L);
    }

    final View zzc() {
        zzfwa zzfwaVar = this.zzc;
        if (zzfwaVar == null) {
            return null;
        }
        return (View) zzfwaVar.get();
    }

    public final void zzd(View view, zzfts zzftsVar, String str) {
        Iterator it = this.zzd.values().iterator();
        while (it.hasNext()) {
            ((zzftl) it.next()).zzd(view, zzftsVar, "Ad overlay");
        }
        this.zze.zzb(view, zzftsVar, "Ad overlay");
    }

    final /* synthetic */ void zzf(String str) {
        zzftq zzftqVar = zzftq.DEFINED_BY_JAVASCRIPT;
        zzftt zzfttVar = zzftt.DEFINED_BY_JAVASCRIPT;
        zzfty zzftyVar = zzfty.JAVASCRIPT;
        zzftp zzftpVar = new zzftp(zzftm.zza(zzftqVar, zzfttVar, zzftyVar, zzftyVar, false), zzftn.zza(this.zza, this.zzb, null, null), str);
        this.zzd.put(str, zzftpVar);
        zzftpVar.zzb(zzc());
        for (zzfum zzfumVar : this.zze.zza()) {
            zzftpVar.zzd((View) zzfumVar.zza().get(), zzfumVar.zzc(), zzfumVar.zzd());
        }
        zzftpVar.zza();
    }

    final /* synthetic */ void zzg(String str) {
        HashMap map = this.zzd;
        zzftl zzftlVar = (zzftl) map.get(str);
        if (zzftlVar != null) {
            zzftlVar.zzc();
            map.remove(str);
        }
    }
}
