package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: IframeResolverPipeline.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0005H\u0016J&\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u0011\u001a\u00020\u00052\u0012\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0015H\u0016J.\u0010\u0016\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u0011\u001a\u00020\u00052\u0012\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00152\u0006\u0010\u0017\u001a\u00020\u0018H\u0002J\u0016\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00050\u001a2\u0006\u0010\u001b\u001a\u00020\u0005H\u0002J\u0010\u0010\u001c\u001a\u00020\u00102\u0006\u0010\u001d\u001a\u00020\u0005H\u0002J\u001a\u0010\u001e\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u0005H\u0002J\u0018\u0010 \u001a\u00020\u00052\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u0005H\u0002J\u001e\u0010\"\u001a\b\u0012\u0004\u0012\u00020#0\u001a2\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u0005H\u0002R\u0014\u0010\u0004\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0016\u0010\b\u001a\n \n*\u0004\u0018\u00010\t0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u000b\u001a\n \n*\u0004\u0018\u00010\t0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\f\u001a\n \n*\u0004\u0018\u00010\t0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\r\u001a\n \n*\u0004\u0018\u00010\t0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u000e\u001a\n \n*\u0004\u0018\u00010\t0\tX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006$"}, d2 = {"Lcom/gunes/tv/UniversalIframeStreamResolver;", "Lcom/gunes/tv/NativeStreamResolver;", "<init>", "()V", "id", "", "getId", "()Ljava/lang/String;", "SOURCES_FILE_PATTERN", "Ljava/util/regex/Pattern;", "kotlin.jvm.PlatformType", "DIRECT_PROP_PATTERN", "STREAM_URL_PATTERN", "NESTED_IFRAME_PATTERN", "SUBTITLE_PATTERN", "canHandle", "", ImagesContract.URL, "resolveSync", "Lcom/gunes/tv/ResolvedStreamCandidate;", "initialHeaders", "", "resolveRecursively", "depth", "", "extractStreamCandidatesFromHtml", "", "html", "isValidStreamCandidate", "rawUrl", "extractNestedIframeUrl", "parentUrl", "resolveRelativeUrl", "baseUrl", "extractSubtitlesFromHtml", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class UniversalIframeStreamResolver implements NativeStreamResolver {
    public static final UniversalIframeStreamResolver INSTANCE = new UniversalIframeStreamResolver();
    private static final String id = "UNIVERSAL_HTML_IFRAME";
    private static final Pattern SOURCES_FILE_PATTERN = Pattern.compile("sources\\s*:\\s*\\[\\s*\\{\\s*file\\s*:\\s*[\"'](https?://[^\"']+)[\"']", 2);
    private static final Pattern DIRECT_PROP_PATTERN = Pattern.compile("[\"']?(?:file|video_url|stream_url|hls|stream|source|src)[\"']?\\s*:\\s*[\"'](https?://[^\"'\\s<>\\\\]+?(?:\\.(?:m3u8|mpd|mp4)|master\\.txt|playlist\\.txt)[^\"'\\s<>\\\\]*)[\"']", 2);
    private static final Pattern STREAM_URL_PATTERN = Pattern.compile("(https?://[^\\s\"'<>\\\\]+?(?:\\.(?:m3u8|mpd|mp4)|master\\.txt|playlist\\.txt)(?:[/?&][^\\s\"'<>\\\\]*)?)", 2);
    private static final Pattern NESTED_IFRAME_PATTERN = Pattern.compile("<iframe[^>]+src=[\"']([^\"']*(?:player|embed|vod|video|play|stream)[^\"']*)[\"']", 2);
    private static final Pattern SUBTITLE_PATTERN = Pattern.compile("[\"']?(?:file|src|url)[\"']?\\s*:\\s*[\"']([^\"']+\\.(?:vtt|srt)[^\"']*)[\"']", 2);
    public static final int $stable = 8;

    private UniversalIframeStreamResolver() {
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public String getId() {
        return id;
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public boolean canHandle(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        if (!StringsKt.startsWith(url, "http://", true) && !StringsKt.startsWith(url, "https://", true)) {
            return false;
        }
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (!StringsKt.endsWith$default(lowerCase, ".png", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".jpg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".jpeg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".css", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".js", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".svg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".woff", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".woff2", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".ico", false, 2, (Object) null)) {
            String str = lowerCase;
            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "doubleclick", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "googlesyndication", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "google.com/recaptcha", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "cloudflare.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "challenge-platform", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "adtrafficquality", false, 2, (Object) null)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public ResolvedStreamCandidate resolveSync(String url, Map<String, String> initialHeaders) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        return resolveRecursively(url, initialHeaders, 0);
    }

    private final ResolvedStreamCandidate resolveRecursively(String url, Map<String, String> initialHeaders, int depth) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        Object next;
        Object next2;
        MediaSourceType mediaSourceType;
        String str;
        String str2;
        String str3;
        String host;
        String str4 = "";
        if (depth > 2) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            UniversalIframeStreamResolver universalIframeStreamResolver = this;
            String strDesktopUserAgent = initialHeaders.get("User-Agent");
            if (strDesktopUserAgent == null) {
                strDesktopUserAgent = BrowserIdentityProfile.INSTANCE.desktopUserAgent();
            }
            String str5 = strDesktopUserAgent;
            String str6 = initialHeaders.get(HttpHeaders.REFERER);
            String str7 = str6 == null ? url : str6;
            try {
                Result.Companion companion2 = Result.INSTANCE;
                Uri uri = Uri.parse(url);
                String scheme = uri.getScheme();
                if (scheme == null || StringsKt.isBlank(scheme) || (host = uri.getHost()) == null || StringsKt.isBlank(host)) {
                    str3 = "";
                } else {
                    str3 = uri.getScheme() + "://" + uri.getHost();
                }
                objM11376constructorimpl2 = Result.m11376constructorimpl(str3);
            } catch (Throwable th) {
                Result.Companion companion3 = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                objM11376constructorimpl2 = null;
            }
            Request.Builder builderHeader = new Request.Builder().url(url).header("User-Agent", str5).header(HttpHeaders.REFERER, str7).header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8").header(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7");
            Iterator<T> it = initialHeaders.entrySet().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.ORIGIN, true));
            Map.Entry entry = (Map.Entry) next;
            if (entry != null && (str2 = (String) entry.getValue()) != null) {
                if (StringsKt.isBlank(str2)) {
                    str2 = null;
                }
                if (str2 != null) {
                    builderHeader.header(HttpHeaders.ORIGIN, str2);
                }
            }
            Iterator<T> it2 = initialHeaders.entrySet().iterator();
            do {
                if (!it2.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it2.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.COOKIE, true));
            Map.Entry entry2 = (Map.Entry) next2;
            if (entry2 != null && (str = (String) entry2.getValue()) != null) {
                if (StringsKt.isBlank(str)) {
                    str = null;
                }
                if (str != null) {
                    builderHeader.header(HttpHeaders.COOKIE, str);
                }
            }
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderHeader.build()).execute();
            try {
                Response response = responseExecute;
                if (!response.getIsSuccessful()) {
                    Log.d("IframePipeline", "UniversalResolver HTTP " + response.code() + ": " + url);
                    str4 = null;
                } else {
                    ResponseBody responseBodyBody = response.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    if (strString != null) {
                        str4 = strString;
                    }
                }
                CloseableKt.closeFinally(responseExecute, null);
                if (str4 == null) {
                    return null;
                }
                Iterator<String> it3 = extractStreamCandidatesFromHtml(str4).iterator();
                while (it3.hasNext()) {
                    String string = StringsKt.trim((CharSequence) StringsKt.replace$default(it3.next(), "\\/", "/", false, 4, (Object) null)).toString();
                    if (StringsKt.contains((CharSequence) string, (CharSequence) ".mpd", true)) {
                        mediaSourceType = MediaSourceType.DASH;
                    } else {
                        mediaSourceType = (StringsKt.contains((CharSequence) string, (CharSequence) ".m3u8", true) || StringsKt.contains((CharSequence) string, (CharSequence) "master.txt", true) || StringsKt.contains((CharSequence) string, (CharSequence) "playlist.txt", true) || StringsKt.contains((CharSequence) string, (CharSequence) "/hls/", true) || !StringsKt.contains((CharSequence) string, (CharSequence) ".mp4", true)) ? MediaSourceType.HLS : MediaSourceType.PROGRESSIVE;
                    }
                    MediaSourceType mediaSourceType2 = mediaSourceType;
                    Map<String, String> mutableMap = MapsKt.toMutableMap(UnifiedNetworkInterceptor.INSTANCE.buildUniversalHeaders(string, url, url, initialHeaders));
                    StreamProbeValidator.ValidationResult validationResultProbeStreamSync = StreamProbeValidator.INSTANCE.probeStreamSync(string, mutableMap);
                    if (!(validationResultProbeStreamSync instanceof StreamProbeValidator.ValidationResult.Invalid)) {
                        String str8 = mutableMap.get(HttpHeaders.REFERER);
                        String str9 = str8 == null ? url : str8;
                        List<IframeVideoExtractor.ExtractedSubtitle> listExtractSubtitlesFromHtml = extractSubtitlesFromHtml(str4, url);
                        Log.i("IframePipeline", "🎯 [UniversalResolver] Canlı video akışı doğrulandı (depth=" + depth + "): " + StringsKt.take(string, 150));
                        return new ResolvedStreamCandidate(string, mutableMap, str9, mediaSourceType2, listExtractSubtitlesFromHtml, getId(), null, 64, null);
                    }
                    Log.w("IframePipeline", "⚠️ [UniversalResolver] Aday probe tarafından reddedildi (" + ((StreamProbeValidator.ValidationResult.Invalid) validationResultProbeStreamSync).getReason() + "): " + StringsKt.take(string, 100));
                }
                if (depth == 0) {
                    String strExtractNestedIframeUrl = extractNestedIframeUrl(str4, url);
                    String str10 = strExtractNestedIframeUrl;
                    if (str10 != null && !StringsKt.isBlank(str10) && !Intrinsics.areEqual(strExtractNestedIframeUrl, url)) {
                        Map<String, String> mutableMap2 = MapsKt.toMutableMap(initialHeaders);
                        mutableMap2.put(HttpHeaders.REFERER, url);
                        ResolvedStreamCandidate resolvedStreamCandidateResolveRecursively = resolveRecursively(strExtractNestedIframeUrl, mutableMap2, depth + 1);
                        if (resolvedStreamCandidateResolveRecursively != null && !StringsKt.isBlank(resolvedStreamCandidateResolveRecursively.getStreamUrl())) {
                            return resolvedStreamCandidateResolveRecursively;
                        }
                    }
                }
                objM11376constructorimpl = Result.m11376constructorimpl(null);
                Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                if (thM11379exceptionOrNullimpl != null) {
                    Log.d("IframePipeline", "UniversalResolver extract hatası (" + url + "): " + thM11379exceptionOrNullimpl.getMessage());
                }
                return (ResolvedStreamCandidate) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    CloseableKt.closeFinally(responseExecute, th2);
                    throw th3;
                }
            }
        } catch (Throwable th4) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th4));
        }
    }

    private final List<String> extractStreamCandidatesFromHtml(String html) {
        String str = html;
        if (StringsKt.isBlank(str)) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        Matcher matcher = SOURCES_FILE_PATTERN.matcher(str);
        while (matcher.find()) {
            String strGroup = matcher.group(1);
            String str2 = strGroup;
            if (str2 != null && !StringsKt.isBlank(str2) && isValidStreamCandidate(strGroup)) {
                arrayList.add(strGroup);
            }
        }
        Matcher matcher2 = DIRECT_PROP_PATTERN.matcher(str);
        while (matcher2.find()) {
            String strGroup2 = matcher2.group(1);
            String str3 = strGroup2;
            if (str3 != null && !StringsKt.isBlank(str3) && isValidStreamCandidate(strGroup2)) {
                arrayList.add(strGroup2);
            }
        }
        Matcher matcher3 = STREAM_URL_PATTERN.matcher(str);
        while (matcher3.find()) {
            String strGroup3 = matcher3.group(1);
            String str4 = strGroup3;
            if (str4 != null && !StringsKt.isBlank(str4) && isValidStreamCandidate(strGroup3)) {
                arrayList.add(strGroup3);
            }
        }
        for (String str5 : DeanEdwardsUnpacker.unpackAll$default(DeanEdwardsUnpacker.INSTANCE, html, 0, 2, null)) {
            Matcher matcher4 = SOURCES_FILE_PATTERN.matcher(str5);
            while (matcher4.find()) {
                String strGroup4 = matcher4.group(1);
                String str6 = strGroup4;
                if (str6 != null && !StringsKt.isBlank(str6) && isValidStreamCandidate(strGroup4)) {
                    arrayList.add(strGroup4);
                }
            }
            Matcher matcher5 = DIRECT_PROP_PATTERN.matcher(str5);
            while (matcher5.find()) {
                String strGroup5 = matcher5.group(1);
                String str7 = strGroup5;
                if (str7 != null && !StringsKt.isBlank(str7) && isValidStreamCandidate(strGroup5)) {
                    arrayList.add(strGroup5);
                }
            }
            Matcher matcher6 = STREAM_URL_PATTERN.matcher(str5);
            while (matcher6.find()) {
                String strGroup6 = matcher6.group(1);
                String str8 = strGroup6;
                if (str8 != null && !StringsKt.isBlank(str8) && isValidStreamCandidate(strGroup6)) {
                    arrayList.add(strGroup6);
                }
            }
        }
        return CollectionsKt.distinct(arrayList);
    }

    private final boolean isValidStreamCandidate(String rawUrl) {
        String lowerCase = rawUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (!UnifiedNetworkInterceptor.INSTANCE.isAdOrPreviewMediaUrl(lowerCase) && !StringsKt.endsWith$default(lowerCase, ".png", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".jpg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".jpeg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".gif", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".webp", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".svg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".js", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".css", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".srt", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".json", false, 2, (Object) null)) {
            String str = lowerCase;
            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "preview", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/ad/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "doubleclick", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "googlesyndication", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "banner", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "pixel", false, 2, (Object) null)) {
                return true;
            }
        }
        return false;
    }

    private final String extractNestedIframeUrl(String html, String parentUrl) {
        Matcher matcher = NESTED_IFRAME_PATTERN.matcher(html);
        if (matcher.find()) {
            String strGroup = matcher.group(1);
            String string = strGroup != null ? StringsKt.trim((CharSequence) strGroup).toString() : null;
            if (string == null) {
                string = "";
            }
            String str = string;
            if (!StringsKt.isBlank(str) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "about:blank", false, 2, (Object) null)) {
                return resolveRelativeUrl(string, parentUrl);
            }
        }
        return null;
    }

    private final String resolveRelativeUrl(String rawUrl, String baseUrl) {
        Object objM11376constructorimpl;
        String str;
        try {
            Result.Companion companion = Result.INSTANCE;
            UniversalIframeStreamResolver universalIframeStreamResolver = this;
            Uri uri = Uri.parse(baseUrl);
            boolean zStartsWith$default = StringsKt.startsWith$default(rawUrl, "//", false, 2, (Object) null);
            String str2 = ProxyConfig.MATCH_HTTPS;
            if (zStartsWith$default) {
                String scheme = uri.getScheme();
                if (scheme != null) {
                    str2 = scheme;
                }
                str = str2 + ":" + rawUrl;
            } else if (StringsKt.startsWith$default(rawUrl, "/", false, 2, (Object) null)) {
                String scheme2 = uri.getScheme();
                if (scheme2 != null) {
                    str2 = scheme2;
                }
                str = str2 + "://" + uri.getHost() + rawUrl;
            } else if (StringsKt.startsWith(rawUrl, "http://", true) || StringsKt.startsWith(rawUrl, "https://", true)) {
                str = rawUrl;
            } else {
                String scheme3 = uri.getScheme();
                if (scheme3 != null) {
                    str2 = scheme3;
                }
                str = str2 + "://" + uri.getHost() + "/" + rawUrl;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(str);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        String str3 = (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
        return str3 == null ? rawUrl : str3;
    }

    private final List<IframeVideoExtractor.ExtractedSubtitle> extractSubtitlesFromHtml(String html, String baseUrl) {
        ArrayList arrayList = new ArrayList();
        try {
            Result.Companion companion = Result.INSTANCE;
            UniversalIframeStreamResolver universalIframeStreamResolver = this;
            DizipalResolver.INSTANCE.extractSubtitlesFromDplayerHtml(html, arrayList, baseUrl);
            Matcher matcher = SUBTITLE_PATTERN.matcher(html);
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            while (matcher.find()) {
                String strGroup = matcher.group(1);
                String string = strGroup != null ? StringsKt.trim((CharSequence) strGroup).toString() : null;
                if (string == null) {
                    string = "";
                }
                if (!StringsKt.isBlank(string) && !linkedHashSet.contains(string)) {
                    linkedHashSet.add(string);
                    String strResolveRelativeUrl = resolveRelativeUrl(string, baseUrl);
                    String lowerCase = strResolveRelativeUrl.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "thumb", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "sprite", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "storyboard", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "preview", false, 2, (Object) null)) {
                        arrayList.add(new IframeVideoExtractor.ExtractedSubtitle(strResolveRelativeUrl, "thumbnails", "thumbnails"));
                    } else {
                        arrayList.add(new IframeVideoExtractor.ExtractedSubtitle(strResolveRelativeUrl, "Türkçe", "tr"));
                    }
                }
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
            return arrayList;
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
            return arrayList;
        }
    }
}
