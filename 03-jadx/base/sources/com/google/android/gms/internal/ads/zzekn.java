package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.View;
import android.webkit.WebView;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzekn {
    boolean zza(Context context);

    String zzb(Context context);

    zzeks zzc(String str, WebView webView, String str2, String str3, String str4, zzekp zzekpVar, zzeko zzekoVar, String str5);

    zzeks zzd(String str, WebView webView, String str2, String str3, String str4, String str5, zzekp zzekpVar, zzeko zzekoVar, String str6);

    void zze(zzftl zzftlVar);

    void zzf(zzftl zzftlVar);

    void zzg(zzftl zzftlVar, View view);

    void zzh(zzftl zzftlVar, View view);

    zzftx zzi(VersionInfoParcel versionInfoParcel, WebView webView, boolean z);

    void zzj(zzftx zzftxVar, zzftw zzftwVar);

    void zzk(zzftx zzftxVar, View view);
}
