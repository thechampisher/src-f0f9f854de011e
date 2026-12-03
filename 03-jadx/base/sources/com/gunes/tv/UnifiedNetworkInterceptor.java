package com.gunes.tv;

import android.webkit.CookieManager;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import java.net.URI;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: UnifiedNetworkInterceptor.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u001c\n\u0002\b\u0007\n\u0002\u0010$\n\u0002\b\u0005\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u0006J\u000e\u0010\r\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u0006J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u000f\u001a\u00020\u0006J\u000e\u0010\u0010\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u0006J\u000e\u0010\u0011\u001a\u00020\u000b2\u0006\u0010\u0012\u001a\u00020\u0006J\u001a\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00142\u0006\u0010\u0015\u001a\u00020\u0006J\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u00062\u0006\u0010\f\u001a\u00020\u0006J\u001c\u0010\u0017\u001a\u00020\u000b2\u0006\u0010\u0018\u001a\u00020\u00062\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00060\u001aJ\u0016\u0010\u001b\u001a\u00020\u000b2\u0006\u0010\u001c\u001a\u00020\u00062\u0006\u0010\u001d\u001a\u00020\u0006J\u000e\u0010\u001e\u001a\u00020\u000b2\u0006\u0010\u001f\u001a\u00020\u0006J\u000e\u0010 \u001a\u00020\u000b2\u0006\u0010\u0015\u001a\u00020\u0006JJ\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\"2\u0006\u0010#\u001a\u00020\u00062\n\b\u0002\u0010$\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010%\u001a\u0004\u0018\u00010\u00062\u0016\b\u0002\u0010&\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\"R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006'"}, d2 = {"Lcom/gunes/tv/UnifiedNetworkInterceptor;", "", "<init>", "()V", "STREAMING_EXTENSIONS", "", "", "STREAMING_PATH_KEYWORDS", "SUBTITLE_EXTENSIONS", "SUBTITLE_PATH_KEYWORDS", "isStreamingUrl", "", "rawUrl", "isSegmentUrl", "deduceM3u8FromSegment", "segmentUrl", "isSubtitleUrl", "isAdOrPreviewMediaUrl", "lowerUrl", "guessSubtitleLanguage", "Lkotlin/Pair;", ImagesContract.URL, "sanitizeAndNormalizeMediaUrl", "isTruncatedPrefixOfExisting", "candidateUrl", "existingUrls", "", "isMoreCompleteVersionOf", "newUrl", "oldUrl", "isTrustedResolverOrConfigSource", "source", "hasAuthToken", "buildUniversalHeaders", "", "targetUrl", "pageUrl", "frameUrl", "existingHeaders", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class UnifiedNetworkInterceptor {
    public static final UnifiedNetworkInterceptor INSTANCE = new UnifiedNetworkInterceptor();
    private static final List<String> STREAMING_EXTENSIONS = CollectionsKt.listOf((Object[]) new String[]{".m3u8", ".mpd", ".mp4", ".webm", ".mkv", ".avi", ".flv"});
    private static final List<String> STREAMING_PATH_KEYWORDS = CollectionsKt.listOf((Object[]) new String[]{"/hls/", "master.m3u8", "index.m3u8", "playlist.m3u8", "master.txt", "playlist.txt", "index.txt", "manifest.txt", "/txt/master.txt", "m3u8-proxy", "/m3u8", "stream.php", "/stream", "m.php?v=", "nm.php?v=", "dt-switch.akamaized.net", "akamaized.net/api/er/", "dt-vod-beinsports", "action=redirect&ar="});
    private static final List<String> SUBTITLE_EXTENSIONS = CollectionsKt.listOf((Object[]) new String[]{DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, ".srt"});
    private static final List<String> SUBTITLE_PATH_KEYWORDS = CollectionsKt.listOf((Object[]) new String[]{"/subtitles/", "/captions/", "subtitle.php", "sub.php", "nsub.php"});
    public static final int $stable = 8;

    private UnifiedNetworkInterceptor() {
    }

    /* JADX WARN: Code duplicated, block: B:54:0x0116  */
    /* JADX WARN: Code duplicated, block: B:57:0x0120  */
    /* JADX WARN: Code duplicated, block: B:62:0x0131 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:63:? A[LOOP:0: B:55:0x011a->B:63:?, LOOP_END, SYNTHETIC] */
    public final boolean isStreamingUrl(String rawUrl) {
        boolean zIsAdOrPreviewMediaUrl;
        List<String> list;
        Iterator<T> it;
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        if (StringsKt.isBlank(rawUrl)) {
            return false;
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = rawUrl.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (IframeVideoExtractorConstantsKt.isTelemetryOrAnalyticsUrl(lowerCase)) {
            return false;
        }
        List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
        if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
            Iterator<T> it2 = ad_video_domains.iterator();
            while (it2.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it2.next(), false, 2, (Object) null)) {
                    return false;
                }
            }
        }
        List<String> non_video_extensions = IframeVideoExtractorConstantsKt.getNON_VIDEO_EXTENSIONS();
        if (!(non_video_extensions instanceof Collection) || !non_video_extensions.isEmpty()) {
            for (String str : non_video_extensions) {
                if (!StringsKt.endsWith$default(lowerCase, str, false, 2, (Object) null)) {
                    if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) (str + "?"), false, 2, (Object) null)) {
                    }
                }
                return false;
            }
        }
        List<String> list2 = STREAMING_EXTENSIONS;
        if ((list2 instanceof Collection) && list2.isEmpty()) {
            list = STREAMING_PATH_KEYWORDS;
            if (list instanceof Collection) {
                it = list.iterator();
                while (it.hasNext()) {
                    if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it.next(), false, 2, (Object) null)) {
                        zIsAdOrPreviewMediaUrl = isAdOrPreviewMediaUrl(lowerCase);
                    }
                }
            } else {
                it = list.iterator();
                while (it.hasNext()) {
                    if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it.next(), false, 2, (Object) null)) {
                        zIsAdOrPreviewMediaUrl = isAdOrPreviewMediaUrl(lowerCase);
                    }
                }
            }
            return false;
        }
        Iterator<T> it3 = list2.iterator();
        while (true) {
            if (it3.hasNext()) {
                String str2 = (String) it3.next();
                if (!StringsKt.endsWith$default(lowerCase, str2, false, 2, (Object) null)) {
                    String str3 = lowerCase;
                    if (!StringsKt.contains$default((CharSequence) str3, (CharSequence) (str2 + "?"), false, 2, (Object) null)) {
                        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) (str2 + "&"), false, 2, (Object) null)) {
                        }
                    }
                }
                zIsAdOrPreviewMediaUrl = isAdOrPreviewMediaUrl(lowerCase);
            } else {
                list = STREAMING_PATH_KEYWORDS;
                if ((list instanceof Collection) || !list.isEmpty()) {
                    it = list.iterator();
                    while (it.hasNext()) {
                        if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it.next(), false, 2, (Object) null)) {
                            zIsAdOrPreviewMediaUrl = isAdOrPreviewMediaUrl(lowerCase);
                        }
                    }
                }
                return false;
            }
        }
        return !zIsAdOrPreviewMediaUrl;
    }

    public final boolean isSegmentUrl(String rawUrl) {
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        if (StringsKt.isBlank(rawUrl)) {
            return false;
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = rawUrl.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (IframeVideoExtractorConstantsKt.isTelemetryOrAnalyticsUrl(lowerCase)) {
            return false;
        }
        List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
        if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
            Iterator<T> it = ad_video_domains.iterator();
            while (it.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it.next(), false, 2, (Object) null)) {
                    return false;
                }
            }
        }
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) ".ts", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".m4s", false, 2, (Object) null)) {
            return StringsKt.contains$default((CharSequence) str, (CharSequence) "/hls/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "seg-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "chunk-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/segment/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "fragment", false, 2, (Object) null) || new Regex("[-_]\\d+\\.(ts|m4s)").containsMatchIn(str);
        }
        return false;
    }

    public final String deduceM3u8FromSegment(String segmentUrl) {
        Object objM11376constructorimpl;
        String str;
        Intrinsics.checkNotNullParameter(segmentUrl, "segmentUrl");
        try {
            Result.Companion companion = Result.INSTANCE;
            UnifiedNetworkInterceptor unifiedNetworkInterceptor = this;
            int iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) segmentUrl, '/', 0, false, 6, (Object) null);
            if (iLastIndexOf$default != -1) {
                String strSubstring = segmentUrl.substring(0, iLastIndexOf$default + 1);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                str = strSubstring + "index.m3u8";
            } else {
                str = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(str);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    public final boolean isSubtitleUrl(String rawUrl) {
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        if (StringsKt.isBlank(rawUrl)) {
            return false;
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = rawUrl.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (IframeVideoExtractorConstantsKt.isTelemetryOrAnalyticsUrl(lowerCase)) {
            return false;
        }
        List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
        if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
            Iterator<T> it = ad_video_domains.iterator();
            while (it.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it.next(), false, 2, (Object) null)) {
                    return false;
                }
            }
        }
        List<String> list = SUBTITLE_EXTENSIONS;
        if (!(list instanceof Collection) || !list.isEmpty()) {
            Iterator<T> it2 = list.iterator();
            while (it2.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it2.next(), false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        List<String> list2 = SUBTITLE_PATH_KEYWORDS;
        if (!(list2 instanceof Collection) || !list2.isEmpty()) {
            Iterator<T> it3 = list2.iterator();
            while (it3.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it3.next(), false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        return false;
    }

    public final boolean isAdOrPreviewMediaUrl(String lowerUrl) {
        Intrinsics.checkNotNullParameter(lowerUrl, "lowerUrl");
        List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
        if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
            Iterator<T> it = ad_video_domains.iterator();
            while (it.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerUrl, (CharSequence) it.next(), false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        String strSubstringBefore$default = StringsKt.substringBefore$default(lowerUrl, '?', (String) null, 2, (Object) null);
        if (!StringsKt.endsWith$default(strSubstringBefore$default, ".png", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".jpg", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".jpeg", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".gif", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".webp", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".svg", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".js", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".css", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".json", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".webmanifest", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".manifest", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".ico", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".woff", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".woff2", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".ttf", false, 2, (Object) null)) {
            String str = lowerUrl;
            if ((StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) || (!StringsKt.contains$default((CharSequence) str, (CharSequence) "/stream_v", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/stream_a", false, 2, (Object) null) && !new Regex("/\\d{3,6}\\.(?:txt|ts|m4s|aac)$", RegexOption.IGNORE_CASE).containsMatchIn(strSubstringBefore$default))) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/ads/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/advert/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "trailer", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "preview", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "sample", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "exoclick", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "juicyads", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "adsystem", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "preroll", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "midroll", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "postroll", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "cdnhipter", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "grandvv", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/f/fv/", false, 2, (Object) null)) {
                return false;
            }
        }
        return true;
    }

    public final Pair<String, String> guessSubtitleLanguage(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(url, null, null, 6, null);
    }

    public final String sanitizeAndNormalizeMediaUrl(String rawUrl) {
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        String string = StringsKt.trim((CharSequence) rawUrl).toString();
        if (StringsKt.isBlank(string)) {
            return null;
        }
        if (!StringsKt.startsWith(string, "http://", true) && !StringsKt.startsWith(string, "https://", true)) {
            return null;
        }
        String strNormalizeStreamUrl = FormatDetector.INSTANCE.normalizeStreamUrl(string);
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = strNormalizeStreamUrl.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String strSubstringBefore$default = StringsKt.substringBefore$default(StringsKt.substringBefore$default(lowerCase, '?', (String) null, 2, (Object) null), '#', (String) null, 2, (Object) null);
        if (!FormatDetector.INSTANCE.isAudioOnlyStreamUrl(lowerCase) && !StringsKt.endsWith$default(strSubstringBefore$default, ".webmanifest", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".manifest", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".json", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".js", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".css", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".png", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".jpg", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".jpeg", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".gif", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".webp", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".svg", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".ico", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".woff", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".woff2", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".ttf", false, 2, (Object) null)) {
            String str = lowerCase;
            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "manifest.webmanifest", false, 2, (Object) null) && ((!StringsKt.endsWith$default(strSubstringBefore$default, DefaultHlsExtractorFactory.MP3_FILE_EXTENSION, false, 2, (Object) null) || (!StringsKt.contains$default((CharSequence) str, (CharSequence) "/audio/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/sound/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/sfx/", false, 2, (Object) null))) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "googlevideo.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "youtube.com/generate_204", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "youtube.com/api/", false, 2, (Object) null))) {
                if ((StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) || !(StringsKt.contains$default((CharSequence) str, (CharSequence) "/stream_v", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/stream_a", false, 2, (Object) null) || new Regex("/\\d{3,6}\\.(?:txt|ts|m4s|aac)$", RegexOption.IGNORE_CASE).containsMatchIn(strSubstringBefore$default))) && !isAdOrPreviewMediaUrl(lowerCase)) {
                    return strNormalizeStreamUrl;
                }
                return null;
            }
        }
        return null;
    }

    public final boolean isTruncatedPrefixOfExisting(String candidateUrl, Iterable<String> existingUrls) {
        Intrinsics.checkNotNullParameter(candidateUrl, "candidateUrl");
        Intrinsics.checkNotNullParameter(existingUrls, "existingUrls");
        String string = StringsKt.trim((CharSequence) candidateUrl).toString();
        if (StringsKt.isBlank(string)) {
            return true;
        }
        for (String str : existingUrls) {
            if (!StringsKt.equals(str, string, true)) {
                if (!StringsKt.startsWith(str, string + "&", true)) {
                    if (StringsKt.startsWith(str, string + "?", true)) {
                    }
                }
                return true;
            }
        }
        return false;
    }

    public final boolean isMoreCompleteVersionOf(String newUrl, String oldUrl) {
        Intrinsics.checkNotNullParameter(newUrl, "newUrl");
        Intrinsics.checkNotNullParameter(oldUrl, "oldUrl");
        String string = StringsKt.trim((CharSequence) newUrl).toString();
        String string2 = StringsKt.trim((CharSequence) oldUrl).toString();
        if (StringsKt.equals(string, string2, true)) {
            return false;
        }
        if (!StringsKt.startsWith(string, string2 + "&", true)) {
            if (!StringsKt.startsWith(string, string2 + "?", true)) {
                return false;
            }
        }
        return true;
    }

    public final boolean isTrustedResolverOrConfigSource(String source) {
        Intrinsics.checkNotNullParameter(source, "source");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = source.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return StringsKt.startsWith$default(lowerCase, "native_", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "dynamic_", false, 2, (Object) null) || Intrinsics.areEqual(lowerCase, "universal_html_iframe") || Intrinsics.areEqual(lowerCase, "pilavyer_resolved") || Intrinsics.areEqual(lowerCase, "rapidvid_resolved") || Intrinsics.areEqual(lowerCase, "dizipal_resolved") || Intrinsics.areEqual(lowerCase, "instant_sandbox_config") || StringsKt.endsWith$default(lowerCase, "_pilavyer_stream", false, 2, (Object) null);
    }

    public final boolean hasAuthToken(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = url.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "token=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "wmsauthsign=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "sig=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "signature=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "hash=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "md5=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "expires=", false, 2, (Object) null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Map buildUniversalHeaders$default(UnifiedNetworkInterceptor unifiedNetworkInterceptor, String str, String str2, String str3, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        if ((i & 4) != 0) {
            str3 = null;
        }
        if ((i & 8) != 0) {
            map = null;
        }
        return unifiedNetworkInterceptor.buildUniversalHeaders(str, str2, str3, map);
    }

    /* JADX WARN: Code duplicated, block: B:48:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:54:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:56:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:61:0x00de  */
    public final Map<String, String> buildUniversalHeaders(String targetUrl, String pageUrl, String frameUrl, Map<String, String> existingHeaders) {
        LinkedHashMap linkedHashMap;
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        Object objM11376constructorimpl3;
        Object objM11376constructorimpl4;
        String str;
        String str2;
        Object objM11376constructorimpl5;
        String str3;
        String str4;
        String str5;
        String lowerCase;
        Intrinsics.checkNotNullParameter(targetUrl, "targetUrl");
        if (existingHeaders == null || (linkedHashMap = MapsKt.toMutableMap(existingHeaders)) == null) {
            linkedHashMap = new LinkedHashMap();
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            UnifiedNetworkInterceptor unifiedNetworkInterceptor = this;
            String host = new URI(targetUrl).getHost();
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
        String str6 = (String) objM11376constructorimpl;
        String str7 = "";
        if (str6 == null) {
            str6 = "";
        }
        String str8 = str6;
        boolean z = StringsKt.contains$default((CharSequence) str8, (CharSequence) "twimg.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "twitter.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "x.com", false, 2, (Object) null);
        if (z) {
            linkedHashMap.put(HttpHeaders.REFERER, "https://twitter.com/");
            linkedHashMap.put(HttpHeaders.ORIGIN, "https://twitter.com");
        }
        if (!z && (!linkedHashMap.containsKey(HttpHeaders.REFERER) || (str5 = linkedHashMap.get(HttpHeaders.REFERER)) == null || StringsKt.isBlank(str5))) {
            if (frameUrl != null) {
                if (StringsKt.isBlank(frameUrl) || Intrinsics.areEqual(frameUrl, "about:blank")) {
                    frameUrl = null;
                }
                if (frameUrl == null) {
                    if (pageUrl != null) {
                        frameUrl = null;
                    } else {
                        frameUrl = null;
                    }
                    if (frameUrl == null) {
                        if (StringsKt.isBlank(targetUrl)) {
                            frameUrl = null;
                        } else {
                            frameUrl = null;
                        }
                    }
                }
            } else {
                if (pageUrl != null || StringsKt.isBlank(pageUrl) || Intrinsics.areEqual(pageUrl, "about:blank")) {
                    frameUrl = null;
                } else {
                    frameUrl = pageUrl;
                }
                if (frameUrl == null) {
                    if (StringsKt.isBlank(targetUrl) || Intrinsics.areEqual(targetUrl, "about:blank")) {
                        frameUrl = null;
                    } else {
                        frameUrl = targetUrl;
                    }
                }
            }
            String str9 = frameUrl;
            if (str9 != null && !StringsKt.isBlank(str9)) {
                linkedHashMap.put(HttpHeaders.REFERER, frameUrl);
            }
        }
        if (!z && (!linkedHashMap.containsKey(HttpHeaders.ORIGIN) || (str4 = linkedHashMap.get(HttpHeaders.ORIGIN)) == null || StringsKt.isBlank(str4))) {
            String str10 = linkedHashMap.get(HttpHeaders.REFERER);
            if (str10 == null) {
                str10 = targetUrl;
            }
            try {
                Result.Companion companion3 = Result.INSTANCE;
                UnifiedNetworkInterceptor unifiedNetworkInterceptor2 = this;
                URI uri = new URI(str10);
                if (uri.getScheme() == null || uri.getHost() == null) {
                    str3 = null;
                } else {
                    str3 = uri.getScheme() + "://" + uri.getHost() + ((uri.getPort() == -1 || uri.getPort() == 80 || uri.getPort() == 443) ? "" : ":" + uri.getPort());
                }
                objM11376constructorimpl5 = Result.m11376constructorimpl(str3);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                objM11376constructorimpl5 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl5)) {
                objM11376constructorimpl5 = null;
            }
            String str11 = (String) objM11376constructorimpl5;
            if (str11 != null) {
                linkedHashMap.put(HttpHeaders.ORIGIN, str11);
            }
        }
        if (!linkedHashMap.containsKey("User-Agent") || (str2 = linkedHashMap.get("User-Agent")) == null || StringsKt.isBlank(str2)) {
            linkedHashMap.put("User-Agent", IframeVideoExtractorConstantsKt.DESKTOP_CHROME_USER_AGENT);
        }
        if (!linkedHashMap.containsKey(HttpHeaders.COOKIE) || (str = linkedHashMap.get(HttpHeaders.COOKIE)) == null || StringsKt.isBlank(str)) {
            try {
                Result.Companion companion5 = Result.INSTANCE;
                UnifiedNetworkInterceptor unifiedNetworkInterceptor3 = this;
                objM11376constructorimpl2 = Result.m11376constructorimpl(CookieManager.getInstance());
            } catch (Throwable th3) {
                Result.Companion companion6 = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th3));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                objM11376constructorimpl2 = null;
            }
            CookieManager cookieManager = (CookieManager) objM11376constructorimpl2;
            if (cookieManager != null) {
                try {
                    Result.Companion companion7 = Result.INSTANCE;
                    UnifiedNetworkInterceptor unifiedNetworkInterceptor4 = this;
                    objM11376constructorimpl3 = Result.m11376constructorimpl(cookieManager.getCookie(targetUrl));
                } catch (Throwable th4) {
                    Result.Companion companion8 = Result.INSTANCE;
                    objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th4));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl3)) {
                    objM11376constructorimpl3 = null;
                }
                String str12 = (String) objM11376constructorimpl3;
                if (str12 == null) {
                    str12 = "";
                }
                String str13 = pageUrl;
                if (str13 != null && !StringsKt.isBlank(str13) && !Intrinsics.areEqual(pageUrl, targetUrl)) {
                    try {
                        Result.Companion companion9 = Result.INSTANCE;
                        UnifiedNetworkInterceptor unifiedNetworkInterceptor5 = this;
                        objM11376constructorimpl4 = Result.m11376constructorimpl(cookieManager.getCookie(pageUrl));
                    } catch (Throwable th5) {
                        Result.Companion companion10 = Result.INSTANCE;
                        objM11376constructorimpl4 = Result.m11376constructorimpl(ResultKt.createFailure(th5));
                    }
                    String str14 = (String) (Result.m11382isFailureimpl(objM11376constructorimpl4) ? null : objM11376constructorimpl4);
                    if (str14 != null) {
                        str7 = str14;
                    }
                }
                String str15 = str12;
                if (!StringsKt.isBlank(str15) && !StringsKt.isBlank(str7)) {
                    str12 = str12 + "; " + str7;
                } else if (StringsKt.isBlank(str15)) {
                    str12 = str7;
                }
                if (!StringsKt.isBlank(str12)) {
                    linkedHashMap.put(HttpHeaders.COOKIE, str12);
                }
            }
        }
        Set<String> setKeySet = linkedHashMap.keySet();
        ArrayList arrayList = new ArrayList();
        for (Object obj : setKeySet) {
            String lowerCase2 = StringsKt.trim((CharSequence) obj).toString().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            if (Intrinsics.areEqual(lowerCase2, "accept-encoding") || Intrinsics.areEqual(lowerCase2, "content-length") || Intrinsics.areEqual(lowerCase2, "host") || Intrinsics.areEqual(lowerCase2, "connection") || Intrinsics.areEqual(lowerCase2, "transfer-encoding")) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            linkedHashMap.remove((String) it.next());
        }
        return linkedHashMap;
    }
}
