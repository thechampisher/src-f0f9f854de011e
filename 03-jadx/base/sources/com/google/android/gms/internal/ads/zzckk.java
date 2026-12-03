package com.google.android.gms.internal.ads;

import android.net.TrafficStats;
import android.net.Uri;
import android.os.Parcelable;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewTreeObserver;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import androidx.core.view.ViewCompat;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.mediarouter.media.GlobalMediaRouter;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.ads.internal.overlay.AdOverlayInfoParcel;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.common.util.Predicate;
import com.google.common.net.HttpHeaders;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import javax.annotation.ParametersAreNonnullByDefault;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okhttp3.internal.ws.WebSocketProtocol;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public class zzckk extends WebViewClient implements zzclx {
    public static final /* synthetic */ int zzc = 0;
    private zzdyq zzA;
    private zzdas zzB;
    private boolean zzC;
    private boolean zzD;
    private int zzE;
    private boolean zzF;
    private final zzejw zzH;
    private View.OnAttachStateChangeListener zzI;
    protected final zzcjz zza;
    protected zzccs zzb;
    private final zzbgu zzd;
    private com.google.android.gms.ads.internal.client.zza zzg;
    private com.google.android.gms.ads.internal.overlay.zzr zzh;
    private zzclv zzi;
    private zzclw zzj;
    private zzbnl zzk;
    private zzbnn zzl;
    private zzdkd zzm;
    private boolean zzn;
    private boolean zzo;
    private boolean zzs;
    private boolean zzt;
    private boolean zzu;
    private boolean zzv;
    private com.google.android.gms.ads.internal.overlay.zzad zzw;
    private zzbxk zzx;
    private com.google.android.gms.ads.internal.zzb zzy;
    private final HashMap zze = new HashMap();
    private final Object zzf = new Object();
    private int zzp = 0;
    private String zzq = "";
    private String zzr = "";
    private zzbxf zzz = null;
    private final HashSet zzG = new HashSet(Arrays.asList(((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgH)).split(",")));

    public zzckk(zzcjz zzcjzVar, zzbgu zzbguVar, boolean z, zzbxk zzbxkVar, zzbxf zzbxfVar, zzejw zzejwVar) {
        this.zzd = zzbguVar;
        this.zza = zzcjzVar;
        this.zzs = z;
        this.zzx = zzbxkVar;
        this.zzH = zzejwVar;
    }

    private final void zzac(final View view, final zzccs zzccsVar, final int i) {
        if (!zzccsVar.zzc() || i <= 0) {
            return;
        }
        zzccsVar.zzd(view);
        if (zzccsVar.zzc()) {
            com.google.android.gms.ads.internal.util.zzs.zza.postDelayed(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcki
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzU(view, zzccsVar, i);
                }
            }, 100L);
        }
    }

    private final void zzad() {
        View.OnAttachStateChangeListener onAttachStateChangeListener = this.zzI;
        if (onAttachStateChangeListener == null) {
            return;
        }
        ((View) this.zza).removeOnAttachStateChangeListener(onAttachStateChangeListener);
    }

    private static WebResourceResponse zzae() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbv)).booleanValue()) {
            return new WebResourceResponse("", "", new ByteArrayInputStream(new byte[0]));
        }
        return null;
    }

    private final WebResourceResponse zzaf(String str, Map map) throws Throwable {
        URL url = new URL(str);
        try {
            TrafficStats.setThreadStatsTag(GlobalMediaRouter.CallbackHandler.MSG_ROUTE_ANOTHER_SELECTED);
            int i = 0;
            while (true) {
                i++;
                if (i > 20) {
                    TrafficStats.clearThreadStatsTag();
                    throw new IOException("Too many redirects (20)");
                }
                int i2 = zzfys.zzb;
                URLConnection uRLConnectionOpenConnection = url.openConnection();
                uRLConnectionOpenConnection.setConnectTimeout(10000);
                uRLConnectionOpenConnection.setReadTimeout(10000);
                for (Map.Entry entry : map.entrySet()) {
                    uRLConnectionOpenConnection.addRequestProperty((String) entry.getKey(), (String) entry.getValue());
                }
                if (!(uRLConnectionOpenConnection instanceof HttpURLConnection)) {
                    throw new IOException("Invalid protocol.");
                }
                HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                com.google.android.gms.ads.internal.util.zzs zzsVarZzc = com.google.android.gms.ads.internal.zzt.zzc();
                try {
                    zzcjz zzcjzVar = this.zza;
                    zzsVarZzc.zzb(zzcjzVar.getContext(), zzcjzVar.zzs().afmaVersion, false, httpURLConnection, false, 60000);
                    WebResourceResponse webResourceResponseZzc = null;
                    com.google.android.gms.ads.internal.util.client.zzl zzlVar = new com.google.android.gms.ads.internal.util.client.zzl(null);
                    zzlVar.zza(httpURLConnection, null);
                    int responseCode = httpURLConnection.getResponseCode();
                    zzlVar.zzc(httpURLConnection, responseCode);
                    if (responseCode < 300 || responseCode >= 400) {
                        com.google.android.gms.ads.internal.zzt.zzc();
                        com.google.android.gms.ads.internal.zzt.zzc();
                        String contentType = httpURLConnection.getContentType();
                        String strTrim = "";
                        String strTrim2 = TextUtils.isEmpty(contentType) ? "" : contentType.split(";")[0].trim();
                        com.google.android.gms.ads.internal.zzt.zzc();
                        String contentType2 = httpURLConnection.getContentType();
                        if (!TextUtils.isEmpty(contentType2)) {
                            String[] strArrSplit = contentType2.split(";");
                            if (strArrSplit.length != 1) {
                                for (int i3 = 1; i3 < strArrSplit.length; i3++) {
                                    if (strArrSplit[i3].trim().startsWith("charset")) {
                                        String[] strArrSplit2 = strArrSplit[i3].trim().split("=");
                                        if (strArrSplit2.length > 1) {
                                            strTrim = strArrSplit2[1].trim();
                                            break;
                                        }
                                    }
                                }
                            }
                        }
                        String str2 = strTrim;
                        Map<String, List<String>> headerFields = httpURLConnection.getHeaderFields();
                        HashMap map2 = new HashMap(headerFields.size());
                        for (Map.Entry<String, List<String>> entry2 : headerFields.entrySet()) {
                            if (entry2.getKey() != null && entry2.getValue() != null && !entry2.getValue().isEmpty()) {
                                map2.put(entry2.getKey(), entry2.getValue().get(0));
                            }
                        }
                        webResourceResponseZzc = com.google.android.gms.ads.internal.zzt.zzf().zzc(strTrim2, str2, httpURLConnection.getResponseCode(), httpURLConnection.getResponseMessage(), map2, httpURLConnection.getInputStream());
                    } else {
                        String headerField = httpURLConnection.getHeaderField("Location");
                        if (headerField == null) {
                            throw new IOException("Missing Location header in redirect");
                        }
                        if (!headerField.startsWith("tel:")) {
                            URL url2 = new URL(url, headerField);
                            String protocol = url2.getProtocol();
                            if (protocol == null) {
                                int i4 = com.google.android.gms.ads.internal.util.zze.zza;
                                com.google.android.gms.ads.internal.util.client.zzo.zzi("Protocol is null");
                                webResourceResponseZzc = zzae();
                            } else if (protocol.equals(ProxyConfig.MATCH_HTTP) || protocol.equals(ProxyConfig.MATCH_HTTPS)) {
                                StringBuilder sb = new StringBuilder(headerField.length() + 15);
                                sb.append("Redirecting to ");
                                sb.append(headerField);
                                String string = sb.toString();
                                int i5 = com.google.android.gms.ads.internal.util.zze.zza;
                                com.google.android.gms.ads.internal.util.client.zzo.zzd(string);
                                httpURLConnection.disconnect();
                                url = url2;
                            } else {
                                StringBuilder sb2 = new StringBuilder(protocol.length() + 20);
                                sb2.append("Unsupported scheme: ");
                                sb2.append(protocol);
                                String string2 = sb2.toString();
                                int i6 = com.google.android.gms.ads.internal.util.zze.zza;
                                com.google.android.gms.ads.internal.util.client.zzo.zzi(string2);
                                webResourceResponseZzc = zzae();
                            }
                        }
                    }
                    TrafficStats.clearThreadStatsTag();
                    return webResourceResponseZzc;
                } catch (Throwable th) {
                    th = th;
                    TrafficStats.clearThreadStatsTag();
                    throw th;
                }
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzag, reason: merged with bridge method [inline-methods] */
    public final void zzaa(Map map, List list, String str) {
        if (com.google.android.gms.ads.internal.util.zze.zzc()) {
            com.google.android.gms.ads.internal.util.zze.zza("Received GMSG: ".concat(str));
            for (String str2 : map.keySet()) {
                String str3 = (String) map.get(str2);
                StringBuilder sb = new StringBuilder(String.valueOf(str2).length() + 4 + String.valueOf(str3).length());
                sb.append("  ");
                sb.append(str2);
                sb.append(": ");
                sb.append(str3);
                com.google.android.gms.ads.internal.util.zze.zza(sb.toString());
            }
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ((zzbov) it.next()).zza(this.zza, map);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzah, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public final /* synthetic */ void zzY(boolean z, long j) {
        this.zza.zzu(z, j);
    }

    private static final boolean zzai(zzcjz zzcjzVar) {
        return zzcjzVar.zzC() != null && zzcjzVar.zzC().zzb();
    }

    private static final boolean zzaj(boolean z, zzcjz zzcjzVar) {
        return (!z || zzcjzVar.zzN().zzg() || zzcjzVar.zzO().equals("interstitial_mb")) ? false : true;
    }

    @Override // com.google.android.gms.ads.internal.client.zza
    public final void onAdClicked() {
        com.google.android.gms.ads.internal.client.zza zzaVar = this.zzg;
        if (zzaVar != null) {
            zzaVar.onAdClicked();
        }
    }

    @Override // android.webkit.WebViewClient
    public final void onLoadResource(WebView webView, String str) {
        String.valueOf(str);
        com.google.android.gms.ads.internal.util.zze.zza("Loading resource: ".concat(String.valueOf(str)));
        Uri uri = Uri.parse(str);
        if ("gmsg".equalsIgnoreCase(uri.getScheme()) && "mobileads.google.com".equalsIgnoreCase(uri.getHost())) {
            zzQ(uri);
        }
    }

    @Override // android.webkit.WebViewClient
    public final void onPageFinished(WebView webView, String str) {
        synchronized (this.zzf) {
            zzcjz zzcjzVar = this.zza;
            if (zzcjzVar.zzX()) {
                com.google.android.gms.ads.internal.util.zze.zza("Blank page loaded, 1...");
                zzcjzVar.zzY();
                return;
            }
            this.zzC = true;
            zzclw zzclwVar = this.zzj;
            if (zzclwVar != null) {
                zzclwVar.zza();
                this.zzj = null;
            }
            zzu();
            zzcjz zzcjzVar2 = this.zza;
            if (zzcjzVar2.zzL() != null) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznq)).booleanValue()) {
                    zzcjzVar2.zzL().zzz(str);
                }
            }
        }
    }

    @Override // android.webkit.WebViewClient
    public final void onReceivedError(WebView webView, int i, String str, String str2) {
        this.zzo = true;
        this.zzp = i;
        this.zzq = str;
        this.zzr = str2;
    }

    @Override // android.webkit.WebViewClient
    public final WebResourceResponse shouldInterceptRequest(WebView webView, String str) {
        return zzL(str, Collections.EMPTY_MAP);
    }

    @Override // android.webkit.WebViewClient
    public final boolean shouldOverrideKeyEvent(WebView webView, KeyEvent keyEvent) {
        int keyCode = keyEvent.getKeyCode();
        if (keyCode == 79 || keyCode == 222) {
            return true;
        }
        switch (keyCode) {
            case WebRequestError.ERROR_FILE_NOT_FOUND /* 85 */:
            case 86:
            case WebRequestError.ERROR_SAFEBROWSING_PHISHING_URI /* 87 */:
            case 88:
            case 89:
            case 90:
            case 91:
                return true;
            default:
                switch (keyCode) {
                    case WebSocketProtocol.PAYLOAD_SHORT /* 126 */:
                    case 127:
                    case 128:
                    case 129:
                    case 130:
                        return true;
                    default:
                        return false;
                }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.webkit.WebViewClient
    public final boolean shouldOverrideUrlLoading(WebView webView, String str) {
        String.valueOf(str);
        com.google.android.gms.ads.internal.util.zze.zza("AdWebView shouldOverrideUrlLoading: ".concat(String.valueOf(str)));
        Uri uriZzd = Uri.parse(str);
        if ("gmsg".equalsIgnoreCase(uriZzd.getScheme()) && "mobileads.google.com".equalsIgnoreCase(uriZzd.getHost())) {
            zzQ(uriZzd);
        } else {
            if (this.zzn && webView == this.zza.zzD()) {
                String scheme = uriZzd.getScheme();
                if (ProxyConfig.MATCH_HTTP.equalsIgnoreCase(scheme) || ProxyConfig.MATCH_HTTPS.equalsIgnoreCase(scheme)) {
                    com.google.android.gms.ads.internal.client.zza zzaVar = this.zzg;
                    if (zzaVar != null) {
                        zzaVar.onAdClicked();
                        zzccs zzccsVar = this.zzb;
                        if (zzccsVar != null) {
                            zzccsVar.zzb(str);
                        }
                        this.zzg = null;
                    }
                    zzdkd zzdkdVar = this.zzm;
                    if (zzdkdVar != null) {
                        zzdkdVar.zzdu();
                        this.zzm = null;
                    }
                    return super.shouldOverrideUrlLoading(webView, str);
                }
            }
            zzcjz zzcjzVar = this.zza;
            if (zzcjzVar.zzD().willNotDraw()) {
                String.valueOf(str);
                com.google.android.gms.ads.internal.util.client.zzo.zzi("AdWebView unable to handle URL: ".concat(String.valueOf(str)));
            } else {
                try {
                    zzazz zzazzVarZzS = zzcjzVar.zzS();
                    zzfkh zzfkhVarZzT = zzcjzVar.zzT();
                    if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznu)).booleanValue() || zzfkhVarZzT == null) {
                        if (zzazzVarZzS != null && zzazzVarZzS.zza(uriZzd)) {
                            uriZzd = zzazzVarZzS.zzd(uriZzd, zzcjzVar.getContext(), (View) zzcjzVar, zzcjzVar.zzj());
                        }
                    } else if (zzazzVarZzS != null && zzazzVarZzS.zza(uriZzd)) {
                        uriZzd = zzfkhVarZzT.zza(uriZzd, zzcjzVar.getContext(), (View) zzcjzVar, zzcjzVar.zzj());
                    }
                } catch (zzbaa unused) {
                    String.valueOf(str);
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("Unable to append parameter to URL: ".concat(String.valueOf(str)));
                }
                com.google.android.gms.ads.internal.zzb zzbVar = this.zzy;
                if (zzbVar == null || zzbVar.zzb()) {
                    com.google.android.gms.ads.internal.overlay.zzc zzcVar = new com.google.android.gms.ads.internal.overlay.zzc("android.intent.action.VIEW", uriZzd.toString(), null, null, null, null, null, null);
                    zzcjz zzcjzVar2 = this.zza;
                    zzv(zzcVar, true, false, zzcjzVar2 != null ? zzcjzVar2.zzn() : "");
                } else {
                    zzbVar.zzc(str);
                }
            }
        }
        return true;
    }

    public final void zzA(AdOverlayInfoParcel adOverlayInfoParcel) {
        com.google.android.gms.ads.internal.overlay.zzc zzcVar;
        zzbxf zzbxfVar = this.zzz;
        boolean zZzd = zzbxfVar != null ? zzbxfVar.zzd() : false;
        com.google.android.gms.ads.internal.zzt.zzb();
        com.google.android.gms.ads.internal.overlay.zzn.zza(this.zza.getContext(), adOverlayInfoParcel, !zZzd, this.zzA);
        zzccs zzccsVar = this.zzb;
        if (zzccsVar != null) {
            String str = adOverlayInfoParcel.zzl;
            if (str == null && (zzcVar = adOverlayInfoParcel.zza) != null) {
                str = zzcVar.zzb;
            }
            zzccsVar.zzb(str);
        }
    }

    public final void zzB(String str, zzbov zzbovVar) {
        synchronized (this.zzf) {
            HashMap map = this.zze;
            List copyOnWriteArrayList = (List) map.get(str);
            if (copyOnWriteArrayList == null) {
                copyOnWriteArrayList = new CopyOnWriteArrayList();
                map.put(str, copyOnWriteArrayList);
            }
            copyOnWriteArrayList.add(zzbovVar);
        }
    }

    public final void zzC(String str, zzbov zzbovVar) {
        synchronized (this.zzf) {
            List list = (List) this.zze.get(str);
            if (list == null) {
                return;
            }
            list.remove(zzbovVar);
        }
    }

    public final void zzD(String str) {
        synchronized (this.zzf) {
            List list = (List) this.zze.get(str);
            if (list == null) {
                return;
            }
            list.clear();
        }
    }

    public final void zzE(String str, Predicate predicate) {
        synchronized (this.zzf) {
            List<zzbov> list = (List) this.zze.get(str);
            if (list == null) {
                return;
            }
            ArrayList arrayList = new ArrayList();
            for (zzbov zzbovVar : list) {
                if (predicate.apply(zzbovVar)) {
                    arrayList.add(zzbovVar);
                }
            }
            list.removeAll(arrayList);
        }
    }

    public final void zzF() {
        zzccs zzccsVar = this.zzb;
        if (zzccsVar != null) {
            zzccsVar.zzf();
            this.zzb = null;
        }
        zzad();
        synchronized (this.zzf) {
            this.zze.clear();
            this.zzg = null;
            this.zzh = null;
            this.zzi = null;
            this.zzj = null;
            this.zzk = null;
            this.zzl = null;
            this.zzn = false;
            this.zzs = false;
            this.zzt = false;
            this.zzu = false;
            this.zzw = null;
            this.zzy = null;
            this.zzx = null;
            zzbxf zzbxfVar = this.zzz;
            if (zzbxfVar != null) {
                zzbxfVar.zzb(true);
                this.zzz = null;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzG(zzclv zzclvVar) {
        this.zzi = zzclvVar;
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzH(zzclw zzclwVar) {
        this.zzj = zzclwVar;
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final zzdyq zzI() {
        return this.zzA;
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzJ(zzdas zzdasVar) {
        this.zzB = zzdasVar;
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final zzdas zzK() {
        return this.zzB;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0095  */
    /* JADX WARN: Code duplicated, block: B:73:0x01fb A[Catch: all -> 0x01e1, TryCatch #3 {all -> 0x01e1, blocks: (B:59:0x018c, B:61:0x019e, B:62:0x01a5, B:71:0x01e9, B:73:0x01fb, B:74:0x0202), top: B:103:0x00df }] */
    /* JADX WARN: Code duplicated, block: B:88:0x02bb A[Catch: Exception | NoClassDefFoundError -> 0x02e5, Exception -> 0x02e7, TryCatch #12 {Exception | NoClassDefFoundError -> 0x02e5, blocks: (B:3:0x000c, B:5:0x0019, B:6:0x001f, B:8:0x002f, B:10:0x0036, B:12:0x0044, B:14:0x0060, B:16:0x0079, B:18:0x0090, B:19:0x0093, B:21:0x0096, B:24:0x00b2, B:26:0x00c6, B:28:0x00df, B:63:0x01b0, B:43:0x016f, B:88:0x02bb, B:91:0x02cb, B:93:0x02d1, B:95:0x02df, B:76:0x0238, B:77:0x026b, B:75:0x0206, B:42:0x013e, B:27:0x00d3, B:78:0x026c, B:80:0x0276, B:82:0x027c, B:84:0x02af), top: B:106:0x000c }] */
    /* JADX WARN: Code duplicated, block: B:93:0x02d1 A[Catch: Exception | NoClassDefFoundError -> 0x02e5, Exception -> 0x02e7, TryCatch #12 {Exception | NoClassDefFoundError -> 0x02e5, blocks: (B:3:0x000c, B:5:0x0019, B:6:0x001f, B:8:0x002f, B:10:0x0036, B:12:0x0044, B:14:0x0060, B:16:0x0079, B:18:0x0090, B:19:0x0093, B:21:0x0096, B:24:0x00b2, B:26:0x00c6, B:28:0x00df, B:63:0x01b0, B:43:0x016f, B:88:0x02bb, B:91:0x02cb, B:93:0x02d1, B:95:0x02df, B:76:0x0238, B:77:0x026b, B:75:0x0206, B:42:0x013e, B:27:0x00d3, B:78:0x026c, B:80:0x0276, B:82:0x027c, B:84:0x02af), top: B:106:0x000c }] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v10 */
    /* JADX WARN: Type inference failed for: r12v2, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r12v5 */
    protected final WebResourceResponse zzL(String str, Map map) {
        WebResourceResponse webResourceResponse;
        int i;
        InputStream inputStream;
        InputStream inputStreamZzb;
        Long l;
        final boolean z;
        final boolean z2;
        String string;
        try {
            Map map2 = new HashMap();
            zzcjz zzcjzVar = this.zza;
            if (zzcjzVar.zzC() != null) {
                map2 = zzcjzVar.zzC().zzaw;
            }
            String strZza = zzcdg.zza(str, zzcjzVar.getContext(), this.zzF, map2);
            if (!strZza.equals(str)) {
                return zzaf(strZza, map);
            }
            Parcelable.Creator<zzbgg> creator = zzbgg.CREATOR;
            zzbgg zzbggVarZza = zzbgg.zza(Uri.parse(str));
            if (zzbggVarZza != null) {
                HashMap map3 = new HashMap();
                map3.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                Uri uri = Uri.parse(str);
                if (uri.getQueryParameterNames().contains(SessionDescription.ATTR_RANGE)) {
                    List listZze = zzgsy.zza(zzgrx.zzc('-')).zze(uri.getQueryParameter(SessionDescription.ATTR_RANGE));
                    if (listZze.size() == 2) {
                        int i2 = Integer.parseInt((String) listZze.get(0));
                        int i3 = Integer.parseInt((String) listZze.get(1)) + 1;
                        if (i2 > 0) {
                            zzbggVarZza.zzh = i2;
                        }
                        i = i3 - i2;
                    } else {
                        i = -1;
                    }
                } else {
                    i = -1;
                }
                final boolean z3 = "X-Afma-Gcache-CachedBytes";
                webResourceResponse = null;
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfk)).booleanValue()) {
                    zzbggVarZza.zzi = zzgta.zza(zzcjzVar.zzn());
                    zzbggVarZza.zzj = zzcjzVar.zzp();
                    if (zzbggVarZza.zzg) {
                        l = (Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfm);
                    } else {
                        l = (Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfl);
                    }
                    try {
                        long jLongValue = l.longValue();
                        long jElapsedRealtime = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime();
                        com.google.android.gms.ads.internal.zzt.zzz();
                        Future futureZza = zzbgr.zza(zzcjzVar.getContext(), zzbggVarZza);
                        try {
                            zzbgs zzbgsVar = (zzbgs) futureZza.get(jLongValue, TimeUnit.MILLISECONDS);
                            try {
                                try {
                                    map3.put("X-Afma-Gcache-HasAdditionalMetadataFromReadV2", Boolean.toString(zzbgsVar.zzc()));
                                    map3.put("X-Afma-Gcache-IsGcacheHit", Boolean.toString(zzbgsVar.zzd()));
                                    map3.put("X-Afma-Gcache-IsDownloaded", Boolean.toString(zzbgsVar.zzf()));
                                    map3.put("X-Afma-Gcache-CachedBytes", Long.toString(zzbgsVar.zze()));
                                    inputStreamZzb = zzbgsVar.zzb();
                                    if (i != -1) {
                                        try {
                                            inputStreamZzb = zzgym.zzb(inputStreamZzb, i);
                                        } catch (InterruptedException e) {
                                            e = e;
                                            z2 = true;
                                            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfp)).booleanValue()) {
                                                com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "AdWebViewClient.interceptRequest.gcache");
                                            }
                                            futureZza.cancel(true);
                                            Thread.currentThread().interrupt();
                                            final long jElapsedRealtime2 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
                                            com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcke
                                                @Override // java.lang.Runnable
                                                public final /* synthetic */ void run() {
                                                    this.zza.zzX(z2, jElapsedRealtime2);
                                                }
                                            });
                                            StringBuilder sb = new StringBuilder(String.valueOf(jElapsedRealtime2).length() + 24);
                                            sb.append("Cache connection took ");
                                            sb.append(jElapsedRealtime2);
                                            sb.append(TranslateLanguage.MALAY);
                                            string = sb.toString();
                                        } catch (ExecutionException e2) {
                                            e = e2;
                                            z = true;
                                            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfp)).booleanValue()) {
                                                com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "AdWebViewClient.interceptRequest.gcache");
                                            }
                                            futureZza.cancel(true);
                                            final long jElapsedRealtime3 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
                                            com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzckd
                                                @Override // java.lang.Runnable
                                                public final /* synthetic */ void run() {
                                                    this.zza.zzW(z, jElapsedRealtime3);
                                                }
                                            });
                                            StringBuilder sb2 = new StringBuilder(String.valueOf(jElapsedRealtime3).length() + 24);
                                            sb2.append("Cache connection took ");
                                            sb2.append(jElapsedRealtime3);
                                            sb2.append(TranslateLanguage.MALAY);
                                            string = sb2.toString();
                                        } catch (TimeoutException e3) {
                                            e = e3;
                                            z = true;
                                            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfp)).booleanValue()) {
                                                com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "AdWebViewClient.interceptRequest.gcache");
                                            }
                                            futureZza.cancel(true);
                                            final long jElapsedRealtime4 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
                                            com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzckd
                                                @Override // java.lang.Runnable
                                                public final /* synthetic */ void run() {
                                                    this.zza.zzW(z, jElapsedRealtime4);
                                                }
                                            });
                                            StringBuilder sb3 = new StringBuilder(String.valueOf(jElapsedRealtime4).length() + 24);
                                            sb3.append("Cache connection took ");
                                            sb3.append(jElapsedRealtime4);
                                            sb3.append(TranslateLanguage.MALAY);
                                            string = sb3.toString();
                                        }
                                    }
                                    final long jElapsedRealtime5 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
                                    final boolean z4 = true;
                                    com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable(z4, jElapsedRealtime5) { // from class: com.google.android.gms.internal.ads.zzckc
                                        private final /* synthetic */ long zzb;

                                        {
                                            this.zzb = jElapsedRealtime5;
                                        }

                                        @Override // java.lang.Runnable
                                        public final /* synthetic */ void run() {
                                            this.zza.zzV(true, this.zzb);
                                        }
                                    });
                                    StringBuilder sb4 = new StringBuilder(String.valueOf(jElapsedRealtime5).length() + 24);
                                    sb4.append("Cache connection took ");
                                    sb4.append(jElapsedRealtime5);
                                    sb4.append(TranslateLanguage.MALAY);
                                    string = sb4.toString();
                                } catch (Throwable th) {
                                    th = th;
                                    z3 = 1;
                                    final long jElapsedRealtime6 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
                                    com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzckf
                                        @Override // java.lang.Runnable
                                        public final /* synthetic */ void run() {
                                            this.zza.zzY(z3, jElapsedRealtime6);
                                        }
                                    });
                                    StringBuilder sb5 = new StringBuilder(String.valueOf(jElapsedRealtime6).length() + 24);
                                    sb5.append("Cache connection took ");
                                    sb5.append(jElapsedRealtime6);
                                    sb5.append(TranslateLanguage.MALAY);
                                    com.google.android.gms.ads.internal.util.zze.zza(sb5.toString());
                                    throw th;
                                }
                            } catch (InterruptedException e4) {
                                e = e4;
                                inputStreamZzb = null;
                            } catch (ExecutionException e5) {
                                e = e5;
                                inputStreamZzb = null;
                                z = true;
                                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfp)).booleanValue()) {
                                    com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "AdWebViewClient.interceptRequest.gcache");
                                }
                                futureZza.cancel(true);
                                final long jElapsedRealtime7 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
                                com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzckd
                                    @Override // java.lang.Runnable
                                    public final /* synthetic */ void run() {
                                        this.zza.zzW(z, jElapsedRealtime7);
                                    }
                                });
                                StringBuilder sb6 = new StringBuilder(String.valueOf(jElapsedRealtime7).length() + 24);
                                sb6.append("Cache connection took ");
                                sb6.append(jElapsedRealtime7);
                                sb6.append(TranslateLanguage.MALAY);
                                string = sb6.toString();
                                com.google.android.gms.ads.internal.util.zze.zza(string);
                                inputStream = inputStreamZzb;
                                if (inputStream != null) {
                                    return new WebResourceResponse("", "", 200, "OK", map3, inputStream);
                                }
                                if (com.google.android.gms.ads.internal.util.client.zzl.zzj()) {
                                }
                            } catch (TimeoutException e6) {
                                e = e6;
                                inputStreamZzb = null;
                                z = true;
                                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfp)).booleanValue()) {
                                    com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "AdWebViewClient.interceptRequest.gcache");
                                }
                                futureZza.cancel(true);
                                final long jElapsedRealtime8 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
                                com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzckd
                                    @Override // java.lang.Runnable
                                    public final /* synthetic */ void run() {
                                        this.zza.zzW(z, jElapsedRealtime8);
                                    }
                                });
                                StringBuilder sb7 = new StringBuilder(String.valueOf(jElapsedRealtime8).length() + 24);
                                sb7.append("Cache connection took ");
                                sb7.append(jElapsedRealtime8);
                                sb7.append(TranslateLanguage.MALAY);
                                string = sb7.toString();
                                com.google.android.gms.ads.internal.util.zze.zza(string);
                                inputStream = inputStreamZzb;
                                if (inputStream != null) {
                                    return new WebResourceResponse("", "", 200, "OK", map3, inputStream);
                                }
                                if (com.google.android.gms.ads.internal.util.client.zzl.zzj()) {
                                }
                            }
                        } catch (InterruptedException e7) {
                            e = e7;
                            inputStreamZzb = null;
                            z2 = false;
                        } catch (ExecutionException e8) {
                            e = e8;
                            inputStreamZzb = null;
                            z = false;
                            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfp)).booleanValue()) {
                                com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "AdWebViewClient.interceptRequest.gcache");
                            }
                            futureZza.cancel(true);
                            final long jElapsedRealtime9 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
                            com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzckd
                                @Override // java.lang.Runnable
                                public final /* synthetic */ void run() {
                                    this.zza.zzW(z, jElapsedRealtime9);
                                }
                            });
                            StringBuilder sb8 = new StringBuilder(String.valueOf(jElapsedRealtime9).length() + 24);
                            sb8.append("Cache connection took ");
                            sb8.append(jElapsedRealtime9);
                            sb8.append(TranslateLanguage.MALAY);
                            string = sb8.toString();
                            com.google.android.gms.ads.internal.util.zze.zza(string);
                            inputStream = inputStreamZzb;
                            if (inputStream != null) {
                                return new WebResourceResponse("", "", 200, "OK", map3, inputStream);
                            }
                            if (com.google.android.gms.ads.internal.util.client.zzl.zzj()) {
                            }
                        } catch (TimeoutException e9) {
                            e = e9;
                            inputStreamZzb = null;
                            z = false;
                            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfp)).booleanValue()) {
                                com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "AdWebViewClient.interceptRequest.gcache");
                            }
                            futureZza.cancel(true);
                            final long jElapsedRealtime10 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
                            com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzckd
                                @Override // java.lang.Runnable
                                public final /* synthetic */ void run() {
                                    this.zza.zzW(z, jElapsedRealtime10);
                                }
                            });
                            StringBuilder sb9 = new StringBuilder(String.valueOf(jElapsedRealtime10).length() + 24);
                            sb9.append("Cache connection took ");
                            sb9.append(jElapsedRealtime10);
                            sb9.append(TranslateLanguage.MALAY);
                            string = sb9.toString();
                            com.google.android.gms.ads.internal.util.zze.zza(string);
                            inputStream = inputStreamZzb;
                            if (inputStream != null) {
                                return new WebResourceResponse("", "", 200, "OK", map3, inputStream);
                            }
                            if (com.google.android.gms.ads.internal.util.client.zzl.zzj()) {
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            z3 = 0;
                        }
                        com.google.android.gms.ads.internal.util.zze.zza(string);
                    } catch (Throwable th3) {
                        th = th3;
                    }
                } else {
                    zzbgd zzbgdVarZzc = com.google.android.gms.ads.internal.zzt.zzj().zzc(zzbggVarZza);
                    if (zzbgdVarZzc == null || !zzbgdVarZzc.zza()) {
                        inputStream = null;
                    } else {
                        map3.put("X-Afma-Gcache-HasAdditionalMetadataFromReadV2", Boolean.toString(zzbgdVarZzc.zzd()));
                        map3.put("X-Afma-Gcache-IsGcacheHit", Boolean.toString(zzbgdVarZzc.zzg()));
                        map3.put("X-Afma-Gcache-IsDownloaded", Boolean.toString(zzbgdVarZzc.zze()));
                        map3.put("X-Afma-Gcache-CachedBytes", Long.toString(zzbgdVarZzc.zzf()));
                        inputStreamZzb = zzbgdVarZzc.zzb();
                        if (i != -1) {
                            inputStreamZzb = zzgym.zzb(inputStreamZzb, i);
                        }
                    }
                    if (inputStream != null) {
                        return new WebResourceResponse("", "", 200, "OK", map3, inputStream);
                    }
                }
                inputStream = inputStreamZzb;
                if (inputStream != null) {
                    return new WebResourceResponse("", "", 200, "OK", map3, inputStream);
                }
            } else {
                webResourceResponse = null;
            }
            return (com.google.android.gms.ads.internal.util.client.zzl.zzj() || !((Boolean) zzbjr.zzb.zze()).booleanValue()) ? webResourceResponse : zzaf(str, map);
        } catch (Exception | NoClassDefFoundError e10) {
            com.google.android.gms.ads.internal.zzt.zzh().zzg(e10, "AdWebViewClient.interceptRequest");
            return zzae();
        }
    }

    public final void zzM(boolean z) {
        this.zzn = false;
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzN() {
        synchronized (this.zzf) {
            this.zzn = false;
            this.zzs = true;
            zzcew.zzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzckg
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzcjz zzcjzVar = this.zza.zza;
                    zzcjzVar.zzah();
                    com.google.android.gms.ads.internal.overlay.zzm zzmVarZzL = zzcjzVar.zzL();
                    if (zzmVarZzL != null) {
                        zzmVarZzL.zzv();
                    }
                }
            });
        }
    }

    public final void zzO(boolean z) {
        this.zzF = z;
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzP(int i, int i2) {
        zzbxf zzbxfVar = this.zzz;
        if (zzbxfVar != null) {
            zzbxfVar.zze(i, i2);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzQ(Uri uri) {
        String strValueOf = String.valueOf(uri);
        String.valueOf(strValueOf);
        com.google.android.gms.ads.internal.util.zze.zza("Received GMSG: ".concat(String.valueOf(strValueOf)));
        HashMap map = this.zze;
        String path = uri.getPath();
        List list = (List) map.get(path);
        if (path == null || list == null) {
            String strValueOf2 = String.valueOf(uri);
            String.valueOf(strValueOf2);
            com.google.android.gms.ads.internal.util.zze.zza("No GMSG handler found for GMSG: ".concat(String.valueOf(strValueOf2)));
            if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhH)).booleanValue() || com.google.android.gms.ads.internal.zzt.zzh().zza() == null) {
                return;
            }
            final String strSubstring = (path == null || path.length() < 2) ? AbstractJsonLexerKt.NULL : path.substring(1);
            zzcew.zza.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzckh
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() throws Throwable {
                    int i = zzckk.zzc;
                    com.google.android.gms.ads.internal.zzt.zzh().zza().zze(strSubstring);
                }
            });
            return;
        }
        String encodedQuery = uri.getEncodedQuery();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgG)).booleanValue() && this.zzG.contains(path) && encodedQuery != null) {
            if (encodedQuery.length() >= ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgI)).intValue()) {
                com.google.android.gms.ads.internal.util.zze.zza("Parsing gmsg query params on BG thread: ".concat(path));
                zzhav.zzr(com.google.android.gms.ads.internal.zzt.zzc().zzf(uri), new zzckb(this, list, path, uri), zzcew.zzf);
                return;
            }
        }
        com.google.android.gms.ads.internal.zzt.zzc();
        zzaa(com.google.android.gms.ads.internal.util.zzs.zzT(uri), list, path);
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzR(boolean z) {
        synchronized (this.zzf) {
            this.zzt = true;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzS(boolean z) {
        synchronized (this.zzf) {
            this.zzu = true;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzT(boolean z) {
        synchronized (this.zzf) {
            this.zzv = z;
        }
    }

    final /* synthetic */ void zzU(View view, zzccs zzccsVar, int i) {
        zzac(view, zzccsVar, i - 1);
    }

    final /* synthetic */ void zzV(boolean z, long j) {
        zzY(true, j);
    }

    final /* synthetic */ void zzZ(View view, zzccs zzccsVar, int i) {
        zzac(view, zzccsVar, 10);
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zza(int i, int i2, boolean z) {
        zzbxk zzbxkVar = this.zzx;
        if (zzbxkVar != null) {
            zzbxkVar.zzb(i, i2);
        }
        zzbxf zzbxfVar = this.zzz;
        if (zzbxfVar != null) {
            zzbxfVar.zzc(i, i2, false);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzab(com.google.android.gms.ads.internal.client.zza zzaVar, zzbnl zzbnlVar, com.google.android.gms.ads.internal.overlay.zzr zzrVar, zzbnn zzbnnVar, com.google.android.gms.ads.internal.overlay.zzad zzadVar, boolean z, zzboy zzboyVar, com.google.android.gms.ads.internal.zzb zzbVar, zzbxm zzbxmVar, zzccs zzccsVar, zzejl zzejlVar, zzfrf zzfrfVar, zzdyq zzdyqVar, zzbpq zzbpqVar, zzdkd zzdkdVar, zzbpp zzbppVar, zzbpj zzbpjVar, zzbow zzbowVar, zzcso zzcsoVar, zzdzt zzdztVar, zzdax zzdaxVar, zzdas zzdasVar) {
        com.google.android.gms.ads.internal.zzb zzbVar2 = zzbVar == null ? new com.google.android.gms.ads.internal.zzb(this.zza.getContext(), zzccsVar, null) : zzbVar;
        zzcjz zzcjzVar = this.zza;
        this.zzz = new zzbxf(zzcjzVar, zzbxmVar);
        this.zzb = zzccsVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbE)).booleanValue()) {
            zzB("/adMetadata", new zzbnk(zzbnlVar));
        }
        if (zzbnnVar != null) {
            zzB("/appEvent", new zzbnm(zzbnnVar));
        }
        zzB("/backButton", zzbou.zzj);
        zzB("/refresh", zzbou.zzk);
        zzB("/canOpenApp", zzbou.zzb);
        zzB("/canOpenURLs", zzbou.zza);
        zzB("/canOpenIntents", zzbou.zzc);
        zzB("/close", zzbou.zzd);
        zzB("/customClose", zzbou.zze);
        zzB("/instrument", zzbou.zzn);
        zzB("/delayPageLoaded", zzbou.zzp);
        zzB("/delayPageClosed", zzbou.zzq);
        zzB("/getLocationInfo", zzbou.zzr);
        zzB("/log", zzbou.zzg);
        zzB("/mraid", new zzbpc(zzbVar2, this.zzz, zzbxmVar));
        zzbxk zzbxkVar = this.zzx;
        if (zzbxkVar != null) {
            zzB("/mraidLoaded", zzbxkVar);
        }
        com.google.android.gms.ads.internal.zzb zzbVar3 = zzbVar2;
        zzB("/open", new zzbpi(zzbVar3, this.zzz, zzejlVar, zzdyqVar, zzcsoVar, zzdaxVar));
        zzB("/precache", new zzcig());
        zzB("/touch", zzbou.zzi);
        zzB("/video", zzbou.zzl);
        zzB("/videoMeta", zzbou.zzm);
        if (zzejlVar == null || zzfrfVar == null) {
            zzB("/click", zzbou.zzb(zzdkdVar, zzcsoVar));
            zzB("/httpTrack", zzbou.zzf);
        } else {
            zzB("/click", zzfko.zza(zzejlVar, zzfrfVar, zzcsoVar, zzdkdVar));
            zzB("/httpTrack", zzfko.zzb(zzejlVar, zzfrfVar));
        }
        if (com.google.android.gms.ads.internal.zzt.zzD().zza(zzcjzVar.getContext())) {
            Map map = new HashMap();
            if (zzcjzVar.zzC() != null) {
                map = zzcjzVar.zzC().zzaw;
            }
            zzB("/logScionEvent", new zzbpb(zzcjzVar.getContext(), map));
        }
        if (zzboyVar != null) {
            zzB("/setInterstitialProperties", new zzbox(zzboyVar));
        }
        if (zzbpqVar != null) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkm)).booleanValue()) {
                zzB("/inspectorNetworkExtras", zzbpqVar);
            }
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkF)).booleanValue() && zzbppVar != null) {
            zzB("/shareSheet", zzbppVar);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziK)).booleanValue() && zzdztVar != null) {
            zzB("/onDeviceStorageEvent", new zzbpd(zzdztVar));
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkK)).booleanValue() && zzbpjVar != null) {
            zzB("/inspectorOutOfContextTest", zzbpjVar);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkP)).booleanValue() && zzbowVar != null) {
            zzB("/inspectorStorage", zzbowVar);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmV)).booleanValue()) {
            zzB("/bindPlayStoreOverlay", zzbou.zzu);
            zzB("/presentPlayStoreOverlay", zzbou.zzv);
            zzB("/expandPlayStoreOverlay", zzbou.zzw);
            zzB("/collapsePlayStoreOverlay", zzbou.zzx);
            zzB("/closePlayStoreOverlay", zzbou.zzy);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzej)).booleanValue()) {
            zzB("/setPAIDPersonalizationEnabled", zzbou.zzA);
            zzB("/resetPAID", zzbou.zzz);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznp)).booleanValue() && zzcjzVar.zzC() != null && zzcjzVar.zzC().zzar) {
            zzB("/writeToLocalStorage", zzbou.zzB);
            zzB("/clearLocalStorageKeys", zzbou.zzC);
        }
        this.zzg = zzaVar;
        this.zzh = zzrVar;
        this.zzk = zzbnlVar;
        this.zzl = zzbnnVar;
        this.zzw = zzadVar;
        this.zzy = zzbVar3;
        this.zzm = zzdkdVar;
        this.zzA = zzdyqVar;
        this.zzB = zzdasVar;
        this.zzn = z;
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzb(zzfjk zzfjkVar) {
        zzcjz zzcjzVar = this.zza;
        if (com.google.android.gms.ads.internal.zzt.zzD().zza(zzcjzVar.getContext())) {
            zzD("/logScionEvent");
            new HashMap();
            zzB("/logScionEvent", new zzbpb(zzcjzVar.getContext(), zzfjkVar.zzaw));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzc(zzcso zzcsoVar) {
        zzD("/click");
        zzB("/click", zzbou.zzb(this.zzm, zzcsoVar));
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzd(zzcso zzcsoVar, zzejl zzejlVar, zzfrf zzfrfVar) {
        zzD("/click");
        if (zzejlVar == null || zzfrfVar == null) {
            zzB("/click", zzbou.zzb(this.zzm, zzcsoVar));
        } else {
            zzB("/click", zzfko.zza(zzejlVar, zzfrfVar, zzcsoVar, this.zzm));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final void zzdR() {
        zzdkd zzdkdVar = this.zzm;
        if (zzdkdVar != null) {
            zzdkdVar.zzdR();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final void zzdu() {
        zzdkd zzdkdVar = this.zzm;
        if (zzdkdVar != null) {
            zzdkdVar.zzdu();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zze(zzcso zzcsoVar, zzejl zzejlVar, zzdyq zzdyqVar) {
        zzD("/open");
        zzB("/open", new zzbpi(this.zzy, this.zzz, zzejlVar, zzdyqVar, zzcsoVar, null));
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final com.google.android.gms.ads.internal.zzb zzh() {
        return this.zzy;
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzi(com.google.android.gms.ads.internal.zzb zzbVar) {
        this.zzy = zzbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzj(zzccs zzccsVar) {
        this.zzb = zzccsVar;
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final boolean zzk() {
        boolean z;
        synchronized (this.zzf) {
            z = this.zzs;
        }
        return z;
    }

    public final boolean zzl() {
        boolean z;
        synchronized (this.zzf) {
            z = this.zzt;
        }
        return z;
    }

    public final boolean zzm() {
        boolean z;
        synchronized (this.zzf) {
            z = this.zzu;
        }
        return z;
    }

    public final boolean zzn() {
        boolean z;
        synchronized (this.zzf) {
            z = this.zzv;
        }
        return z;
    }

    public final ViewTreeObserver.OnGlobalLayoutListener zzo() {
        synchronized (this.zzf) {
        }
        return null;
    }

    public final ViewTreeObserver.OnScrollChangedListener zzp() {
        synchronized (this.zzf) {
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzq() {
        zzccs zzccsVar = this.zzb;
        if (zzccsVar != null) {
            zzcjz zzcjzVar = this.zza;
            WebView webViewZzD = zzcjzVar.zzD();
            if (ViewCompat.isAttachedToWindow(webViewZzD)) {
                zzac(webViewZzD, zzccsVar, 10);
                return;
            }
            zzad();
            zzcka zzckaVar = new zzcka(this, zzccsVar);
            this.zzI = zzckaVar;
            ((View) zzcjzVar).addOnAttachStateChangeListener(zzckaVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzr() {
        synchronized (this.zzf) {
        }
        this.zzE++;
        zzu();
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzs() {
        this.zzE--;
        zzu();
    }

    @Override // com.google.android.gms.internal.ads.zzclx
    public final void zzt() {
        zzbgu zzbguVar = this.zzd;
        if (zzbguVar != null) {
            zzbguVar.zzc(10005);
        }
        this.zzD = true;
        this.zzp = 10004;
        this.zzq = "Page loaded delay cancel.";
        zzu();
        this.zza.destroy();
    }

    public final void zzu() {
        if (this.zzi != null && ((this.zzC && this.zzE <= 0) || this.zzD || this.zzo)) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcB)).booleanValue()) {
                zzcjz zzcjzVar = this.zza;
                if (zzcjzVar.zzq() != null) {
                    zzbic.zza(zzcjzVar.zzq().zzc(), zzcjzVar.zzi(), "awfllc");
                }
            }
            zzclv zzclvVar = this.zzi;
            boolean z = false;
            if (!this.zzD && !this.zzo) {
                z = true;
            }
            zzclvVar.zza(z, this.zzp, this.zzq, this.zzr);
            this.zzi = null;
        }
        this.zza.zzap();
    }

    public final void zzv(com.google.android.gms.ads.internal.overlay.zzc zzcVar, boolean z, boolean z2, String str) {
        zzcjz zzcjzVar = this.zza;
        boolean zZzW = zzcjzVar.zzW();
        boolean z3 = false;
        boolean z4 = zzaj(zZzW, zzcjzVar) || z2;
        if (z4 || !z) {
            z3 = true;
        }
        zzA(new AdOverlayInfoParcel(zzcVar, z4 ? null : this.zzg, zZzW ? null : this.zzh, this.zzw, zzcjzVar.zzs(), zzcjzVar, z3 ? null : this.zzm, str));
    }

    public final void zzw(String str, String str2, int i) {
        zzejw zzejwVar = this.zzH;
        zzcjz zzcjzVar = this.zza;
        zzA(new AdOverlayInfoParcel(zzcjzVar, zzcjzVar.zzs(), str, str2, 14, zzejwVar));
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r9v0 */
    /* JADX WARN: Type inference failed for: r9v1, types: [com.google.android.gms.internal.ads.zzbxz] */
    /* JADX WARN: Type inference failed for: r9v2 */
    public final void zzx(boolean z, int i, boolean z2) {
        com.google.android.gms.ads.internal.client.zza zzaVar;
        zzdkd zzdkdVar;
        zzcjz zzcjzVar = this.zza;
        boolean zZzaj = zzaj(zzcjzVar.zzW(), zzcjzVar);
        boolean z3 = true;
        if (!zZzaj && z2) {
            z3 = false;
        }
        if (zZzaj) {
            zzaVar = null;
            zzdkdVar = null;
        } else {
            zzaVar = this.zzg;
            zzdkdVar = null;
        }
        zzdkd zzdkdVar2 = zzdkdVar;
        zzA(new AdOverlayInfoParcel(zzaVar, this.zzh, this.zzw, zzcjzVar, z, i, zzcjzVar.zzs(), z3 ? zzdkdVar2 : this.zzm, zzai(zzcjzVar) ? this.zzH : zzdkdVar2));
    }

    public final void zzy(boolean z, int i, String str, boolean z2, boolean z3) {
        zzcjz zzcjzVar = this.zza;
        boolean zZzW = zzcjzVar.zzW();
        boolean zZzaj = zzaj(zZzW, zzcjzVar);
        boolean z4 = true;
        if (!zZzaj && z2) {
            z4 = false;
        }
        com.google.android.gms.ads.internal.client.zza zzaVar = zZzaj ? null : this.zzg;
        zzckj zzckjVar = zZzW ? null : new zzckj(zzcjzVar, this.zzh);
        zzbnl zzbnlVar = this.zzk;
        zzejw zzejwVar = null;
        zzbnn zzbnnVar = this.zzl;
        boolean z5 = z4;
        zzckj zzckjVar2 = zzckjVar;
        com.google.android.gms.ads.internal.overlay.zzad zzadVar = this.zzw;
        VersionInfoParcel versionInfoParcelZzs = zzcjzVar.zzs();
        zzdkd zzdkdVar = z5 ? null : this.zzm;
        if (zzai(zzcjzVar)) {
            zzejwVar = this.zzH;
        }
        zzA(new AdOverlayInfoParcel(zzaVar, zzckjVar2, zzbnlVar, zzbnnVar, zzadVar, zzcjzVar, z, i, str, versionInfoParcelZzs, zzdkdVar, zzejwVar, z3));
    }

    public final void zzz(boolean z, int i, String str, String str2, boolean z2) {
        zzcjz zzcjzVar = this.zza;
        boolean zZzW = zzcjzVar.zzW();
        boolean zZzaj = zzaj(zZzW, zzcjzVar);
        boolean z3 = true;
        if (!zZzaj && z2) {
            z3 = false;
        }
        com.google.android.gms.ads.internal.client.zza zzaVar = zZzaj ? null : this.zzg;
        zzckj zzckjVar = zZzW ? null : new zzckj(zzcjzVar, this.zzh);
        zzbnl zzbnlVar = this.zzk;
        zzejw zzejwVar = null;
        zzbnn zzbnnVar = this.zzl;
        boolean z4 = z3;
        zzckj zzckjVar2 = zzckjVar;
        com.google.android.gms.ads.internal.overlay.zzad zzadVar = this.zzw;
        VersionInfoParcel versionInfoParcelZzs = zzcjzVar.zzs();
        zzdkd zzdkdVar = z4 ? null : this.zzm;
        if (zzai(zzcjzVar)) {
            zzejwVar = this.zzH;
        }
        zzA(new AdOverlayInfoParcel(zzaVar, zzckjVar2, zzbnlVar, zzbnnVar, zzadVar, zzcjzVar, z, i, str, str2, versionInfoParcelZzs, zzdkdVar, zzejwVar));
    }
}
