package com.google.android.gms.internal.ads;

import android.webkit.ValueCallback;
import android.webkit.WebView;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbet implements Runnable {
    final ValueCallback zza;
    final /* synthetic */ zzbel zzb;
    final /* synthetic */ WebView zzc;
    final /* synthetic */ boolean zzd;
    final /* synthetic */ zzbev zze;

    zzbet(zzbev zzbevVar, final zzbel zzbelVar, final WebView webView, final boolean z) {
        this.zzb = zzbelVar;
        this.zzc = webView;
        this.zzd = z;
        Objects.requireNonNull(zzbevVar);
        this.zze = zzbevVar;
        this.zza = new ValueCallback() { // from class: com.google.android.gms.internal.ads.zzbes
            @Override // android.webkit.ValueCallback
            public final /* synthetic */ void onReceiveValue(Object obj) {
                this.zza.zze.zzd(zzbelVar, webView, (String) obj, z);
            }
        };
    }

    @Override // java.lang.Runnable
    public final void run() {
        WebView webView = this.zzc;
        if (webView.getSettings().getJavaScriptEnabled()) {
            try {
                webView.evaluateJavascript("(function() { return  {text:document.body.innerText}})();", this.zza);
            } catch (Throwable unused) {
                this.zza.onReceiveValue("");
            }
        }
    }
}
