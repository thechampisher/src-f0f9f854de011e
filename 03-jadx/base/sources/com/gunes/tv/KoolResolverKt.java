package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import fi.iki.elonen.NanoHTTPD;
import java.net.URI;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;
import java.util.function.Predicate;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;
import org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest;

/* JADX INFO: compiled from: KoolResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000`\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010$\n\u0002\b\u0010\n\u0002\u0010\u0011\n\u0002\b\b\u001a\u0010\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0001H\u0000\u001a\u0010\u0010\u001c\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0001H\u0000\u001a$\u0010\u001d\u001a\u00020\u00012\b\u0010\u001e\u001a\u0004\u0018\u00010\u00012\b\u0010\u001f\u001a\u0004\u0018\u00010\u00012\u0006\u0010 \u001a\u00020\u0001H\u0000\u001a\u0010\u0010!\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0001H\u0000\u001a\u0012\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010\u001b\u001a\u00020\u0001H\u0002\u001a\u0014\u0010$\u001a\u0004\u0018\u00010\u00012\b\b\u0002\u0010%\u001a\u00020\u0004H\u0002\u001a\u0010\u0010&\u001a\u00020'2\u0006\u0010(\u001a\u00020\u0001H\u0002\u001a\u001a\u0010)\u001a\u00020\u00012\u0006\u0010 \u001a\u00020\u00012\b\u0010*\u001a\u0004\u0018\u00010\u0001H\u0002\u001a\u001e\u0010+\u001a\u0004\u0018\u00010,2\u0006\u0010\u001b\u001a\u00020\u00012\n\b\u0002\u0010*\u001a\u0004\u0018\u00010\u0001H\u0000\u001a\u001a\u0010-\u001a\u0004\u0018\u00010,2\u0006\u0010*\u001a\u00020\u00012\u0006\u0010%\u001a\u00020\u0004H\u0002\u001a:\u0010.\u001a\u00020,2\u0006\u0010*\u001a\u00020\u00012\u001e\u0010/\u001a\u001a\u0012\u0004\u0012\u00020\u0001\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u000101002\b\b\u0002\u0010%\u001a\u00020\u0004H\u0002\u001a\u0010\u00102\u001a\u00020'2\u0006\u0010%\u001a\u00020\u0004H\u0002\u001a&\u00103\u001a\u00020'2\u0006\u0010 \u001a\u00020\u00012\n\b\u0002\u0010*\u001a\u0004\u0018\u00010\u00012\b\b\u0002\u0010(\u001a\u00020\u0001H\u0000\u001a(\u00104\u001a\u0004\u0018\u00010\u00012\b\b\u0002\u00105\u001a\u00020\u001a2\b\b\u0002\u00106\u001a\u00020\u00112\b\b\u0002\u00107\u001a\u00020\u0007H\u0002\u001a(\u00108\u001a\u0004\u0018\u00010\u00012\b\b\u0002\u00105\u001a\u00020\u001a2\b\b\u0002\u00106\u001a\u00020\u00112\b\b\u0002\u00107\u001a\u00020\u0007H\u0000\u001a4\u00109\u001a\u0004\u0018\u00010\u00012\u0006\u00106\u001a\u00020\u00112\u0006\u0010:\u001a\u00020#2\u0006\u0010 \u001a\u00020\u00012\b\u0010;\u001a\u0004\u0018\u00010\u00012\u0006\u0010<\u001a\u00020\u0001H\u0002\u001a*\u0010=\u001a\u001c\u0012\u0004\u0012\u00020\u0001\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u000101\u0018\u0001002\u0006\u0010\u001b\u001a\u00020\u0001H\u0000\u001a2\u0010>\u001a\u0004\u0018\u00010,2\u0006\u0010\u001b\u001a\u00020\u00012\n\b\u0002\u0010*\u001a\u0004\u0018\u00010\u00012\b\b\u0002\u00105\u001a\u00020\u001a2\b\b\u0002\u0010?\u001a\u00020\u001aH\u0000\u001a'\u0010@\u001a\u0004\u0018\u00010\u00012\u0016\u0010A\u001a\f\u0012\b\b\u0001\u0012\u0004\u0018\u00010\u00010B\"\u0004\u0018\u00010\u0001H\u0002¢\u0006\u0002\u0010C\u001a\u0012\u0010D\u001a\u0004\u0018\u00010\u00012\u0006\u0010E\u001a\u00020\u0001H\u0002\u001a\"\u0010F\u001a\u00020\u00012\u0006\u00106\u001a\u00020\u00112\u0006\u0010\u001b\u001a\u00020\u00012\b\u0010;\u001a\u0004\u0018\u00010\u0001H\u0002\u001a<\u0010G\u001a\u001c\u0012\u0004\u0012\u00020\u0001\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u000101\u0018\u0001002\u0006\u0010E\u001a\u00020\u00012\u0006\u00106\u001a\u00020\u00112\b\u0010;\u001a\u0004\u0018\u00010\u0001H\u0002\u001a\u001c\u0010H\u001a\u0004\u0018\u00010,2\u0006\u0010I\u001a\u00020\u00012\b\b\u0002\u00106\u001a\u00020\u0011H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\b\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\t\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\n\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u0001X\u0082\u000e¢\u0006\u0002\n\u0000\"\u000e\u0010\f\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000\"\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u000f0\u000eX\u0082\u0004¢\u0006\u0002\n\u0000\"\u001b\u0010\u0010\u001a\u00020\u00118BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0014\u0010\u0015\u001a\u0004\b\u0012\u0010\u0013\"\u001b\u0010\u0016\u001a\u00020\u00118BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0018\u0010\u0015\u001a\u0004\b\u0017\u0010\u0013¨\u0006J"}, d2 = {"TAG_KOOL", "", "MEDIAHUBMX_CLIENT_VERSION", "SIGNATURE_CACHE_TTL_MS", "", "RESOLVED_URL_CACHE_TTL_MS", "RESOLVED_URL_CACHE_MAX_ENTRIES", "", "BROWSER_UA", "COMMON_RESOLVER_UA", "MEDIAHUBMX_PLAYBACK_UA", "cachedSignature", "signatureExpiryMs", "resolvedUrlCache", "Ljava/util/concurrent/ConcurrentHashMap;", "Lcom/gunes/tv/ResolvedUrlCacheEntry;", "koolHttpClient", "Lokhttp3/OkHttpClient;", "getKoolHttpClient", "()Lokhttp3/OkHttpClient;", "koolHttpClient$delegate", "Lkotlin/Lazy;", "koolProbeClient", "getKoolProbeClient", "koolProbeClient$delegate", "isKnownMediaHubMxHost", "", ImagesContract.URL, "isMediaHubMxUrl", "buildMediaHubMxResolverCacheKey", "providerId", "channelId", "sourceUrl", "isKoolUrl", "getResolverConfig", "Lcom/gunes/tv/ResolverConfig;", "getCachedSignature", "nowMs", "clearCachedSignature", "", "reason", "buildResolvedUrlCacheKey", "cacheKey", "peekCachedKoolPlaybackUrl", "Lcom/gunes/tv/KoolPlaybackResolveResult;", "getCachedResolvedUrl", "rememberResolvedUrl", "resolved", "Lkotlin/Pair;", "", "pruneResolvedUrlCache", "invalidateResolvedKoolUrl", "getAuthSignature", "forceRefresh", "client", "maxAttemptsPerPingUrl", "getMediaHubAuthSignature", "executeResolverRequest", "config", "signature", "attemptLabel", "resolveKoolUrl", "resolveKoolPlaybackUrl", "fastTimeout", "firstNonBlank", "values", "", "([Ljava/lang/String;)Ljava/lang/String;", "extractResolvedUrl", "json", "followStreamUrlAndExtract", "parseMediaHubMxResponse", "resolveMHubV2Direct", "playUrl", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class KoolResolverKt {
    private static final String BROWSER_UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36";
    private static final String COMMON_RESOLVER_UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36";
    private static final String MEDIAHUBMX_CLIENT_VERSION = "3.1.4";
    private static final String MEDIAHUBMX_PLAYBACK_UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36";
    private static final int RESOLVED_URL_CACHE_MAX_ENTRIES = 200;
    private static final long RESOLVED_URL_CACHE_TTL_MS = 1800000;
    private static final long SIGNATURE_CACHE_TTL_MS = 900000;
    private static final String TAG_KOOL = "KoolResolver";
    private static volatile String cachedSignature;
    private static volatile long signatureExpiryMs;
    private static final ConcurrentHashMap<String, ResolvedUrlCacheEntry> resolvedUrlCache = new ConcurrentHashMap<>();
    private static final Lazy koolHttpClient$delegate = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.KoolResolverKt$$ExternalSyntheticLambda2
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return KoolResolverKt.koolHttpClient_delegate$lambda$0();
        }
    });
    private static final Lazy koolProbeClient$delegate = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.KoolResolverKt$$ExternalSyntheticLambda3
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return KoolResolverKt.koolProbeClient_delegate$lambda$0();
        }
    });

    private static final OkHttpClient getKoolHttpClient() {
        return (OkHttpClient) koolHttpClient$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient koolHttpClient_delegate$lambda$0() {
        return AppHttpSecurityKt.newLenientOkHttpBuilder().connectTimeout(15L, TimeUnit.SECONDS).readTimeout(20L, TimeUnit.SECONDS).build();
    }

    private static final OkHttpClient getKoolProbeClient() {
        return (OkHttpClient) koolProbeClient$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient koolProbeClient_delegate$lambda$0() {
        return getKoolHttpClient().newBuilder().connectTimeout(4000L, TimeUnit.MILLISECONDS).readTimeout(5000L, TimeUnit.MILLISECONDS).callTimeout(6000L, TimeUnit.MILLISECONDS).build();
    }

    public static final boolean isKnownMediaHubMxHost(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        String str = url;
        return StringsKt.contains((CharSequence) str, (CharSequence) "kool.to/", true) || StringsKt.contains((CharSequence) str, (CharSequence) "vavoo.to/", true) || StringsKt.contains((CharSequence) str, (CharSequence) "oha.to/", true) || StringsKt.contains((CharSequence) str, (CharSequence) "huhu.to/", true) || StringsKt.contains((CharSequence) str, (CharSequence) "/vavoo-iptv/", true) || StringsKt.contains((CharSequence) str, (CharSequence) "geil.to/", true);
    }

    public static final boolean isMediaHubMxUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return isKnownMediaHubMxHost(url) || StringsKt.contains((CharSequence) url, (CharSequence) "/live/play/", true);
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0018  */
    public static final String buildMediaHubMxResolverCacheKey(String str, String str2, String sourceUrl) {
        Intrinsics.checkNotNullParameter(sourceUrl, "sourceUrl");
        String str3 = "-";
        if (str == null) {
            str = "-";
        } else {
            if (StringsKt.isBlank(str)) {
                str = null;
            }
            if (str == null) {
                str = "-";
            }
        }
        if (str2 != null) {
            if (StringsKt.isBlank(str2)) {
                str2 = null;
            }
            if (str2 != null) {
                str3 = str2;
            }
        }
        return "mediahubmx|" + str + "|" + str3 + "|" + StringsKt.trim((CharSequence) sourceUrl).toString();
    }

    public static final boolean isKoolUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return isMediaHubMxUrl(url);
    }

    private static final ResolverConfig getResolverConfig(String str) {
        String str2 = str;
        if (StringsKt.contains((CharSequence) str2, (CharSequence) "kool.to/", true)) {
            return new ResolverConfig("https://kool.to/mediahubmx-resolve.json", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36", true);
        }
        if (StringsKt.contains((CharSequence) str2, (CharSequence) "vavoo.to/", true)) {
            return new ResolverConfig("https://vavoo.to/mediahubmx-resolve.json", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36", true);
        }
        if (StringsKt.contains((CharSequence) str2, (CharSequence) "oha.to/", true)) {
            return new ResolverConfig("https://oha.to/mediaurl-resolve.json", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36", false);
        }
        if (StringsKt.contains((CharSequence) str2, (CharSequence) "huhu.to/", true)) {
            return new ResolverConfig("https://huhu.to/mediaurl-resolve.json", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36", false);
        }
        if (StringsKt.contains((CharSequence) str2, (CharSequence) "/vavoo-iptv/", true)) {
            return new ResolverConfig("https://vavoo.to/mediahubmx-resolve.json", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36", true);
        }
        return null;
    }

    static /* synthetic */ String getCachedSignature$default(long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = System.currentTimeMillis();
        }
        return getCachedSignature(j);
    }

    private static final String getCachedSignature(long j) {
        String str = cachedSignature;
        if (str == null || StringsKt.isBlank(str)) {
            str = null;
        }
        if (str != null && j < signatureExpiryMs) {
            return str;
        }
        if (str != null || signatureExpiryMs != 0) {
            cachedSignature = null;
            signatureExpiryMs = 0L;
        }
        return null;
    }

    private static final void clearCachedSignature(String str) {
        if (cachedSignature == null && signatureExpiryMs == 0) {
            return;
        }
        cachedSignature = null;
        signatureExpiryMs = 0L;
    }

    private static final String buildResolvedUrlCacheKey(String str, String str2) {
        String string;
        if (str2 != null && (string = StringsKt.trim((CharSequence) str2).toString()) != null) {
            if (StringsKt.isBlank(string)) {
                string = null;
            }
            if (string != null) {
                return string;
            }
        }
        return StringsKt.trim((CharSequence) str).toString();
    }

    public static /* synthetic */ KoolPlaybackResolveResult peekCachedKoolPlaybackUrl$default(String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        return peekCachedKoolPlaybackUrl(str, str2);
    }

    public static final KoolPlaybackResolveResult peekCachedKoolPlaybackUrl(String url, String str) {
        Intrinsics.checkNotNullParameter(url, "url");
        return getCachedResolvedUrl(buildResolvedUrlCacheKey(url, str), System.currentTimeMillis());
    }

    private static final KoolPlaybackResolveResult getCachedResolvedUrl(String str, long j) {
        ConcurrentHashMap<String, ResolvedUrlCacheEntry> concurrentHashMap = resolvedUrlCache;
        ResolvedUrlCacheEntry resolvedUrlCacheEntry = concurrentHashMap.get(str);
        if (resolvedUrlCacheEntry == null) {
            return null;
        }
        if (j >= resolvedUrlCacheEntry.getExpiresAtMs()) {
            concurrentHashMap.remove(str, resolvedUrlCacheEntry);
            return null;
        }
        return new KoolPlaybackResolveResult(resolvedUrlCacheEntry.getUrl(), resolvedUrlCacheEntry.getHeaders(), str, true);
    }

    static /* synthetic */ KoolPlaybackResolveResult rememberResolvedUrl$default(String str, Pair pair, long j, int i, Object obj) {
        if ((i & 4) != 0) {
            j = System.currentTimeMillis();
        }
        return rememberResolvedUrl(str, pair, j);
    }

    private static final KoolPlaybackResolveResult rememberResolvedUrl(String str, Pair<String, ? extends Map<String, String>> pair, long j) {
        pruneResolvedUrlCache(j);
        resolvedUrlCache.put(str, new ResolvedUrlCacheEntry(pair.getFirst(), pair.getSecond(), j, j + RESOLVED_URL_CACHE_TTL_MS));
        return new KoolPlaybackResolveResult(pair.getFirst(), pair.getSecond(), str, false);
    }

    private static final void pruneResolvedUrlCache(final long j) {
        ConcurrentHashMap<String, ResolvedUrlCacheEntry> concurrentHashMap = resolvedUrlCache;
        Set<Map.Entry<String, ResolvedUrlCacheEntry>> setEntrySet = concurrentHashMap.entrySet();
        final Function1 function1 = new Function1() { // from class: com.gunes.tv.KoolResolverKt$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(KoolResolverKt.pruneResolvedUrlCache$lambda$0(j, (Map.Entry) obj));
            }
        };
        setEntrySet.removeIf(new Predicate() { // from class: com.gunes.tv.KoolResolverKt$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return KoolResolverKt.pruneResolvedUrlCache$lambda$1(function1, obj);
            }
        });
        int size = concurrentHashMap.size() - 200;
        if (size <= 0) {
            return;
        }
        Set<Map.Entry<String, ResolvedUrlCacheEntry>> setEntrySet2 = concurrentHashMap.entrySet();
        Intrinsics.checkNotNullExpressionValue(setEntrySet2, "<get-entries>(...)");
        for (Map.Entry entry : CollectionsKt.take(CollectionsKt.sortedWith(setEntrySet2, new Comparator() { // from class: com.gunes.tv.KoolResolverKt$pruneResolvedUrlCache$$inlined$sortedBy$1
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((ResolvedUrlCacheEntry) ((Map.Entry) t).getValue()).getCachedAtMs()), Long.valueOf(((ResolvedUrlCacheEntry) ((Map.Entry) t2).getValue()).getCachedAtMs()));
            }
        }), size)) {
            resolvedUrlCache.remove(entry.getKey(), entry.getValue());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean pruneResolvedUrlCache$lambda$0(long j, Map.Entry entry) {
        Intrinsics.checkNotNullParameter(entry, "<destruct>");
        Object value = entry.getValue();
        Intrinsics.checkNotNullExpressionValue(value, "component2(...)");
        return j >= ((ResolvedUrlCacheEntry) value).getExpiresAtMs();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean pruneResolvedUrlCache$lambda$1(Function1 function1, Object obj) {
        return ((Boolean) function1.invoke(obj)).booleanValue();
    }

    public static /* synthetic */ void invalidateResolvedKoolUrl$default(String str, String str2, String str3, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        if ((i & 4) != 0) {
            str3 = PlayerSettingsManager.SOURCE_SWITCH_MODE_MANUAL;
        }
        invalidateResolvedKoolUrl(str, str2, str3);
    }

    public static final void invalidateResolvedKoolUrl(String sourceUrl, String str, String reason) {
        Intrinsics.checkNotNullParameter(sourceUrl, "sourceUrl");
        Intrinsics.checkNotNullParameter(reason, "reason");
        resolvedUrlCache.remove(buildResolvedUrlCacheKey(sourceUrl, str));
    }

    static /* synthetic */ String getAuthSignature$default(boolean z, OkHttpClient okHttpClient, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            z = false;
        }
        if ((i2 & 2) != 0) {
            okHttpClient = getKoolHttpClient();
        }
        if ((i2 & 4) != 0) {
            i = 5;
        }
        return getAuthSignature(z, okHttpClient, i);
    }

    private static final String getAuthSignature(boolean z, OkHttpClient okHttpClient, int i) {
        return getMediaHubAuthSignature(z, okHttpClient, i);
    }

    public static /* synthetic */ String getMediaHubAuthSignature$default(boolean z, OkHttpClient okHttpClient, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            z = false;
        }
        if ((i2 & 2) != 0) {
            okHttpClient = getKoolHttpClient();
        }
        if ((i2 & 4) != 0) {
            i = 5;
        }
        return getMediaHubAuthSignature(z, okHttpClient, i);
    }

    /* JADX WARN: Code duplicated, block: B:112:0x032c  */
    /* JADX WARN: Code duplicated, block: B:113:0x032e  */
    /* JADX WARN: Code duplicated, block: B:72:0x02c7 A[PHI: r0
      0x02c7: PHI (r0v45 java.lang.String) = 
      (r0v44 java.lang.String)
      (r0v53 java.lang.String)
      (r0v57 java.lang.String)
      (r0v61 java.lang.String)
      (r0v65 java.lang.String)
      (r0v69 java.lang.String)
     binds: [B:45:0x0254, B:50:0x026a, B:55:0x0281, B:60:0x0297, B:65:0x02ad, B:70:0x02c4] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Instruction removed from duplicated block: B:113:0x032e, please report this as an issue */
    public static final String getMediaHubAuthSignature(boolean z, OkHttpClient client, int i) {
        String str;
        Object obj;
        Object objM11376constructorimpl;
        Throwable thM11379exceptionOrNullimpl;
        Object obj2;
        String str2;
        Throwable th;
        Intrinsics.checkNotNullParameter(client, "client");
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (z) {
            clearCachedSignature("force_refresh");
        } else {
            String cachedSignature2 = getCachedSignature(jCurrentTimeMillis);
            if (cachedSignature2 != null) {
                return cachedSignature2;
            }
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            List listListOf = CollectionsKt.listOf((Object[]) new String[]{"https://www.vypn.net/api/app/ping", "https://cache.vypn.net/api/app/ping"});
            String string = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            long jCurrentTimeMillis2 = System.currentTimeMillis();
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("reason", "app-focus");
            jSONObject.put("locale", "en");
            jSONObject.put("theme", "dark");
            JSONObject jSONObject2 = new JSONObject();
            String str3 = TAG_KOOL;
            try {
                JSONObject jSONObject3 = new JSONObject();
                jSONObject3.put("type", "desktop");
                jSONObject3.put("uniqueId", string);
                Unit unit = Unit.INSTANCE;
                jSONObject2.put("device", jSONObject3);
                JSONObject jSONObject4 = new JSONObject();
                jSONObject4.put("name", "win32");
                jSONObject4.put("version", "Windows 10 Pro");
                jSONObject4.put("abis", new JSONArray().put("x64"));
                jSONObject4.put("host", "Lenovo");
                Unit unit2 = Unit.INSTANCE;
                jSONObject2.put("os", jSONObject4);
                JSONObject jSONObject5 = new JSONObject();
                jSONObject5.put("platform", "electron");
                Unit unit3 = Unit.INSTANCE;
                jSONObject2.put(SearchKeyboardPreference.TYPE_APP, jSONObject5);
                JSONObject jSONObject6 = new JSONObject();
                jSONObject6.put("package", "net.vypn.app");
                jSONObject6.put("binary", "3.1.0");
                jSONObject6.put("js", "3.1.0");
                Unit unit4 = Unit.INSTANCE;
                jSONObject2.put("version", jSONObject6);
                Unit unit5 = Unit.INSTANCE;
                jSONObject.put("metadata", jSONObject2);
                jSONObject.put("appFocusTime", 0);
                jSONObject.put("playerActive", false);
                jSONObject.put("playDuration", 0);
                jSONObject.put("devMode", false);
                jSONObject.put("hasAddon", true);
                jSONObject.put("castConnected", false);
                jSONObject.put("package", "net.vypn.app");
                jSONObject.put("version", "3.1.0");
                jSONObject.put("process", SearchKeyboardPreference.TYPE_APP);
                jSONObject.put("firstAppStart", jCurrentTimeMillis2);
                jSONObject.put("lastAppStart", jCurrentTimeMillis2);
                jSONObject.put("ipLocation", JSONObject.NULL);
                jSONObject.put("adblockEnabled", true);
                JSONObject jSONObject7 = new JSONObject();
                jSONObject7.put("supported", new JSONArray().put(DownloadRequest.TYPE_SS));
                jSONObject7.put("engine", "Mu");
                jSONObject7.put("enabled", false);
                jSONObject7.put("autoServer", true);
                Unit unit6 = Unit.INSTANCE;
                jSONObject.put("proxy", jSONObject7);
                JSONObject jSONObject8 = new JSONObject();
                jSONObject8.put("supported", false);
                Unit unit7 = Unit.INSTANCE;
                jSONObject.put("iap", jSONObject8);
                RequestBody.Companion companion2 = RequestBody.INSTANCE;
                String string2 = jSONObject.toString();
                Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
                RequestBody requestBodyCreate = companion2.create(string2, MediaType.INSTANCE.get("application/json; charset=utf-8"));
                Iterator it = listListOf.iterator();
                loop0: while (true) {
                    if (it.hasNext()) {
                        String str4 = (String) it.next();
                        int iCoerceAtLeast = RangesKt.coerceAtLeast(i, 1);
                        int i2 = 0;
                        while (i2 < iCoerceAtLeast) {
                            try {
                                try {
                                    Response responseExecute = client.newCall(new Request.Builder().url(str4).post(requestBodyCreate).addHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36").addHeader("Accept", "*/*").build()).execute();
                                    try {
                                        Response response = responseExecute;
                                        if (!response.getIsSuccessful()) {
                                            try {
                                                str = str3;
                                                try {
                                                    Log.w(str, "Ping HTTP Hata: " + response.code() + " " + response.message());
                                                } catch (Throwable th2) {
                                                    th = th2;
                                                    th = th;
                                                    try {
                                                        throw th;
                                                    } catch (Throwable th3) {
                                                        CloseableKt.closeFinally(responseExecute, th);
                                                        throw th3;
                                                    }
                                                }
                                            } catch (Throwable th4) {
                                                th = th4;
                                                th = th;
                                                throw th;
                                            }
                                        } else {
                                            str = str3;
                                            ResponseBody responseBodyBody = response.body();
                                            String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                                            str2 = "";
                                            if (strString == null) {
                                                strString = "";
                                            }
                                            Log.d(str, "Ping Yaniti (" + str4 + "): " + strString);
                                            if (!StringsKt.isBlank(strString)) {
                                                JSONObject jSONObject9 = new JSONObject(strString);
                                                String strOptString = jSONObject9.optString("sig");
                                                Intrinsics.checkNotNull(strOptString);
                                                if (StringsKt.isBlank(strOptString)) {
                                                    strOptString = null;
                                                }
                                                if (strOptString == null) {
                                                    strOptString = jSONObject9.optString("addonSig");
                                                    Intrinsics.checkNotNull(strOptString);
                                                    if (StringsKt.isBlank(strOptString)) {
                                                        strOptString = null;
                                                    }
                                                    if (strOptString == null) {
                                                        strOptString = jSONObject9.optString("signature");
                                                        Intrinsics.checkNotNull(strOptString);
                                                        if (StringsKt.isBlank(strOptString)) {
                                                            strOptString = null;
                                                        }
                                                        if (strOptString == null) {
                                                            strOptString = jSONObject9.optString("mediahubmxSignature");
                                                            Intrinsics.checkNotNull(strOptString);
                                                            if (StringsKt.isBlank(strOptString)) {
                                                                strOptString = null;
                                                            }
                                                            if (strOptString == null) {
                                                                strOptString = jSONObject9.optString("mediahubmx-signature");
                                                                Intrinsics.checkNotNull(strOptString);
                                                                if (StringsKt.isBlank(strOptString)) {
                                                                    strOptString = null;
                                                                }
                                                                if (strOptString == null) {
                                                                    strOptString = jSONObject9.optString("token");
                                                                    Intrinsics.checkNotNull(strOptString);
                                                                    if (StringsKt.isBlank(strOptString)) {
                                                                        strOptString = null;
                                                                    }
                                                                    if (strOptString != null) {
                                                                        str2 = strOptString;
                                                                    }
                                                                } else {
                                                                    str2 = strOptString;
                                                                }
                                                            } else {
                                                                str2 = strOptString;
                                                            }
                                                        } else {
                                                            str2 = strOptString;
                                                        }
                                                    } else {
                                                        str2 = strOptString;
                                                    }
                                                } else {
                                                    str2 = strOptString;
                                                }
                                                if (!StringsKt.isBlank(str2)) {
                                                    cachedSignature = str2;
                                                    signatureExpiryMs = jCurrentTimeMillis + 900000;
                                                    try {
                                                        CloseableKt.closeFinally(responseExecute, null);
                                                        obj = null;
                                                        break loop0;
                                                    } catch (Throwable th5) {
                                                        th = th5;
                                                        obj = null;
                                                        Result.Companion companion3 = Result.INSTANCE;
                                                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                    }
                                                }
                                            }
                                        }
                                        try {
                                            Unit unit8 = Unit.INSTANCE;
                                            obj = null;
                                            try {
                                                try {
                                                    CloseableKt.closeFinally(responseExecute, null);
                                                } catch (Throwable th6) {
                                                    th = th6;
                                                    Result.Companion companion4 = Result.INSTANCE;
                                                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                                    if (thM11379exceptionOrNullimpl == null) {
                                                        obj2 = objM11376constructorimpl;
                                                    } else {
                                                        Log.w(str, "Imza alma hatasi: " + thM11379exceptionOrNullimpl.getMessage());
                                                        obj2 = obj;
                                                    }
                                                    return (String) obj2;
                                                }
                                            } catch (Exception unused) {
                                            }
                                            i2++;
                                            str3 = str;
                                        } catch (Throwable th7) {
                                            th = th7;
                                            th = th;
                                            throw th;
                                        }
                                    } catch (Throwable th8) {
                                        th = th8;
                                    }
                                } catch (Exception unused2) {
                                    str = str3;
                                }
                            } catch (Exception unused3) {
                            }
                        }
                    } else {
                        str = str3;
                        obj = null;
                        Log.w(str, "Imza yanitinda gecerli bir imza bulunamadi");
                        str2 = null;
                        break;
                    }
                }
                objM11376constructorimpl = Result.m11376constructorimpl(str2);
            } catch (Throwable th9) {
                th = th9;
                str = str3;
            }
        } catch (Throwable th10) {
            th = th10;
            str = TAG_KOOL;
        }
        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl == null) {
            obj2 = objM11376constructorimpl;
        } else {
            Log.w(str, "Imza alma hatasi: " + thM11379exceptionOrNullimpl.getMessage());
            obj2 = obj;
        }
        return (String) obj2;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x010b  */
    /* JADX WARN: Code duplicated, block: B:38:0x010d  */
    /* JADX WARN: Instruction removed from duplicated block: B:38:0x010d, please report this as an issue */
    private static final String executeResolverRequest(OkHttpClient okHttpClient, ResolverConfig resolverConfig, String str, String str2, String str3) throws JSONException {
        Object objM11376constructorimpl;
        Throwable thM11379exceptionOrNullimpl;
        String string;
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(TranslationsController.RuntimeTranslation.LANGUAGE, "de");
        jSONObject.put("region", "AT");
        jSONObject.put(ImagesContract.URL, str);
        jSONObject.put("clientVersion", MEDIAHUBMX_CLIENT_VERSION);
        String string2 = jSONObject.toString();
        Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
        Request.Builder builderAddHeader = new Request.Builder().url(resolverConfig.getResolverApi()).post(RequestBody.INSTANCE.create(string2, MediaType.INSTANCE.get("application/json; charset=utf-8"))).addHeader("User-Agent", resolverConfig.getResolverUA()).addHeader("Accept", "*/*").addHeader(HttpHeaders.ACCEPT_LANGUAGE, "de");
        String str4 = str2;
        if (str4 != null && !StringsKt.isBlank(str4)) {
            builderAddHeader.addHeader("mediahubmx-signature", str2);
        }
        Object obj = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            Response responseExecute = okHttpClient.newCall(builderAddHeader.build()).execute();
            try {
                Response response = responseExecute;
                if (response.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    if (strString == null) {
                        strString = "";
                    }
                    string = StringsKt.trim((CharSequence) strString).toString();
                    if (StringsKt.isBlank(string)) {
                        Log.w(TAG_KOOL, "Resolver denemesi bos yanit dondu [" + str3 + "]");
                    } else {
                        CloseableKt.closeFinally(responseExecute, null);
                    }
                    objM11376constructorimpl = Result.m11376constructorimpl(string);
                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                    if (thM11379exceptionOrNullimpl == null) {
                        obj = objM11376constructorimpl;
                    } else {
                        Log.w(TAG_KOOL, "Resolver denemesi hata verdi [" + str3 + "]: " + thM11379exceptionOrNullimpl.getMessage());
                    }
                    return (String) obj;
                }
                Log.w(TAG_KOOL, "Resolver denemesi basarisiz [" + str3 + "]: HTTP " + response.code());
                CloseableKt.closeFinally(responseExecute, null);
                string = null;
                objM11376constructorimpl = Result.m11376constructorimpl(string);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(responseExecute, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl == null) {
            obj = objM11376constructorimpl;
        } else {
            Log.w(TAG_KOOL, "Resolver denemesi hata verdi [" + str3 + "]: " + thM11379exceptionOrNullimpl.getMessage());
        }
        return (String) obj;
    }

    public static final Pair<String, Map<String, String>> resolveKoolUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        KoolPlaybackResolveResult koolPlaybackResolveResultResolveKoolPlaybackUrl$default = resolveKoolPlaybackUrl$default(url, null, false, false, 14, null);
        if (koolPlaybackResolveResultResolveKoolPlaybackUrl$default != null) {
            return TuplesKt.to(koolPlaybackResolveResultResolveKoolPlaybackUrl$default.getUrl(), koolPlaybackResolveResultResolveKoolPlaybackUrl$default.getHeaders());
        }
        return null;
    }

    public static /* synthetic */ KoolPlaybackResolveResult resolveKoolPlaybackUrl$default(String str, String str2, boolean z, boolean z2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        if ((i & 4) != 0) {
            z = false;
        }
        if ((i & 8) != 0) {
            z2 = false;
        }
        return resolveKoolPlaybackUrl(str, str2, z, z2);
    }

    public static final KoolPlaybackResolveResult resolveKoolPlaybackUrl(String url, String str, boolean z, boolean z2) throws JSONException {
        KoolPlaybackResolveResult koolPlaybackResolveResultResolveMHubV2Direct;
        String authSignature;
        Pair<String, Map<String, String>> mediaHubMxResponse;
        Pair<String, Map<String, String>> mediaHubMxResponse2;
        Intrinsics.checkNotNullParameter(url, "url");
        String strBuildResolvedUrlCacheKey = buildResolvedUrlCacheKey(url, str);
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (z) {
            invalidateResolvedKoolUrl(url, strBuildResolvedUrlCacheKey, "force_refresh");
        } else {
            KoolPlaybackResolveResult cachedResolvedUrl = getCachedResolvedUrl(strBuildResolvedUrlCacheKey, jCurrentTimeMillis);
            if (cachedResolvedUrl != null) {
                return cachedResolvedUrl;
            }
        }
        OkHttpClient koolProbeClient = z2 ? getKoolProbeClient() : getKoolHttpClient();
        int i = z2 ? 1 : 5;
        String str2 = url;
        if ((StringsKt.contains((CharSequence) str2, (CharSequence) "geil.to/", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "/live/play/", true)) && (koolPlaybackResolveResultResolveMHubV2Direct = resolveMHubV2Direct(url, koolProbeClient)) != null) {
            return rememberResolvedUrl(strBuildResolvedUrlCacheKey, TuplesKt.to(koolPlaybackResolveResultResolveMHubV2Direct.getUrl(), koolPlaybackResolveResultResolveMHubV2Direct.getHeaders()), jCurrentTimeMillis);
        }
        ResolverConfig resolverConfig = getResolverConfig(url);
        if (resolverConfig == null) {
            return null;
        }
        if (!resolverConfig.getRequiresSignature()) {
            String strExecuteResolverRequest = executeResolverRequest(koolProbeClient, resolverConfig, url, null, "unsigned_only");
            if (strExecuteResolverRequest == null || (mediaHubMxResponse2 = parseMediaHubMxResponse(strExecuteResolverRequest, koolProbeClient, null)) == null) {
                return null;
            }
            return rememberResolvedUrl(strBuildResolvedUrlCacheKey, mediaHubMxResponse2, jCurrentTimeMillis);
        }
        String cachedSignature2 = getCachedSignature(jCurrentTimeMillis);
        if (cachedSignature2 != null) {
            String strExecuteResolverRequest2 = executeResolverRequest(koolProbeClient, resolverConfig, url, cachedSignature2, "signed_cached");
            if (strExecuteResolverRequest2 != null && (mediaHubMxResponse = parseMediaHubMxResponse(strExecuteResolverRequest2, koolProbeClient, cachedSignature2)) != null) {
                return rememberResolvedUrl(strBuildResolvedUrlCacheKey, mediaHubMxResponse, jCurrentTimeMillis);
            }
            clearCachedSignature("signed_cached_failed");
        }
        String authSignature2 = getAuthSignature(true, koolProbeClient, i);
        if (authSignature2 != null) {
            String strExecuteResolverRequest3 = executeResolverRequest(koolProbeClient, resolverConfig, url, authSignature2, "signed_fresh");
            Pair<String, Map<String, String>> mediaHubMxResponse3 = strExecuteResolverRequest3 != null ? parseMediaHubMxResponse(strExecuteResolverRequest3, koolProbeClient, authSignature2) : null;
            if (mediaHubMxResponse3 != null) {
                return rememberResolvedUrl(strBuildResolvedUrlCacheKey, mediaHubMxResponse3, jCurrentTimeMillis);
            }
            clearCachedSignature("signed_fresh_failed");
        }
        if (!z2 && (authSignature = getAuthSignature(true, koolProbeClient, i)) != null) {
            String strExecuteResolverRequest4 = executeResolverRequest(koolProbeClient, resolverConfig, url, authSignature, "signed_retry");
            Pair<String, Map<String, String>> mediaHubMxResponse4 = strExecuteResolverRequest4 != null ? parseMediaHubMxResponse(strExecuteResolverRequest4, koolProbeClient, authSignature) : null;
            if (mediaHubMxResponse4 != null) {
                return rememberResolvedUrl(strBuildResolvedUrlCacheKey, mediaHubMxResponse4, jCurrentTimeMillis);
            }
        }
        Log.w(TAG_KOOL, "Resolver tum imzali denemelerde basarisiz oldu (imzasiz istek yapilmadi): " + url);
        return null;
    }

    private static final String extractResolvedUrl(String str) {
        JSONObject jSONObjectOptJSONObject;
        String string = StringsKt.trim((CharSequence) str).toString();
        try {
            if (StringsKt.startsWith$default(string, "[", false, 2, (Object) null)) {
                JSONArray jSONArray = new JSONArray(string);
                if (jSONArray.length() == 0) {
                    return null;
                }
                JSONObject jSONObjectOptJSONObject2 = jSONArray.optJSONObject(0);
                return firstNonBlank(jSONObjectOptJSONObject2 != null ? jSONObjectOptJSONObject2.optString(ImagesContract.URL) : null);
            }
            if (!StringsKt.startsWith$default(string, "{", false, 2, (Object) null)) {
                return null;
            }
            JSONObject jSONObject = new JSONObject(string);
            String strOptString = jSONObject.optString(ImagesContract.URL);
            JSONObject jSONObjectOptJSONObject3 = jSONObject.optJSONObject("data");
            String strOptString2 = jSONObjectOptJSONObject3 != null ? jSONObjectOptJSONObject3.optString(ImagesContract.URL) : null;
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("data");
            String strOptString3 = (jSONArrayOptJSONArray == null || (jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(0)) == null) ? null : jSONObjectOptJSONObject.optString(ImagesContract.URL);
            JSONObject jSONObjectOptJSONObject4 = jSONObject.optJSONObject("js");
            return firstNonBlank(strOptString, strOptString2, strOptString3, jSONObjectOptJSONObject4 != null ? jSONObjectOptJSONObject4.optString(ImagesContract.URL) : null);
        } catch (Exception e) {
            Log.e(TAG_KOOL, "Yanit parse hatasi: " + e.getMessage());
            return null;
        }
    }

    private static final String followStreamUrlAndExtract(OkHttpClient okHttpClient, String str, String str2) {
        Object objM11376constructorimpl;
        String str3;
        String str4 = "";
        String lowerCase = str.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str5 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) ".ts", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "/hls/", false, 2, (Object) null)) {
            return str;
        }
        Request.Builder builderAddHeader = new Request.Builder().url(str).head().addHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36").addHeader("Accept", "*/*").addHeader("Connection", "close");
        if (str2 != null) {
            builderAddHeader.addHeader("mediahubmx-signature", str2);
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            Response responseExecute = okHttpClient.newCall(builderAddHeader.build()).execute();
            try {
                Response response = responseExecute;
                String url = response.request().url().getUrl();
                String strHeader = response.header("Content-Type", "");
                if (strHeader == null) {
                    strHeader = "";
                }
                if (StringsKt.contains((CharSequence) strHeader, (CharSequence) NanoHTTPD.MIME_HTML, true)) {
                    Response responseExecute2 = okHttpClient.newCall(builderAddHeader.get().url(url).build()).execute();
                    try {
                        ResponseBody responseBodyBody = responseExecute2.body();
                        String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                        if (strString != null) {
                            str4 = strString;
                        }
                        MatchResult matchResultFind$default = Regex.find$default(new Regex("(https?://[^\\s\"'<>]+\\.m3u8[^\\s\"'<>]*)", RegexOption.IGNORE_CASE), str4, 0, 2, null);
                        if (matchResultFind$default != null) {
                            str3 = matchResultFind$default.getGroupValues().get(1);
                        } else {
                            MatchResult matchResultFind$default2 = Regex.find$default(new Regex("(https?://[^\\s\"'<>]+(?:\\.ts|/live/|/stream/|/playlist|/index)[^\\s\"'<>]*)", RegexOption.IGNORE_CASE), str4, 0, 2, null);
                            if (matchResultFind$default2 != null) {
                                str3 = matchResultFind$default2.getGroupValues().get(1);
                            }
                            Unit unit = Unit.INSTANCE;
                            CloseableKt.closeFinally(responseExecute2, null);
                        }
                        url = str3;
                        Unit unit2 = Unit.INSTANCE;
                        CloseableKt.closeFinally(responseExecute2, null);
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(responseExecute2, th);
                            throw th2;
                        }
                    }
                }
                Unit unit3 = Unit.INSTANCE;
                CloseableKt.closeFinally(responseExecute, null);
                objM11376constructorimpl = Result.m11376constructorimpl(url);
                Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                Object obj = str;
                if (!Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    obj = objM11376constructorimpl;
                }
                return (String) obj;
            } catch (Throwable th3) {
                try {
                    throw th3;
                } catch (Throwable th4) {
                    CloseableKt.closeFinally(responseExecute, th3);
                    throw th4;
                }
            }
        } catch (Throwable th5) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th5));
        }
    }

    private static final Pair<String, Map<String, String>> parseMediaHubMxResponse(String str, OkHttpClient okHttpClient, String str2) {
        String strExtractResolvedUrl = extractResolvedUrl(str);
        if (strExtractResolvedUrl == null) {
            Log.w(TAG_KOOL, "API yanitinda gecerli url bulunamadi: " + StringsKt.take(str, 160));
            return null;
        }
        String strFollowStreamUrlAndExtract = followStreamUrlAndExtract(okHttpClient, strExtractResolvedUrl, str2);
        Map mapMutableMapOf = MapsKt.mutableMapOf(TuplesKt.to("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36"), TuplesKt.to("Accept", "*/*"), TuplesKt.to("Connection", "close"));
        String str3 = str2;
        if (str3 != null && !StringsKt.isBlank(str3)) {
            mapMutableMapOf.put("mediahubmx-signature", str2);
        }
        AppHttpSecurityKt.rememberTrustedResolverHostForTemporaryTlsBypass(strFollowStreamUrlAndExtract);
        Log.d(TAG_KOOL, "Cozumlenen Nihai URL: " + strFollowStreamUrlAndExtract);
        return new Pair<>(strFollowStreamUrlAndExtract, mapMutableMapOf);
    }

    static /* synthetic */ KoolPlaybackResolveResult resolveMHubV2Direct$default(String str, OkHttpClient okHttpClient, int i, Object obj) {
        if ((i & 2) != 0) {
            okHttpClient = getKoolHttpClient();
        }
        return resolveMHubV2Direct(str, okHttpClient);
    }

    private static final KoolPlaybackResolveResult resolveMHubV2Direct(String str, OkHttpClient okHttpClient) {
        Object objM11376constructorimpl;
        KoolPlaybackResolveResult koolPlaybackResolveResult;
        try {
            Result.Companion companion = Result.INSTANCE;
            URI uri = new URI(str);
            String host = uri.getHost();
            if (host == null) {
                return null;
            }
            String scheme = uri.getScheme();
            if (scheme == null) {
                scheme = ProxyConfig.MATCH_HTTPS;
            }
            Response responseExecute = okHttpClient.newCall(new Request.Builder().url(scheme + "://" + host + "/live/resolve?url=" + Uri.encode(str)).addHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36").addHeader("Accept", "application/json, text/plain, */*").build()).execute();
            try {
                Response response = responseExecute;
                if (response.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    if (strString == null) {
                        strString = "";
                    }
                    if (!StringsKt.isBlank(strString)) {
                        String strOptString = new JSONObject(strString).optString(ImagesContract.URL);
                        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                        String string = StringsKt.trim((CharSequence) strOptString).toString();
                        if (!StringsKt.isBlank(string)) {
                            AppHttpSecurityKt.rememberTrustedResolverHostForTemporaryTlsBypass(string);
                            koolPlaybackResolveResult = new KoolPlaybackResolveResult(string, MapsKt.mapOf(TuplesKt.to("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36"), TuplesKt.to("Accept", "*/*")), str, false);
                            CloseableKt.closeFinally(responseExecute, null);
                        }
                    }
                    CloseableKt.closeFinally(responseExecute, null);
                    koolPlaybackResolveResult = null;
                } else {
                    CloseableKt.closeFinally(responseExecute, null);
                    koolPlaybackResolveResult = null;
                }
                objM11376constructorimpl = Result.m11376constructorimpl(koolPlaybackResolveResult);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(responseExecute, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        return (KoolPlaybackResolveResult) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0020  */
    /* JADX WARN: Code duplicated, block: B:19:0x002b A[RETURN] */
    private static final String firstNonBlank(String... strArr) {
        for (String str : strArr) {
            String str2 = str;
            if (!(str2 == null || StringsKt.isBlank(str2))) {
                if (str != null) {
                    return StringsKt.trim((CharSequence) str).toString();
                }
                return null;
            }
        }
        str = null;
        if (str != null) {
            return StringsKt.trim((CharSequence) str).toString();
        }
        return null;
    }
}
