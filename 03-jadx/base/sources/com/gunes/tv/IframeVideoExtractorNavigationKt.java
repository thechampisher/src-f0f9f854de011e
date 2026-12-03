package com.gunes.tv;

import android.net.Uri;
import android.os.Handler;
import android.util.Log;
import android.webkit.CookieManager;
import android.webkit.WebView;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.os.EnvironmentCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.cast.MediaError;
import com.google.android.gms.cast.MediaTrack;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import java.net.URI;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;
import org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: IframeVideoExtractorNavigation.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000F\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010$\n\u0000\n\u0002\u0010\u000b\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\b\f\n\u0002\u0010\t\n\u0002\b\u000e\n\u0002\u0010 \n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0005\u001a0\u0010\u0002\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u00012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\bH\u0000\u001a,\u0010\t\u001a\u00020\n*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00012\u0006\u0010\u000b\u001a\u00020\u00012\u0006\u0010\f\u001a\u00020\u00012\u0006\u0010\r\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\u000e\u001a\u00020\u0001*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\u001a\u0018\u0010\u000f\u001a\u00020\u00012\u0006\u0010\u000b\u001a\u00020\u00012\u0006\u0010\f\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\u0010\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\u0012\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u0001H\u0000\u001a,\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u00160\u00152\u0006\u0010\u0017\u001a\u00020\u00012\u0006\u0010\u0018\u001a\u00020\u00162\u0006\u0010\u0019\u001a\u00020\u0016H\u0002\u001a\u001c\u0010\u001a\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u00012\u0006\u0010\u001c\u001a\u00020\u0001H\u0000\u001a$\u0010\u001d\u001a\u00020\u0016*\u00020\u00042\u0006\u0010\u001c\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u0001H\u0000\u001a$\u0010\u001f\u001a\u00020\u0016*\u00020\u00042\u0006\u0010 \u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u0001H\u0000\u001a&\u0010!\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\"\u001a\u00020#2\u0006\u0010\u0011\u001a\u00020\u00012\b\b\u0002\u0010$\u001a\u00020\nH\u0000\u001a\u0012\u0010%\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u0000\u001a\u001c\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u00152\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\u001a \u0010&\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u0015*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\u001a\u0010\u0010'\u001a\u00020\u00012\u0006\u0010(\u001a\u00020\u0001H\u0000\u001a4\u0010)\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u00152\u0006\u0010\u0005\u001a\u00020\u00012\n\b\u0002\u0010*\u001a\u0004\u0018\u00010\u00012\n\b\u0002\u0010+\u001a\u0004\u0018\u00010\u0001H\u0000\u001a\u0010\u0010,\u001a\u00020\u00012\u0006\u0010(\u001a\u00020\u0001H\u0000\u001a\u0010\u0010-\u001a\u00020\n2\u0006\u0010.\u001a\u00020\u0001H\u0000\u001a\u001c\u0010/\u001a\u00020\u0016*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00012\u0006\u00100\u001a\u00020\u0001H\u0000\u001a\u001a\u00101\u001a\b\u0012\u0004\u0012\u00020\u000102*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\u001a0\u00103\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u00012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\bH\u0000\u001a\u0014\u00104\u001a\u00020\u0001*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\u001a\u001c\u00105\u001a\u00020\u0001*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u0001H\u0000\u001a\u0014\u00106\u001a\u00020\n*\u00020\u00042\u0006\u0010.\u001a\u00020\u0001H\u0000\u001a\u001e\u00107\u001a\u00020\u0003*\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0011\u001a\u00020\u0001H\u0000\u001a\u001c\u00108\u001a\u00020\u0003*\u00020\u00042\u0006\u00109\u001a\u00020\u00012\u0006\u0010\u0011\u001a\u00020\u0001H\u0000\u001a\u001c\u0010:\u001a\u00020\n*\u00020\u00042\u0006\u0010.\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u0001H\u0000\u001a\u001c\u0010;\u001a\u00020\u0016*\u00020\u00042\u0006\u0010.\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u0001H\u0000\u001a\u0016\u0010<\u001a\u00020\u0003*\u00020\u00042\b\b\u0002\u0010=\u001a\u00020\nH\u0000\u001a\u0014\u0010>\u001a\u00020\u0003*\u00020\u00042\u0006\u0010?\u001a\u00020@H\u0000\u001a\f\u0010A\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u0014\u0010B\u001a\u00020\n*\u00020\u00042\u0006\u0010.\u001a\u00020\u0001H\u0000\u001a\u0014\u0010C\u001a\u00020\n*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\u001a\u0014\u0010D\u001a\u00020\u0016*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0013\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006E"}, d2 = {"TAG", "", "checkForVideoUrl", "", "Lcom/gunes/tv/IframeVideoExtractor;", ImagesContract.URL, "source", "headers", "", "addSubtitleIfNew", "", Constants.ScionAnalytics.PARAM_LABEL, TranslationsController.RuntimeTranslation.LANGUAGE, "logLabel", "canonicalSubtitleUrl", "normalizeSubtitleLabel", "scheduleSubtitleCollectionResult", "reason", "resolveSubtitleHintsFromCurrentPage", "TMDB_API_AUTH_TOKEN", "resolveTmdbSeasonEpisode", "Lkotlin/Pair;", "", "tmdbId", "rawSeasonId", "rawEpisodeId", "fetchExternalSubtitlesFromMediaMetadata", "pageUrl", "html", "parseSubtitleHintsFromHtml", "baseUrl", "parsePlayerJsSubtitleList", "subtitleConfig", "scheduleResultDelivery", "delayMs", "", "replaceExisting", "isGenericSubtitleLabel", "guessLanguageFromUrl", "unescapeUnicode", "text", "guessSubtitleLanguage", "labelHint", "langCodeHint", "normalizeLanguageSearchText", "isMediaSegmentUrl", "lowerUrl", "calculatePriority", "matchedPattern", "extractNestedVideoUrls", "", "maybeQueueFollowUpPage", "normalizeCandidateUrl", "normalizeCandidateUrlAgainst", "isLikelyBlockedPageUrl", "markFollowUpUrlAsBlocked", "recoverFromBlockedTopLevelPage", "suspectUrl", "isPotentialFollowUpPage", "calculateFollowUpPriority", "scheduleFollowUpNavigation", "force", "navigateToFollowUpPage", "page", "Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;", "cancelPendingPageNavigation", "isAtvSecureVideoTokenEndpoint", "isUnsignedAtvDaionManifestUrl", "videoCandidateSortRank", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class IframeVideoExtractorNavigationKt {
    private static final String TAG = "IframeExtractor";
    private static final String TMDB_API_AUTH_TOKEN = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0OGNlODJmMWRlOTEyMzJmNTQyNjYwZTk5YTlkMTMzNiIsIm5iZiI6MTc1MjI1MDA4NS4xNjEsInN1YiI6IjY4NzEzNmU1MGEyZWE0Nzc4MzUxZjgyMCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.5hT42P6gCtY11pQRwofB4kVdSA-EuNUOXXFwOVYZk58";

    public static final void checkForVideoUrl(final IframeVideoExtractor iframeVideoExtractor, String url, String source, Map<String, String> headers) {
        boolean z;
        Object next;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(source, "source");
        Intrinsics.checkNotNullParameter(headers, "headers");
        if (iframeVideoExtractor.getIsExtracted() && iframeVideoExtractor.getPendingDeliveryRunnable() == null) {
            return;
        }
        String strNormalizeCandidateUrl = normalizeCandidateUrl(iframeVideoExtractor, url);
        String str = strNormalizeCandidateUrl;
        if (StringsKt.isBlank(str)) {
            return;
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = strNormalizeCandidateUrl.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(iframeVideoExtractor, strNormalizeCandidateUrl)) {
            return;
        }
        if (isAtvSecureVideoTokenEndpoint(iframeVideoExtractor, lowerCase)) {
            Log.d(TAG, "ATV secure-token endpoint final video olarak kullanilmadi, imzali manifest bekleniyor: " + StringsKt.take(strNormalizeCandidateUrl, 150));
            return;
        }
        if (isUnsignedAtvDaionManifestUrl(iframeVideoExtractor, strNormalizeCandidateUrl)) {
            Log.d(TAG, "ATV token'siz Daion HLS adayi bekletildi: " + StringsKt.take(strNormalizeCandidateUrl, 150));
            return;
        }
        CopyOnWriteArrayList<String> rejectedVideoUrls$app_release = iframeVideoExtractor.getRejectedVideoUrls$app_release();
        if (!(rejectedVideoUrls$app_release instanceof Collection) || !rejectedVideoUrls$app_release.isEmpty()) {
            Iterator<T> it = rejectedVideoUrls$app_release.iterator();
            while (it.hasNext()) {
                if (StringsKt.equals((String) it.next(), strNormalizeCandidateUrl, true)) {
                    return;
                }
            }
        }
        for (String str2 : extractNestedVideoUrls(iframeVideoExtractor, strNormalizeCandidateUrl)) {
            if (!StringsKt.equals(str2, strNormalizeCandidateUrl, true)) {
                checkForVideoUrl(iframeVideoExtractor, str2, source + "_unwrapped", headers);
            }
        }
        List<String> non_video_extensions = IframeVideoExtractorConstantsKt.getNON_VIDEO_EXTENSIONS();
        if (!(non_video_extensions instanceof Collection) || !non_video_extensions.isEmpty()) {
            for (String str3 : non_video_extensions) {
                if (StringsKt.endsWith$default(lowerCase, str3, false, 2, (Object) null)) {
                    return;
                }
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) (str3 + "?"), false, 2, (Object) null)) {
                    return;
                }
            }
        }
        String str4 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "stream.php", false, 2, (Object) null) && (StringsKt.contains$default((CharSequence) str4, (CharSequence) "stream_v", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "stream_a", false, 2, (Object) null))) {
            String strReplace = new Regex("\\?p=stream_[^&]*$", RegexOption.IGNORE_CASE).replace(new Regex("\\?p=stream_[^&]*&", RegexOption.IGNORE_CASE).replace(new Regex("&p=stream_[^&]*", RegexOption.IGNORE_CASE).replace(str, ""), "?"), "");
            if (!StringsKt.equals(strReplace, strNormalizeCandidateUrl, true)) {
                checkForVideoUrl(iframeVideoExtractor, strReplace, source + "_master_derived", headers);
            }
        }
        if (StringsKt.endsWith$default(lowerCase, DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) ".vtt?", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".srt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) ".srt?", false, 2, (Object) null)) {
            CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> capturedSubtitles$app_release = iframeVideoExtractor.getCapturedSubtitles$app_release();
            if (!(capturedSubtitles$app_release instanceof Collection) || !capturedSubtitles$app_release.isEmpty()) {
                Iterator<T> it2 = capturedSubtitles$app_release.iterator();
                while (it2.hasNext()) {
                    if (Intrinsics.areEqual(canonicalSubtitleUrl(iframeVideoExtractor, ((IframeVideoExtractor.ExtractedSubtitle) it2.next()).getUrl()), canonicalSubtitleUrl(iframeVideoExtractor, strNormalizeCandidateUrl))) {
                        return;
                    }
                }
            }
            Log.d(TAG, "📝 Altyazı bulundu [" + source + "]: " + strNormalizeCandidateUrl);
            Pair<String, String> pairGuessLanguageFromUrl = guessLanguageFromUrl(iframeVideoExtractor, strNormalizeCandidateUrl);
            addSubtitleIfNew(iframeVideoExtractor, strNormalizeCandidateUrl, pairGuessLanguageFromUrl.component2(), pairGuessLanguageFromUrl.component1(), "Altyazı bulundu [" + source + "]");
            return;
        }
        maybeQueueFollowUpPage(iframeVideoExtractor, strNormalizeCandidateUrl, source, headers);
        List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
        if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
            Iterator<T> it3 = ad_video_domains.iterator();
            while (it3.hasNext()) {
                if (StringsKt.contains$default((CharSequence) str4, (CharSequence) it3.next(), false, 2, (Object) null)) {
                    Log.d(TAG, "🚫 Reklam domain video URL'si filtrelendi: " + StringsKt.take(url, 150));
                    return;
                }
            }
        }
        if (StringsKt.endsWith$default(lowerCase, ".html", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".htm", false, 2, (Object) null)) {
            return;
        }
        if ((!StringsKt.endsWith$default(lowerCase, ".php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "m.php", false, 2, (Object) null)) && !isMediaSegmentUrl(lowerCase)) {
            boolean zContains = StringsKt.contains((CharSequence) source, (CharSequence) "manifest", true);
            Iterator<T> it4 = IframeVideoExtractorConstantsKt.getVIDEO_PATTERNS().iterator();
            while (true) {
                if (!it4.hasNext()) {
                    z = zContains;
                    next = null;
                    break;
                }
                next = it4.next();
                String str5 = (String) next;
                z = zContains;
                if (StringsKt.contains$default((CharSequence) str4, (CharSequence) str5, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str5, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str5, (CharSequence) ".srt", false, 2, (Object) null)) {
                    break;
                } else {
                    zContains = z;
                }
            }
            String str6 = (String) next;
            if (str6 == null) {
                if (!z && !StringsKt.contains$default((CharSequence) str4, (CharSequence) "m3u8-proxy", false, 2, (Object) null) && (!StringsKt.contains$default((CharSequence) str4, (CharSequence) "workers.dev", false, 2, (Object) null) || !StringsKt.contains$default((CharSequence) str4, (CharSequence) "payload=", false, 2, (Object) null))) {
                    return;
                } else {
                    str6 = "manifest_stream";
                }
            }
            int iCalculatePriority = calculatePriority(iframeVideoExtractor, lowerCase, str6);
            CopyOnWriteArrayList<IframeVideoExtractor.CapturedUrl> capturedVideoUrls$app_release = iframeVideoExtractor.getCapturedVideoUrls$app_release();
            if (!(capturedVideoUrls$app_release instanceof Collection) || !capturedVideoUrls$app_release.isEmpty()) {
                Iterator<T> it5 = capturedVideoUrls$app_release.iterator();
                while (it5.hasNext()) {
                    if (StringsKt.equals(((IframeVideoExtractor.CapturedUrl) it5.next()).getUrl(), strNormalizeCandidateUrl, true)) {
                        return;
                    }
                }
            }
            Log.d(TAG, "🎯 Video URL yakalandı! [" + source + "] Öncelik:" + iCalculatePriority + " → " + StringsKt.take(strNormalizeCandidateUrl, 150));
            cancelPendingPageNavigation(iframeVideoExtractor);
            iframeVideoExtractor.getCapturedVideoUrls$app_release().add(new IframeVideoExtractor.CapturedUrl(strNormalizeCandidateUrl, source, iCalculatePriority, headers));
            if (iCalculatePriority <= 2 && iframeVideoExtractor.getPendingDeliveryRunnable() == null) {
                long j = iframeVideoExtractor.getCapturedSubtitles$app_release().isEmpty() ? iCalculatePriority == 1 ? 150L : 800L : 0L;
                Log.d(TAG, "🚀 Yüksek kaliteli video bulundu! Altyazı kontrolü yapılıyor (bekleme: " + j + "ms)...");
                final WebView webView = iframeVideoExtractor.getWebView();
                if (webView != null) {
                    iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda2
                        @Override // java.lang.Runnable
                        public final void run() {
                            IframeVideoExtractorNavigationKt.checkForVideoUrl$lambda$7$0(iframeVideoExtractor, webView);
                        }
                    });
                }
                resolveSubtitleHintsFromCurrentPage(iframeVideoExtractor, "high_priority_video");
                iframeVideoExtractor.setPendingDeliveryRunnable$app_release(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        IframeVideoExtractorNavigationKt.checkForVideoUrl$lambda$8(iframeVideoExtractor);
                    }
                });
                if (j == 0) {
                    Handler mainHandler = iframeVideoExtractor.getMainHandler();
                    Runnable pendingDeliveryRunnable = iframeVideoExtractor.getPendingDeliveryRunnable();
                    Intrinsics.checkNotNull(pendingDeliveryRunnable);
                    mainHandler.post(pendingDeliveryRunnable);
                    return;
                }
                Handler mainHandler2 = iframeVideoExtractor.getMainHandler();
                Runnable pendingDeliveryRunnable2 = iframeVideoExtractor.getPendingDeliveryRunnable();
                Intrinsics.checkNotNull(pendingDeliveryRunnable2);
                mainHandler2.postDelayed(pendingDeliveryRunnable2, j);
                return;
            }
            if (iCalculatePriority <= 2 || iframeVideoExtractor.getPendingDeliveryRunnable() != null) {
                return;
            }
            long j2 = !iframeVideoExtractor.getCapturedSubtitles$app_release().isEmpty() ? 500L : 1500L;
            Log.d(TAG, "⏱️ Video adayı bulundu (Öncelik:" + iCalculatePriority + "), teslimat planlanıyor (bekleme: " + j2 + "ms)...");
            scheduleResultDelivery(iframeVideoExtractor, j2, "medium_priority_candidate", false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void checkForVideoUrl$lambda$7$0(IframeVideoExtractor iframeVideoExtractor, WebView webView) {
        if (iframeVideoExtractor.getIsExtracted() || iframeVideoExtractor.getWebView() != webView) {
            return;
        }
        IframeVideoExtractorWebViewKt.installNetworkHooks(iframeVideoExtractor, webView);
        IframeVideoExtractorJsKt.startJavaScriptScanning(iframeVideoExtractor);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void checkForVideoUrl$lambda$8(IframeVideoExtractor iframeVideoExtractor) {
        iframeVideoExtractor.setPendingDeliveryRunnable$app_release(null);
        IframeVideoExtractorResultKt.deliverBestResult(iframeVideoExtractor);
    }

    public static final boolean addSubtitleIfNew(IframeVideoExtractor iframeVideoExtractor, String url, String label, String language, String logLabel) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(label, "label");
        Intrinsics.checkNotNullParameter(language, "language");
        Intrinsics.checkNotNullParameter(logLabel, "logLabel");
        String strNormalizeCandidateUrl = normalizeCandidateUrl(iframeVideoExtractor, url);
        if (StringsKt.isBlank(strNormalizeCandidateUrl)) {
            return false;
        }
        String strCanonicalSubtitleUrl = canonicalSubtitleUrl(iframeVideoExtractor, strNormalizeCandidateUrl);
        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> capturedSubtitles$app_release = iframeVideoExtractor.getCapturedSubtitles$app_release();
        if (!(capturedSubtitles$app_release instanceof Collection) || !capturedSubtitles$app_release.isEmpty()) {
            Iterator<T> it = capturedSubtitles$app_release.iterator();
            while (it.hasNext()) {
                if (Intrinsics.areEqual(canonicalSubtitleUrl(iframeVideoExtractor, ((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl()), strCanonicalSubtitleUrl)) {
                    return false;
                }
            }
        }
        String strUnescapeUnicode = unescapeUnicode(StringsKt.trim((CharSequence) label).toString());
        Pair<String, String> pairGuessSubtitleLanguage = guessSubtitleLanguage(strNormalizeCandidateUrl, strUnescapeUnicode, StringsKt.trim((CharSequence) language).toString());
        String strComponent1 = pairGuessSubtitleLanguage.component1();
        String strComponent2 = pairGuessSubtitleLanguage.component2();
        if (StringsKt.isBlank(strUnescapeUnicode) || isGenericSubtitleLabel(strUnescapeUnicode)) {
            strUnescapeUnicode = strComponent2;
        }
        iframeVideoExtractor.getCapturedSubtitles$app_release().add(new IframeVideoExtractor.ExtractedSubtitle(strNormalizeCandidateUrl, strUnescapeUnicode, strComponent1));
        Log.d(TAG, "📝 " + logLabel + ": " + strNormalizeCandidateUrl + " (" + strUnescapeUnicode + " / " + strComponent1 + ")");
        scheduleSubtitleCollectionResult(iframeVideoExtractor, "subtitle_ready");
        return true;
    }

    public static final String canonicalSubtitleUrl(IframeVideoExtractor iframeVideoExtractor, String url) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        String string = StringsKt.trim((CharSequence) StringsKt.substringBefore$default(normalizeCandidateUrl(iframeVideoExtractor, url), "#", (String) null, 2, (Object) null)).toString();
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = string.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return lowerCase;
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x0054, code lost:
    
        if (r1.equals("und") == false) goto L30;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0076, code lost:
    
        if (r1.equals("") == false) goto L30;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x009f, code lost:
    
        if (kotlin.text.StringsKt.isBlank(r0) != false) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x00a2, code lost:
    
        r6 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x00a3, code lost:
    
        if (r6 != null) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x00a5, code lost:
    
        return "Bilinmeyen";
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:?, code lost:
    
        return r6;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.String normalizeSubtitleLabel(java.lang.String r6, java.lang.String r7) {
        /*
            java.lang.String r0 = "label"
            kotlin.jvm.internal.Intrinsics.checkNotNullParameter(r6, r0)
            java.lang.String r0 = "language"
            kotlin.jvm.internal.Intrinsics.checkNotNullParameter(r7, r0)
            java.lang.CharSequence r6 = (java.lang.CharSequence) r6
            java.lang.CharSequence r6 = kotlin.text.StringsKt.trim(r6)
            java.lang.String r6 = r6.toString()
            java.lang.String r6 = unescapeUnicode(r6)
            r0 = r6
            java.lang.CharSequence r0 = (java.lang.CharSequence) r0
            boolean r1 = kotlin.text.StringsKt.isBlank(r0)
            if (r1 != 0) goto L28
            boolean r1 = isGenericSubtitleLabel(r6)
            if (r1 != 0) goto L28
            return r6
        L28:
            java.util.Locale r1 = java.util.Locale.ROOT
            java.lang.String r2 = "ROOT"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r1, r2)
            java.lang.String r1 = r7.toLowerCase(r1)
            java.lang.String r3 = "toLowerCase(...)"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r1, r3)
            int r4 = r1.hashCode()
            if (r4 == 0) goto L70
            r5 = 3241(0xca9, float:4.542E-42)
            if (r4 == r5) goto L63
            r5 = 3710(0xe7e, float:5.199E-42)
            if (r4 == r5) goto L57
            r5 = 115947(0x1c4eb, float:1.62476E-40)
            if (r4 == r5) goto L4d
            goto L78
        L4d:
            java.lang.String r4 = "und"
            boolean r1 = r1.equals(r4)
            if (r1 != 0) goto L9b
            goto L78
        L57:
            java.lang.String r6 = "tr"
            boolean r6 = r1.equals(r6)
            if (r6 == 0) goto L78
            java.lang.String r6 = "Türkçe"
            return r6
        L63:
            java.lang.String r6 = "en"
            boolean r6 = r1.equals(r6)
            if (r6 != 0) goto L6c
            goto L78
        L6c:
            java.lang.String r6 = "İngilizce"
            return r6
        L70:
            java.lang.String r4 = ""
            boolean r1 = r1.equals(r4)
            if (r1 != 0) goto L9b
        L78:
            java.util.Map r6 = com.gunes.tv.IframeVideoExtractorConstantsKt.getLANG_CODE_TO_INFO()
            java.util.Locale r0 = java.util.Locale.ROOT
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r0, r2)
            java.lang.String r0 = r7.toLowerCase(r0)
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r0, r3)
            java.lang.Object r6 = r6.get(r0)
            kotlin.Pair r6 = (kotlin.Pair) r6
            if (r6 == 0) goto L9a
            java.lang.Object r6 = r6.getSecond()
            java.lang.String r6 = (java.lang.String) r6
            if (r6 != 0) goto L99
            goto L9a
        L99:
            return r6
        L9a:
            return r7
        L9b:
            boolean r7 = kotlin.text.StringsKt.isBlank(r0)
            if (r7 != 0) goto La2
            goto La3
        La2:
            r6 = 0
        La3:
            if (r6 != 0) goto La7
            java.lang.String r6 = "Bilinmeyen"
        La7:
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.IframeVideoExtractorNavigationKt.normalizeSubtitleLabel(java.lang.String, java.lang.String):java.lang.String");
    }

    public static final void scheduleSubtitleCollectionResult(final IframeVideoExtractor iframeVideoExtractor, String reason) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(reason, "reason");
        if (iframeVideoExtractor.getIsExtracted() || iframeVideoExtractor.getCandidateValidationInProgress() || iframeVideoExtractor.getPendingDeliveryRunnable() == null) {
            return;
        }
        CopyOnWriteArrayList<IframeVideoExtractor.CapturedUrl> capturedVideoUrls$app_release = iframeVideoExtractor.getCapturedVideoUrls$app_release();
        if ((capturedVideoUrls$app_release instanceof Collection) && capturedVideoUrls$app_release.isEmpty()) {
            return;
        }
        Iterator<T> it = capturedVideoUrls$app_release.iterator();
        while (it.hasNext()) {
            if (((IframeVideoExtractor.CapturedUrl) it.next()).getPriority() <= 2) {
                Runnable pendingDeliveryRunnable = iframeVideoExtractor.getPendingDeliveryRunnable();
                if (pendingDeliveryRunnable != null) {
                    iframeVideoExtractor.getMainHandler().removeCallbacks(pendingDeliveryRunnable);
                }
                iframeVideoExtractor.setPendingDeliveryRunnable$app_release(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda13
                    @Override // java.lang.Runnable
                    public final void run() {
                        IframeVideoExtractorNavigationKt.scheduleSubtitleCollectionResult$lambda$2(iframeVideoExtractor);
                    }
                });
                Log.d(TAG, "⚡ Altyazı hazır, video teslimatı anında tetikleniyor [" + reason + "]");
                Handler mainHandler = iframeVideoExtractor.getMainHandler();
                Runnable pendingDeliveryRunnable2 = iframeVideoExtractor.getPendingDeliveryRunnable();
                Intrinsics.checkNotNull(pendingDeliveryRunnable2);
                mainHandler.post(pendingDeliveryRunnable2);
                return;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void scheduleSubtitleCollectionResult$lambda$2(IframeVideoExtractor iframeVideoExtractor) {
        iframeVideoExtractor.setPendingDeliveryRunnable$app_release(null);
        IframeVideoExtractorResultKt.deliverBestResult(iframeVideoExtractor);
    }

    public static final void resolveSubtitleHintsFromCurrentPage(final IframeVideoExtractor iframeVideoExtractor, final String reason) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(reason, "reason");
        if (iframeVideoExtractor.getIsExtracted() || iframeVideoExtractor.getSubtitleHintFetchStarted()) {
            return;
        }
        String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
        if (StringsKt.isBlank(currentPageUrl)) {
            currentPageUrl = iframeVideoExtractor.getIframeUrl();
        }
        final String str = currentPageUrl;
        if (StringsKt.startsWith(str, ProxyConfig.MATCH_HTTP, true)) {
            iframeVideoExtractor.setSubtitleHintFetchStarted$app_release(true);
            new Thread(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    IframeVideoExtractorNavigationKt.resolveSubtitleHintsFromCurrentPage$lambda$1(iframeVideoExtractor, str, reason);
                }
            }).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void resolveSubtitleHintsFromCurrentPage$lambda$1(IframeVideoExtractor iframeVideoExtractor, String str, String str2) {
        Object objM11376constructorimpl;
        String str3 = "";
        try {
            try {
                Result.Companion companion = Result.INSTANCE;
                String cookie = CookieManager.getInstance().getCookie(str);
                if (cookie == null) {
                    cookie = "";
                }
                objM11376constructorimpl = Result.m11376constructorimpl(cookie);
            } catch (Exception e) {
                Log.d(TAG, "Subtitle hint taraması atlandı [" + str2 + "]: " + e.getMessage());
                return;
            }
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = "";
        }
        String str4 = (String) objM11376constructorimpl;
        String iframeUrl = iframeVideoExtractor.getIframeUrl();
        if (StringsKt.isBlank(iframeUrl)) {
            iframeUrl = str;
        }
        Request.Builder builderAddHeader = new Request.Builder().url(str).get().addHeader("User-Agent", IframeVideoExtractorWebViewKt.effectiveIframeUserAgent(iframeVideoExtractor)).addHeader(HttpHeaders.REFERER, iframeUrl).addHeader("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
        if (!StringsKt.isBlank(str4)) {
            builderAddHeader.addHeader(HttpHeaders.COOKIE, str4);
        }
        try {
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderAddHeader.build()).execute();
            try {
                Response response = responseExecute;
                if (response.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    if (strString != null) {
                        str3 = strString;
                    }
                    if (!StringsKt.isBlank(str3)) {
                        Log.d(TAG, "Subtitle hint HTML taraması tamamlandı [" + str2 + "], bulunan=" + parseSubtitleHintsFromHtml(iframeVideoExtractor, str3, str, "html_hint:" + str2));
                    }
                }
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(responseExecute, null);
                fetchExternalSubtitlesFromMediaMetadata(iframeVideoExtractor, str, str3);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    CloseableKt.closeFinally(responseExecute, th2);
                    throw th3;
                }
            }
        } catch (Exception e2) {
            Log.d(TAG, "Subtitle hint HTML çekilemedi [" + str2 + "]: " + e2.getMessage());
        }
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0129  */
    private static final Pair<Integer, Integer> resolveTmdbSeasonEpisode(String str, int i, int i2) {
        String str2;
        Integer numValueOf;
        int i3;
        JSONArray jSONArrayOptJSONArray;
        Pair<Integer, Integer> pair;
        Throwable th;
        int i4 = i;
        int i5 = i2;
        try {
            OkHttpClient httpClient = ConfiguredDataSourceFactory.INSTANCE.getHttpClient();
            Response responseExecute = httpClient.newCall(new Request.Builder().url("https://api.themoviedb.org/3/tv/" + str + "?language=tr-TR").addHeader("Authorization", "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0OGNlODJmMWRlOTEyMzJmNTQyNjYwZTk5YTlkMTMzNiIsIm5iZiI6MTc1MjI1MDA4NS4xNjEsInN1YiI6IjY4NzEzNmU1MGEyZWE0Nzc4MzUxZjgyMCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.5hT42P6gCtY11pQRwofB4kVdSA-EuNUOXXFwOVYZk58").addHeader("Accept", "application/json").build()).execute();
            try {
                Response response = responseExecute;
                if (response.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    if (strString == null) {
                        strString = "";
                    }
                    if (!StringsKt.isBlank(strString)) {
                        JSONArray jSONArrayOptJSONArray2 = new JSONObject(strString).optJSONArray("seasons");
                        if (jSONArrayOptJSONArray2 != null) {
                            int length = jSONArrayOptJSONArray2.length();
                            str2 = "";
                            int i6 = 0;
                            i3 = 1;
                            while (true) {
                                if (i6 >= length) {
                                    numValueOf = null;
                                    break;
                                }
                                int i7 = length;
                                JSONObject jSONObject = jSONArrayOptJSONArray2.getJSONObject(i6);
                                JSONArray jSONArray = jSONArrayOptJSONArray2;
                                int iOptInt = jSONObject.optInt(TvContractCompat.Programs.COLUMN_SEASON_NUMBER);
                                if (iOptInt > 0 && iOptInt > i3) {
                                    i3 = iOptInt;
                                }
                                if (jSONObject.optInt("id") == i4) {
                                    numValueOf = Integer.valueOf(iOptInt);
                                    break;
                                }
                                i6++;
                                length = i7;
                                jSONArrayOptJSONArray2 = jSONArray;
                            }
                        } else {
                            str2 = "";
                            numValueOf = null;
                            i3 = 1;
                        }
                        int iIntValue = numValueOf != null ? numValueOf.intValue() : (1 > i4 || i4 > i3) ? 1 : i4;
                        Response responseExecute2 = httpClient.newCall(new Request.Builder().url("https://api.themoviedb.org/3/tv/" + str + "/season/" + iIntValue + "?language=tr-TR").addHeader("Authorization", "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0OGNlODJmMWRlOTEyMzJmNTQyNjYwZTk5YTlkMTMzNiIsIm5iZiI6MTc1MjI1MDA4NS4xNjEsInN1YiI6IjY4NzEzNmU1MGEyZWE0Nzc4MzUxZjgyMCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.5hT42P6gCtY11pQRwofB4kVdSA-EuNUOXXFwOVYZk58").addHeader("Accept", "application/json").build()).execute();
                        try {
                            Response response2 = responseExecute2;
                            if (response2.getIsSuccessful()) {
                                ResponseBody responseBodyBody2 = response2.body();
                                String strString2 = responseBodyBody2 != null ? responseBodyBody2.string() : null;
                                if (strString2 == null) {
                                    strString2 = str2;
                                }
                                if (StringsKt.isBlank(strString2)) {
                                    jSONArrayOptJSONArray = null;
                                } else {
                                    jSONArrayOptJSONArray = new JSONObject(strString2).optJSONArray("episodes");
                                }
                            } else {
                                jSONArrayOptJSONArray = null;
                            }
                            Unit unit = Unit.INSTANCE;
                            CloseableKt.closeFinally(responseExecute2, null);
                            if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() == 0) {
                                Response responseExecute3 = httpClient.newCall(new Request.Builder().url("https://api.themoviedb.org/3/tv/" + str + "/season/1?language=tr-TR").addHeader("Authorization", "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0OGNlODJmMWRlOTEyMzJmNTQyNjYwZTk5YTlkMTMzNiIsIm5iZiI6MTc1MjI1MDA4NS4xNjEsInN1YiI6IjY4NzEzNmU1MGEyZWE0Nzc4MzUxZjgyMCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.5hT42P6gCtY11pQRwofB4kVdSA-EuNUOXXFwOVYZk58").addHeader("Accept", "application/json").build()).execute();
                                try {
                                    Response response3 = responseExecute3;
                                    if (response3.getIsSuccessful()) {
                                        ResponseBody responseBodyBody3 = response3.body();
                                        String strString3 = responseBodyBody3 != null ? responseBodyBody3.string() : null;
                                        String str3 = strString3 == null ? str2 : strString3;
                                        if (!StringsKt.isBlank(str3)) {
                                            jSONArrayOptJSONArray = new JSONObject(str3).optJSONArray("episodes");
                                        }
                                    }
                                    Unit unit2 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(responseExecute3, null);
                                    iIntValue = 1;
                                } catch (Throwable th2) {
                                    try {
                                        throw th2;
                                    } catch (Throwable th3) {
                                        CloseableKt.closeFinally(responseExecute3, th2);
                                        throw th3;
                                    }
                                }
                            }
                            if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0) {
                                pair = TuplesKt.to(Integer.valueOf(iIntValue), Integer.valueOf((1 > i5 || i5 >= 101) ? 1 : i5));
                                th = null;
                            } else {
                                int length2 = jSONArrayOptJSONArray.length();
                                for (int i8 = 0; i8 < length2; i8++) {
                                    JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i8);
                                    if (jSONObject2.optInt("id") == i5) {
                                        pair = TuplesKt.to(Integer.valueOf(iIntValue), Integer.valueOf(jSONObject2.optInt(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER)));
                                        th = null;
                                    }
                                }
                                int length3 = jSONArrayOptJSONArray.length();
                                for (int i9 = 0; i9 < length3; i9++) {
                                    if (jSONArrayOptJSONArray.getJSONObject(i9).optInt(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER) == i5) {
                                        pair = TuplesKt.to(Integer.valueOf(iIntValue), Integer.valueOf(i5));
                                        th = null;
                                    }
                                }
                                pair = TuplesKt.to(Integer.valueOf(iIntValue), Integer.valueOf((1 > i5 || i5 > jSONArrayOptJSONArray.length()) ? jSONArrayOptJSONArray.length() : i5));
                                th = null;
                            }
                            CloseableKt.closeFinally(responseExecute, th);
                            return pair;
                        } catch (Throwable th4) {
                            try {
                                throw th4;
                            } catch (Throwable th5) {
                                CloseableKt.closeFinally(responseExecute2, th4);
                                throw th5;
                            }
                        }
                    }
                }
                Unit unit3 = Unit.INSTANCE;
                CloseableKt.closeFinally(responseExecute, null);
            } catch (Throwable th6) {
                try {
                    throw th6;
                } catch (Throwable th7) {
                    CloseableKt.closeFinally(responseExecute, th6);
                    throw th7;
                }
            }
        } catch (Exception e) {
            Log.w(TAG, "TMDB season/episode resolution error: " + e.getMessage());
        }
        if (1 > i4 || i4 >= 51) {
            i4 = 1;
        }
        Integer numValueOf2 = Integer.valueOf(i4);
        if (1 > i5 || i5 >= 101) {
            i5 = 1;
        }
        return TuplesKt.to(numValueOf2, Integer.valueOf(i5));
    }

    /* JADX WARN: Code duplicated, block: B:167:0x0501 A[Catch: all -> 0x0592, TryCatch #6 {all -> 0x0592, blocks: (B:179:0x0556, B:157:0x04a4, B:159:0x04c0, B:161:0x04cd, B:164:0x04da, B:172:0x052b, B:176:0x0546, B:178:0x0554, B:165:0x04f7, B:167:0x0501, B:168:0x050e, B:170:0x0518, B:171:0x0525, B:182:0x0562, B:184:0x058b), top: B:321:0x0556 }] */
    /* JADX WARN: Code duplicated, block: B:170:0x0518 A[Catch: all -> 0x0592, TryCatch #6 {all -> 0x0592, blocks: (B:179:0x0556, B:157:0x04a4, B:159:0x04c0, B:161:0x04cd, B:164:0x04da, B:172:0x052b, B:176:0x0546, B:178:0x0554, B:165:0x04f7, B:167:0x0501, B:168:0x050e, B:170:0x0518, B:171:0x0525, B:182:0x0562, B:184:0x058b), top: B:321:0x0556 }] */
    /* JADX WARN: Code duplicated, block: B:183:0x0585  */
    /* JADX WARN: Code duplicated, block: B:258:0x0704  */
    /* JADX WARN: Code duplicated, block: B:262:0x0734  */
    /* JADX WARN: Code duplicated, block: B:266:0x076f A[Catch: all -> 0x0849, TryCatch #3 {all -> 0x0849, blocks: (B:264:0x0766, B:266:0x076f, B:268:0x0775, B:273:0x0781, B:275:0x078a, B:277:0x0797, B:295:0x0826, B:280:0x079f, B:282:0x07b9, B:283:0x07bf, B:285:0x07d4, B:288:0x07f9, B:292:0x0819, B:294:0x0824, B:296:0x082a, B:297:0x0842), top: B:316:0x0766, outer: #5 }] */
    /* JADX WARN: Code duplicated, block: B:268:0x0775 A[Catch: all -> 0x0849, TryCatch #3 {all -> 0x0849, blocks: (B:264:0x0766, B:266:0x076f, B:268:0x0775, B:273:0x0781, B:275:0x078a, B:277:0x0797, B:295:0x0826, B:280:0x079f, B:282:0x07b9, B:283:0x07bf, B:285:0x07d4, B:288:0x07f9, B:292:0x0819, B:294:0x0824, B:296:0x082a, B:297:0x0842), top: B:316:0x0766, outer: #5 }] */
    /* JADX WARN: Code duplicated, block: B:269:0x077a  */
    /* JADX WARN: Code duplicated, block: B:271:0x077d  */
    /* JADX WARN: Code duplicated, block: B:272:0x0780  */
    /* JADX WARN: Code duplicated, block: B:275:0x078a A[Catch: all -> 0x0849, TryCatch #3 {all -> 0x0849, blocks: (B:264:0x0766, B:266:0x076f, B:268:0x0775, B:273:0x0781, B:275:0x078a, B:277:0x0797, B:295:0x0826, B:280:0x079f, B:282:0x07b9, B:283:0x07bf, B:285:0x07d4, B:288:0x07f9, B:292:0x0819, B:294:0x0824, B:296:0x082a, B:297:0x0842), top: B:316:0x0766, outer: #5 }] */
    /* JADX WARN: Code duplicated, block: B:277:0x0797 A[Catch: all -> 0x0849, TryCatch #3 {all -> 0x0849, blocks: (B:264:0x0766, B:266:0x076f, B:268:0x0775, B:273:0x0781, B:275:0x078a, B:277:0x0797, B:295:0x0826, B:280:0x079f, B:282:0x07b9, B:283:0x07bf, B:285:0x07d4, B:288:0x07f9, B:292:0x0819, B:294:0x0824, B:296:0x082a, B:297:0x0842), top: B:316:0x0766, outer: #5 }] */
    /* JADX WARN: Code duplicated, block: B:279:0x079d  */
    /* JADX WARN: Code duplicated, block: B:280:0x079f A[Catch: all -> 0x0849, TryCatch #3 {all -> 0x0849, blocks: (B:264:0x0766, B:266:0x076f, B:268:0x0775, B:273:0x0781, B:275:0x078a, B:277:0x0797, B:295:0x0826, B:280:0x079f, B:282:0x07b9, B:283:0x07bf, B:285:0x07d4, B:288:0x07f9, B:292:0x0819, B:294:0x0824, B:296:0x082a, B:297:0x0842), top: B:316:0x0766, outer: #5 }] */
    /* JADX WARN: Code duplicated, block: B:282:0x07b9 A[Catch: all -> 0x0849, TryCatch #3 {all -> 0x0849, blocks: (B:264:0x0766, B:266:0x076f, B:268:0x0775, B:273:0x0781, B:275:0x078a, B:277:0x0797, B:295:0x0826, B:280:0x079f, B:282:0x07b9, B:283:0x07bf, B:285:0x07d4, B:288:0x07f9, B:292:0x0819, B:294:0x0824, B:296:0x082a, B:297:0x0842), top: B:316:0x0766, outer: #5 }] */
    /* JADX WARN: Code duplicated, block: B:285:0x07d4 A[Catch: all -> 0x0849, TryCatch #3 {all -> 0x0849, blocks: (B:264:0x0766, B:266:0x076f, B:268:0x0775, B:273:0x0781, B:275:0x078a, B:277:0x0797, B:295:0x0826, B:280:0x079f, B:282:0x07b9, B:283:0x07bf, B:285:0x07d4, B:288:0x07f9, B:292:0x0819, B:294:0x0824, B:296:0x082a, B:297:0x0842), top: B:316:0x0766, outer: #5 }] */
    /* JADX WARN: Code duplicated, block: B:287:0x07f8  */
    /* JADX WARN: Code duplicated, block: B:290:0x0817  */
    /* JADX WARN: Code duplicated, block: B:291:0x0818  */
    /* JADX WARN: Code duplicated, block: B:294:0x0824 A[Catch: all -> 0x0849, TryCatch #3 {all -> 0x0849, blocks: (B:264:0x0766, B:266:0x076f, B:268:0x0775, B:273:0x0781, B:275:0x078a, B:277:0x0797, B:295:0x0826, B:280:0x079f, B:282:0x07b9, B:283:0x07bf, B:285:0x07d4, B:288:0x07f9, B:292:0x0819, B:294:0x0824, B:296:0x082a, B:297:0x0842), top: B:316:0x0766, outer: #5 }] */
    /* JADX WARN: Code duplicated, block: B:357:0x0826 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:358:0x0826 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:359:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:0x01a0  */
    /* JADX WARN: Instruction removed from duplicated block: B:262:0x0734, please report this as an issue */
    public static final void fetchExternalSubtitlesFromMediaMetadata(IframeVideoExtractor iframeVideoExtractor, String pageUrl, String html) {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        OkHttpClient okHttpClient;
        String strRemovePrefix;
        String str9;
        Response responseExecute;
        Response response;
        ResponseBody responseBodyBody;
        String strString;
        String str10;
        JSONArray jSONArray;
        int length;
        int i;
        int i2;
        JSONObject jSONObjectOptJSONObject;
        String strOptString;
        String strOptString2;
        String strOptString3;
        String str11;
        String strOptString4;
        String strReplace$default;
        String str12;
        String strComponent1;
        String strComponent2;
        OkHttpClient okHttpClient2;
        String str13;
        String str14;
        Throwable th;
        JSONArray jSONArrayOptJSONArray;
        JSONArray jSONArray2;
        int i3;
        String strOptString5;
        String first;
        String str15;
        String second;
        Pair<String, String> pairGuessLanguageFromUrl;
        Throwable th2;
        String strValueOf;
        String strValueOf2;
        String str16 = "VLSub 0.10.2";
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
        Intrinsics.checkNotNullParameter(html, "html");
        String str17 = pageUrl + " " + iframeVideoExtractor.getIframeUrl();
        MatchResult matchResultFind$default = Regex.find$default(new Regex("tmdb-tv-(\\d+)[^/]*[/](\\d+)[/](\\d+)", RegexOption.IGNORE_CASE), str17, 0, 2, null);
        MatchResult matchResultFind$default2 = Regex.find$default(new Regex("tmdb-tv-(\\d+)-(\\d+)-(\\d+)", RegexOption.IGNORE_CASE), str17, 0, 2, null);
        MatchResult matchResultFind$default3 = Regex.find$default(new Regex("(?:tmdb|tv)[=/](\\d+).*?(?:season|s)[=/](\\d+).*?(?:episode|e)[=/](\\d+)", RegexOption.IGNORE_CASE), str17, 0, 2, null);
        MatchResult matchResultFind$default4 = Regex.find$default(new Regex("(?:imdb-tv-)?(tt\\d+)[^/]*[/](\\d+)[/](\\d+)", RegexOption.IGNORE_CASE), str17, 0, 2, null);
        if (matchResultFind$default != null) {
            str2 = matchResultFind$default.getGroupValues().get(1);
            str3 = matchResultFind$default.getGroupValues().get(2);
            str = matchResultFind$default.getGroupValues().get(3);
        } else {
            if (matchResultFind$default2 != null) {
                String str18 = matchResultFind$default2.getGroupValues().get(1);
                str3 = matchResultFind$default2.getGroupValues().get(2);
                str4 = matchResultFind$default2.getGroupValues().get(3);
                str2 = str18;
            } else if (matchResultFind$default3 != null) {
                str2 = matchResultFind$default3.getGroupValues().get(1);
                String str19 = matchResultFind$default3.getGroupValues().get(2);
                str4 = matchResultFind$default3.getGroupValues().get(3);
                str3 = str19;
            } else {
                MatchResult matchResultFind$default5 = Regex.find$default(new Regex("tmdb-tv-(\\d+)", RegexOption.IGNORE_CASE), str17, 0, 2, null);
                if (matchResultFind$default5 != null) {
                    str2 = matchResultFind$default5.getGroupValues().get(1);
                } else {
                    MatchResult matchResultFind$default6 = Regex.find$default(new Regex("tmdb-movie-(\\d+)", RegexOption.IGNORE_CASE), str17, 0, 2, null);
                    if (matchResultFind$default6 == null) {
                        matchResultFind$default6 = Regex.find$default(new Regex("tmdbId[=/](\\d+)", RegexOption.IGNORE_CASE), str17, 0, 2, null);
                    }
                    if (matchResultFind$default6 != null) {
                        str2 = matchResultFind$default6.getGroupValues().get(1);
                    } else {
                        str = null;
                        str2 = null;
                        str3 = null;
                    }
                }
                str = null;
                str3 = null;
            }
            str = str4;
        }
        if (matchResultFind$default4 != null) {
            str5 = matchResultFind$default4.getGroupValues().get(1);
            if (str3 == null) {
                str3 = matchResultFind$default4.getGroupValues().get(2);
            }
            if (str == null) {
                str = matchResultFind$default4.getGroupValues().get(3);
            }
        } else {
            MatchResult matchResultFind$default7 = Regex.find$default(new Regex("imdb-(tt\\d+)", RegexOption.IGNORE_CASE), str17, 0, 2, null);
            if (matchResultFind$default7 == null) {
                matchResultFind$default7 = Regex.find$default(new Regex("(tt\\d{6,10})", RegexOption.IGNORE_CASE), str17, 0, 2, null);
            }
            str5 = matchResultFind$default7 != null ? matchResultFind$default7.getGroupValues().get(1) : null;
        }
        if (str2 == null) {
            String str20 = html;
            if (StringsKt.isBlank(str20)) {
                str6 = str5;
            } else {
                str6 = str5;
                MatchResult matchResultFind$default8 = Regex.find$default(new Regex("[\"']?tmdbId[\"']?\\s*[:=]\\s*[\"']?(\\d+)[\"']?", RegexOption.IGNORE_CASE), str20, 0, 2, null);
                if (matchResultFind$default8 == null) {
                    matchResultFind$default8 = Regex.find$default(new Regex("[\"']?tmdb_id[\"']?\\s*[:=]\\s*[\"']?(\\d+)[\"']?", RegexOption.IGNORE_CASE), str20, 0, 2, null);
                }
                if (matchResultFind$default8 != null) {
                    str2 = matchResultFind$default8.getGroupValues().get(1);
                }
            }
        } else {
            str6 = str5;
        }
        if (str6 == null) {
            String str21 = html;
            if (!StringsKt.isBlank(str21)) {
                MatchResult matchResultFind$default9 = Regex.find$default(new Regex("[\"']?imdbId[\"']?\\s*[:=]\\s*[\"']?(tt\\d+)[\"']?", RegexOption.IGNORE_CASE), str21, 0, 2, null);
                if (matchResultFind$default9 == null) {
                    matchResultFind$default9 = Regex.find$default(new Regex("[\"']?imdb_id[\"']?\\s*[:=]\\s*[\"']?(tt\\d+)[\"']?", RegexOption.IGNORE_CASE), str21, 0, 2, null);
                }
                if (matchResultFind$default9 != null) {
                    str6 = matchResultFind$default9.getGroupValues().get(1);
                }
            }
        }
        if (str3 == null || str == null) {
            str7 = null;
            str8 = null;
        } else {
            Integer intOrNull = StringsKt.toIntOrNull(str3);
            int iIntValue = intOrNull != null ? intOrNull.intValue() : 1;
            Integer intOrNull2 = StringsKt.toIntOrNull(str);
            int iIntValue2 = intOrNull2 != null ? intOrNull2.intValue() : 1;
            if ((1 > iIntValue || iIntValue >= 51 || 1 > iIntValue2 || iIntValue2 >= 101) && str2 != null) {
                Pair<Integer, Integer> pairResolveTmdbSeasonEpisode = resolveTmdbSeasonEpisode(str2, iIntValue, iIntValue2);
                strValueOf = String.valueOf(pairResolveTmdbSeasonEpisode.getFirst().intValue());
                strValueOf2 = String.valueOf(pairResolveTmdbSeasonEpisode.getSecond().intValue());
            } else {
                strValueOf = String.valueOf(iIntValue);
                strValueOf2 = String.valueOf(iIntValue2);
            }
            str8 = strValueOf;
            str7 = strValueOf2;
        }
        if (str2 == null && str6 == null) {
            return;
        }
        OkHttpClient httpClient = ConfiguredDataSourceFactory.INSTANCE.getHttpClient();
        String str22 = "";
        if (str6 == null && str2 != null) {
            try {
                Response responseExecute2 = httpClient.newCall(new Request.Builder().url("https://api.themoviedb.org/3/" + ((str8 == null || str7 == null) ? "movie" : "tv") + "/" + ((Object) str2) + "/external_ids").addHeader("Authorization", "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0OGNlODJmMWRlOTEyMzJmNTQyNjYwZTk5YTlkMTMzNiIsIm5iZiI6MTc1MjI1MDA4NS4xNjEsInN1YiI6IjY4NzEzNmU1MGEyZWE0Nzc4MzUxZjgyMCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.5hT42P6gCtY11pQRwofB4kVdSA-EuNUOXXFwOVYZk58").addHeader("Accept", "application/json").build()).execute();
                try {
                    Response response2 = responseExecute2;
                    if (response2.getIsSuccessful()) {
                        ResponseBody responseBodyBody2 = response2.body();
                        String strString2 = responseBodyBody2 != null ? responseBodyBody2.string() : null;
                        if (strString2 == null) {
                            strString2 = "";
                        }
                        if (!StringsKt.isBlank(strString2)) {
                            String strOptString6 = new JSONObject(strString2).optString("imdb_id");
                            Intrinsics.checkNotNull(strOptString6);
                            if (!StringsKt.isBlank(strOptString6) && !Intrinsics.areEqual(strOptString6, AbstractJsonLexerKt.NULL)) {
                                try {
                                    Log.d(TAG, "🎯 TMDB -> IMDb ID çözümlendi: " + ((Object) str2) + " -> " + ((Object) strOptString6));
                                    str6 = strOptString6;
                                } catch (Throwable th3) {
                                    th2 = th3;
                                    str6 = strOptString6;
                                    try {
                                        throw th2;
                                    } catch (Throwable th4) {
                                        CloseableKt.closeFinally(responseExecute2, th2);
                                        throw th4;
                                    }
                                }
                            }
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(responseExecute2, null);
                } catch (Throwable th5) {
                    th2 = th5;
                }
            } catch (Exception e) {
                Log.d(TAG, "TMDB external_ids sorgu hatası: " + e.getMessage());
            }
        }
        String str23 = str6;
        Log.d(TAG, "🔍 Medya kimliği tespit edildi: tmdbId=" + ((Object) str2) + ", imdbId=" + ((Object) str23) + ", s=" + str8 + ", e=" + str7 + ". Altyazı sağlayıcıları taranıyor...");
        List listListOf = CollectionsKt.listOf((Object[]) new String[]{"https://natsuki.maybeoneday.ch/celestial/subs", "https://natsuki.maybeoneday.ch/subs"});
        ArrayList arrayList = new ArrayList();
        if (str2 != null) {
            arrayList.add("tmdbId=" + ((Object) str2));
        }
        if (str23 != null) {
            arrayList.add("imdbId=" + ((Object) str23));
        }
        if (str8 != null && str7 != null) {
            arrayList.add("season=" + str8 + "&episode=" + str7);
        }
        boolean zIsEmpty = arrayList.isEmpty();
        String str24 = "https://zstream.mov/";
        String str25 = HttpHeaders.REFERER;
        if (!zIsEmpty) {
            Iterator it = listListOf.iterator();
            while (it.hasNext()) {
                Iterator it2 = it;
                String str26 = (String) it.next();
                String strJoinToString$default = CollectionsKt.joinToString$default(arrayList, "&", null, null, 0, null, null, 62, null);
                String str27 = str22;
                StringBuilder sb = new StringBuilder();
                sb.append(str26);
                String str28 = str16;
                sb.append("?");
                sb.append(strJoinToString$default);
                try {
                    Response responseExecute3 = httpClient.newCall(new Request.Builder().url(sb.toString()).addHeader("User-Agent", IframeVideoExtractorWebViewKt.effectiveIframeUserAgent(iframeVideoExtractor)).addHeader(str25, str24).build()).execute();
                    try {
                        Response response3 = responseExecute3;
                        if (response3.getIsSuccessful()) {
                            ResponseBody responseBodyBody3 = response3.body();
                            String strString3 = responseBodyBody3 != null ? responseBodyBody3.string() : null;
                            if (strString3 == null) {
                                strString3 = str27;
                            }
                            if (StringsKt.isBlank(strString3) || (jSONArrayOptJSONArray = new JSONObject(strString3).optJSONArray("subtitles")) == null || jSONArrayOptJSONArray.length() <= 0) {
                                okHttpClient2 = httpClient;
                                str13 = str25;
                                str14 = str24;
                            } else {
                                int length2 = jSONArrayOptJSONArray.length();
                                okHttpClient2 = httpClient;
                                str13 = str25;
                                int i4 = 0;
                                int i5 = 0;
                                while (i4 < length2) {
                                    int i6 = length2;
                                    try {
                                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i4);
                                        if (jSONObjectOptJSONObject2 == null) {
                                            jSONArray2 = jSONArrayOptJSONArray;
                                            i3 = i4;
                                            str14 = str24;
                                        } else {
                                            jSONArray2 = jSONArrayOptJSONArray;
                                            String strOptString7 = jSONObjectOptJSONObject2.optString(ImagesContract.URL);
                                            i3 = i4;
                                            String strOptString8 = jSONObjectOptJSONObject2.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                                            if (StringsKt.isBlank(strOptString8)) {
                                                try {
                                                    strOptString5 = jSONObjectOptJSONObject2.optString("langCode");
                                                } catch (Throwable th6) {
                                                    th = th6;
                                                    str14 = str24;
                                                    try {
                                                        throw th;
                                                    } catch (Throwable th7) {
                                                        CloseableKt.closeFinally(responseExecute3, th);
                                                        throw th7;
                                                    }
                                                }
                                            } else {
                                                strOptString5 = strOptString8;
                                            }
                                            str14 = str24;
                                            String str29 = strOptString5;
                                            String strOptString9 = jSONObjectOptJSONObject2.optString("langCode");
                                            String strOptString10 = jSONObjectOptJSONObject2.optString("fileName");
                                            Intrinsics.checkNotNull(strOptString7);
                                            if (!StringsKt.isBlank(strOptString7)) {
                                                Intrinsics.checkNotNull(strOptString9);
                                                if (StringsKt.isBlank(strOptString9)) {
                                                    Intrinsics.checkNotNull(str29);
                                                    if (StringsKt.isBlank(str29)) {
                                                        pairGuessLanguageFromUrl = guessLanguageFromUrl(iframeVideoExtractor, str29 + " " + strOptString10 + " " + strOptString7);
                                                    } else {
                                                        first = strOptString9;
                                                        if (StringsKt.isBlank(first)) {
                                                            Intrinsics.checkNotNull(str29);
                                                            first = guessLanguageFromUrl(iframeVideoExtractor, str29).getFirst();
                                                        }
                                                        str15 = first;
                                                        second = str29;
                                                        if (StringsKt.isBlank(second)) {
                                                            Intrinsics.checkNotNull(str15);
                                                            second = guessLanguageFromUrl(iframeVideoExtractor, str15).getSecond();
                                                        }
                                                        pairGuessLanguageFromUrl = TuplesKt.to(str15, second);
                                                    }
                                                } else {
                                                    first = strOptString9;
                                                    if (StringsKt.isBlank(first)) {
                                                        Intrinsics.checkNotNull(str29);
                                                        first = guessLanguageFromUrl(iframeVideoExtractor, str29).getFirst();
                                                    }
                                                    str15 = first;
                                                    second = str29;
                                                    if (StringsKt.isBlank(second)) {
                                                        Intrinsics.checkNotNull(str15);
                                                        second = guessLanguageFromUrl(iframeVideoExtractor, str15).getSecond();
                                                    }
                                                    pairGuessLanguageFromUrl = TuplesKt.to(str15, second);
                                                }
                                                String strComponent3 = pairGuessLanguageFromUrl.component1();
                                                String strComponent4 = pairGuessLanguageFromUrl.component2();
                                                Intrinsics.checkNotNull(strOptString10);
                                                if (StringsKt.isBlank(strOptString10)) {
                                                    strOptString10 = strComponent4;
                                                }
                                                Intrinsics.checkNotNull(strOptString10);
                                                Intrinsics.checkNotNull(strComponent3);
                                                if (addSubtitleIfNew(iframeVideoExtractor, strOptString7, strOptString10, strComponent3, "Natsuki altyazı")) {
                                                    i5++;
                                                }
                                            }
                                        }
                                        try {
                                            i4 = i3 + 1;
                                            length2 = i6;
                                            jSONArrayOptJSONArray = jSONArray2;
                                            str24 = str14;
                                        } catch (Throwable th8) {
                                            th = th8;
                                            th = th;
                                            throw th;
                                        }
                                    } catch (Throwable th9) {
                                        th = th9;
                                        str14 = str24;
                                        th = th;
                                        throw th;
                                    }
                                }
                                str14 = str24;
                                Log.d(TAG, "🌐 Natsuki (" + str26 + ")'den " + i5 + " altyazı eklendi");
                            }
                        } else {
                            okHttpClient2 = httpClient;
                            str13 = str25;
                            str14 = str24;
                        }
                        Unit unit2 = Unit.INSTANCE;
                        try {
                            CloseableKt.closeFinally(responseExecute3, null);
                        } catch (Exception e2) {
                            e = e2;
                            Log.d(TAG, "Natsuki (" + str26 + ") altyazı sorgusu hatası: " + e.getMessage());
                            it = it2;
                            str22 = str27;
                            str16 = str28;
                            httpClient = okHttpClient2;
                            str25 = str13;
                            str24 = str14;
                        }
                    } catch (Throwable th10) {
                        th = th10;
                        okHttpClient2 = httpClient;
                        str13 = str25;
                    }
                } catch (Exception e3) {
                    e = e3;
                    okHttpClient2 = httpClient;
                    str13 = str25;
                    str14 = str24;
                }
                it = it2;
                str22 = str27;
                str16 = str28;
                httpClient = okHttpClient2;
                str25 = str13;
                str24 = str14;
            }
        }
        String str30 = str16;
        OkHttpClient okHttpClient3 = httpClient;
        String str31 = str25;
        String str32 = str22;
        String str33 = str24;
        if (str2 != null) {
            try {
                okHttpClient = okHttpClient3;
                try {
                    Response responseExecute4 = okHttpClient.newCall(new Request.Builder().url((str8 != null && str7 != null) ? "https://sub.vdrk.site/v1/tv/" + ((Object) str2) + "/" + str8 + "/" + str7 : "https://sub.vdrk.site/v1/movie/" + ((Object) str2)).addHeader("User-Agent", IframeVideoExtractorWebViewKt.effectiveIframeUserAgent(iframeVideoExtractor)).addHeader(str31, str33).build()).execute();
                    try {
                        Response response4 = responseExecute4;
                        if (response4.getIsSuccessful()) {
                            ResponseBody responseBodyBody4 = response4.body();
                            String strString4 = responseBodyBody4 != null ? responseBodyBody4.string() : null;
                            if (strString4 == null) {
                                strString4 = str32;
                            }
                            if (!StringsKt.isBlank(strString4)) {
                                JSONArray jSONArray3 = new JSONArray(strString4);
                                int length3 = jSONArray3.length();
                                int i7 = 0;
                                for (int i8 = 0; i8 < length3; i8++) {
                                    JSONObject jSONObjectOptJSONObject3 = jSONArray3.optJSONObject(i8);
                                    if (jSONObjectOptJSONObject3 != null) {
                                        String strOptString11 = jSONObjectOptJSONObject3.optString("file");
                                        String strOptString12 = jSONObjectOptJSONObject3.optString(Constants.ScionAnalytics.PARAM_LABEL);
                                        Intrinsics.checkNotNull(strOptString11);
                                        if (!StringsKt.isBlank(strOptString11)) {
                                            Pair pairGuessSubtitleLanguage$default = guessSubtitleLanguage$default(strOptString11, strOptString12, null, 4, null);
                                            String str34 = (String) pairGuessSubtitleLanguage$default.component1();
                                            String str35 = (String) pairGuessSubtitleLanguage$default.component2();
                                            Intrinsics.checkNotNull(strOptString12);
                                            if (StringsKt.isBlank(strOptString12) || isGenericSubtitleLabel(strOptString12)) {
                                                strOptString12 = str35;
                                            }
                                            Intrinsics.checkNotNull(strOptString12);
                                            if (addSubtitleIfNew(iframeVideoExtractor, strOptString11, strOptString12, str34, "VDRK altyazı")) {
                                                i7++;
                                            }
                                        }
                                    }
                                }
                                Log.d(TAG, "🌐 VDRK'dan " + i7 + " altyazı eklendi");
                            }
                        }
                        Unit unit3 = Unit.INSTANCE;
                        CloseableKt.closeFinally(responseExecute4, null);
                    } catch (Throwable th11) {
                        try {
                            throw th11;
                        } catch (Throwable th12) {
                            CloseableKt.closeFinally(responseExecute4, th11);
                            throw th12;
                        }
                    }
                } catch (Exception e4) {
                    e = e4;
                    Log.d(TAG, "VDRK altyazı sorgusu hatası: " + e.getMessage());
                    if (str23 != null) {
                        strRemovePrefix = StringsKt.removePrefix(str23, (CharSequence) "tt");
                        if (str8 == null) {
                            str9 = "https://rest.opensubtitles.org/search/imdbid-" + strRemovePrefix;
                        } else {
                            str9 = "https://rest.opensubtitles.org/search/imdbid-" + strRemovePrefix;
                        }
                        try {
                            responseExecute = okHttpClient.newCall(new Request.Builder().url(str9).addHeader("User-Agent", str30).addHeader("X-User-Agent", str30).build()).execute();
                            try {
                                response = responseExecute;
                                if (response.getIsSuccessful()) {
                                    responseBodyBody = response.body();
                                    if (responseBodyBody != null) {
                                        strString = responseBodyBody.string();
                                    } else {
                                        strString = null;
                                    }
                                    if (strString == null) {
                                        str10 = str32;
                                    } else {
                                        str10 = strString;
                                    }
                                    if (!StringsKt.isBlank(str10)) {
                                        jSONArray = new JSONArray(str10);
                                        length = jSONArray.length();
                                        i = 0;
                                        for (i2 = 0; i2 < length; i2++) {
                                            jSONObjectOptJSONObject = jSONArray.optJSONObject(i2);
                                            if (jSONObjectOptJSONObject == null) {
                                                strOptString = jSONObjectOptJSONObject.optString("SubDownloadLink");
                                                strOptString2 = jSONObjectOptJSONObject.optString("LanguageName");
                                                strOptString3 = jSONObjectOptJSONObject.optString("ISO639");
                                                if (StringsKt.isBlank(strOptString3)) {
                                                    strOptString3 = jSONObjectOptJSONObject.optString("SubLanguageID");
                                                }
                                                str11 = strOptString3;
                                                strOptString4 = jSONObjectOptJSONObject.optString("SubFileName");
                                                Intrinsics.checkNotNull(strOptString);
                                                if (!StringsKt.isBlank(strOptString)) {
                                                    strReplace$default = StringsKt.replace$default(StringsKt.replace$default(strOptString, ".gz", "", false, 4, (Object) null), "download/", "download/subencoding-utf8/", false, 4, (Object) null);
                                                    str12 = strOptString2;
                                                    if (StringsKt.isBlank(str12)) {
                                                        str12 = strOptString4;
                                                    }
                                                    Pair<String, String> pairGuessSubtitleLanguage = guessSubtitleLanguage(strReplace$default, str12, str11);
                                                    strComponent1 = pairGuessSubtitleLanguage.component1();
                                                    strComponent2 = pairGuessSubtitleLanguage.component2();
                                                    Intrinsics.checkNotNull(strOptString4);
                                                    if (!StringsKt.isBlank(strOptString4)) {
                                                        strOptString4 = strComponent2;
                                                    }
                                                    Intrinsics.checkNotNull(strOptString4);
                                                    if (addSubtitleIfNew(iframeVideoExtractor, strReplace$default, strOptString4, strComponent1, "OpenSubtitles altyazı")) {
                                                        i++;
                                                    }
                                                }
                                            }
                                        }
                                        Log.d(TAG, "🌐 OpenSubtitles'dan " + i + " altyazı eklendi");
                                    }
                                }
                                Unit unit4 = Unit.INSTANCE;
                                CloseableKt.closeFinally(responseExecute, null);
                            } catch (Throwable th13) {
                                try {
                                    throw th13;
                                } catch (Throwable th14) {
                                    CloseableKt.closeFinally(responseExecute, th13);
                                    throw th14;
                                }
                            }
                        } catch (Exception e5) {
                            Log.d(TAG, "OpenSubtitles altyazı sorgusu hatası: " + e5.getMessage());
                            return;
                        }
                    }
                }
            } catch (Exception e6) {
                e = e6;
                okHttpClient = okHttpClient3;
            }
        } else {
            okHttpClient = okHttpClient3;
        }
        if (str23 != null) {
            strRemovePrefix = StringsKt.removePrefix(str23, (CharSequence) "tt");
            if (str8 == null && str7 != null) {
                str9 = "https://rest.opensubtitles.org/search/episode-" + str7 + "/imdbid-" + strRemovePrefix + "/season-" + str8;
            } else {
                str9 = "https://rest.opensubtitles.org/search/imdbid-" + strRemovePrefix;
            }
            responseExecute = okHttpClient.newCall(new Request.Builder().url(str9).addHeader("User-Agent", str30).addHeader("X-User-Agent", str30).build()).execute();
            response = responseExecute;
            if (response.getIsSuccessful()) {
                responseBodyBody = response.body();
                if (responseBodyBody != null) {
                    strString = responseBodyBody.string();
                } else {
                    strString = null;
                }
                if (strString == null) {
                    str10 = str32;
                } else {
                    str10 = strString;
                }
                if (!StringsKt.isBlank(str10)) {
                    jSONArray = new JSONArray(str10);
                    length = jSONArray.length();
                    i = 0;
                    while (i2 < length) {
                        jSONObjectOptJSONObject = jSONArray.optJSONObject(i2);
                        if (jSONObjectOptJSONObject == null) {
                            strOptString = jSONObjectOptJSONObject.optString("SubDownloadLink");
                            strOptString2 = jSONObjectOptJSONObject.optString("LanguageName");
                            strOptString3 = jSONObjectOptJSONObject.optString("ISO639");
                            if (StringsKt.isBlank(strOptString3)) {
                                strOptString3 = jSONObjectOptJSONObject.optString("SubLanguageID");
                            }
                            str11 = strOptString3;
                            strOptString4 = jSONObjectOptJSONObject.optString("SubFileName");
                            Intrinsics.checkNotNull(strOptString);
                            if (!StringsKt.isBlank(strOptString)) {
                                strReplace$default = StringsKt.replace$default(StringsKt.replace$default(strOptString, ".gz", "", false, 4, (Object) null), "download/", "download/subencoding-utf8/", false, 4, (Object) null);
                                str12 = strOptString2;
                                if (StringsKt.isBlank(str12)) {
                                    str12 = strOptString4;
                                }
                                Pair<String, String> pairGuessSubtitleLanguage2 = guessSubtitleLanguage(strReplace$default, str12, str11);
                                strComponent1 = pairGuessSubtitleLanguage2.component1();
                                strComponent2 = pairGuessSubtitleLanguage2.component2();
                                Intrinsics.checkNotNull(strOptString4);
                                if (!StringsKt.isBlank(strOptString4)) {
                                    strOptString4 = strComponent2;
                                }
                                Intrinsics.checkNotNull(strOptString4);
                                if (addSubtitleIfNew(iframeVideoExtractor, strReplace$default, strOptString4, strComponent1, "OpenSubtitles altyazı")) {
                                    i++;
                                }
                            }
                        }
                    }
                    Log.d(TAG, "🌐 OpenSubtitles'dan " + i + " altyazı eklendi");
                }
            }
            Unit unit5 = Unit.INSTANCE;
            CloseableKt.closeFinally(responseExecute, null);
        }
    }

    public static final int parseSubtitleHintsFromHtml(IframeVideoExtractor iframeVideoExtractor, String html, String baseUrl, String source) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(html, "html");
        Intrinsics.checkNotNullParameter(baseUrl, "baseUrl");
        Intrinsics.checkNotNullParameter(source, "source");
        int playerJsSubtitleList = 0;
        Iterator it = Regex.findAll$default(new Regex("[\"']subtitle[\"']\\s*:\\s*[\"']([^\"']+)[\"']"), html, 0, 2, null).iterator();
        while (it.hasNext()) {
            playerJsSubtitleList += parsePlayerJsSubtitleList(iframeVideoExtractor, ((MatchResult) it.next()).getGroupValues().get(1), baseUrl, source);
        }
        return playerJsSubtitleList;
    }

    public static final int parsePlayerJsSubtitleList(IframeVideoExtractor iframeVideoExtractor, String subtitleConfig, String baseUrl, String source) {
        List<String> groupValues;
        String str;
        String string;
        List<String> groupValues2;
        String str2;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(subtitleConfig, "subtitleConfig");
        Intrinsics.checkNotNullParameter(baseUrl, "baseUrl");
        Intrinsics.checkNotNullParameter(source, "source");
        Iterator it = StringsKt.split$default((CharSequence) subtitleConfig, new String[]{","}, false, 0, 6, (Object) null).iterator();
        int i = 0;
        while (it.hasNext()) {
            String string2 = StringsKt.trim((CharSequence) it.next()).toString();
            String str3 = string2;
            if (!StringsKt.isBlank(str3)) {
                MatchResult matchResultFind$default = Regex.find$default(new Regex("^\\s*\\[([^\\]]+)]\\s*(.+)$"), str3, 0, 2, null);
                String string3 = (matchResultFind$default == null || (groupValues2 = matchResultFind$default.getGroupValues()) == null || (str2 = (String) CollectionsKt.getOrNull(groupValues2, 1)) == null) ? null : StringsKt.trim((CharSequence) str2).toString();
                if (string3 == null) {
                    string3 = "";
                }
                if (matchResultFind$default != null && (groupValues = matchResultFind$default.getGroupValues()) != null && (str = (String) CollectionsKt.getOrNull(groupValues, 2)) != null && (string = StringsKt.trim((CharSequence) str).toString()) != null) {
                    string2 = string;
                }
                String str4 = string2;
                if (StringsKt.contains((CharSequence) str4, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true) || StringsKt.contains((CharSequence) str4, (CharSequence) ".srt", true)) {
                    String strNormalizeCandidateUrlAgainst = normalizeCandidateUrlAgainst(iframeVideoExtractor, string2, baseUrl);
                    if (!StringsKt.isBlank(strNormalizeCandidateUrlAgainst)) {
                        Pair pairGuessSubtitleLanguage$default = guessSubtitleLanguage$default(strNormalizeCandidateUrlAgainst, string3, null, 4, null);
                        String str5 = (String) pairGuessSubtitleLanguage$default.component1();
                        String str6 = (String) pairGuessSubtitleLanguage$default.component2();
                        if (StringsKt.isBlank(string3) || isGenericSubtitleLabel(string3)) {
                            string3 = str6;
                        }
                        if (addSubtitleIfNew(iframeVideoExtractor, strNormalizeCandidateUrlAgainst, string3, str5, "PlayerJS altyazı (" + source + ")")) {
                            i++;
                            Log.d(TAG, "📝 PlayerJS altyazı (" + source + "): " + strNormalizeCandidateUrlAgainst + " (" + string3 + " / " + str5 + ")");
                        }
                    }
                }
            }
        }
        return i;
    }

    public static /* synthetic */ void scheduleResultDelivery$default(IframeVideoExtractor iframeVideoExtractor, long j, String str, boolean z, int i, Object obj) {
        if ((i & 4) != 0) {
            z = false;
        }
        scheduleResultDelivery(iframeVideoExtractor, j, str, z);
    }

    public static final void scheduleResultDelivery(final IframeVideoExtractor iframeVideoExtractor, long j, String reason, boolean z) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(reason, "reason");
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        if (z) {
            Runnable pendingDeliveryRunnable = iframeVideoExtractor.getPendingDeliveryRunnable();
            if (pendingDeliveryRunnable != null) {
                iframeVideoExtractor.getMainHandler().removeCallbacks(pendingDeliveryRunnable);
            }
            iframeVideoExtractor.setPendingDeliveryRunnable$app_release(null);
        } else if (iframeVideoExtractor.getPendingDeliveryRunnable() != null) {
            return;
        }
        Log.d(TAG, "⏱️ Sonuç teslimi planlandı (" + j + "ms) [" + reason + "]");
        iframeVideoExtractor.setPendingDeliveryRunnable$app_release(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractorNavigationKt.scheduleResultDelivery$lambda$1(iframeVideoExtractor);
            }
        });
        if (j <= 0) {
            Handler mainHandler = iframeVideoExtractor.getMainHandler();
            Runnable pendingDeliveryRunnable2 = iframeVideoExtractor.getPendingDeliveryRunnable();
            Intrinsics.checkNotNull(pendingDeliveryRunnable2);
            mainHandler.post(pendingDeliveryRunnable2);
            return;
        }
        Handler mainHandler2 = iframeVideoExtractor.getMainHandler();
        Runnable pendingDeliveryRunnable3 = iframeVideoExtractor.getPendingDeliveryRunnable();
        Intrinsics.checkNotNull(pendingDeliveryRunnable3);
        mainHandler2.postDelayed(pendingDeliveryRunnable3, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void scheduleResultDelivery$lambda$1(IframeVideoExtractor iframeVideoExtractor) {
        iframeVideoExtractor.setPendingDeliveryRunnable$app_release(null);
        IframeVideoExtractorResultKt.deliverBestResult(iframeVideoExtractor);
    }

    public static final boolean isGenericSubtitleLabel(String str) {
        if (str == null) {
            str = "";
        }
        String strNormalizeLanguageSearchText = normalizeLanguageSearchText(StringsKt.trim((CharSequence) str).toString());
        return StringsKt.isBlank(strNormalizeLanguageSearchText) || Intrinsics.areEqual(strNormalizeLanguageSearchText, EnvironmentCompat.MEDIA_UNKNOWN) || Intrinsics.areEqual(strNormalizeLanguageSearchText, "bilinmeyen") || Intrinsics.areEqual(strNormalizeLanguageSearchText, "altyazi") || Intrinsics.areEqual(strNormalizeLanguageSearchText, MediaTrack.ROLE_SUBTITLE) || Intrinsics.areEqual(strNormalizeLanguageSearchText, "subtitles") || Intrinsics.areEqual(strNormalizeLanguageSearchText, "track") || Intrinsics.areEqual(strNormalizeLanguageSearchText, "cc") || Intrinsics.areEqual(strNormalizeLanguageSearchText, "closed caption") || Intrinsics.areEqual(strNormalizeLanguageSearchText, "default") || Intrinsics.areEqual(strNormalizeLanguageSearchText, "auto") || Intrinsics.areEqual(strNormalizeLanguageSearchText, "sub") || Intrinsics.areEqual(strNormalizeLanguageSearchText, AbstractJsonLexerKt.NULL);
    }

    public static final Pair<String, String> guessLanguageFromUrl(String url) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        String strSubstringAfter$default;
        String path;
        String query;
        Intrinsics.checkNotNullParameter(url, "url");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(Uri.decode(url));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = url;
        }
        String str = (String) objM11376constructorimpl;
        try {
            Result.Companion companion3 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(Uri.parse(str));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
            objM11376constructorimpl2 = null;
        }
        Uri uri = (Uri) objM11376constructorimpl2;
        String str2 = "";
        if (uri != null && (((path = uri.getPath()) != null && !StringsKt.isBlank(path)) || ((query = uri.getQuery()) != null && !StringsKt.isBlank(query)))) {
            String path2 = uri.getPath();
            if (path2 == null) {
                path2 = "";
            }
            String query2 = uri.getQuery();
            if (query2 == null) {
                query2 = "";
            }
            strSubstringAfter$default = path2 + " " + query2;
        } else {
            Intrinsics.checkNotNull(str);
            strSubstringAfter$default = StringsKt.substringAfter$default(StringsKt.substringAfter$default(str, "://", (String) null, 2, (Object) null), "/", (String) null, 2, (Object) null);
        }
        String strNormalizeLanguageSearchText = normalizeLanguageSearchText(strSubstringAfter$default);
        List<String> listSplit = new Regex("[?&#]+").split(strNormalizeLanguageSearchText, 0);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listSplit) {
            if (StringsKt.contains$default((CharSequence) obj, (CharSequence) "=", false, 2, (Object) null)) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            List listSplit$default = StringsKt.split$default((CharSequence) it.next(), new String[]{"="}, false, 2, 2, (Object) null);
            if (listSplit$default.size() == 2) {
                String string = StringsKt.trim((CharSequence) listSplit$default.get(0)).toString();
                String string2 = StringsKt.trim((CharSequence) listSplit$default.get(1)).toString();
                if (CollectionsKt.listOf((Object[]) new String[]{"lang", TranslationsController.RuntimeTranslation.LANGUAGE, "srclang", "sub", MediaTrack.ROLE_SUBTITLE}).contains(string)) {
                    Pair<String, String> pair = IframeVideoExtractorConstantsKt.getLANG_CODE_TO_INFO().get(string2);
                    if (pair != null) {
                        return pair;
                    }
                    for (Map.Entry<String, Pair<String, String>> entry : IframeVideoExtractorConstantsKt.getLANG_NAME_MAP().entrySet()) {
                        String key = entry.getKey();
                        Pair<String, String> value = entry.getValue();
                        if (Intrinsics.areEqual(string2, key) || StringsKt.startsWith$default(string2, key, false, 2, (Object) null)) {
                            return value;
                        }
                    }
                } else {
                    continue;
                }
            }
        }
        List<String> listSplit2 = new Regex("[\\s._\\-/?&=|+\\[\\](),]+").split(strNormalizeLanguageSearchText, 0);
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : listSplit2) {
            if (!StringsKt.isBlank((String) obj2)) {
                arrayList2.add(obj2);
            }
        }
        ArrayList arrayList3 = arrayList2;
        ArrayList arrayList4 = arrayList3;
        if (!(arrayList4 instanceof Collection) || !arrayList4.isEmpty()) {
            Iterator it2 = arrayList4.iterator();
            while (it2.hasNext()) {
                if (Intrinsics.areEqual((String) it2.next(), "forced")) {
                    str2 = " Forced";
                    break;
                }
            }
        }
        for (String str3 : CollectionsKt.asReversed(arrayList3)) {
            if (!CollectionsKt.listOf((Object[]) new String[]{"vtt", "srt", "ass", "sub", "subs", MediaTrack.ROLE_SUBTITLE, "subtitles", "forced", "default", "auto", "track", "cc", TranslationsController.RuntimeTranslation.DOWNLOAD, "media", "movie", "tv", "api", "php", "json"}).contains(str3)) {
                Pair<String, String> pair2 = IframeVideoExtractorConstantsKt.getLANG_CODE_TO_INFO().get(str3);
                if (pair2 != null) {
                    String str4 = ((Object) pair2.getSecond()) + str2;
                    Log.d(TAG, "🌍 Dil algılandı (token ISO code): " + str3 + " → " + str4);
                    return new Pair<>(pair2.getFirst(), str4);
                }
                for (Map.Entry<String, Pair<String, String>> entry2 : IframeVideoExtractorConstantsKt.getLANG_NAME_MAP().entrySet()) {
                    String key2 = entry2.getKey();
                    Pair<String, String> value2 = entry2.getValue();
                    if (Intrinsics.areEqual(str3, key2) || (StringsKt.startsWith$default(str3, key2, false, 2, (Object) null) && str3.length() <= key2.length() + 3)) {
                        String str5 = ((Object) value2.getSecond()) + str2;
                        Log.d(TAG, "🌍 Dil algılandı (token name): " + str3 + " → " + str5);
                        return new Pair<>(value2.getFirst(), str5);
                    }
                }
            }
        }
        Log.d(TAG, "🌍 Dil algılanamadı, 'Bilinmeyen' olarak işaretleniyor: " + url);
        return new Pair<>("und", "Bilinmeyen");
    }

    public static final Pair<String, String> guessLanguageFromUrl(IframeVideoExtractor iframeVideoExtractor, String url) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        return guessLanguageFromUrl(url);
    }

    public static final String unescapeUnicode(String text) {
        Intrinsics.checkNotNullParameter(text, "text");
        String str = text;
        return !StringsKt.contains$default((CharSequence) str, (CharSequence) "\\u", false, 2, (Object) null) ? text : new Regex("\\\\u([0-9a-fA-F]{4})").replace(str, new Function1() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return IframeVideoExtractorNavigationKt.unescapeUnicode$lambda$0((MatchResult) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence unescapeUnicode$lambda$0(MatchResult m) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(m, "m");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(String.valueOf((char) Integer.parseInt(m.getGroupValues().get(1), CharsKt.checkRadix(16))));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        String value = m.getValue();
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = value;
        }
        return (CharSequence) objM11376constructorimpl;
    }

    public static /* synthetic */ Pair guessSubtitleLanguage$default(String str, String str2, String str3, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        if ((i & 4) != 0) {
            str3 = null;
        }
        return guessSubtitleLanguage(str, str2, str3);
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0079  */
    public static final Pair<String, String> guessSubtitleLanguage(String url, String str, String str2) {
        String lowerCase;
        Pair<String, String> pair;
        String string;
        Intrinsics.checkNotNullParameter(url, "url");
        String second = null;
        String strUnescapeUnicode = str != null ? unescapeUnicode(StringsKt.trim((CharSequence) str).toString()) : null;
        if (str2 == null || (string = StringsKt.trim((CharSequence) str2).toString()) == null) {
            lowerCase = null;
        } else {
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            lowerCase = string.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        if (!StringsKt.isBlank(lowerCase) && !Intrinsics.areEqual(lowerCase, "und") && !Intrinsics.areEqual(lowerCase, AbstractJsonLexerKt.NULL) && (pair = IframeVideoExtractorConstantsKt.getLANG_CODE_TO_INFO().get(lowerCase)) != null) {
            if (strUnescapeUnicode == null) {
                second = pair.getSecond();
            } else {
                if (!StringsKt.isBlank(strUnescapeUnicode) && !isGenericSubtitleLabel(strUnescapeUnicode)) {
                    second = strUnescapeUnicode;
                }
                if (second == null) {
                    second = pair.getSecond();
                }
            }
            return new Pair<>(pair.getFirst(), second);
        }
        if (strUnescapeUnicode == null) {
            strUnescapeUnicode = "";
        }
        String str3 = strUnescapeUnicode;
        if (!StringsKt.isBlank(str3) && !isGenericSubtitleLabel(strUnescapeUnicode)) {
            Locale ROOT2 = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
            String lowerCase2 = strUnescapeUnicode.toLowerCase(ROOT2);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            Pair<String, String> pair2 = IframeVideoExtractorConstantsKt.getLANG_CODE_TO_INFO().get(lowerCase2);
            if (pair2 != null) {
                return new Pair<>(pair2.getFirst(), strUnescapeUnicode);
            }
            String strNormalizeLanguageSearchText = normalizeLanguageSearchText(strUnescapeUnicode);
            for (Map.Entry<String, Pair<String, String>> entry : IframeVideoExtractorConstantsKt.getLANG_NAME_MAP().entrySet()) {
                String key = entry.getKey();
                Pair<String, String> value = entry.getValue();
                if (StringsKt.contains$default((CharSequence) strNormalizeLanguageSearchText, (CharSequence) key, false, 2, (Object) null)) {
                    return new Pair<>(value.getFirst(), strUnescapeUnicode);
                }
            }
        }
        Pair<String, String> pairGuessLanguageFromUrl = guessLanguageFromUrl(url);
        if (!StringsKt.isBlank(str3) && !isGenericSubtitleLabel(strUnescapeUnicode)) {
            second = strUnescapeUnicode;
        }
        if (second == null) {
            second = pairGuessLanguageFromUrl.getSecond();
        }
        return new Pair<>(pairGuessLanguageFromUrl.getFirst(), second);
    }

    public static final String normalizeLanguageSearchText(String text) {
        Intrinsics.checkNotNullParameter(text, "text");
        String strNormalize = Normalizer.normalize(text, Normalizer.Form.NFD);
        Intrinsics.checkNotNull(strNormalize);
        String strReplace = new Regex("\\p{Mn}+").replace(strNormalize, "");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = strReplace.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(lowerCase, (char) 305, 'i', false, 4, (Object) null), (char) 287, 'g', false, 4, (Object) null), (char) 252, AbstractJsonLexerKt.UNICODE_ESC, false, 4, (Object) null), (char) 351, 's', false, 4, (Object) null), (char) 246, 'o', false, 4, (Object) null), (char) 231, 'c', false, 4, (Object) null);
    }

    public static final boolean isMediaSegmentUrl(String lowerUrl) {
        Intrinsics.checkNotNullParameter(lowerUrl, "lowerUrl");
        String strSubstringBefore$default = StringsKt.substringBefore$default(StringsKt.substringBefore$default(lowerUrl, '?', (String) null, 2, (Object) null), '#', (String) null, 2, (Object) null);
        String strSubstringAfterLast$default = StringsKt.substringAfterLast$default(strSubstringBefore$default, '/', (String) null, 2, (Object) null);
        if (!StringsKt.endsWith$default(strSubstringBefore$default, ".ts", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".m4s", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".key", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".jpg", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".jpeg", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".png", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".webp", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".gif", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".srt", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".css", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".svg", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".ico", false, 2, (Object) null)) {
            String str = lowerUrl;
            if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/seg-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/chunk-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/fragment", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/seg.ts", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/file/seg.ts", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/sq/", false, 2, (Object) null) || ((StringsKt.contains$default((CharSequence) str, (CharSequence) "itag=", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str, (CharSequence) "googlevideo.com", false, 2, (Object) null)) || new Regex(".*\\.ts(\\?.*)?$").matches(str))) {
                return true;
            }
            String str2 = strSubstringAfterLast$default;
            if (new Regex("\\d{3,}\\.(txt|ts|m4s|mp4|bin|key|jpg)$", RegexOption.IGNORE_CASE).matches(str2) || new Regex("(?:seg|segment|chunk|frag|slice|part|image)[-_]?\\d+.*", RegexOption.IGNORE_CASE).matches(str2)) {
                return true;
            }
            if ((!StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_v", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_a", false, 2, (Object) null)) || (!StringsKt.endsWith$default(strSubstringAfterLast$default, ".txt", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringAfterLast$default, ".ts", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringAfterLast$default, ".m4s", false, 2, (Object) null))) {
                return false;
            }
        }
        return true;
    }

    public static final int calculatePriority(IframeVideoExtractor iframeVideoExtractor, String url, String matchedPattern) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(matchedPattern, "matchedPattern");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = url.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if ((StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_v", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_a", false, 2, (Object) null)) || StringsKt.contains$default((CharSequence) str, (CharSequence) "m.php?v=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "master.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "index.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "index.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "playlist.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "playlist.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "manifest.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/txt/master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/mh/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/mm/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/m2/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/m6/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "imgscdn", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "m3u8-proxy", false, 2, (Object) null) || Intrinsics.areEqual(matchedPattern, "manifest_stream")) {
            return 1;
        }
        if (StringsKt.endsWith$default(lowerCase, ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8?", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/m3u8", false, 2, (Object) null)) {
            return 2;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/hls/", false, 2, (Object) null) && (StringsKt.endsWith$default(lowerCase, ".txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".txt?", false, 2, (Object) null))) {
            return 2;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) ".mpd", false, 2, (Object) null)) {
            return 3;
        }
        if ((StringsKt.contains$default((CharSequence) str, (CharSequence) ".mp4", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "thumb", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "poster", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "preview", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "trailer", false, 2, (Object) null)) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".mkv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".webm", false, 2, (Object) null)) {
            return 4;
        }
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "/hls/", false, 2, (Object) null) ? 5 : 10;
    }

    public static final List<String> extractNestedVideoUrls(IframeVideoExtractor iframeVideoExtractor, String url) {
        List listSplit$default;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        try {
            Uri uri = Uri.parse(url);
            Iterator it = CollectionsKt.listOf((Object[]) new String[]{ImagesContract.URL, "src", "file", "stream", "playlist", "manifest", "video", DownloadRequest.TYPE_HLS, "mpd", TypedValues.AttributesType.S_TARGET, "redirect", "redirect_url", "playbackUrl"}).iterator();
            while (it.hasNext()) {
                extractNestedVideoUrls$maybeAddCandidate(linkedHashSet, uri.getQueryParameter((String) it.next()));
            }
            String query = uri.getQuery();
            if (query != null && (listSplit$default = StringsKt.split$default((CharSequence) query, new String[]{"&"}, false, 0, 6, (Object) null)) != null) {
                Iterator it2 = listSplit$default.iterator();
                while (it2.hasNext()) {
                    extractNestedVideoUrls$maybeAddCandidate(linkedHashSet, StringsKt.substringAfter((String) it2.next(), "=", ""));
                }
            }
        } catch (Exception unused) {
        }
        String str = url;
        Iterator it3 = Regex.findAll$default(new Regex("https?://[^\\s\"'<>]+", RegexOption.IGNORE_CASE), str, 0, 2, null).iterator();
        while (it3.hasNext()) {
            extractNestedVideoUrls$maybeAddCandidate(linkedHashSet, ((MatchResult) it3.next()).getValue());
        }
        Iterator it4 = Regex.findAll$default(new Regex("https?%3A%2F%2F[^&\"'<>]+", RegexOption.IGNORE_CASE), str, 0, 2, null).iterator();
        while (it4.hasNext()) {
            extractNestedVideoUrls$maybeAddCandidate(linkedHashSet, ((MatchResult) it4.next()).getValue());
        }
        return CollectionsKt.toList(linkedHashSet);
    }

    private static final void extractNestedVideoUrls$maybeAddCandidate(LinkedHashSet<String> linkedHashSet, String str) {
        String strDecode;
        String str2 = str;
        if (str2 == null || StringsKt.isBlank(str2)) {
            return;
        }
        String strRemoveSurrounding = StringsKt.removeSurrounding(StringsKt.removeSurrounding(StringsKt.trim((CharSequence) str2).toString(), (CharSequence) "\""), (CharSequence) "'");
        for (int i = 0; i < 3; i++) {
            try {
                strDecode = Uri.decode(strRemoveSurrounding);
            } catch (Exception unused) {
                strDecode = strRemoveSurrounding;
            }
            if (!Intrinsics.areEqual(strDecode, strRemoveSurrounding)) {
                Intrinsics.checkNotNull(strDecode);
                strRemoveSurrounding = strDecode;
            }
        }
        if (StringsKt.startsWith(strRemoveSurrounding, ProxyConfig.MATCH_HTTP, true)) {
            String lowerCase = strRemoveSurrounding.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            List<String> video_patterns = IframeVideoExtractorConstantsKt.getVIDEO_PATTERNS();
            if ((video_patterns instanceof Collection) && video_patterns.isEmpty()) {
                return;
            }
            for (String str3 : video_patterns) {
                if (!StringsKt.contains$default((CharSequence) str3, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) ".srt", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) str3, false, 2, (Object) null)) {
                    linkedHashSet.add(strRemoveSurrounding);
                    return;
                }
            }
        }
    }

    public static final void maybeQueueFollowUpPage(IframeVideoExtractor iframeVideoExtractor, String url, String source, Map<String, String> headers) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(source, "source");
        Intrinsics.checkNotNullParameter(headers, "headers");
        String strNormalizeCandidateUrl = normalizeCandidateUrl(iframeVideoExtractor, url);
        if (StringsKt.isBlank(strNormalizeCandidateUrl)) {
            return;
        }
        String lowerCase = strNormalizeCandidateUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (isPotentialFollowUpPage(iframeVideoExtractor, lowerCase, source)) {
            CopyOnWriteArrayList<String> blockedFollowUpUrls$app_release = iframeVideoExtractor.getBlockedFollowUpUrls$app_release();
            if (!(blockedFollowUpUrls$app_release instanceof Collection) || !blockedFollowUpUrls$app_release.isEmpty()) {
                Iterator<T> it = blockedFollowUpUrls$app_release.iterator();
                while (it.hasNext()) {
                    if (StringsKt.equals((String) it.next(), strNormalizeCandidateUrl, true)) {
                        return;
                    }
                }
            }
            CopyOnWriteArrayList<String> visitedPageUrls$app_release = iframeVideoExtractor.getVisitedPageUrls$app_release();
            if (!(visitedPageUrls$app_release instanceof Collection) || !visitedPageUrls$app_release.isEmpty()) {
                Iterator<T> it2 = visitedPageUrls$app_release.iterator();
                while (it2.hasNext()) {
                    if (StringsKt.equals((String) it2.next(), strNormalizeCandidateUrl, true)) {
                        return;
                    }
                }
            }
            CopyOnWriteArrayList<IframeVideoExtractor.FollowUpPage> queuedFollowUpPages$app_release = iframeVideoExtractor.getQueuedFollowUpPages$app_release();
            if (!(queuedFollowUpPages$app_release instanceof Collection) || !queuedFollowUpPages$app_release.isEmpty()) {
                Iterator<T> it3 = queuedFollowUpPages$app_release.iterator();
                while (it3.hasNext()) {
                    if (StringsKt.equals(((IframeVideoExtractor.FollowUpPage) it3.next()).getUrl(), strNormalizeCandidateUrl, true)) {
                        return;
                    }
                }
            }
            if (iframeVideoExtractor.getFollowUpDepth() >= 8) {
                return;
            }
            int iCalculateFollowUpPriority = calculateFollowUpPriority(iframeVideoExtractor, lowerCase, source);
            String str = headers.get(HttpHeaders.REFERER);
            if (str == null) {
                String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
                if (StringsKt.isBlank(currentPageUrl)) {
                    currentPageUrl = iframeVideoExtractor.getIframeUrl();
                }
                str = currentPageUrl;
            }
            iframeVideoExtractor.getQueuedFollowUpPages$app_release().add(new IframeVideoExtractor.FollowUpPage(strNormalizeCandidateUrl, source, iCalculateFollowUpPriority, str, headers));
            Log.d(TAG, "Takip sayfasi kuyruga alindi [" + source + "] -> " + StringsKt.take(strNormalizeCandidateUrl, 150));
            scheduleFollowUpNavigation$default(iframeVideoExtractor, false, 1, null);
        }
    }

    public static final String normalizeCandidateUrl(IframeVideoExtractor iframeVideoExtractor, String url) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
        if (StringsKt.isBlank(currentPageUrl)) {
            currentPageUrl = iframeVideoExtractor.getIframeUrl();
        }
        return normalizeCandidateUrlAgainst(iframeVideoExtractor, url, currentPageUrl);
    }

    public static final String normalizeCandidateUrlAgainst(IframeVideoExtractor iframeVideoExtractor, String url, String baseUrl) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(baseUrl, "baseUrl");
        String strReplace$default = StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.removeSurrounding(StringsKt.removeSurrounding(StringsKt.trim((CharSequence) url).toString(), (CharSequence) "\""), (CharSequence) "'"), "\\/", "/", false, 4, (Object) null), "&amp;", "&", false, 4, (Object) null), "\\u0026", "&", false, 4, (Object) null);
        if (StringsKt.isBlank(strReplace$default)) {
            return "";
        }
        if (StringsKt.startsWith$default(strReplace$default, "//", false, 2, (Object) null)) {
            strReplace$default = "https:" + strReplace$default;
        } else if (!StringsKt.startsWith(strReplace$default, "http://", true) && !StringsKt.startsWith(strReplace$default, "https://", true)) {
            StringsKt.startsWith(strReplace$default, "blob:", true);
        }
        if (StringsKt.startsWith(strReplace$default, ProxyConfig.MATCH_HTTP, true) || StringsKt.startsWith(strReplace$default, "blob:", true)) {
            return strReplace$default;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(new URI(baseUrl).resolve(strReplace$default).toString());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) != null) {
            if (StringsKt.startsWith$default(strReplace$default, "/", false, 2, (Object) null) && !StringsKt.isBlank(baseUrl)) {
                strReplace$default = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, baseUrl) + strReplace$default;
            }
            objM11376constructorimpl = strReplace$default;
        }
        Intrinsics.checkNotNull(objM11376constructorimpl);
        return (String) objM11376constructorimpl;
    }

    public static final boolean isLikelyBlockedPageUrl(IframeVideoExtractor iframeVideoExtractor, String lowerUrl) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(lowerUrl, "lowerUrl");
        String str = lowerUrl;
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "/403", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "403.html", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "forbidden", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "access-denied", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "access_denied", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/blocked", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/cdn-cgi/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "challenge-platform", false, 2, (Object) null);
    }

    public static final void markFollowUpUrlAsBlocked(IframeVideoExtractor iframeVideoExtractor, String str, String reason) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(reason, "reason");
        final String strNormalizeCandidateUrl = str != null ? normalizeCandidateUrl(iframeVideoExtractor, str) : null;
        if (strNormalizeCandidateUrl == null) {
            strNormalizeCandidateUrl = "";
        }
        if (StringsKt.isBlank(strNormalizeCandidateUrl)) {
            return;
        }
        CopyOnWriteArrayList<String> blockedFollowUpUrls$app_release = iframeVideoExtractor.getBlockedFollowUpUrls$app_release();
        if ((blockedFollowUpUrls$app_release instanceof Collection) && blockedFollowUpUrls$app_release.isEmpty()) {
            iframeVideoExtractor.getBlockedFollowUpUrls$app_release().add(strNormalizeCandidateUrl);
        } else {
            Iterator<T> it = blockedFollowUpUrls$app_release.iterator();
            while (it.hasNext()) {
                if (StringsKt.equals((String) it.next(), strNormalizeCandidateUrl, true)) {
                }
            }
            iframeVideoExtractor.getBlockedFollowUpUrls$app_release().add(strNormalizeCandidateUrl);
        }
        CollectionsKt.removeAll((List) iframeVideoExtractor.getQueuedFollowUpPages$app_release(), new Function1() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(IframeVideoExtractorNavigationKt.markFollowUpUrlAsBlocked$lambda$1(strNormalizeCandidateUrl, (IframeVideoExtractor.FollowUpPage) obj));
            }
        });
        Log.d(TAG, "🚫 Takip sayfasi engellendi [" + reason + "] -> " + StringsKt.take(strNormalizeCandidateUrl, 160));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean markFollowUpUrlAsBlocked$lambda$1(String str, IframeVideoExtractor.FollowUpPage followUpPage) {
        return StringsKt.equals(followUpPage.getUrl(), str, true);
    }

    public static final void recoverFromBlockedTopLevelPage(final IframeVideoExtractor iframeVideoExtractor, String suspectUrl, final String reason) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(suspectUrl, "suspectUrl");
        Intrinsics.checkNotNullParameter(reason, "reason");
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        final String strNormalizeCandidateUrl = normalizeCandidateUrl(iframeVideoExtractor, suspectUrl);
        markFollowUpUrlAsBlocked(iframeVideoExtractor, strNormalizeCandidateUrl, reason);
        String activeFollowUpTargetUrl = iframeVideoExtractor.getActiveFollowUpTargetUrl();
        if (activeFollowUpTargetUrl != null) {
            if (StringsKt.equals(activeFollowUpTargetUrl, strNormalizeCandidateUrl, true)) {
                activeFollowUpTargetUrl = null;
            }
            if (activeFollowUpTargetUrl != null) {
                markFollowUpUrlAsBlocked(iframeVideoExtractor, activeFollowUpTargetUrl, reason + ":source");
            }
        }
        iframeVideoExtractor.setActiveFollowUpTargetUrl$app_release(null);
        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractorNavigationKt.recoverFromBlockedTopLevelPage$lambda$2(iframeVideoExtractor, reason, strNormalizeCandidateUrl);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void recoverFromBlockedTopLevelPage$lambda$2(IframeVideoExtractor iframeVideoExtractor, String str, String str2) {
        Object next;
        WebView webView = iframeVideoExtractor.getWebView();
        if (webView == null) {
            return;
        }
        try {
            webView.stopLoading();
            if (webView.canGoBack()) {
                Log.d(TAG, "↩️ Engelli/403 sayfadan geri donuluyor [" + str + "]");
                webView.goBack();
                return;
            }
            Iterator it = CollectionsKt.asReversedMutable(iframeVideoExtractor.getVisitedPageUrls$app_release()).iterator();
            loop0: while (true) {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                String str3 = (String) next;
                if (!StringsKt.equals(str3, str2, true)) {
                    CopyOnWriteArrayList<String> blockedFollowUpUrls$app_release = iframeVideoExtractor.getBlockedFollowUpUrls$app_release();
                    if (!(blockedFollowUpUrls$app_release instanceof Collection) || !blockedFollowUpUrls$app_release.isEmpty()) {
                        Iterator<T> it2 = blockedFollowUpUrls$app_release.iterator();
                        do {
                            if (!it2.hasNext()) {
                                break loop0;
                            }
                        } while (!StringsKt.equals((String) it2.next(), str3, true));
                    } else {
                        break;
                    }
                }
            }
            String iframeUrl = (String) next;
            if (iframeUrl == null) {
                iframeUrl = iframeVideoExtractor.getIframeUrl();
            }
            if (StringsKt.isBlank(iframeUrl) || StringsKt.equals(iframeUrl, str2, true)) {
                return;
            }
            Log.d(TAG, "↩️ Engelli/403 sayfadan fallback URL'e donuluyor: " + StringsKt.take(iframeUrl, 160));
            if (!StringsKt.equals(iframeUrl, iframeVideoExtractor.getIframeUrl(), true) || iframeVideoExtractor.getInitialRequestHeaders$app_release().isEmpty()) {
                webView.loadUrl(iframeUrl);
            } else {
                webView.loadUrl(iframeUrl, iframeVideoExtractor.getInitialRequestHeaders$app_release());
            }
        } catch (Exception e) {
            Log.e(TAG, "⚠️ Engelli sayfadan geri donus hatasi: " + e.getMessage(), e);
        }
    }

    public static final boolean isPotentialFollowUpPage(IframeVideoExtractor iframeVideoExtractor, String lowerUrl, String source) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(lowerUrl, "lowerUrl");
        Intrinsics.checkNotNullParameter(source, "source");
        if (!StringsKt.startsWith$default(lowerUrl, ProxyConfig.MATCH_HTTP, false, 2, (Object) null) || IframeVideoExtractorWebViewKt.isAdUrl(iframeVideoExtractor, lowerUrl)) {
            return false;
        }
        List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
        if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
            Iterator<T> it = ad_video_domains.iterator();
            while (it.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerUrl, (CharSequence) it.next(), false, 2, (Object) null)) {
                    return false;
                }
            }
        }
        if (IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(iframeVideoExtractor, lowerUrl)) {
            return false;
        }
        String str = lowerUrl;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/cdn-cgi/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "challenge-platform", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "challenges.cloudflare.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "turnstile", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "recaptcha", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "hcaptcha", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "imasdk.googleapis.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "gemius.pl", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "chatango.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "histats.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "disqus.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "adsco.re", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "google-analytics.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "googletagservices.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "doubleclick.net", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "scorecardresearch.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "youtube.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "youtu.be", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "youtube-nocookie.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "vimeo.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "dailymotion.com", false, 2, (Object) null) || isLikelyBlockedPageUrl(iframeVideoExtractor, lowerUrl)) {
            return false;
        }
        String string = StringsKt.trim((CharSequence) StringsKt.substringBefore$default(StringsKt.substringBefore$default(StringsKt.substringBefore$default(lowerUrl, '?', (String) null, 2, (Object) null), '#', (String) null, 2, (Object) null), '|', (String) null, 2, (Object) null)).toString();
        List<String> non_video_extensions = IframeVideoExtractorConstantsKt.getNON_VIDEO_EXTENSIONS();
        if (!(non_video_extensions instanceof Collection) || !non_video_extensions.isEmpty()) {
            for (String str2 : non_video_extensions) {
                if (!StringsKt.endsWith$default(string, str2, false, 2, (Object) null)) {
                    String str3 = string;
                    if (!StringsKt.contains$default((CharSequence) str3, (CharSequence) (str2 + "?"), false, 2, (Object) null)) {
                        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) (str2 + "&"), false, 2, (Object) null)) {
                        }
                    }
                }
                return false;
            }
        }
        if (!StringsKt.endsWith$default(string, DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) && !StringsKt.endsWith$default(string, ".srt", false, 2, (Object) null) && !StringsKt.endsWith$default(string, ".txt", false, 2, (Object) null) && !StringsKt.endsWith$default(string, ".ts", false, 2, (Object) null) && !StringsKt.endsWith$default(string, ".m4s", false, 2, (Object) null) && !StringsKt.endsWith$default(string, ".key", false, 2, (Object) null) && !StringsKt.endsWith$default(string, ".jpg", false, 2, (Object) null) && !StringsKt.endsWith$default(string, ".jpeg", false, 2, (Object) null) && !StringsKt.endsWith$default(string, ".png", false, 2, (Object) null) && !StringsKt.endsWith$default(string, ".webp", false, 2, (Object) null) && !isMediaSegmentUrl(string)) {
            List<String> video_patterns = IframeVideoExtractorConstantsKt.getVIDEO_PATTERNS();
            if (!(video_patterns instanceof Collection) || !video_patterns.isEmpty()) {
                for (String str4 : video_patterns) {
                    if (!StringsKt.contains$default((CharSequence) str4, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str4, (CharSequence) ".srt", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) string, (CharSequence) str4, false, 2, (Object) null)) {
                        return false;
                    }
                }
            }
            if ((!StringsKt.contains$default((CharSequence) str, (CharSequence) ".php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) ".html", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) ".htm", false, 2, (Object) null) && (StringsKt.contains$default((CharSequence) str, (CharSequence) "/assets/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/static/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/images/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/img/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/fonts/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/css/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/js/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/vendor/", false, 2, (Object) null))) || StringsKt.contains$default((CharSequence) str, (CharSequence) "playlist.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "playlist.json", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/playlist", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "m.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".json", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/api/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/ajax/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "format=json", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "op=get_stream", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/getvideo/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "server_lookup", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/traffic", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "get_stream", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "source.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "source2.php", false, 2, (Object) null) || ((StringsKt.contains$default((CharSequence) str, (CharSequence) "source", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str, (CharSequence) ".php", false, 2, (Object) null)) || StringsKt.contains$default((CharSequence) str, (CharSequence) "dplayer", false, 2, (Object) null))) {
                return false;
            }
            String lowerCase = source.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            String str5 = lowerCase;
            return StringsKt.contains$default((CharSequence) str5, (CharSequence) "iframe", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "data_attr_data-src", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "data_attr_data-embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "data_attr_data-frame", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "data_attr_data-video", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "data_attr_data-file", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "data_attr_data-stream", false, 2, (Object) null) || StringsKt.endsWith$default(lowerUrl, ".php", false, 2, (Object) null) || StringsKt.endsWith$default(lowerUrl, ".html", false, 2, (Object) null) || StringsKt.endsWith$default(lowerUrl, ".htm", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "closeload", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "iframe.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/iframe", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/e/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "embed-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "rapidrame", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "rapidvid", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "pilavyer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "s.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/vod/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "vidmoly", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/player/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "player.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "player.html", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "videoembed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "watch/", false, 2, (Object) null);
        }
        return false;
    }

    public static final int calculateFollowUpPriority(IframeVideoExtractor iframeVideoExtractor, String lowerUrl, String source) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(lowerUrl, "lowerUrl");
        Intrinsics.checkNotNullParameter(source, "source");
        String str = lowerUrl;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "rapidvid", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "pilavyer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "s.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "closeload", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "rapidrame", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "vidmoly", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "fembed", false, 2, (Object) null)) {
            return 1;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "click", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "gate", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "verify", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "continue", false, 2, (Object) null)) {
            return 2;
        }
        if (StringsKt.endsWith$default(lowerUrl, ".php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/e/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) source, (CharSequence) "iframe", false, 2, (Object) null)) {
            return 4;
        }
        if (StringsKt.endsWith$default(lowerUrl, ".html", false, 2, (Object) null) || StringsKt.endsWith$default(lowerUrl, ".htm", false, 2, (Object) null)) {
            return 5;
        }
        String str2 = source;
        if (StringsKt.contains((CharSequence) str2, (CharSequence) "redirect", true)) {
            return 6;
        }
        return (StringsKt.contains$default((CharSequence) str, (CharSequence) "/e/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "embed-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/player/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/vod/", false, 2, (Object) null) || StringsKt.contains((CharSequence) str2, (CharSequence) "iframe", true)) ? 8 : 10;
    }

    public static /* synthetic */ void scheduleFollowUpNavigation$default(IframeVideoExtractor iframeVideoExtractor, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        scheduleFollowUpNavigation(iframeVideoExtractor, z);
    }

    public static final void scheduleFollowUpNavigation(final IframeVideoExtractor iframeVideoExtractor, final boolean z) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        CopyOnWriteArrayList<IframeVideoExtractor.CapturedUrl> capturedVideoUrls$app_release = iframeVideoExtractor.getCapturedVideoUrls$app_release();
        boolean z2 = false;
        if (!(capturedVideoUrls$app_release instanceof Collection) || !capturedVideoUrls$app_release.isEmpty()) {
            Iterator<T> it = capturedVideoUrls$app_release.iterator();
            while (it.hasNext()) {
                if (((IframeVideoExtractor.CapturedUrl) it.next()).getPriority() <= 2) {
                    z2 = true;
                    break;
                }
            }
        }
        if ((z || !z2) && iframeVideoExtractor.getPendingPageNavigationRunnable() == null) {
            iframeVideoExtractor.setPendingPageNavigationRunnable$app_release(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    IframeVideoExtractorNavigationKt.scheduleFollowUpNavigation$lambda$1(iframeVideoExtractor, z);
                }
            });
            Handler mainHandler = iframeVideoExtractor.getMainHandler();
            Runnable pendingPageNavigationRunnable = iframeVideoExtractor.getPendingPageNavigationRunnable();
            Intrinsics.checkNotNull(pendingPageNavigationRunnable);
            mainHandler.postDelayed(pendingPageNavigationRunnable, IframeVideoExtractorConstantsKt.FOLLOW_UP_NAV_DELAY_MS);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void scheduleFollowUpNavigation$lambda$1(IframeVideoExtractor iframeVideoExtractor, boolean z) {
        iframeVideoExtractor.setPendingPageNavigationRunnable$app_release(null);
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        if (!z) {
            CopyOnWriteArrayList<IframeVideoExtractor.CapturedUrl> capturedVideoUrls$app_release = iframeVideoExtractor.getCapturedVideoUrls$app_release();
            if (!(capturedVideoUrls$app_release instanceof Collection) || !capturedVideoUrls$app_release.isEmpty()) {
                Iterator<T> it = capturedVideoUrls$app_release.iterator();
                while (it.hasNext()) {
                    if (((IframeVideoExtractor.CapturedUrl) it.next()).getPriority() <= 2) {
                        return;
                    }
                }
            }
        }
        CopyOnWriteArrayList<IframeVideoExtractor.FollowUpPage> queuedFollowUpPages$app_release = iframeVideoExtractor.getQueuedFollowUpPages$app_release();
        ArrayList arrayList = new ArrayList();
        for (Object obj : queuedFollowUpPages$app_release) {
            IframeVideoExtractor.FollowUpPage followUpPage = (IframeVideoExtractor.FollowUpPage) obj;
            CopyOnWriteArrayList<String> blockedFollowUpUrls$app_release = iframeVideoExtractor.getBlockedFollowUpUrls$app_release();
            if (!(blockedFollowUpUrls$app_release instanceof Collection) || !blockedFollowUpUrls$app_release.isEmpty()) {
                Iterator<T> it2 = blockedFollowUpUrls$app_release.iterator();
                do {
                    if (it2.hasNext()) {
                    }
                } while (!StringsKt.equals((String) it2.next(), followUpPage.getUrl(), true));
            }
            arrayList.add(obj);
        }
        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$scheduleFollowUpNavigation$lambda$1$$inlined$compareBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(((IframeVideoExtractor.FollowUpPage) t).getPriority()), Integer.valueOf(((IframeVideoExtractor.FollowUpPage) t2).getPriority()));
            }
        };
        IframeVideoExtractor.FollowUpPage followUpPage2 = (IframeVideoExtractor.FollowUpPage) CollectionsKt.minWithOrNull(arrayList, new Comparator() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$scheduleFollowUpNavigation$lambda$1$$inlined$thenBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator.compare(t, t2);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(Integer.valueOf(((IframeVideoExtractor.FollowUpPage) t).getUrl().length()), Integer.valueOf(((IframeVideoExtractor.FollowUpPage) t2).getUrl().length()));
            }
        });
        if (followUpPage2 == null) {
            return;
        }
        navigateToFollowUpPage(iframeVideoExtractor, followUpPage2);
    }

    public static final void navigateToFollowUpPage(final IframeVideoExtractor iframeVideoExtractor, final IframeVideoExtractor.FollowUpPage page) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(page, "page");
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        CopyOnWriteArrayList<IframeVideoExtractor.CapturedUrl> capturedVideoUrls$app_release = iframeVideoExtractor.getCapturedVideoUrls$app_release();
        if (!(capturedVideoUrls$app_release instanceof Collection) || !capturedVideoUrls$app_release.isEmpty()) {
            Iterator<T> it = capturedVideoUrls$app_release.iterator();
            while (it.hasNext()) {
                if (((IframeVideoExtractor.CapturedUrl) it.next()).getPriority() <= 2) {
                    return;
                }
            }
        }
        if (iframeVideoExtractor.getFollowUpDepth() >= 8) {
            return;
        }
        CopyOnWriteArrayList<String> blockedFollowUpUrls$app_release = iframeVideoExtractor.getBlockedFollowUpUrls$app_release();
        if (!(blockedFollowUpUrls$app_release instanceof Collection) || !blockedFollowUpUrls$app_release.isEmpty()) {
            Iterator<T> it2 = blockedFollowUpUrls$app_release.iterator();
            while (it2.hasNext()) {
                if (StringsKt.equals((String) it2.next(), page.getUrl(), true)) {
                    CollectionsKt.removeAll((List) iframeVideoExtractor.getQueuedFollowUpPages$app_release(), new Function1() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda0
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return Boolean.valueOf(IframeVideoExtractorNavigationKt.navigateToFollowUpPage$lambda$2(page, (IframeVideoExtractor.FollowUpPage) obj));
                        }
                    });
                    return;
                }
            }
        }
        CopyOnWriteArrayList<String> visitedPageUrls$app_release = iframeVideoExtractor.getVisitedPageUrls$app_release();
        if (!(visitedPageUrls$app_release instanceof Collection) || !visitedPageUrls$app_release.isEmpty()) {
            Iterator<T> it3 = visitedPageUrls$app_release.iterator();
            while (it3.hasNext()) {
                if (StringsKt.equals((String) it3.next(), page.getUrl(), true)) {
                    CollectionsKt.removeAll((List) iframeVideoExtractor.getQueuedFollowUpPages$app_release(), new Function1() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda7
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return Boolean.valueOf(IframeVideoExtractorNavigationKt.navigateToFollowUpPage$lambda$4(page, (IframeVideoExtractor.FollowUpPage) obj));
                        }
                    });
                    return;
                }
            }
        }
        if (StringsKt.equals(iframeVideoExtractor.getCurrentPageUrl(), page.getUrl(), true)) {
            CollectionsKt.removeAll((List) iframeVideoExtractor.getQueuedFollowUpPages$app_release(), new Function1() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda8
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(IframeVideoExtractorNavigationKt.navigateToFollowUpPage$lambda$5(page, (IframeVideoExtractor.FollowUpPage) obj));
                }
            });
            return;
        }
        CollectionsKt.removeAll((List) iframeVideoExtractor.getQueuedFollowUpPages$app_release(), new Function1() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(IframeVideoExtractorNavigationKt.navigateToFollowUpPage$lambda$6(page, (IframeVideoExtractor.FollowUpPage) obj));
            }
        });
        iframeVideoExtractor.getVisitedPageUrls$app_release().add(page.getUrl());
        iframeVideoExtractor.setFollowUpDepth$app_release(iframeVideoExtractor.getFollowUpDepth() + 1);
        iframeVideoExtractor.setActiveFollowUpTargetUrl$app_release(page.getUrl());
        iframeVideoExtractor.setCurrentPageUrl$app_release(page.getUrl());
        iframeVideoExtractor.setJsScanCount$app_release(0);
        iframeVideoExtractor.setJavascriptScanningStarted$app_release(false);
        iframeVideoExtractor.setSubtitleHintFetchStarted$app_release(false);
        Function1<String, Unit> progressCallback$app_release = iframeVideoExtractor.getProgressCallback$app_release();
        if (progressCallback$app_release != null) {
            progressCallback$app_release.invoke("Player katmani derin taraniyor...");
        }
        if (RapidVidResolver.INSTANCE.isRapidVidUrl(page.getUrl())) {
            Log.d(TAG, "⚡ Takip sayfasında RapidVid tespit edildi, doğrudan OkHttp çözücü deneniyor: " + page.getUrl());
            Function1<String, Unit> progressCallback$app_release2 = iframeVideoExtractor.getProgressCallback$app_release();
            if (progressCallback$app_release2 != null) {
                progressCallback$app_release2.invoke("RapidVid video akışı çözülüyor...");
            }
            final String url = page.getUrl();
            final String refererUrl = page.getRefererUrl();
            new Thread(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    IframeVideoExtractorNavigationKt.navigateToFollowUpPage$lambda$7(url, refererUrl, iframeVideoExtractor, page);
                }
            }).start();
            return;
        }
        final Map<String, String> mapBuildNavigationHeaders = IframeVideoExtractorWebViewKt.buildNavigationHeaders(iframeVideoExtractor, page.getRefererUrl(), page.getHeaders());
        WebView webView = iframeVideoExtractor.getWebView();
        if (webView != null) {
            webView.post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    IframeVideoExtractorNavigationKt.navigateToFollowUpPage$lambda$8(iframeVideoExtractor, page, mapBuildNavigationHeaders);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean navigateToFollowUpPage$lambda$2(IframeVideoExtractor.FollowUpPage followUpPage, IframeVideoExtractor.FollowUpPage followUpPage2) {
        return StringsKt.equals(followUpPage2.getUrl(), followUpPage.getUrl(), true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean navigateToFollowUpPage$lambda$4(IframeVideoExtractor.FollowUpPage followUpPage, IframeVideoExtractor.FollowUpPage followUpPage2) {
        return StringsKt.equals(followUpPage2.getUrl(), followUpPage.getUrl(), true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean navigateToFollowUpPage$lambda$5(IframeVideoExtractor.FollowUpPage followUpPage, IframeVideoExtractor.FollowUpPage followUpPage2) {
        return StringsKt.equals(followUpPage2.getUrl(), followUpPage.getUrl(), true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean navigateToFollowUpPage$lambda$6(IframeVideoExtractor.FollowUpPage followUpPage, IframeVideoExtractor.FollowUpPage followUpPage2) {
        return StringsKt.equals(followUpPage2.getUrl(), followUpPage.getUrl(), true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void navigateToFollowUpPage$lambda$7(String str, String str2, final IframeVideoExtractor iframeVideoExtractor, final IframeVideoExtractor.FollowUpPage followUpPage) {
        Object objM11376constructorimpl;
        RapidVidResolver.ResolvedMedia resolvedMediaResolveSync = RapidVidResolver.INSTANCE.resolveSync(str, str2);
        if (resolvedMediaResolveSync != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                Uri uri = Uri.parse(str);
                objM11376constructorimpl = Result.m11376constructorimpl(uri.getScheme() + "://" + uri.getHost());
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            String str3 = (String) objM11376constructorimpl;
            if (str3 == null) {
                str3 = "https://rapidvid.org";
            }
            iframeVideoExtractor.deliverResult$app_release(new IframeVideoExtractor.ExtractionResult.Success(resolvedMediaResolveSync.getStreamUrl(), resolvedMediaResolveSync.getHeaders(), str3 + "/", MediaSourceType.HLS, resolvedMediaResolveSync.getSubtitles()));
            return;
        }
        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractorNavigationKt.navigateToFollowUpPage$lambda$7$1(iframeVideoExtractor, followUpPage);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void navigateToFollowUpPage$lambda$7$1(IframeVideoExtractor iframeVideoExtractor, IframeVideoExtractor.FollowUpPage followUpPage) {
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        Map<String, String> mapBuildNavigationHeaders = IframeVideoExtractorWebViewKt.buildNavigationHeaders(iframeVideoExtractor, followUpPage.getRefererUrl(), followUpPage.getHeaders());
        WebView webView = iframeVideoExtractor.getWebView();
        if (webView != null) {
            webView.stopLoading();
        }
        WebView webView2 = iframeVideoExtractor.getWebView();
        if (webView2 != null) {
            webView2.loadUrl(followUpPage.getUrl(), mapBuildNavigationHeaders);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void navigateToFollowUpPage$lambda$8(IframeVideoExtractor iframeVideoExtractor, IframeVideoExtractor.FollowUpPage followUpPage, Map map) {
        WebView webView = iframeVideoExtractor.getWebView();
        if (webView != null) {
            webView.stopLoading();
        }
        WebView webView2 = iframeVideoExtractor.getWebView();
        if (webView2 != null) {
            webView2.loadUrl(followUpPage.getUrl(), map);
        }
    }

    public static final void cancelPendingPageNavigation(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Runnable pendingPageNavigationRunnable = iframeVideoExtractor.getPendingPageNavigationRunnable();
        if (pendingPageNavigationRunnable != null) {
            iframeVideoExtractor.getMainHandler().removeCallbacks(pendingPageNavigationRunnable);
        }
        iframeVideoExtractor.setPendingPageNavigationRunnable$app_release(null);
    }

    public static final boolean isAtvSecureVideoTokenEndpoint(IframeVideoExtractor iframeVideoExtractor, String lowerUrl) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(lowerUrl, "lowerUrl");
        String str = lowerUrl;
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "securevideotoken.tmgrup.com.tr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/webtv/secure?", false, 2, (Object) null);
    }

    public static final boolean isUnsignedAtvDaionManifestUrl(IframeVideoExtractor iframeVideoExtractor, String url) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = url.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if (!StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null) || !StringsKt.contains$default((CharSequence) str, (CharSequence) "daioncdn.net", false, 2, (Object) null)) {
            return false;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(url));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        Uri uri = (Uri) objM11376constructorimpl;
        String path = uri != null ? uri.getPath() : null;
        if (path == null) {
            path = "";
        }
        Locale ROOT2 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
        String lowerCase2 = path.toLowerCase(ROOT2);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        if (!StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) "/atv/atv", false, 2, (Object) null)) {
            return false;
        }
        String encodedQuery = uri != null ? uri.getEncodedQuery() : null;
        String str2 = encodedQuery != null ? encodedQuery : "";
        Locale ROOT3 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
        String lowerCase3 = str2.toLowerCase(ROOT3);
        Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
        String str3 = lowerCase3;
        return (new Regex("(^|&)st=").containsMatchIn(str3) && new Regex("(^|&)e=").containsMatchIn(str3)) ? false : true;
    }

    public static final int videoCandidateSortRank(IframeVideoExtractor iframeVideoExtractor, String url) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = url.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        boolean z = StringsKt.contains$default((CharSequence) str, (CharSequence) "token=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "sig=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "st=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "hash=", false, 2, (Object) null);
        boolean z2 = StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "m.php", false, 2, (Object) null);
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "daioncdn.net", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null) && new Regex("(^|[?&])st=").containsMatchIn(str) && new Regex("(^|[?&])e=").containsMatchIn(str)) {
            return 0;
        }
        if ((z2 && z && !StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_v", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_a", false, 2, (Object) null)) || StringsKt.contains$default((CharSequence) str, (CharSequence) "master.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/master.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "master.txt", false, 2, (Object) null)) {
            return 1;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "playlist.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "playlist.txt", false, 2, (Object) null)) {
            return 2;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "1080", false, 2, (Object) null)) {
            return 3;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "720", false, 2, (Object) null)) {
            return 4;
        }
        if (z2 && !z) {
            return 50;
        }
        if (isUnsignedAtvDaionManifestUrl(iframeVideoExtractor, url)) {
            return 100;
        }
        if (isAtvSecureVideoTokenEndpoint(iframeVideoExtractor, lowerCase)) {
            return MediaError.DetailedErrorCode.SOURCE_BUFFER_FAILURE;
        }
        return 10;
    }
}
