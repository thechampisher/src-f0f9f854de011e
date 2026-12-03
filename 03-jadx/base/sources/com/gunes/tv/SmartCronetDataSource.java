package com.gunes.tv;

import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.webkit.CookieManager;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.datasource.DataSource;
import androidx.media3.datasource.DataSpec;
import androidx.media3.datasource.HttpDataSource;
import androidx.media3.datasource.TransferListener;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.media3.exoplayer.upstream.CmcdData;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.gms.measurement.api.AppMeasurementSdk;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: SmartCronetDataSource.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000d\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\u0010%\n\u0002\b\f\n\u0002\u0010\u0003\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0003\b\u0007\u0018\u0000 82\u00020\u0001:\u00018B1\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0014\u0010\u0003\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0004\b\b\u0010\tJ\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0005H\u0002J\u0010\u0010\u0014\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0005H\u0002J\u0010\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0005H\u0002J(\u0010\u0016\u001a\u00020\u0017*\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00182\u0006\u0010\u0019\u001a\u00020\u00052\u0006\u0010\u001a\u001a\u00020\u0005H\u0002J(\u0010\u001b\u001a\u00020\u0017*\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00182\u0006\u0010\u0019\u001a\u00020\u00052\u0006\u0010\u001a\u001a\u00020\u0005H\u0002J\u0018\u0010\u001c\u001a\u00020\u0017*\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0018H\u0002J$\u0010\u001d\u001a\u00020\u00172\u0012\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00182\u0006\u0010\u001f\u001a\u00020\u0005H\u0002J$\u0010 \u001a\u00020\u00172\u0006\u0010\u0013\u001a\u00020\u00052\u0012\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0018H\u0002J$\u0010!\u001a\u00020\u00172\u0006\u0010\u0013\u001a\u00020\u00052\u0012\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0018H\u0002J0\u0010\"\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00042\u0006\u0010\u0013\u001a\u00020\u00052\u0012\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004H\u0002J\u0010\u0010#\u001a\u00020\u00122\u0006\u0010$\u001a\u00020%H\u0002J\u0010\u0010&\u001a\u00020\u00122\u0006\u0010$\u001a\u00020%H\u0002J\u0010\u0010'\u001a\u00020\u00172\u0006\u0010(\u001a\u00020)H\u0016J\u0010\u0010*\u001a\u00020\u00072\u0006\u0010+\u001a\u00020,H\u0016J \u0010-\u001a\u00020.2\u0006\u0010/\u001a\u0002002\u0006\u00101\u001a\u00020.2\u0006\u00102\u001a\u00020.H\u0016J\n\u00103\u001a\u0004\u0018\u000104H\u0016J\u001a\u00105\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u0005060\u0004H\u0016J\b\u00107\u001a\u00020\u0017H\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0003\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\nR\u000e\u0010\u000b\u001a\u00020\u0005X\u0082D¢\u0006\u0002\n\u0000R\u0010\u0010\f\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u000f\u0010\u0010¨\u00069"}, d2 = {"Lcom/gunes/tv/SmartCronetDataSource;", "Landroidx/media3/datasource/DataSource;", "httpDataSource", "defaultHeaders", "", "", "playbackRequestId", "", "<init>", "(Landroidx/media3/datasource/DataSource;Ljava/util/Map;Ljava/lang/Long;)V", "Ljava/lang/Long;", "TAG", "currentResolvedUrl", "currentClassifiedUrl", "browserUserAgent", "getBrowserUserAgent", "()Ljava/lang/String;", "isLikelyHlsPlaylist", "", ImagesContract.URL, "isLikelyMediaSegment", "isLikelyBrowserProtectedHlsRequest", "putIfMissingHeader", "", "", "name", "value", "putOrReplaceHeader", "removeDisallowedHeaders", "normalizeBareRefererHeader", "headers", "requestUrl", "addWebViewCookies", "addBrowserLikeHlsHeaders", "buildBrowserFallbackHeaders", "isForbiddenResponse", "error", "", "isRateLimitedResponse", "addTransferListener", "transferListener", "Landroidx/media3/datasource/TransferListener;", TtmlNode.TEXT_EMPHASIS_MARK_OPEN, "dataSpec", "Landroidx/media3/datasource/DataSpec;", "read", "", "buffer", "", TypedValues.CycleType.S_WAVE_OFFSET, SessionDescription.ATTR_LENGTH, "getUri", "Landroid/net/Uri;", "getResponseHeaders", "", "close", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SmartCronetDataSource implements DataSource {
    private static final long COOKIE_CACHE_TTL_MS = 300000;
    private static String lastDetectedThumbnailBaseUrl;
    private static Map<String, String> lastDetectedThumbnailHeaders;
    private static boolean thumbnailBaseDetected;
    private static Function1<? super String, Unit> thumbnailUrlObserver;
    private final String TAG;
    private String currentClassifiedUrl;
    private String currentResolvedUrl;
    private final Map<String, String> defaultHeaders;
    private final DataSource httpDataSource;
    private final Long playbackRequestId;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static final ConcurrentHashMap<String, Pair<String, Long>> cookieCache = new ConcurrentHashMap<>();

    public SmartCronetDataSource(DataSource httpDataSource, Map<String, String> map, Long l) {
        Intrinsics.checkNotNullParameter(httpDataSource, "httpDataSource");
        this.httpDataSource = httpDataSource;
        this.defaultHeaders = map;
        this.playbackRequestId = l;
        this.TAG = "SmartHttpLog";
    }

    public /* synthetic */ SmartCronetDataSource(DataSource dataSource, Map map, Long l, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(dataSource, map, (i & 4) != 0 ? null : l);
    }

    private final String getBrowserUserAgent() {
        return BrowserIdentityProfile.mobileUserAgent$default(BrowserIdentityProfile.INSTANCE, null, 1, null);
    }

    /* JADX INFO: compiled from: SmartCronetDataSource.kt */
    @Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010$\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\u0019\u001a\u00020\nR7\u0010\u0004\u001a\u001f\u0012\u0013\u0012\u00110\u0006¢\u0006\f\b\u0007\u0012\b\b\b\u0012\u0004\b\b(\t\u0012\u0004\u0012\u00020\n\u0018\u00010\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\"\u0010\u0012\u001a\u0004\u0018\u00010\u00062\b\u0010\u0011\u001a\u0004\u0018\u00010\u0006@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R:\u0010\u0016\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u00152\u0014\u0010\u0011\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0015@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R&\u0010\u001a\u001a\u001a\u0012\u0004\u0012\u00020\u0006\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u001d0\u001c0\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001dX\u0082T¢\u0006\u0002\n\u0000¨\u0006\u001f"}, d2 = {"Lcom/gunes/tv/SmartCronetDataSource$Companion;", "", "<init>", "()V", "thumbnailUrlObserver", "Lkotlin/Function1;", "", "Lkotlin/ParameterName;", "name", "baseUrl", "", "getThumbnailUrlObserver", "()Lkotlin/jvm/functions/Function1;", "setThumbnailUrlObserver", "(Lkotlin/jvm/functions/Function1;)V", "thumbnailBaseDetected", "", "value", "lastDetectedThumbnailBaseUrl", "getLastDetectedThumbnailBaseUrl", "()Ljava/lang/String;", "", "lastDetectedThumbnailHeaders", "getLastDetectedThumbnailHeaders", "()Ljava/util/Map;", "resetThumbnailDetection", "cookieCache", "Ljava/util/concurrent/ConcurrentHashMap;", "Lkotlin/Pair;", "", "COOKIE_CACHE_TTL_MS", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final Function1<String, Unit> getThumbnailUrlObserver() {
            return SmartCronetDataSource.thumbnailUrlObserver;
        }

        public final void setThumbnailUrlObserver(Function1<? super String, Unit> function1) {
            SmartCronetDataSource.thumbnailUrlObserver = function1;
        }

        public final String getLastDetectedThumbnailBaseUrl() {
            return SmartCronetDataSource.lastDetectedThumbnailBaseUrl;
        }

        public final Map<String, String> getLastDetectedThumbnailHeaders() {
            return SmartCronetDataSource.lastDetectedThumbnailHeaders;
        }

        public final void resetThumbnailDetection() {
            SmartCronetDataSource.thumbnailBaseDetected = false;
            SmartCronetDataSource.lastDetectedThumbnailBaseUrl = null;
            SmartCronetDataSource.lastDetectedThumbnailHeaders = null;
        }
    }

    private final boolean isLikelyHlsPlaylist(String url) {
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String strSubstringBefore$default = StringsKt.substringBefore$default(lowerCase, '?', (String) null, 2, (Object) null);
        if (StringsKt.endsWith$default(strSubstringBefore$default, ".m3u8", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, "/master.txt", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, "/playlist.txt", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, "/index.txt", false, 2, (Object) null)) {
            return true;
        }
        String str = lowerCase;
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "nm.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "m.php?v=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null);
    }

    private final boolean isLikelyMediaSegment(String url) {
        String lowerCase = StringsKt.substringBefore$default(url, '?', (String) null, 2, (Object) null).toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String lowerCase2 = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        if (StringsKt.endsWith$default(lowerCase, ".ts", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".m4s", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".cmfv", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".jpg", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".jpeg", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".mp4", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".image", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "/tos-", false, 2, (Object) null)) {
            return true;
        }
        String str = lowerCase2;
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "tiktokcdn.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "ibyteimg.com", false, 2, (Object) null);
    }

    private final boolean isLikelyBrowserProtectedHlsRequest(String url) {
        return isLikelyHlsPlaylist(url) || isLikelyMediaSegment(url);
    }

    private final void putIfMissingHeader(Map<String, String> map, String str, String str2) {
        Set<String> setKeySet = map.keySet();
        if (!(setKeySet instanceof Collection) || !setKeySet.isEmpty()) {
            Iterator<T> it = setKeySet.iterator();
            while (it.hasNext()) {
                if (StringsKt.equals((String) it.next(), str, true)) {
                    return;
                }
            }
        }
        map.put(str, str2);
    }

    private final void putOrReplaceHeader(Map<String, String> map, String str, String str2) {
        Object next;
        Iterator<T> it = map.keySet().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!StringsKt.equals((String) next, str, true));
        String str3 = (String) next;
        if (str3 != null) {
            map.remove(str3);
        }
        map.put(str, str2);
    }

    private final void removeDisallowedHeaders(Map<String, String> map) {
        Set<String> setKeySet = map.keySet();
        ArrayList arrayList = new ArrayList();
        for (Object obj : setKeySet) {
            String lowerCase = StringsKt.trim((CharSequence) obj).toString().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (Intrinsics.areEqual(lowerCase, "host") || Intrinsics.areEqual(lowerCase, "connection") || Intrinsics.areEqual(lowerCase, "content-length") || Intrinsics.areEqual(lowerCase, "transfer-encoding") || Intrinsics.areEqual(lowerCase, "upgrade") || Intrinsics.areEqual(lowerCase, "accept-encoding")) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            map.remove((String) it.next());
        }
    }

    private final void normalizeBareRefererHeader(Map<String, String> headers, String requestUrl) {
        Object next;
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        String lowerCase;
        String scheme;
        String host;
        String host2;
        Iterator<T> it = headers.keySet().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!StringsKt.equals((String) next, HttpHeaders.REFERER, true));
        String str = (String) next;
        if (str == null) {
            return;
        }
        String str2 = headers.get(str);
        String string = str2 != null ? StringsKt.trim((CharSequence) str2).toString() : null;
        if (string == null) {
            string = "";
        }
        if (StringsKt.isBlank(string)) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            SmartCronetDataSource smartCronetDataSource = this;
            objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(string));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        Uri uri = (Uri) objM11376constructorimpl;
        if (uri == null) {
            return;
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            SmartCronetDataSource smartCronetDataSource2 = this;
            objM11376constructorimpl2 = Result.m11376constructorimpl(Uri.parse(requestUrl));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
            objM11376constructorimpl2 = null;
        }
        Uri uri2 = (Uri) objM11376constructorimpl2;
        if (uri2 == null) {
            return;
        }
        String host3 = uri2.getHost();
        if (host3 != null) {
            lowerCase = host3.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        String str3 = lowerCase != null ? lowerCase : "";
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "twimg.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "twitter.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "x.com", false, 2, (Object) null)) {
            headers.put(str, "https://twitter.com/");
            headers.put(HttpHeaders.ORIGIN, "https://twitter.com");
            return;
        }
        String host4 = uri.getHost();
        if (host4 != null && !StringsKt.isBlank(host4) && (host2 = uri2.getHost()) != null && !StringsKt.isBlank(host2) && !StringsKt.equals(uri.getHost(), uri2.getHost(), true)) {
            String scheme2 = uri.getScheme();
            if (scheme2 == null) {
                scheme2 = ProxyConfig.MATCH_HTTPS;
            }
            String str4 = scheme2 + "://" + uri.getHost();
            headers.put(str, str4 + "/");
            putIfMissingHeader(headers, HttpHeaders.ORIGIN, str4);
            return;
        }
        if (StringsKt.endsWith$default(string, "/", false, 2, (Object) null) || (scheme = uri.getScheme()) == null || StringsKt.isBlank(scheme) || (host = uri.getHost()) == null || StringsKt.isBlank(host)) {
            return;
        }
        String encodedPath = uri.getEncodedPath();
        if (encodedPath == null || StringsKt.isBlank(encodedPath)) {
            String encodedQuery = uri.getEncodedQuery();
            if (encodedQuery == null || StringsKt.isBlank(encodedQuery)) {
                String encodedFragment = uri.getEncodedFragment();
                if (encodedFragment == null || StringsKt.isBlank(encodedFragment)) {
                    headers.put(str, string + "/");
                }
            }
        }
    }

    private final void addWebViewCookies(String url, Map<String, String> headers) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        String first;
        String lowerCase;
        Set<String> setKeySet = headers.keySet();
        if (!(setKeySet instanceof Collection) || !setKeySet.isEmpty()) {
            Iterator<T> it = setKeySet.iterator();
            while (it.hasNext()) {
                if (StringsKt.equals((String) it.next(), HttpHeaders.COOKIE, true)) {
                    return;
                }
            }
        }
        if (StringsKt.startsWith(url, "content://", true) || StringsKt.startsWith(url, "file://", true)) {
            return;
        }
        String str = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            SmartCronetDataSource smartCronetDataSource = this;
            String host = Uri.parse(url).getHost();
            if (host != null) {
                lowerCase = host.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(lowerCase);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        String str2 = (String) objM11376constructorimpl;
        if (str2 == null) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        Pair<String, Long> pair = cookieCache.get(str2);
        if (pair != null && jCurrentTimeMillis < pair.getSecond().longValue()) {
            first = pair.getFirst();
        } else {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                SmartCronetDataSource smartCronetDataSource2 = this;
                objM11376constructorimpl2 = Result.m11376constructorimpl(CookieManager.getInstance().getCookie(url));
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                objM11376constructorimpl2 = null;
            }
            String str3 = (String) objM11376constructorimpl2;
            if (str3 != null && !StringsKt.isBlank(str3)) {
                str = str3;
            }
            if (str != null) {
                cookieCache.put(str2, new Pair<>(str, Long.valueOf(jCurrentTimeMillis + 300000)));
            }
            first = str;
        }
        String str4 = first;
        if (str4 == null || StringsKt.isBlank(str4)) {
            return;
        }
        headers.put(HttpHeaders.COOKIE, first);
    }

    private final void addBrowserLikeHlsHeaders(String url, Map<String, String> headers) {
        Object next;
        String browserUserAgent;
        Object next2;
        if (isLikelyBrowserProtectedHlsRequest(url)) {
            boolean zIsLikelyHlsPlaylist = isLikelyHlsPlaylist(url);
            normalizeBareRefererHeader(headers, url);
            putIfMissingHeader(headers, "Accept", "*/*");
            putIfMissingHeader(headers, HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US,en;q=0.8");
            putIfMissingHeader(headers, "Cache-Control", "no-cache");
            putIfMissingHeader(headers, HttpHeaders.PRAGMA, "no-cache");
            Iterator<T> it = headers.entrySet().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), "User-Agent", true));
            Map.Entry entry = (Map.Entry) next;
            if (entry == null || (browserUserAgent = (String) entry.getValue()) == null) {
                browserUserAgent = getBrowserUserAgent();
            }
            String str = browserUserAgent;
            if (StringsKt.contains((CharSequence) str, (CharSequence) org.mozilla.geckoview.BuildConfig.MOZ_APP_UA_NAME, true) || StringsKt.contains((CharSequence) str, (CharSequence) "Gecko/", true)) {
                Set<String> setKeySet = headers.keySet();
                ArrayList arrayList = new ArrayList();
                for (Object obj : setKeySet) {
                    if (StringsKt.startsWith((String) obj, HttpHeaders.SEC_CH_UA, true)) {
                        arrayList.add(obj);
                    }
                }
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    headers.remove((String) it2.next());
                }
            } else {
                Iterator<T> it3 = headers.keySet().iterator();
                do {
                    if (!it3.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it3.next();
                } while (!StringsKt.equals((String) next2, HttpHeaders.SEC_CH_UA, true));
                String str2 = (String) next2;
                String str3 = str2 != null ? headers.get(str2) : null;
                if (str3 == null || StringsKt.contains((CharSequence) str3, (CharSequence) "Android WebView", true)) {
                    if (str2 != null) {
                        headers.remove(str2);
                    }
                    headers.put(HttpHeaders.SEC_CH_UA, BrowserIdentityProfile.INSTANCE.buildSecChUa(browserUserAgent));
                }
                putIfMissingHeader(headers, HttpHeaders.SEC_CH_UA_MOBILE, BrowserIdentityProfile.INSTANCE.buildSecChUaMobile(browserUserAgent));
                putIfMissingHeader(headers, HttpHeaders.SEC_CH_UA_PLATFORM, BrowserIdentityProfile.INSTANCE.buildSecChUaPlatform(browserUserAgent));
            }
            putIfMissingHeader(headers, HttpHeaders.SEC_FETCH_SITE, "cross-site");
            putIfMissingHeader(headers, "Sec-Fetch-Storage-Access", AppMeasurementSdk.ConditionalUserProperty.ACTIVE);
            if (zIsLikelyHlsPlaylist) {
                putIfMissingHeader(headers, HttpHeaders.SEC_FETCH_DEST, "empty");
                putIfMissingHeader(headers, HttpHeaders.SEC_FETCH_MODE, "cors");
                putIfMissingHeader(headers, "Priority", "u=1, i");
            } else {
                putIfMissingHeader(headers, HttpHeaders.ACCEPT_ENCODING, "identity;q=1, *;q=0");
                putIfMissingHeader(headers, HttpHeaders.SEC_FETCH_DEST, "video");
                putIfMissingHeader(headers, HttpHeaders.SEC_FETCH_MODE, "no-cors");
                putIfMissingHeader(headers, "Priority", CmcdData.OBJECT_TYPE_INIT_SEGMENT);
            }
        }
    }

    private final Map<String, String> buildBrowserFallbackHeaders(String url, Map<String, String> headers) {
        Object next;
        Object objM11376constructorimpl;
        Map<String, String> mutableMap = MapsKt.toMutableMap(headers);
        Iterator<T> it = mutableMap.entrySet().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), "User-Agent", true));
        Map.Entry entry = (Map.Entry) next;
        String strSanitizeWebViewUserAgent = BrowserIdentityProfile.INSTANCE.sanitizeWebViewUserAgent(entry != null ? (String) entry.getValue() : null);
        if (StringsKt.isBlank(strSanitizeWebViewUserAgent)) {
            strSanitizeWebViewUserAgent = getBrowserUserAgent();
        }
        String str = strSanitizeWebViewUserAgent;
        putOrReplaceHeader(mutableMap, "User-Agent", str);
        String str2 = str;
        if (StringsKt.contains((CharSequence) str2, (CharSequence) org.mozilla.geckoview.BuildConfig.MOZ_APP_UA_NAME, true) || StringsKt.contains((CharSequence) str2, (CharSequence) "Gecko/", true)) {
            Set<String> setKeySet = mutableMap.keySet();
            ArrayList arrayList = new ArrayList();
            for (Object obj : setKeySet) {
                if (StringsKt.startsWith((String) obj, HttpHeaders.SEC_CH_UA, true)) {
                    arrayList.add(obj);
                }
            }
            Iterator it2 = arrayList.iterator();
            while (it2.hasNext()) {
                mutableMap.remove((String) it2.next());
            }
        } else {
            putOrReplaceHeader(mutableMap, HttpHeaders.SEC_CH_UA, BrowserIdentityProfile.INSTANCE.buildSecChUa(str));
            putOrReplaceHeader(mutableMap, HttpHeaders.SEC_CH_UA_MOBILE, BrowserIdentityProfile.INSTANCE.buildSecChUaMobile(str));
            putOrReplaceHeader(mutableMap, HttpHeaders.SEC_CH_UA_PLATFORM, BrowserIdentityProfile.INSTANCE.buildSecChUaPlatform(str));
        }
        putOrReplaceHeader(mutableMap, HttpHeaders.SEC_FETCH_SITE, "cross-site");
        putOrReplaceHeader(mutableMap, "Sec-Fetch-Storage-Access", AppMeasurementSdk.ConditionalUserProperty.ACTIVE);
        if (isLikelyHlsPlaylist(url)) {
            putOrReplaceHeader(mutableMap, HttpHeaders.SEC_FETCH_DEST, "empty");
            putOrReplaceHeader(mutableMap, HttpHeaders.SEC_FETCH_MODE, "cors");
            putOrReplaceHeader(mutableMap, "Priority", "u=1, i");
        } else {
            putIfMissingHeader(mutableMap, HttpHeaders.ACCEPT_ENCODING, "identity;q=1, *;q=0");
            putOrReplaceHeader(mutableMap, HttpHeaders.SEC_FETCH_DEST, "video");
            putOrReplaceHeader(mutableMap, HttpHeaders.SEC_FETCH_MODE, "no-cors");
            putOrReplaceHeader(mutableMap, "Priority", CmcdData.OBJECT_TYPE_INIT_SEGMENT);
        }
        normalizeBareRefererHeader(mutableMap, url);
        Set<String> setKeySet2 = mutableMap.keySet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : setKeySet2) {
            if (StringsKt.equals((String) obj2, HttpHeaders.COOKIE, true)) {
                arrayList2.add(obj2);
            }
        }
        Iterator it3 = arrayList2.iterator();
        while (it3.hasNext()) {
            mutableMap.remove((String) it3.next());
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            SmartCronetDataSource smartCronetDataSource = this;
            objM11376constructorimpl = Result.m11376constructorimpl(CookieManager.getInstance().getCookie(url));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        String str3 = (String) objM11376constructorimpl;
        if (str3 != null) {
            String str4 = StringsKt.isBlank(str3) ? null : str3;
            if (str4 != null) {
                mutableMap.put(HttpHeaders.COOKIE, str4);
            }
        }
        removeDisallowedHeaders(mutableMap);
        return mutableMap;
    }

    private final boolean isForbiddenResponse(Throwable error) {
        Throwable cause = error;
        for (int i = 0; cause != null && i < 6; i++) {
            if (cause instanceof HttpDataSource.InvalidResponseCodeException) {
                return ((HttpDataSource.InvalidResponseCodeException) cause).responseCode == 403;
            }
            cause = cause.getCause();
        }
        String message = error.getMessage();
        return message != null && StringsKt.contains$default((CharSequence) message, (CharSequence) "Response code: 403", false, 2, (Object) null);
    }

    private final boolean isRateLimitedResponse(Throwable error) {
        Throwable cause = error;
        for (int i = 0; cause != null && i < 6; i++) {
            if (cause instanceof HttpDataSource.InvalidResponseCodeException) {
                return ((HttpDataSource.InvalidResponseCodeException) cause).responseCode == 429;
            }
            cause = cause.getCause();
        }
        String message = error.getMessage();
        return message != null && StringsKt.contains$default((CharSequence) message, (CharSequence) "Response code: 429", false, 2, (Object) null);
    }

    @Override // androidx.media3.datasource.DataSource
    public void addTransferListener(TransferListener transferListener) {
        Intrinsics.checkNotNullParameter(transferListener, "transferListener");
        this.httpDataSource.addTransferListener(transferListener);
    }

    @Override // androidx.media3.datasource.DataSource
    public long open(DataSpec dataSpec) throws Exception {
        String lowerCase;
        long j;
        Intrinsics.checkNotNullParameter(dataSpec, "dataSpec");
        String string = dataSpec.uri.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        String scheme = dataSpec.uri.getScheme();
        if (scheme != null) {
            lowerCase = scheme.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        if (Intrinsics.areEqual(lowerCase, "file") || Intrinsics.areEqual(lowerCase, FirebaseAnalytics.Param.CONTENT)) {
            this.currentResolvedUrl = string;
            this.currentClassifiedUrl = string;
            return this.httpDataSource.open(dataSpec);
        }
        this.currentResolvedUrl = string;
        this.currentClassifiedUrl = string;
        Long l = this.playbackRequestId;
        if (l != null) {
            PlaybackNetworkTracker.INSTANCE.recordOpen(l.longValue(), string);
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Map<String, String> map = this.defaultHeaders;
        if (map != null) {
            linkedHashMap.putAll(map);
        }
        Map<String, String> httpRequestHeaders = dataSpec.httpRequestHeaders;
        Intrinsics.checkNotNullExpressionValue(httpRequestHeaders, "httpRequestHeaders");
        if (!httpRequestHeaders.isEmpty()) {
            Map<String, String> httpRequestHeaders2 = dataSpec.httpRequestHeaders;
            Intrinsics.checkNotNullExpressionValue(httpRequestHeaders2, "httpRequestHeaders");
            linkedHashMap.putAll(httpRequestHeaders2);
        }
        removeDisallowedHeaders(linkedHashMap);
        addWebViewCookies(string, linkedHashMap);
        addBrowserLikeHlsHeaders(string, linkedHashMap);
        int i = 2;
        int i2 = 1;
        if (!thumbnailBaseDetected && StringsKt.contains$default((CharSequence) string, (CharSequence) "/main/thumbnail-", false, 2, (Object) null) && StringsKt.endsWith$default(string, ".jpg", false, 2, (Object) null)) {
            try {
                int iIndexOf$default = StringsKt.indexOf$default((CharSequence) string, "/main/thumbnail-", 0, false, 6, (Object) null);
                if (iIndexOf$default > 0) {
                    final String strSubstring = string.substring(0, iIndexOf$default);
                    Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                    thumbnailBaseDetected = true;
                    lastDetectedThumbnailBaseUrl = strSubstring;
                    lastDetectedThumbnailHeaders = MapsKt.toMap(linkedHashMap);
                    final Function1<? super String, Unit> function1 = thumbnailUrlObserver;
                    if (function1 != null) {
                        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.gunes.tv.SmartCronetDataSource$$ExternalSyntheticLambda0
                            @Override // java.lang.Runnable
                            public final void run() {
                                function1.invoke(strSubstring);
                            }
                        });
                    }
                }
            } catch (Exception e) {
                Log.w(this.TAG, "Thumbnail URL parse hatası: " + e.getMessage());
            }
        }
        DataSpec dataSpecBuild = dataSpec.buildUpon().setHttpRequestHeaders(linkedHashMap).build();
        Intrinsics.checkNotNullExpressionValue(dataSpecBuild, "build(...)");
        try {
            long jOpen = this.httpDataSource.open(dataSpecBuild);
            Uri uri = this.httpDataSource.getUri();
            String string2 = uri != null ? uri.toString() : null;
            if (string2 == null) {
                string2 = string;
            }
            this.currentResolvedUrl = string2;
            this.currentClassifiedUrl = string2;
            Long l2 = this.playbackRequestId;
            if (l2 != null) {
                PlaybackNetworkTracker.INSTANCE.recordOpen(l2.longValue(), string2);
            }
            return jOpen;
        } catch (Exception e2) {
            Exception exc = e2;
            if (isRateLimitedResponse(exc)) {
                int i3 = 1;
                while (i3 < 5) {
                    try {
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            this.httpDataSource.close();
                            Result.m11376constructorimpl(Unit.INSTANCE);
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.INSTANCE;
                            Result.m11376constructorimpl(ResultKt.createFailure(th));
                        }
                        if (i3 == i2) {
                            j = 800;
                        } else if (i3 != i) {
                            j = i3 != 3 ? 2500L : 2000L;
                        } else {
                            j = 1500;
                        }
                        Log.w(this.TAG, "⚠️ 429 RATE LIMIT: " + j + "ms beklenip tekrar deneniyor (deneme " + i3 + "/4)...");
                        Thread.sleep(j);
                        long jOpen2 = this.httpDataSource.open(dataSpecBuild);
                        Uri uri2 = this.httpDataSource.getUri();
                        String string3 = uri2 != null ? uri2.toString() : null;
                        if (string3 == null) {
                            string3 = string;
                        }
                        this.currentResolvedUrl = string3;
                        this.currentClassifiedUrl = string3;
                        Long l3 = this.playbackRequestId;
                        if (l3 != null) {
                            PlaybackNetworkTracker.INSTANCE.recordOpen(l3.longValue(), string3);
                        }
                        return jOpen2;
                    } catch (Exception e3) {
                        if (!isRateLimitedResponse(e3) || i3 == 4) {
                            Log.e(this.TAG, "❌ 429 RETRY BAŞARISIZ (" + i3 + "): " + e3.getMessage());
                            throw e3;
                        }
                        i3++;
                        i = 2;
                        i2 = 1;
                    }
                }
            }
            if (isForbiddenResponse(exc) && isLikelyBrowserProtectedHlsRequest(string)) {
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    this.httpDataSource.close();
                    Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    Result.m11376constructorimpl(ResultKt.createFailure(th2));
                }
                DataSpec dataSpecBuild2 = dataSpec.buildUpon().setHttpRequestHeaders(buildBrowserFallbackHeaders(string, linkedHashMap)).build();
                Intrinsics.checkNotNullExpressionValue(dataSpecBuild2, "build(...)");
                try {
                    long jOpen3 = this.httpDataSource.open(dataSpecBuild2);
                    Uri uri3 = this.httpDataSource.getUri();
                    String string4 = uri3 != null ? uri3.toString() : null;
                    if (string4 != null) {
                        string = string4;
                    }
                    this.currentResolvedUrl = string;
                    this.currentClassifiedUrl = string;
                    Long l4 = this.playbackRequestId;
                    if (l4 != null) {
                        PlaybackNetworkTracker.INSTANCE.recordOpen(l4.longValue(), string);
                    }
                    return jOpen3;
                } catch (Exception e4) {
                    Log.e(this.TAG, "❌ 403 RETRY BAŞARISIZ: " + e4.getMessage());
                    throw e4;
                }
            }
            Log.e(this.TAG, "❌ BAĞLANTI BAŞARISIZ: " + e2.getMessage());
            throw e2;
        }
    }

    @Override // androidx.media3.common.DataReader
    public int read(byte[] buffer, int offset, int length) {
        Long l;
        Intrinsics.checkNotNullParameter(buffer, "buffer");
        int i = this.httpDataSource.read(buffer, offset, length);
        if (i > 0 && (l = this.playbackRequestId) != null) {
            PlaybackNetworkTracker.INSTANCE.recordBytesRead(l.longValue(), this.currentClassifiedUrl, i);
        }
        return i;
    }

    @Override // androidx.media3.datasource.DataSource
    public Uri getUri() {
        return this.httpDataSource.getUri();
    }

    @Override // androidx.media3.datasource.DataSource
    public Map<String, List<String>> getResponseHeaders() {
        Map<String, List<String>> responseHeaders = this.httpDataSource.getResponseHeaders();
        return responseHeaders == null ? MapsKt.emptyMap() : responseHeaders;
    }

    @Override // androidx.media3.datasource.DataSource
    public void close() {
        String str = this.currentClassifiedUrl;
        if (str != null && !StringsKt.startsWith(str, "file://", true)) {
            StringsKt.startsWith(str, "content://", true);
        }
        try {
            this.httpDataSource.close();
        } finally {
            this.currentClassifiedUrl = null;
        }
    }
}
