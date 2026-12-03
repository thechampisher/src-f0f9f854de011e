package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.View;
import android.webkit.WebView;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzekm implements zzekn {
    static /* synthetic */ zzeks zzl(String str, String str2, String str3, zzeko zzekoVar, String str4, WebView webView, String str5, String str6, zzekp zzekpVar) {
        zzftz zzftzVarZza = zzftz.zza("Google", str2);
        zzfty zzftyVarZzn = zzn("javascript");
        zzftq zzftqVarZzp = zzp(zzekoVar.toString());
        zzfty zzftyVar = zzfty.NONE;
        if (zzftyVarZzn == zzftyVar) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid html session error; Unable to parse impression owner: javascript");
            return null;
        }
        if (zzftqVarZzp == null) {
            String strValueOf = String.valueOf(zzekoVar);
            String.valueOf(strValueOf);
            String strValueOf2 = String.valueOf(strValueOf);
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid html session error; Unable to parse creative type: ".concat(strValueOf2));
            return null;
        }
        zzfty zzftyVarZzn2 = zzn(str4);
        if (zzftqVarZzp != zzftq.VIDEO || zzftyVarZzn2 != zzftyVar) {
            zzftn zzftnVarZza = zzftn.zza(zzftzVarZza, webView, str5, "");
            return new zzeks(zzftl.zze(zzftm.zza(zzftqVarZzp, zzo(zzekpVar.toString()), zzftyVarZzn, zzftyVarZzn2, true), zzftnVarZza), zzftnVarZza);
        }
        String.valueOf(str4);
        String strValueOf3 = String.valueOf(str4);
        int i3 = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid html session error; Video events owner unknown for video creative: ".concat(strValueOf3));
        return null;
    }

    static /* synthetic */ zzeks zzm(String str, String str2, String str3, String str4, zzeko zzekoVar, WebView webView, String str5, String str6, zzekp zzekpVar) {
        zzftz zzftzVarZza = zzftz.zza(str, str2);
        zzfty zzftyVarZzn = zzn("javascript");
        zzfty zzftyVarZzn2 = zzn(str4);
        zzftq zzftqVarZzp = zzp(zzekoVar.toString());
        zzfty zzftyVar = zzfty.NONE;
        if (zzftyVarZzn == zzftyVar) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid js session error; Unable to parse impression owner: javascript");
            return null;
        }
        if (zzftqVarZzp == null) {
            String strValueOf = String.valueOf(zzekoVar);
            String.valueOf(strValueOf);
            String strValueOf2 = String.valueOf(strValueOf);
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid js session error; Unable to parse creative type: ".concat(strValueOf2));
            return null;
        }
        if (zzftqVarZzp != zzftq.VIDEO || zzftyVarZzn2 != zzftyVar) {
            zzftn zzftnVarZzb = zzftn.zzb(zzftzVarZza, webView, str5, "");
            return new zzeks(zzftl.zze(zzftm.zza(zzftqVarZzp, zzo(zzekpVar.toString()), zzftyVarZzn, zzftyVarZzn2, true), zzftnVarZzb), zzftnVarZzb);
        }
        String.valueOf(str4);
        String strValueOf3 = String.valueOf(str4);
        int i3 = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid js session error; Video events owner unknown for video creative: ".concat(strValueOf3));
        return null;
    }

    private static zzfty zzn(String str) {
        if ("native".equals(str)) {
            return zzfty.NATIVE;
        }
        return "javascript".equals(str) ? zzfty.JAVASCRIPT : zzfty.NONE;
    }

    private static zzftt zzo(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode != -1104128070) {
            if (iHashCode != 1318088141) {
                if (iHashCode == 1988248512 && str.equals("onePixel")) {
                    return zzftt.ONE_PIXEL;
                }
            } else if (str.equals("definedByJavascript")) {
                return zzftt.DEFINED_BY_JAVASCRIPT;
            }
        } else if (str.equals("beginToRender")) {
            return zzftt.BEGIN_TO_RENDER;
        }
        return zzftt.UNSPECIFIED;
    }

    private static zzftq zzp(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode == -382745961) {
            if (str.equals("htmlDisplay")) {
                return zzftq.HTML_DISPLAY;
            }
            return null;
        }
        if (iHashCode == 112202875) {
            if (str.equals("video")) {
                return zzftq.VIDEO;
            }
            return null;
        }
        if (iHashCode == 714893483 && str.equals("nativeDisplay")) {
            return zzftq.NATIVE_DISPLAY;
        }
        return null;
    }

    private static final Object zzq(zzekl zzeklVar) {
        try {
            return zzeklVar.zza();
        } catch (RuntimeException e) {
            com.google.android.gms.ads.internal.zzt.zzh().zzh(e, "omid exception");
            return null;
        }
    }

    private static final void zzr(Runnable runnable) {
        try {
            runnable.run();
        } catch (RuntimeException e) {
            com.google.android.gms.ads.internal.zzt.zzh().zzh(e, "omid exception");
        }
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final boolean zza(final Context context) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgk)).booleanValue()) {
            Boolean bool = (Boolean) zzq(new zzekl() { // from class: com.google.android.gms.internal.ads.zzekk
                @Override // com.google.android.gms.internal.ads.zzekl
                public final /* synthetic */ Object zza() {
                    if (zzftj.zzb()) {
                        return true;
                    }
                    zzftj.zza(context);
                    return Boolean.valueOf(zzftj.zzb());
                }
            });
            return bool != null && bool.booleanValue();
        }
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid flag is disabled");
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final String zzb(Context context) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgk)).booleanValue()) {
            return (String) zzq(zzekb.zza);
        }
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final zzeks zzc(final String str, final WebView webView, String str2, String str3, final String str4, final zzekp zzekpVar, final zzeko zzekoVar, final String str5) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgk)).booleanValue() || !zzftj.zzb()) {
            return null;
        }
        final String str6 = "javascript";
        final String str7 = "Google";
        final String str8 = "";
        return (zzeks) zzq(new zzekl(str7, str, str6, zzekoVar, str4, webView, str5, str8, zzekpVar) { // from class: com.google.android.gms.internal.ads.zzekc
            private final /* synthetic */ String zzb;
            private final /* synthetic */ zzeko zzd;
            private final /* synthetic */ String zze;
            private final /* synthetic */ WebView zzf;
            private final /* synthetic */ String zzg;
            private final /* synthetic */ zzekp zzi;
            private final /* synthetic */ String zza = "Google";
            private final /* synthetic */ String zzc = "javascript";
            private final /* synthetic */ String zzh = "";

            {
                this.zzb = str;
                this.zzd = zzekoVar;
                this.zze = str4;
                this.zzf = webView;
                this.zzg = str5;
                this.zzi = zzekpVar;
            }

            @Override // com.google.android.gms.internal.ads.zzekl
            public final /* synthetic */ Object zza() {
                return zzekm.zzl(this.zza, this.zzb, this.zzc, this.zzd, this.zze, this.zzf, this.zzg, this.zzh, this.zzi);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final zzeks zzd(final String str, final WebView webView, String str2, String str3, final String str4, final String str5, final zzekp zzekpVar, final zzeko zzekoVar, final String str6) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgk)).booleanValue() || !zzftj.zzb()) {
            return null;
        }
        final String str7 = "";
        final String str8 = "javascript";
        return (zzeks) zzq(new zzekl(str5, str, str8, str4, zzekoVar, webView, str6, str7, zzekpVar) { // from class: com.google.android.gms.internal.ads.zzekd
            private final /* synthetic */ String zza;
            private final /* synthetic */ String zzb;
            private final /* synthetic */ String zzd;
            private final /* synthetic */ zzeko zze;
            private final /* synthetic */ WebView zzf;
            private final /* synthetic */ String zzg;
            private final /* synthetic */ zzekp zzi;
            private final /* synthetic */ String zzc = "javascript";
            private final /* synthetic */ String zzh = "";

            {
                this.zzd = str4;
                this.zze = zzekoVar;
                this.zzf = webView;
                this.zzg = str6;
                this.zzi = zzekpVar;
            }

            @Override // com.google.android.gms.internal.ads.zzekl
            public final /* synthetic */ Object zza() {
                return zzekm.zzm(this.zza, this.zzb, this.zzc, this.zzd, this.zze, this.zzf, this.zzg, this.zzh, this.zzi);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final void zze(final zzftl zzftlVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgk)).booleanValue() && zzftj.zzb()) {
            Objects.requireNonNull(zzftlVar);
            zzr(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeka
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzftlVar.zza();
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final void zzf(final zzftl zzftlVar) {
        zzr(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeke
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgk)).booleanValue() && zzftj.zzb()) {
                    zzftlVar.zzc();
                }
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final void zzg(final zzftl zzftlVar, final View view) {
        zzr(new Runnable() { // from class: com.google.android.gms.internal.ads.zzekf
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgk)).booleanValue() && zzftj.zzb()) {
                    zzftlVar.zzd(view, zzfts.NOT_VISIBLE, "Ad overlay");
                }
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final void zzh(final zzftl zzftlVar, final View view) {
        zzr(new Runnable() { // from class: com.google.android.gms.internal.ads.zzekg
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgk)).booleanValue() && zzftj.zzb()) {
                    zzftlVar.zzb(view);
                }
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final zzftx zzi(final VersionInfoParcel versionInfoParcel, final WebView webView, boolean z) {
        final boolean z2 = true;
        return (zzftx) zzq(new zzekl(webView, z2) { // from class: com.google.android.gms.internal.ads.zzekh
            private final /* synthetic */ WebView zzb;

            @Override // com.google.android.gms.internal.ads.zzekl
            public final /* synthetic */ Object zza() {
                VersionInfoParcel versionInfoParcel2 = this.zza;
                int i = versionInfoParcel2.buddyApkVersion;
                int i2 = versionInfoParcel2.clientJarVersion;
                StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 1 + String.valueOf(i2).length());
                sb.append(i);
                sb.append(".");
                sb.append(i2);
                return zzftx.zza(zzftz.zza("Google", sb.toString()), this.zzb, true);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final void zzj(final zzftx zzftxVar, final zzftw zzftwVar) {
        zzr(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeki
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                zzftxVar.zzb(zzftwVar);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzekn
    public final void zzk(final zzftx zzftxVar, final View view) {
        zzr(new Runnable() { // from class: com.google.android.gms.internal.ads.zzekj
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                zzftxVar.zzd(view, zzfts.NOT_VISIBLE, "Ad overlay");
            }
        });
    }
}
