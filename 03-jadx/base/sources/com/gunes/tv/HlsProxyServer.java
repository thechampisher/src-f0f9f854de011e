package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import android.webkit.CookieManager;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.common.MimeTypes;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import fi.iki.elonen.NanoHTTPD;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONObject;
import org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest;

/* JADX INFO: compiled from: HlsProxyServer.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\b\u0007\u0018\u0000 &2\u00020\u0001:\u0001&B'\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0004\b\u0007\u0010\bJ0\u0010\t\u001a\u0004\u0018\u00010\u00062\u0006\u0010\n\u001a\u00020\u00062\u0012\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\b\b\u0002\u0010\f\u001a\u00020\rH\u0002J\u001a\u0010\u0011\u001a\u00020\u00122\u0012\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u0005J\u0006\u0010\u0014\u001a\u00020\rJ\u0006\u0010\u0015\u001a\u00020\u0012J\u0006\u0010\u0016\u001a\u00020\rJ\u0018\u0010\u0017\u001a\u00020\u00062\u0006\u0010\u0018\u001a\u00020\u00062\b\b\u0002\u0010\u0019\u001a\u00020\u0006J\u0010\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dH\u0016J\u0010\u0010\u001e\u001a\u00020\u00122\u0006\u0010\u001f\u001a\u00020\u001bH\u0002J\u0018\u0010 \u001a\u00020\u00062\u0006\u0010!\u001a\u00020\u00062\u0006\u0010\"\u001a\u00020\u0006H\u0002J \u0010#\u001a\u00020\u00062\u0006\u0010$\u001a\u00020\u00062\u0006\u0010%\u001a\u00020\u00062\u0006\u0010\"\u001a\u00020\u0006H\u0002R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006'"}, d2 = {"Lcom/gunes/tv/HlsProxyServer;", "Lfi/iki/elonen/NanoHTTPD;", "port", "", "extraHeaders", "", "", "<init>", "(ILjava/util/Map;)V", "tryRefreshGenericEdgeToken", ImagesContract.URL, "headers", "forceRefresh", "", "isRunning", "proxyClient", "Lokhttp3/OkHttpClient;", "updateHeaders", "", "newHeaders", "startServer", "stopServer", "isServerRunning", "getProxyUrl", "realUrl", "host", "serve", "Lfi/iki/elonen/NanoHTTPD$Response;", "session", "Lfi/iki/elonen/NanoHTTPD$IHTTPSession;", "addCorsHeaders", "response", "rewriteM3u8Playlist", FirebaseAnalytics.Param.CONTENT, "originalUrl", "resolveAbsoluteUrl", "baseUrl", TypedValues.AttributesType.S_TARGET, "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class HlsProxyServer extends NanoHTTPD {
    private static final String PROXY_PATH = "/proxy";
    private static final String TAG = "HlsProxyServer";
    private Map<String, String> extraHeaders;
    private boolean isRunning;
    private final OkHttpClient proxyClient;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static final Regex GENERIC_EDGE_M3U8_PATTERN = new Regex("^(https?://[^/]+)/([a-zA-Z0-9_-]+)/index\\.m3u8", RegexOption.IGNORE_CASE);
    private static final ConcurrentHashMap<String, Pair<String, Long>> edgeTokenCache = new ConcurrentHashMap<>();

    /* JADX WARN: Multi-variable type inference failed */
    public HlsProxyServer() {
        this(0, null, 3, 0 == true ? 1 : 0);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public HlsProxyServer(int i, Map<String, String> extraHeaders) {
        super(i);
        Intrinsics.checkNotNullParameter(extraHeaders, "extraHeaders");
        this.extraHeaders = extraHeaders;
        this.proxyClient = AppHttpSecurityKt.newAppOkHttpBuilder().addInterceptor(new ObfuscatedPngHlsInterceptor()).addInterceptor(new CronetBridgeInterceptor(null, 1, 0 == true ? 1 : 0)).connectTimeout(15L, TimeUnit.SECONDS).readTimeout(30L, TimeUnit.SECONDS).followRedirects(true).followSslRedirects(true).build();
    }

    public /* synthetic */ HlsProxyServer(int i, Map map, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this((i2 & 1) != 0 ? 8080 : i, (i2 & 2) != 0 ? MapsKt.emptyMap() : map);
    }

    /* JADX INFO: compiled from: HlsProxyServer.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\b\u0010\tR\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\f\u001a\u001a\u0012\u0004\u0012\u00020\u0005\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000f0\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/HlsProxyServer$Companion;", "", "<init>", "()V", "TAG", "", "PROXY_PATH", "DEFAULT_UA", "getDEFAULT_UA", "()Ljava/lang/String;", "GENERIC_EDGE_M3U8_PATTERN", "Lkotlin/text/Regex;", "edgeTokenCache", "Ljava/util/concurrent/ConcurrentHashMap;", "Lkotlin/Pair;", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final String getDEFAULT_UA() {
            return BrowserIdentityProfile.mobileUserAgent$default(BrowserIdentityProfile.INSTANCE, null, 1, null);
        }
    }

    static /* synthetic */ String tryRefreshGenericEdgeToken$default(HlsProxyServer hlsProxyServer, String str, Map map, boolean z, int i, Object obj) {
        if ((i & 4) != 0) {
            z = false;
        }
        return hlsProxyServer.tryRefreshGenericEdgeToken(str, map, z);
    }

    private final String tryRefreshGenericEdgeToken(String url, Map<String, String> headers, boolean forceRefresh) {
        String str;
        Object objM11376constructorimpl;
        Throwable th;
        ResponseBody responseBodyBody;
        String str2;
        Object objM11376constructorimpl2;
        Pair<String, Long> pair;
        String str3 = "User-Agent";
        MatchResult matchResultFind$default = Regex.find$default(GENERIC_EDGE_M3U8_PATTERN, url, 0, 2, null);
        if (matchResultFind$default == null) {
            return null;
        }
        String str4 = matchResultFind$default.getGroupValues().get(1);
        String str5 = matchResultFind$default.getGroupValues().get(2);
        String str6 = str4 + "|" + str5;
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (!forceRefresh && (pair = edgeTokenCache.get(str6)) != null && jCurrentTimeMillis < pair.getSecond().longValue()) {
            return str4 + "/" + str5 + "/index.m3u8?t=" + ((Object) pair.getFirst()) + "&_=" + jCurrentTimeMillis;
        }
        String str7 = headers.get(HttpHeaders.REFERER);
        if (str7 == null && (str7 = headers.get("referer")) == null) {
            str7 = str4 + "/";
        }
        String str8 = str7;
        String str9 = str4 + "/api/playlist-token?slug=" + Uri.encode(str5);
        String str10 = headers.get(HttpHeaders.ORIGIN);
        if (str10 == null && (str10 = headers.get("origin")) == null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                HlsProxyServer hlsProxyServer = this;
                Uri uri = Uri.parse(str8);
                str = "&_=";
                try {
                    objM11376constructorimpl2 = Result.m11376constructorimpl(uri.getScheme() + "://" + uri.getHost());
                } catch (Throwable th2) {
                    th = th2;
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
            } catch (Throwable th3) {
                th = th3;
                str = "&_=";
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                objM11376constructorimpl2 = null;
            }
            str10 = (String) objM11376constructorimpl2;
            if (str10 == null) {
                str10 = str4;
            }
        } else {
            str = "&_=";
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            HlsProxyServer hlsProxyServer2 = this;
            Request.Builder builderUrl = new Request.Builder().url(str9);
            String default_ua = headers.get("User-Agent");
            if (default_ua == null) {
                default_ua = INSTANCE.getDEFAULT_UA();
            }
            try {
                Response responseExecute = this.proxyClient.newCall(builderUrl.header("User-Agent", default_ua).header(HttpHeaders.REFERER, str8).header(HttpHeaders.ORIGIN, str10).header("Accept", "application/json, text/plain, */*").build()).execute();
                try {
                    Response response = responseExecute;
                    if (response.getIsSuccessful() && (responseBodyBody = response.body()) != null) {
                        try {
                            String strString = responseBodyBody.string();
                            if (strString != null) {
                                JSONObject jSONObject = new JSONObject(strString);
                                String strOptString = jSONObject.optString("token");
                                long jOptLong = jSONObject.optLong("ttl", 120L);
                                Intrinsics.checkNotNull(strOptString);
                                if (!StringsKt.isBlank(strOptString)) {
                                    edgeTokenCache.put(str6, new Pair<>(strOptString, Long.valueOf((jCurrentTimeMillis + (1000 * jOptLong)) - 10000)));
                                    Log.d(TAG, "🔑 Jenerik Edge token güncellendi: " + str5 + " (TTL: " + jOptLong + "s)");
                                    str2 = str4 + "/" + str5 + "/index.m3u8?t=" + strOptString + str + jCurrentTimeMillis;
                                }
                            }
                            str2 = null;
                        } catch (Throwable th4) {
                            th = th4;
                            str3 = null;
                            try {
                                throw th;
                            } catch (Throwable th5) {
                                CloseableKt.closeFinally(responseExecute, th);
                                throw th5;
                            }
                        }
                    } else {
                        str2 = null;
                    }
                    str3 = null;
                    CloseableKt.closeFinally(responseExecute, null);
                    objM11376constructorimpl = Result.m11376constructorimpl(str2);
                    return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? str3 : objM11376constructorimpl);
                } catch (Throwable th6) {
                    str3 = null;
                    th = th6;
                }
            } catch (Throwable th7) {
                th = th7;
                Result.Companion companion4 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        } catch (Throwable th8) {
            th = th8;
            str3 = null;
        }
    }

    public final void updateHeaders(Map<String, String> newHeaders) {
        Intrinsics.checkNotNullParameter(newHeaders, "newHeaders");
        this.extraHeaders = newHeaders;
    }

    public final boolean startServer() {
        if (this.isRunning) {
            return true;
        }
        try {
            start(5000, false);
            this.isRunning = true;
            Log.d(TAG, "✅ HLS Proxy Server başlatıldı → http://127.0.0.1:" + getListeningPort() + PROXY_PATH);
            return true;
        } catch (IOException e) {
            Log.e(TAG, "❌ Proxy server başlatılamadı (port: " + getListeningPort() + "): " + e.getMessage(), e);
            return false;
        }
    }

    public final void stopServer() {
        if (this.isRunning) {
            try {
                stop();
            } catch (Exception e) {
                Log.w(TAG, "Proxy durdurulurken hata: " + e.getMessage());
            }
            this.isRunning = false;
            Log.d(TAG, "⏹️ HLS Proxy Server durduruldu");
        }
    }

    /* JADX INFO: renamed from: isServerRunning, reason: from getter */
    public final boolean getIsRunning() {
        return this.isRunning;
    }

    public static /* synthetic */ String getProxyUrl$default(HlsProxyServer hlsProxyServer, String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = "127.0.0.1";
        }
        return hlsProxyServer.getProxyUrl(str, str2);
    }

    public final String getProxyUrl(String realUrl, String host) throws UnsupportedEncodingException {
        Intrinsics.checkNotNullParameter(realUrl, "realUrl");
        Intrinsics.checkNotNullParameter(host, "host");
        String strEncode = URLEncoder.encode(realUrl, "UTF-8");
        return "http://" + host + ":" + getListeningPort() + "/proxy?url=" + strEncode;
    }

    /* JADX WARN: Code duplicated, block: B:129:0x0313  */
    /* JADX WARN: Code duplicated, block: B:132:0x031b A[Catch: Exception -> 0x056e, TryCatch #0 {Exception -> 0x056e, blocks: (B:20:0x0080, B:21:0x0093, B:23:0x0099, B:56:0x0147, B:57:0x0153, B:60:0x015b, B:64:0x0171, B:66:0x0175, B:68:0x017d, B:71:0x0184, B:74:0x018c, B:76:0x0198, B:98:0x021a, B:79:0x01a2, B:80:0x01a6, B:82:0x01ac, B:99:0x0223, B:101:0x0235, B:104:0x023c, B:105:0x0241, B:108:0x024f, B:117:0x0271, B:118:0x027a, B:120:0x02bd, B:122:0x02cc, B:124:0x02d8, B:126:0x02de, B:127:0x0306, B:130:0x0315, B:132:0x031b, B:134:0x0321, B:135:0x0323, B:141:0x033d, B:143:0x034b, B:145:0x0358, B:147:0x0365, B:149:0x0372, B:151:0x037f, B:153:0x038c, B:155:0x0399, B:158:0x03a8, B:160:0x03b5, B:162:0x03c2, B:165:0x03d1, B:167:0x03de, B:169:0x03eb, B:171:0x03f8, B:173:0x0405, B:175:0x0411, B:177:0x041d, B:179:0x0435, B:181:0x044d, B:183:0x0453, B:184:0x0455, B:186:0x0463, B:188:0x0470, B:189:0x047a, B:191:0x0480, B:193:0x04a6, B:195:0x04af, B:197:0x04b7, B:199:0x04bf, B:201:0x04c9, B:203:0x04d0, B:187:0x046a, B:205:0x04d7, B:207:0x0514, B:209:0x0553, B:210:0x0555, B:111:0x0259, B:112:0x025d, B:114:0x0263, B:55:0x013e, B:85:0x01ba, B:87:0x01c9, B:89:0x01d1, B:91:0x01d9, B:92:0x01ee, B:95:0x01f6, B:26:0x00b1, B:28:0x00c3, B:31:0x00ca, B:32:0x00d6, B:35:0x00de, B:39:0x00f6, B:41:0x00fa, B:43:0x0102, B:45:0x0107, B:48:0x010e, B:50:0x011c, B:51:0x0134, B:52:0x0137), top: B:217:0x0080, inners: #1, #2 }] */
    /* JADX WARN: Code duplicated, block: B:134:0x0321 A[Catch: Exception -> 0x056e, TryCatch #0 {Exception -> 0x056e, blocks: (B:20:0x0080, B:21:0x0093, B:23:0x0099, B:56:0x0147, B:57:0x0153, B:60:0x015b, B:64:0x0171, B:66:0x0175, B:68:0x017d, B:71:0x0184, B:74:0x018c, B:76:0x0198, B:98:0x021a, B:79:0x01a2, B:80:0x01a6, B:82:0x01ac, B:99:0x0223, B:101:0x0235, B:104:0x023c, B:105:0x0241, B:108:0x024f, B:117:0x0271, B:118:0x027a, B:120:0x02bd, B:122:0x02cc, B:124:0x02d8, B:126:0x02de, B:127:0x0306, B:130:0x0315, B:132:0x031b, B:134:0x0321, B:135:0x0323, B:141:0x033d, B:143:0x034b, B:145:0x0358, B:147:0x0365, B:149:0x0372, B:151:0x037f, B:153:0x038c, B:155:0x0399, B:158:0x03a8, B:160:0x03b5, B:162:0x03c2, B:165:0x03d1, B:167:0x03de, B:169:0x03eb, B:171:0x03f8, B:173:0x0405, B:175:0x0411, B:177:0x041d, B:179:0x0435, B:181:0x044d, B:183:0x0453, B:184:0x0455, B:186:0x0463, B:188:0x0470, B:189:0x047a, B:191:0x0480, B:193:0x04a6, B:195:0x04af, B:197:0x04b7, B:199:0x04bf, B:201:0x04c9, B:203:0x04d0, B:187:0x046a, B:205:0x04d7, B:207:0x0514, B:209:0x0553, B:210:0x0555, B:111:0x0259, B:112:0x025d, B:114:0x0263, B:55:0x013e, B:85:0x01ba, B:87:0x01c9, B:89:0x01d1, B:91:0x01d9, B:92:0x01ee, B:95:0x01f6, B:26:0x00b1, B:28:0x00c3, B:31:0x00ca, B:32:0x00d6, B:35:0x00de, B:39:0x00f6, B:41:0x00fa, B:43:0x0102, B:45:0x0107, B:48:0x010e, B:50:0x011c, B:51:0x0134, B:52:0x0137), top: B:217:0x0080, inners: #1, #2 }] */
    /* JADX WARN: Code duplicated, block: B:137:0x0335  */
    /* JADX WARN: Code duplicated, block: B:209:0x0553 A[Catch: Exception -> 0x056e, TryCatch #0 {Exception -> 0x056e, blocks: (B:20:0x0080, B:21:0x0093, B:23:0x0099, B:56:0x0147, B:57:0x0153, B:60:0x015b, B:64:0x0171, B:66:0x0175, B:68:0x017d, B:71:0x0184, B:74:0x018c, B:76:0x0198, B:98:0x021a, B:79:0x01a2, B:80:0x01a6, B:82:0x01ac, B:99:0x0223, B:101:0x0235, B:104:0x023c, B:105:0x0241, B:108:0x024f, B:117:0x0271, B:118:0x027a, B:120:0x02bd, B:122:0x02cc, B:124:0x02d8, B:126:0x02de, B:127:0x0306, B:130:0x0315, B:132:0x031b, B:134:0x0321, B:135:0x0323, B:141:0x033d, B:143:0x034b, B:145:0x0358, B:147:0x0365, B:149:0x0372, B:151:0x037f, B:153:0x038c, B:155:0x0399, B:158:0x03a8, B:160:0x03b5, B:162:0x03c2, B:165:0x03d1, B:167:0x03de, B:169:0x03eb, B:171:0x03f8, B:173:0x0405, B:175:0x0411, B:177:0x041d, B:179:0x0435, B:181:0x044d, B:183:0x0453, B:184:0x0455, B:186:0x0463, B:188:0x0470, B:189:0x047a, B:191:0x0480, B:193:0x04a6, B:195:0x04af, B:197:0x04b7, B:199:0x04bf, B:201:0x04c9, B:203:0x04d0, B:187:0x046a, B:205:0x04d7, B:207:0x0514, B:209:0x0553, B:210:0x0555, B:111:0x0259, B:112:0x025d, B:114:0x0263, B:55:0x013e, B:85:0x01ba, B:87:0x01c9, B:89:0x01d1, B:91:0x01d9, B:92:0x01ee, B:95:0x01f6, B:26:0x00b1, B:28:0x00c3, B:31:0x00ca, B:32:0x00d6, B:35:0x00de, B:39:0x00f6, B:41:0x00fa, B:43:0x0102, B:45:0x0107, B:48:0x010e, B:50:0x011c, B:51:0x0134, B:52:0x0137), top: B:217:0x0080, inners: #1, #2 }] */
    @Override // fi.iki.elonen.NanoHTTPD
    public NanoHTTPD.Response serve(NanoHTTPD.IHTTPSession session) {
        Object next;
        Request requestBuild;
        Response responseExecute;
        int iCode;
        String strHeader$default;
        ResponseBody responseBodyBody;
        NanoHTTPD.Response.Status statusLookup;
        NanoHTTPD.Response responseNewChunkedResponse;
        NanoHTTPD.Response.Status statusLookup2;
        String strTryRefreshGenericEdgeToken;
        Object next2;
        Intrinsics.checkNotNullParameter(session, "session");
        String str = "";
        if (session.getMethod() == NanoHTTPD.Method.OPTIONS) {
            NanoHTTPD.Response responseNewFixedLengthResponse = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.OK, "text/plain", "");
            Intrinsics.checkNotNull(responseNewFixedLengthResponse);
            addCorsHeaders(responseNewFixedLengthResponse);
            Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse, "apply(...)");
            return responseNewFixedLengthResponse;
        }
        if (!Intrinsics.areEqual(session.getUri(), PROXY_PATH)) {
            NanoHTTPD.Response responseNewFixedLengthResponse2 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.NOT_FOUND, "text/plain", "Not Found");
            Intrinsics.checkNotNull(responseNewFixedLengthResponse2);
            addCorsHeaders(responseNewFixedLengthResponse2);
            Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse2, "apply(...)");
            return responseNewFixedLengthResponse2;
        }
        List<String> list = session.getParameters().get(ImagesContract.URL);
        String str2 = list != null ? (String) CollectionsKt.firstOrNull((List) list) : null;
        if (str2 == null || StringsKt.isBlank(str2)) {
            NanoHTTPD.Response responseNewFixedLengthResponse3 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.BAD_REQUEST, "text/plain", "Missing 'url' parameter");
            Intrinsics.checkNotNull(responseNewFixedLengthResponse3);
            addCorsHeaders(responseNewFixedLengthResponse3);
            Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse3, "apply(...)");
            return responseNewFixedLengthResponse3;
        }
        String strReplace = new Regex("(?<!:)//").replace(str2, "/");
        try {
            Request.Builder builderUrl = new Request.Builder().url(strReplace);
            for (Map.Entry<String, String> entry : this.extraHeaders.entrySet()) {
                builderUrl.header(entry.getKey(), entry.getValue());
            }
            try {
                Result.Companion companion = Result.INSTANCE;
                HlsProxyServer hlsProxyServer = this;
                String cookie = CookieManager.getInstance().getCookie(strReplace);
                String str3 = cookie;
                if (str3 != null && !StringsKt.isBlank(str3)) {
                    Iterator<T> it = this.extraHeaders.entrySet().iterator();
                    do {
                        if (!it.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it.next();
                    } while (!StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.COOKIE, true));
                    Map.Entry entry2 = (Map.Entry) next2;
                    String str4 = entry2 != null ? (String) entry2.getValue() : null;
                    String str5 = str4;
                    if (str5 == null || StringsKt.isBlank(str5)) {
                        builderUrl.header(HttpHeaders.COOKIE, cookie);
                    } else if (!StringsKt.contains$default((CharSequence) str4, (CharSequence) cookie, false, 2, (Object) null)) {
                        builderUrl.header(HttpHeaders.COOKIE, str4 + "; " + cookie);
                    }
                }
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Iterator<T> it2 = this.extraHeaders.entrySet().iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
            Map.Entry entry3 = (Map.Entry) next;
            String str6 = entry3 != null ? (String) entry3.getValue() : null;
            String str7 = str6;
            if (str7 != null && !StringsKt.isBlank(str7)) {
                Set<String> setKeySet = this.extraHeaders.keySet();
                if (!(setKeySet instanceof Collection) || !setKeySet.isEmpty()) {
                    Iterator<T> it3 = setKeySet.iterator();
                    while (true) {
                        if (it3.hasNext()) {
                            if (StringsKt.equals((String) it3.next(), HttpHeaders.ORIGIN, true)) {
                            }
                        }
                    }
                }
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    HlsProxyServer hlsProxyServer2 = this;
                    Uri uri = Uri.parse(str6);
                    if (uri.getPort() > 0 && uri.getPort() != 80 && uri.getPort() != 443) {
                        str = ":" + uri.getPort();
                    }
                    String scheme = uri.getScheme();
                    if (scheme == null) {
                        scheme = ProxyConfig.MATCH_HTTPS;
                    }
                    Result.m11376constructorimpl(builderUrl.header(HttpHeaders.ORIGIN, scheme + "://" + uri.getHost() + str));
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    Result.m11376constructorimpl(ResultKt.createFailure(th2));
                }
            }
            String str8 = session.getHeaders().get(SessionDescription.ATTR_RANGE);
            String str9 = str8;
            if (str9 != null && !StringsKt.isBlank(str9)) {
                builderUrl.header("Range", str8);
            }
            Set<String> setKeySet2 = this.extraHeaders.keySet();
            if (!(setKeySet2 instanceof Collection) || !setKeySet2.isEmpty()) {
                Iterator<T> it4 = setKeySet2.iterator();
                do {
                    if (it4.hasNext()) {
                    }
                } while (!StringsKt.equals((String) it4.next(), "User-Agent", true));
                requestBuild = builderUrl.build();
                Log.d(TAG, "🌐 Upstream İstek: " + ((Object) strReplace) + " | Origin: " + requestBuild.header(HttpHeaders.ORIGIN) + " | Referer: " + requestBuild.header(HttpHeaders.REFERER));
                responseExecute = this.proxyClient.newCall(requestBuild).execute();
                if (responseExecute.code() == 403 && StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "index.m3u8", false, 2, (Object) null)) {
                    responseExecute.close();
                    strTryRefreshGenericEdgeToken = tryRefreshGenericEdgeToken(strReplace, this.extraHeaders, true);
                    if (strTryRefreshGenericEdgeToken != null && !Intrinsics.areEqual(strTryRefreshGenericEdgeToken, strReplace)) {
                        Log.i(TAG, "🔄 Upstream 403 alındı, dinamik token ile tekrar deneniyor: " + strTryRefreshGenericEdgeToken);
                        requestBuild = builderUrl.url(strTryRefreshGenericEdgeToken).build();
                        responseExecute = this.proxyClient.newCall(requestBuild).execute();
                        strReplace = strTryRefreshGenericEdgeToken;
                    }
                }
                iCode = responseExecute.code();
                strHeader$default = Response.header$default(responseExecute, "Content-Type", null, 2, null);
                if (strHeader$default == null) {
                    strHeader$default = "application/octet-stream";
                }
                responseBodyBody = responseExecute.body();
                if (responseBodyBody == null) {
                    statusLookup2 = NanoHTTPD.Response.Status.lookup(iCode);
                    if (statusLookup2 == null) {
                        statusLookup2 = NanoHTTPD.Response.Status.INTERNAL_ERROR;
                    }
                    NanoHTTPD.Response responseNewFixedLengthResponse4 = NanoHTTPD.newFixedLengthResponse(statusLookup2, "text/plain", "Empty response body");
                    Intrinsics.checkNotNull(responseNewFixedLengthResponse4);
                    addCorsHeaders(responseNewFixedLengthResponse4);
                    Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse4, "apply(...)");
                    return responseNewFixedLengthResponse4;
                }
                if (200 <= iCode || iCode >= 300) {
                    Log.w(TAG, "❌ Proxy Upstream Reddedildi (" + iCode + "): " + ((Object) strReplace) + " | Sent Origin=" + requestBuild.header(HttpHeaders.ORIGIN) + ", Referer=" + requestBuild.header(HttpHeaders.REFERER));
                    byte[] bArrBytes = responseBodyBody.bytes();
                    statusLookup = NanoHTTPD.Response.Status.lookup(iCode);
                    if (statusLookup == null) {
                        statusLookup = NanoHTTPD.Response.Status.INTERNAL_ERROR;
                    }
                    NanoHTTPD.Response responseNewFixedLengthResponse5 = NanoHTTPD.newFixedLengthResponse(statusLookup, strHeader$default, new ByteArrayInputStream(bArrBytes), bArrBytes.length);
                    Intrinsics.checkNotNull(responseNewFixedLengthResponse5);
                    addCorsHeaders(responseNewFixedLengthResponse5);
                    Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse5, "apply(...)");
                    return responseNewFixedLengthResponse5;
                }
                if (!StringsKt.contains((CharSequence) strHeader$default, (CharSequence) "mpegurl", true) && !StringsKt.contains((CharSequence) strHeader$default, (CharSequence) DownloadRequest.TYPE_HLS, true) && !StringsKt.contains((CharSequence) strReplace, (CharSequence) ".m3u8", true) && !StringsKt.contains((CharSequence) strReplace, (CharSequence) "extension=m3u8", true) && !StringsKt.contains((CharSequence) strReplace, (CharSequence) "master.txt", true) && !StringsKt.contains((CharSequence) strReplace, (CharSequence) "playlist.txt", true) && (!StringsKt.contains((CharSequence) strReplace, (CharSequence) "/hls/", true) || !StringsKt.contains((CharSequence) strReplace, (CharSequence) ".txt", true))) {
                    if (!StringsKt.contains((CharSequence) strHeader$default, (CharSequence) MimeTypes.VIDEO_MP2T, true) && !StringsKt.contains((CharSequence) strReplace, (CharSequence) ".ts", true) && !StringsKt.contains((CharSequence) strReplace, (CharSequence) "extension=ts", true) && (StringsKt.contains((CharSequence) strHeader$default, (CharSequence) "image", true) || StringsKt.contains((CharSequence) strHeader$default, (CharSequence) "octet-stream", true) || StringsKt.contains((CharSequence) strReplace, (CharSequence) ".image", true) || StringsKt.contains((CharSequence) strReplace, (CharSequence) ".png", true) || StringsKt.contains((CharSequence) strReplace, (CharSequence) ".webp", true))) {
                        byte[] bArrBytes2 = responseBodyBody.bytes();
                        byte[] bArrTryDecryptMediaSegment = ObfuscatedPngHlsDecryptor.INSTANCE.tryDecryptMediaSegment(bArrBytes2);
                        if (bArrTryDecryptMediaSegment != null) {
                            NanoHTTPD.Response responseNewFixedLengthResponse6 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.OK, MimeTypes.VIDEO_MP2T, new ByteArrayInputStream(bArrTryDecryptMediaSegment), bArrTryDecryptMediaSegment.length);
                            Intrinsics.checkNotNull(responseNewFixedLengthResponse6);
                            addCorsHeaders(responseNewFixedLengthResponse6);
                            return responseNewFixedLengthResponse6;
                        }
                        NanoHTTPD.Response responseNewFixedLengthResponse7 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.OK, strHeader$default, new ByteArrayInputStream(bArrBytes2), bArrBytes2.length);
                        Intrinsics.checkNotNull(responseNewFixedLengthResponse7);
                        addCorsHeaders(responseNewFixedLengthResponse7);
                        return responseNewFixedLengthResponse7;
                    }
                    NanoHTTPD.Response.Status statusLookup3 = NanoHTTPD.Response.Status.lookup(iCode);
                    if (statusLookup3 == null) {
                        statusLookup3 = NanoHTTPD.Response.Status.OK;
                    }
                    long jContentLength = responseBodyBody.getContentLength();
                    InputStream inputStreamByteStream = responseBodyBody.byteStream();
                    if (jContentLength >= 0) {
                        responseNewChunkedResponse = NanoHTTPD.newFixedLengthResponse(statusLookup3, strHeader$default, inputStreamByteStream, jContentLength);
                    } else {
                        responseNewChunkedResponse = NanoHTTPD.newChunkedResponse(statusLookup3, strHeader$default, inputStreamByteStream);
                    }
                    for (Pair<? extends String, ? extends String> pair : responseExecute.headers()) {
                        String strComponent1 = pair.component1();
                        String strComponent2 = pair.component2();
                        String lowerCase = strComponent1.toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                        if (!Intrinsics.areEqual(lowerCase, "content-length") && !Intrinsics.areEqual(lowerCase, "transfer-encoding") && !Intrinsics.areEqual(lowerCase, "content-encoding") && !Intrinsics.areEqual(lowerCase, "connection")) {
                            if (!StringsKt.startsWith$default(lowerCase, "access-control-", false, 2, (Object) null)) {
                                responseNewChunkedResponse.addHeader(strComponent1, strComponent2);
                            }
                        }
                    }
                    Intrinsics.checkNotNull(responseNewChunkedResponse);
                    addCorsHeaders(responseNewChunkedResponse);
                    return responseNewChunkedResponse;
                }
                NanoHTTPD.Response responseNewFixedLengthResponse8 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.OK, "application/x-mpegURL", rewriteM3u8Playlist(responseBodyBody.string(), responseExecute.request().url().getUrl()));
                responseNewFixedLengthResponse8.addHeader("Cache-Control", "no-cache, no-store, must-revalidate");
                responseNewFixedLengthResponse8.addHeader(HttpHeaders.PRAGMA, "no-cache");
                responseNewFixedLengthResponse8.addHeader("Expires", SessionDescription.SUPPORTED_SDP_VERSION);
                Intrinsics.checkNotNull(responseNewFixedLengthResponse8);
                addCorsHeaders(responseNewFixedLengthResponse8);
                Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse8, "apply(...)");
                return responseNewFixedLengthResponse8;
            }
            builderUrl.header("User-Agent", INSTANCE.getDEFAULT_UA());
            requestBuild = builderUrl.build();
            Log.d(TAG, "🌐 Upstream İstek: " + ((Object) strReplace) + " | Origin: " + requestBuild.header(HttpHeaders.ORIGIN) + " | Referer: " + requestBuild.header(HttpHeaders.REFERER));
            responseExecute = this.proxyClient.newCall(requestBuild).execute();
            if (responseExecute.code() == 403) {
                responseExecute.close();
                strTryRefreshGenericEdgeToken = tryRefreshGenericEdgeToken(strReplace, this.extraHeaders, true);
                if (strTryRefreshGenericEdgeToken != null) {
                    Log.i(TAG, "🔄 Upstream 403 alındı, dinamik token ile tekrar deneniyor: " + strTryRefreshGenericEdgeToken);
                    requestBuild = builderUrl.url(strTryRefreshGenericEdgeToken).build();
                    responseExecute = this.proxyClient.newCall(requestBuild).execute();
                    strReplace = strTryRefreshGenericEdgeToken;
                }
            }
            iCode = responseExecute.code();
            strHeader$default = Response.header$default(responseExecute, "Content-Type", null, 2, null);
            if (strHeader$default == null) {
                strHeader$default = "application/octet-stream";
            }
            responseBodyBody = responseExecute.body();
            if (responseBodyBody == null) {
                statusLookup2 = NanoHTTPD.Response.Status.lookup(iCode);
                if (statusLookup2 == null) {
                    statusLookup2 = NanoHTTPD.Response.Status.INTERNAL_ERROR;
                }
                NanoHTTPD.Response responseNewFixedLengthResponse9 = NanoHTTPD.newFixedLengthResponse(statusLookup2, "text/plain", "Empty response body");
                Intrinsics.checkNotNull(responseNewFixedLengthResponse9);
                addCorsHeaders(responseNewFixedLengthResponse9);
                Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse9, "apply(...)");
                return responseNewFixedLengthResponse9;
            }
            if (200 <= iCode) {
            }
            Log.w(TAG, "❌ Proxy Upstream Reddedildi (" + iCode + "): " + ((Object) strReplace) + " | Sent Origin=" + requestBuild.header(HttpHeaders.ORIGIN) + ", Referer=" + requestBuild.header(HttpHeaders.REFERER));
            byte[] bArrBytes3 = responseBodyBody.bytes();
            statusLookup = NanoHTTPD.Response.Status.lookup(iCode);
            if (statusLookup == null) {
                statusLookup = NanoHTTPD.Response.Status.INTERNAL_ERROR;
            }
            NanoHTTPD.Response responseNewFixedLengthResponse10 = NanoHTTPD.newFixedLengthResponse(statusLookup, strHeader$default, new ByteArrayInputStream(bArrBytes3), bArrBytes3.length);
            Intrinsics.checkNotNull(responseNewFixedLengthResponse10);
            addCorsHeaders(responseNewFixedLengthResponse10);
            Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse10, "apply(...)");
            return responseNewFixedLengthResponse10;
        } catch (Exception e) {
            Log.e(TAG, "❌ Proxy Kritik Hata: " + e.getMessage(), e);
            NanoHTTPD.Response responseNewFixedLengthResponse11 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.INTERNAL_ERROR, "text/plain", "Proxy Error: " + e.getMessage());
            Intrinsics.checkNotNull(responseNewFixedLengthResponse11);
            addCorsHeaders(responseNewFixedLengthResponse11);
            Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse11, "apply(...)");
            return responseNewFixedLengthResponse11;
        }
    }

    private final void addCorsHeaders(NanoHTTPD.Response response) {
        response.addHeader(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
        response.addHeader(HttpHeaders.ACCESS_CONTROL_ALLOW_METHODS, "GET, HEAD, OPTIONS");
        response.addHeader(HttpHeaders.ACCESS_CONTROL_ALLOW_HEADERS, ProxyConfig.MATCH_ALL_SCHEMES);
    }

    private final String rewriteM3u8Playlist(String content, final String originalUrl) {
        try {
            final String strSubstringBeforeLast$default = StringsKt.substringBeforeLast$default(originalUrl, "/", (String) null, 2, (Object) null);
            Regex regex = new Regex("URI=[\"']([^\"']+)[\"']");
            StringBuilder sb = new StringBuilder();
            for (String str : StringsKt.lines(content)) {
                String string = StringsKt.trim((CharSequence) str).toString();
                if (StringsKt.isBlank(string)) {
                    sb.append(str);
                    sb.append("\n");
                } else if (StringsKt.startsWith(string, "#EXT-X-KEY", true) || StringsKt.startsWith(string, "#EXT-X-MEDIA", true) || StringsKt.startsWith(string, "#EXT-X-MAP", true)) {
                    sb.append(regex.replace(string, new Function1() { // from class: com.gunes.tv.HlsProxyServer$$ExternalSyntheticLambda0
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return HlsProxyServer.rewriteM3u8Playlist$lambda$0$0(this.f$0, strSubstringBeforeLast$default, originalUrl, (MatchResult) obj);
                        }
                    }));
                    sb.append("\n");
                } else if (StringsKt.startsWith$default(string, "#", false, 2, (Object) null)) {
                    sb.append(str);
                    sb.append("\n");
                } else {
                    sb.append(getProxyUrl(resolveAbsoluteUrl(strSubstringBeforeLast$default, string, originalUrl), "127.0.0.1"));
                    sb.append("\n");
                }
            }
            String string2 = sb.toString();
            Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
            return string2;
        } catch (Exception e) {
            Log.e(TAG, "Playlist rewrite hatası", e);
            return content;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence rewriteM3u8Playlist$lambda$0$0(HlsProxyServer hlsProxyServer, String str, String str2, MatchResult matchResult) throws UnsupportedEncodingException {
        Intrinsics.checkNotNullParameter(matchResult, "matchResult");
        return "URI=\"" + hlsProxyServer.getProxyUrl(hlsProxyServer.resolveAbsoluteUrl(str, matchResult.getGroupValues().get(1), str2), "127.0.0.1") + "\"";
    }

    private final String resolveAbsoluteUrl(String baseUrl, String target, String originalUrl) {
        Object objM11376constructorimpl;
        String str;
        String query;
        String query2;
        String host;
        String str2;
        boolean z = true;
        if (StringsKt.startsWith(target, "http://", true) || StringsKt.startsWith(target, "https://", true)) {
            return target;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            HlsProxyServer hlsProxyServer = this;
            objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(originalUrl));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        Uri uri = (Uri) objM11376constructorimpl;
        if (!StringsKt.startsWith$default(target, "/", false, 2, (Object) null)) {
            str = baseUrl + "/" + target;
        } else if (uri != null && (host = uri.getHost()) != null && !StringsKt.isBlank(host)) {
            if (uri.getPort() <= 0 || uri.getPort() == 80 || uri.getPort() == 443) {
                str2 = "";
            } else {
                str2 = ":" + uri.getPort();
            }
            String scheme = uri.getScheme();
            if (scheme == null) {
                scheme = ProxyConfig.MATCH_HTTPS;
            }
            str = scheme + "://" + uri.getHost() + str2 + target;
        } else {
            str = baseUrl + target;
        }
        boolean z2 = StringsKt.endsWith(target, ".ts", true) || StringsKt.endsWith(target, ".m4s", true) || StringsKt.contains((CharSequence) target, (CharSequence) "/hls/", true);
        if ((uri == null || (query2 = uri.getQuery()) == null || !StringsKt.contains((CharSequence) query2, (CharSequence) "mac=", true)) && (uri == null || (query = uri.getQuery()) == null || !StringsKt.contains((CharSequence) query, (CharSequence) "extension=", true))) {
            z = false;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "?", false, 2, (Object) null)) {
            return str;
        }
        if ((uri != null ? uri.getQuery() : null) == null) {
            return str;
        }
        String query3 = uri.getQuery();
        Intrinsics.checkNotNull(query3);
        if (StringsKt.isBlank(query3) || z2 || z) {
            return str;
        }
        return str + "?" + uri.getQuery();
    }
}
