package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import android.webkit.CookieManager;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import fi.iki.elonen.NanoHTTPD;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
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
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.sequences.Sequence;
import kotlin.sequences.SequencesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import okhttp3.Request;
import okhttp3.Response;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;
import org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: IframeVideoExtractorResult.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\f\u001a\f\u0010\u0002\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u001c\u0010\u0005\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00012\u0006\u0010\u0007\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\b\u001a\u00020\u0001*\u00020\u00042\u0006\u0010\t\u001a\u00020\u0001H\u0002\u001a2\u0010\n\u001a\u0004\u0018\u00010\u000b*\u00020\u00042\u0006\u0010\f\u001a\u00020\r2\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u0001H\u0002\u001a\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0001H\u0002\u001a\u0016\u0010\u0014\u001a\u0004\u0018\u00010\u000b*\u00020\u00042\u0006\u0010\f\u001a\u00020\rH\u0001\u001a\u0014\u0010\u0015\u001a\u00020\u0016*\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u0001H\u0002\u001a0\u0010\u0018\u001a\u00020\u0016*\u00020\u00042\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u0017\u001a\u00020\u00012\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u000fH\u0003\u001a\u0014\u0010\u001a\u001a\u00020\u0016*\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\u001c\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u001d\u001a\u00020\u0001H\u0000\u001a,\u0010\u001e\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020\u00012\u0006\u0010 \u001a\u00020\u00012\u0006\u0010!\u001a\u00020\u0001H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\""}, d2 = {"TAG", "", "deliverBestResult", "", "Lcom/gunes/tv/IframeVideoExtractor;", "rejectVideoCandidate", ImagesContract.URL, "reason", "getWebCookiesForCandidate", "candidateUrl", "tryValidateCandidateWithAuth", "Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;", "candidate", "Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;", "initialHeaders", "", "webCookies", "candidateSourceSortRank", "", "source", "validateVideoCandidate", "hasHlsReferencedAudio", "", "manifest", "validateHlsReferencedAudio", "headers", "isApiStyleVideoEndpoint", "lowerUrl", "resolvePhpVideoUrl", "phpUrl", "parseSubtitlesFromHlsManifest", "baseUrl", "referer", "cookies", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class IframeVideoExtractorResultKt {
    private static final String TAG = "IframeExtractor";

    public static final void deliverBestResult(final IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (iframeVideoExtractor.getIsExtracted() || iframeVideoExtractor.getCandidateValidationInProgress()) {
            return;
        }
        CopyOnWriteArrayList<IframeVideoExtractor.CapturedUrl> capturedVideoUrls$app_release = iframeVideoExtractor.getCapturedVideoUrls$app_release();
        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$deliverBestResult$$inlined$compareBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(((IframeVideoExtractor.CapturedUrl) t).getPriority()), Integer.valueOf(((IframeVideoExtractor.CapturedUrl) t2).getPriority()));
            }
        };
        final Comparator comparator2 = new Comparator() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$deliverBestResult$$inlined$thenBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator.compare(t, t2);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(Integer.valueOf(IframeVideoExtractorResultKt.candidateSourceSortRank(((IframeVideoExtractor.CapturedUrl) t).getSource())), Integer.valueOf(IframeVideoExtractorResultKt.candidateSourceSortRank(((IframeVideoExtractor.CapturedUrl) t2).getSource())));
            }
        };
        final List listSortedWith = CollectionsKt.sortedWith(capturedVideoUrls$app_release, new Comparator() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$deliverBestResult$$inlined$thenBy$2
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator2.compare(t, t2);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(Integer.valueOf(IframeVideoExtractorNavigationKt.videoCandidateSortRank(iframeVideoExtractor, ((IframeVideoExtractor.CapturedUrl) t).getUrl())), Integer.valueOf(IframeVideoExtractorNavigationKt.videoCandidateSortRank(iframeVideoExtractor, ((IframeVideoExtractor.CapturedUrl) t2).getUrl())));
            }
        });
        if (listSortedWith.isEmpty()) {
            return;
        }
        iframeVideoExtractor.setCandidateValidationInProgress$app_release(true);
        new Thread(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractorResultKt.deliverBestResult$lambda$3(listSortedWith, iframeVideoExtractor);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void deliverBestResult$lambda$3(List list, final IframeVideoExtractor iframeVideoExtractor) {
        final Pair pair;
        Iterator it = list.iterator();
        do {
            pair = null;
            if (!it.hasNext()) {
                break;
            }
            IframeVideoExtractor.CapturedUrl capturedUrl = (IframeVideoExtractor.CapturedUrl) it.next();
            Intrinsics.checkNotNull(capturedUrl);
            IframeVideoExtractor.ValidatedVideoCandidate validatedVideoCandidateValidateVideoCandidate = validateVideoCandidate(iframeVideoExtractor, capturedUrl);
            if (validatedVideoCandidateValidateVideoCandidate != null) {
                pair = TuplesKt.to(capturedUrl, validatedVideoCandidateValidateVideoCandidate);
            }
        } while (pair == null);
        if (pair != null && iframeVideoExtractor.getCapturedSubtitles$app_release().isEmpty()) {
            new Thread(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    IframeVideoExtractorResultKt.deliverBestResult$lambda$3$1(iframeVideoExtractor);
                }
            }).start();
        }
        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractorResultKt.deliverBestResult$lambda$3$2(iframeVideoExtractor, pair);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void deliverBestResult$lambda$3$1(IframeVideoExtractor iframeVideoExtractor) {
        try {
            String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
            if (StringsKt.isBlank(currentPageUrl)) {
                currentPageUrl = iframeVideoExtractor.getIframeUrl();
            }
            IframeVideoExtractorNavigationKt.fetchExternalSubtitlesFromMediaMetadata(iframeVideoExtractor, currentPageUrl, "");
        } catch (Exception e) {
            Log.w(TAG, "Arka plan altyazı tarama hatası: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:35:0x0136  */
    /* JADX WARN: Code duplicated, block: B:42:0x014a  */
    /* JADX WARN: Code duplicated, block: B:77:0x01f0  */
    public static final void deliverBestResult$lambda$3$2(IframeVideoExtractor iframeVideoExtractor, Pair pair) {
        QualityAndMasterStreamResolver.ResolutionResult resolutionResult;
        String url;
        String str;
        String str2;
        iframeVideoExtractor.setCandidateValidationInProgress$app_release(false);
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        Object obj = null;
        if (pair == null) {
            Log.w(TAG, "⚠️ Tüm video adaylari reddedildi, tarama devam ediyor");
            iframeVideoExtractor.setPendingDeliveryRunnable$app_release(null);
            if (!iframeVideoExtractor.getCapturedVideoUrls$app_release().isEmpty()) {
                Log.w(TAG, "Kalan video adaylari var, sonraki adaylar icin aninda retry planlaniyor (" + iframeVideoExtractor.getCapturedVideoUrls$app_release().size() + " aday)");
                IframeVideoExtractorNavigationKt.scheduleResultDelivery(iframeVideoExtractor, 150L, "transient_validation_retry", true);
                return;
            }
            if (!iframeVideoExtractor.getQueuedFollowUpPages$app_release().isEmpty() && iframeVideoExtractor.getFollowUpDepth() < 8) {
                Log.d(TAG, "Doğrulanamayan adaylar yerine bekleyen takip sayfasına geçiliyor");
                IframeVideoExtractorNavigationKt.scheduleFollowUpNavigation(iframeVideoExtractor, true);
                return;
            } else {
                iframeVideoExtractor.startTimeoutWatcher$app_release();
                return;
            }
        }
        IframeVideoExtractor.CapturedUrl capturedUrl = (IframeVideoExtractor.CapturedUrl) pair.component1();
        IframeVideoExtractor.ValidatedVideoCandidate validatedVideoCandidate = (IframeVideoExtractor.ValidatedVideoCandidate) pair.component2();
        Log.d(TAG, "═══════════════════════════════════════════");
        Log.d(TAG, "✅ EN İYİ VIDEO URL SEÇİLDİ");
        Log.d(TAG, "   URL: " + StringsKt.take(validatedVideoCandidate.getUrl(), 250));
        Log.d(TAG, "   Kaynak: " + capturedUrl.getSource());
        Log.d(TAG, "   Format: " + validatedVideoCandidate.getDetectedFormat());
        Log.d(TAG, "   Öncelik: " + capturedUrl.getPriority());
        Log.d(TAG, "   Altyazı sayısı: " + iframeVideoExtractor.getCapturedSubtitles$app_release().size());
        Log.d(TAG, "═══════════════════════════════════════════");
        String currentPageUrl = validatedVideoCandidate.getExtraHeaders().get(HttpHeaders.REFERER);
        if (currentPageUrl == null && (currentPageUrl = capturedUrl.getHeaders().get(HttpHeaders.REFERER)) == null && (currentPageUrl = iframeVideoExtractor.getLastProxiedFrameUrl()) == null) {
            currentPageUrl = iframeVideoExtractor.getDetectedPlayerIframeUrl();
        }
        if (currentPageUrl != null) {
            if (!StringsKt.startsWith(currentPageUrl, "http://", true) && !StringsKt.startsWith(currentPageUrl, "https://", true)) {
                currentPageUrl = null;
            }
            if (currentPageUrl == null) {
                currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
                if (!StringsKt.startsWith(currentPageUrl, "http://", true)) {
                    currentPageUrl = null;
                }
                if (currentPageUrl == null) {
                    currentPageUrl = iframeVideoExtractor.getIframeUrl();
                }
            }
        } else {
            currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
            if (!StringsKt.startsWith(currentPageUrl, "http://", true) && !StringsKt.startsWith(currentPageUrl, "https://", true)) {
                currentPageUrl = null;
            }
            if (currentPageUrl == null) {
                currentPageUrl = iframeVideoExtractor.getIframeUrl();
            }
        }
        String strExtractDomain = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, currentPageUrl);
        Map<String, String> mapBuildNavigationHeaders = IframeVideoExtractorWebViewKt.buildNavigationHeaders(iframeVideoExtractor, currentPageUrl, MapsKt.plus(capturedUrl.getHeaders(), validatedVideoCandidate.getExtraHeaders()));
        try {
            resolutionResult = (QualityAndMasterStreamResolver.ResolutionResult) BuildersKt__BuildersKt.runBlocking$default(null, new IframeVideoExtractorResultKt$deliverBestResult$1$2$resolutionResult$1(validatedVideoCandidate, mapBuildNavigationHeaders, iframeVideoExtractor, null), 1, null);
        } catch (Exception e) {
            Log.w(TAG, "Master/Quality resolution hatası: " + e.getMessage());
            resolutionResult = null;
        }
        if (resolutionResult == null || (url = resolutionResult.getPlayUrl()) == null) {
            url = validatedVideoCandidate.getUrl();
        }
        String str3 = url;
        MediaSourceType detectedFormat = (resolutionResult == null || !resolutionResult.isMasterOrSynthetic()) ? validatedVideoCandidate.getDetectedFormat() : MediaSourceType.HLS;
        for (Object obj2 : mapBuildNavigationHeaders.entrySet()) {
            if (StringsKt.equals((String) ((Map.Entry) obj2).getKey(), HttpHeaders.REFERER, true)) {
                obj = obj2;
                break;
            }
        }
        Map.Entry entry = (Map.Entry) obj;
        if (entry == null || (str = (String) entry.getValue()) == null) {
            str = strExtractDomain;
        }
        String str4 = str;
        if (str4 == null || StringsKt.isBlank(str4)) {
            str2 = strExtractDomain;
        } else {
            String strExtractDomain2 = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, str);
            if (StringsKt.isBlank(strExtractDomain2)) {
                str2 = strExtractDomain;
            } else {
                str2 = strExtractDomain2;
            }
        }
        CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> capturedSubtitles$app_release = iframeVideoExtractor.getCapturedSubtitles$app_release();
        HashSet hashSet = new HashSet();
        ArrayList arrayList = new ArrayList();
        for (Object obj3 : capturedSubtitles$app_release) {
            if (hashSet.add(IframeVideoExtractorNavigationKt.canonicalSubtitleUrl(iframeVideoExtractor, ((IframeVideoExtractor.ExtractedSubtitle) obj3).getUrl()))) {
                arrayList.add(obj3);
            }
        }
        iframeVideoExtractor.deliverResult$app_release(new IframeVideoExtractor.ExtractionResult.Success(str3, mapBuildNavigationHeaders, str2, detectedFormat, new ArrayList(arrayList)));
    }

    public static final void rejectVideoCandidate(IframeVideoExtractor iframeVideoExtractor, final String url, String reason) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(reason, "reason");
        CopyOnWriteArrayList<String> rejectedVideoUrls$app_release = iframeVideoExtractor.getRejectedVideoUrls$app_release();
        if (!(rejectedVideoUrls$app_release instanceof Collection) || !rejectedVideoUrls$app_release.isEmpty()) {
            Iterator<T> it = rejectedVideoUrls$app_release.iterator();
            while (it.hasNext()) {
                if (StringsKt.equals((String) it.next(), url, true)) {
                    return;
                }
            }
        }
        iframeVideoExtractor.getRejectedVideoUrls$app_release().add(url);
        CollectionsKt.removeAll((List) iframeVideoExtractor.getCapturedVideoUrls$app_release(), new Function1() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(IframeVideoExtractorResultKt.rejectVideoCandidate$lambda$1(url, (IframeVideoExtractor.CapturedUrl) obj));
            }
        });
        Log.w(TAG, "🚫 Video adayi reddedildi [" + reason + "]: " + StringsKt.take(url, 180));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean rejectVideoCandidate$lambda$1(String str, IframeVideoExtractor.CapturedUrl capturedUrl) {
        return StringsKt.equals(capturedUrl.getUrl(), str, true);
    }

    private static final String getWebCookiesForCandidate(IframeVideoExtractor iframeVideoExtractor, String str) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            String cookie = CookieManager.getInstance().getCookie(str);
            String string = cookie != null ? StringsKt.trim((CharSequence) cookie).toString() : null;
            if (string == null) {
                string = "";
            }
            objM11376constructorimpl = Result.m11376constructorimpl(string);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        String str2 = (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
        return str2 == null ? "" : str2;
    }

    /* JADX WARN: Code duplicated, block: B:321:0x07eb  */
    /* JADX WARN: Code duplicated, block: B:323:0x07f5  */
    /* JADX WARN: Code duplicated, block: B:83:0x0244  */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 5 */
    private static final IframeVideoExtractor.ValidatedVideoCandidate tryValidateCandidateWithAuth(IframeVideoExtractor iframeVideoExtractor, IframeVideoExtractor.CapturedUrl capturedUrl, Map<String, String> map, String str) {
        Object next;
        Object next2;
        String strExtractDomain;
        String str2;
        String str3;
        String str4;
        String str5;
        Iterator it;
        String str6;
        String str7;
        String str8;
        String str9;
        Throwable th;
        boolean z;
        CharSequence charSequence;
        CharSequence charSequence2;
        MediaSourceType mediaSourceType;
        String str10 = "no-cache";
        String lowerCase = capturedUrl.getUrl().toLowerCase(Locale.ROOT);
        String str11 = "toLowerCase(...)";
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        Iterator<T> it2 = capturedUrl.getHeaders().entrySet().iterator();
        do {
            if (!it2.hasNext()) {
                next = null;
                break;
            }
            next = it2.next();
        } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
        Map.Entry entry = (Map.Entry) next;
        String currentPageUrl = entry != null ? (String) entry.getValue() : null;
        String strExtractDomain2 = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, capturedUrl.getUrl());
        String lastProxiedFrameUrl = iframeVideoExtractor.getLastProxiedFrameUrl();
        if (lastProxiedFrameUrl == null) {
            lastProxiedFrameUrl = iframeVideoExtractor.getDetectedPlayerIframeUrl();
        }
        String str12 = currentPageUrl;
        if (str12 == null || StringsKt.isBlank(str12)) {
            String str13 = lastProxiedFrameUrl;
            if (str13 == null || StringsKt.isBlank(str13)) {
                currentPageUrl = !StringsKt.isBlank(iframeVideoExtractor.getCurrentPageUrl()) ? iframeVideoExtractor.getCurrentPageUrl() : iframeVideoExtractor.getIframeUrl();
            } else {
                currentPageUrl = lastProxiedFrameUrl;
            }
        }
        Iterator<T> it3 = capturedUrl.getHeaders().entrySet().iterator();
        do {
            if (!it3.hasNext()) {
                next2 = null;
                break;
            }
            next2 = it3.next();
        } while (!StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true));
        Map.Entry entry2 = (Map.Entry) next2;
        String strExtractDomain3 = entry2 != null ? (String) entry2.getValue() : null;
        String str14 = strExtractDomain3;
        if (str14 == null || StringsKt.isBlank(str14)) {
            if (StringsKt.isBlank(currentPageUrl)) {
                strExtractDomain3 = !StringsKt.isBlank(iframeVideoExtractor.getCurrentPageUrl()) ? IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, iframeVideoExtractor.getCurrentPageUrl()) : IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, iframeVideoExtractor.getIframeUrl());
            } else {
                strExtractDomain3 = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, currentPageUrl);
            }
        }
        String str15 = "/";
        String str16 = (StringsKt.isBlank(strExtractDomain3) || StringsKt.endsWith$default(strExtractDomain3, "/", false, 2, (Object) null)) ? strExtractDomain3 : strExtractDomain3 + "/";
        ArrayList arrayList = new ArrayList();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Map.Entry<String, String> entry3 : map.entrySet()) {
            String str17 = lowerCase;
            String key = entry3.getKey();
            String str18 = str11;
            if (!StringsKt.equals(key, HttpHeaders.COOKIE, true) && !StringsKt.equals(key, HttpHeaders.X_REQUESTED_WITH, true) && !StringsKt.equals(key, "sec-ch-ua", true)) {
                linkedHashMap.put(entry3.getKey(), entry3.getValue());
            }
            str11 = str18;
            lowerCase = str17;
        }
        String str19 = lowerCase;
        String str20 = str11;
        LinkedHashMap linkedHashMap2 = linkedHashMap;
        arrayList.add(TuplesKt.to("origin_slash_referer", MapsKt.plus(linkedHashMap2, MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, str16), TuplesKt.to(HttpHeaders.ORIGIN, strExtractDomain3)))));
        arrayList.add(TuplesKt.to("full_referer", MapsKt.plus(linkedHashMap2, MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, currentPageUrl), TuplesKt.to(HttpHeaders.ORIGIN, strExtractDomain3)))));
        String str21 = lastProxiedFrameUrl;
        if (str21 != null && !StringsKt.isBlank(str21)) {
            String strExtractDomain4 = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, lastProxiedFrameUrl);
            if (!StringsKt.isBlank(strExtractDomain4) && !StringsKt.equals(strExtractDomain4, strExtractDomain3, true)) {
                arrayList.add(TuplesKt.to("frame_origin_slash", MapsKt.plus(linkedHashMap2, MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, StringsKt.endsWith$default(strExtractDomain4, "/", false, 2, (Object) null) ? strExtractDomain4 : strExtractDomain4 + "/"), TuplesKt.to(HttpHeaders.ORIGIN, strExtractDomain4)))));
                arrayList.add(TuplesKt.to("frame_full_referer", MapsKt.plus(linkedHashMap2, MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, lastProxiedFrameUrl), TuplesKt.to(HttpHeaders.ORIGIN, strExtractDomain4)))));
            }
        }
        LinkedHashMap linkedHashMap3 = new LinkedHashMap();
        for (Map.Entry entry4 : linkedHashMap2.entrySet()) {
            String str22 = (String) entry4.getKey();
            if (!StringsKt.equals(str22, HttpHeaders.REFERER, true) && !StringsKt.equals(str22, HttpHeaders.ORIGIN, true)) {
                linkedHashMap3.put(entry4.getKey(), entry4.getValue());
            }
        }
        arrayList.add(TuplesKt.to("no_referer", linkedHashMap3));
        if (!StringsKt.isBlank(strExtractDomain2) && !StringsKt.equals(strExtractDomain2, strExtractDomain3, true)) {
            arrayList.add(TuplesKt.to("candidate_domain_referer", MapsKt.plus(linkedHashMap2, MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, strExtractDomain2 + "/"), TuplesKt.to(HttpHeaders.ORIGIN, strExtractDomain2)))));
        }
        String str23 = str;
        if (!StringsKt.isBlank(str23)) {
            arrayList.add(TuplesKt.to("origin_with_cookie", MapsKt.plus(linkedHashMap2, MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, str16), TuplesKt.to(HttpHeaders.ORIGIN, strExtractDomain3), TuplesKt.to(HttpHeaders.COOKIE, str)))));
            arrayList.add(TuplesKt.to("full_referer_with_cookie", MapsKt.plus(linkedHashMap2, MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, currentPageUrl), TuplesKt.to(HttpHeaders.ORIGIN, strExtractDomain3), TuplesKt.to(HttpHeaders.COOKIE, str)))));
        }
        Iterator it4 = arrayList.iterator();
        while (it4.hasNext()) {
            Pair pair = (Pair) it4.next();
            String str24 = (String) pair.component1();
            Map map2 = (Map) pair.component2();
            try {
                str5 = str23;
                try {
                    it = it4;
                    try {
                        String str25 = str10;
                        try {
                            str10 = str25;
                            Request.Builder builderAddHeader = new Request.Builder().url(capturedUrl.getUrl()).get().addHeader("Accept", "*/*").addHeader("Cache-Control", str25).addHeader(HttpHeaders.PRAGMA, str25).addHeader(HttpHeaders.SEC_FETCH_SITE, "cross-site").addHeader(HttpHeaders.SEC_FETCH_MODE, "cors").addHeader(HttpHeaders.SEC_FETCH_DEST, "empty");
                            for (Iterator it5 = map2.entrySet().iterator(); it5.hasNext(); it5 = it5) {
                                Map.Entry entry5 = (Map.Entry) it5.next();
                                builderAddHeader.header((String) entry5.getKey(), (String) entry5.getValue());
                            }
                            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderAddHeader.build()).execute();
                            try {
                                Response response = responseExecute;
                                if (response.getIsSuccessful()) {
                                    String url = response.request().url().getUrl();
                                    str6 = str16;
                                    try {
                                        String strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                        if (strHeader$default == null) {
                                            strHeader$default = "";
                                        }
                                        String lowerCase2 = strHeader$default.toLowerCase(Locale.ROOT);
                                        str8 = str20;
                                        try {
                                            Intrinsics.checkNotNullExpressionValue(lowerCase2, str8);
                                            str9 = strExtractDomain3;
                                            try {
                                                String string = StringsKt.trim((CharSequence) response.peekBody(2048L).string()).toString();
                                                str7 = str15;
                                                try {
                                                    boolean z2 = StringsKt.contains$default((CharSequence) string, (CharSequence) "#EXTM3U", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) string, (CharSequence) "#EXT-X-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) string, (CharSequence) "#EXTINF", false, 2, (Object) null);
                                                    boolean z3 = StringsKt.contains$default((CharSequence) string, (CharSequence) "<MPD", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) string, (CharSequence) "urn:mpeg:dash", false, 2, (Object) null);
                                                    if (z2 || z3) {
                                                        z = z3;
                                                        charSequence = DownloadRequest.TYPE_DASH;
                                                        charSequence2 = "mpegurl";
                                                    } else {
                                                        z = z3;
                                                        charSequence = DownloadRequest.TYPE_DASH;
                                                        charSequence2 = "mpegurl";
                                                        if (!StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) "mpegurl", false, 2, (Object) null)) {
                                                            if (!StringsKt.contains$default((CharSequence) lowerCase2, charSequence, false, 2, (Object) null)) {
                                                                if (StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) "video/", false, 2, (Object) null)) {
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Log.d(TAG, "✅ Video adayi alternatif baslik ile onaylandi (" + str24 + ") [" + response.code() + "]: " + StringsKt.take(capturedUrl.getUrl(), 150));
                                                    if (z2 || StringsKt.contains$default((CharSequence) lowerCase2, charSequence2, false, 2, (Object) null)) {
                                                        mediaSourceType = MediaSourceType.HLS;
                                                    } else {
                                                        String lowerCase3 = url.toLowerCase(Locale.ROOT);
                                                        Intrinsics.checkNotNullExpressionValue(lowerCase3, str8);
                                                        if (StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) ".m3u8", false, 2, (Object) null)) {
                                                            mediaSourceType = MediaSourceType.HLS;
                                                        } else if (z || StringsKt.contains$default((CharSequence) lowerCase2, charSequence, false, 2, (Object) null)) {
                                                            mediaSourceType = MediaSourceType.DASH;
                                                        } else {
                                                            String lowerCase4 = url.toLowerCase(Locale.ROOT);
                                                            Intrinsics.checkNotNullExpressionValue(lowerCase4, str8);
                                                            if (StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) ".mpd", false, 2, (Object) null)) {
                                                                mediaSourceType = MediaSourceType.DASH;
                                                            } else {
                                                                mediaSourceType = MediaSourceType.PROGRESSIVE;
                                                            }
                                                        }
                                                    }
                                                    LinkedHashMap linkedHashMap4 = new LinkedHashMap();
                                                    String str26 = (String) map2.get(HttpHeaders.COOKIE);
                                                    if (str26 != null) {
                                                        if (StringsKt.isBlank(str26)) {
                                                            str26 = null;
                                                        }
                                                        if (str26 != null) {
                                                            linkedHashMap4.put(HttpHeaders.COOKIE, str26);
                                                            Unit unit = Unit.INSTANCE;
                                                            Unit unit2 = Unit.INSTANCE;
                                                        }
                                                    }
                                                    String str27 = (String) map2.get(HttpHeaders.REFERER);
                                                    if (str27 != null) {
                                                        if (StringsKt.isBlank(str27)) {
                                                            str27 = null;
                                                        }
                                                        if (str27 != null) {
                                                            linkedHashMap4.put(HttpHeaders.REFERER, str27);
                                                            Unit unit3 = Unit.INSTANCE;
                                                            Unit unit4 = Unit.INSTANCE;
                                                        }
                                                    }
                                                    String str28 = (String) map2.get(HttpHeaders.ORIGIN);
                                                    if (str28 != null) {
                                                        if (StringsKt.isBlank(str28)) {
                                                            str28 = null;
                                                        }
                                                        if (str28 != null) {
                                                            linkedHashMap4.put(HttpHeaders.ORIGIN, str28);
                                                            Unit unit5 = Unit.INSTANCE;
                                                            Unit unit6 = Unit.INSTANCE;
                                                        }
                                                    }
                                                    IframeVideoExtractor.ValidatedVideoCandidate validatedVideoCandidate = new IframeVideoExtractor.ValidatedVideoCandidate(url, mediaSourceType, linkedHashMap4);
                                                    CloseableKt.closeFinally(responseExecute, null);
                                                    return validatedVideoCandidate;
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
                                                str7 = str15;
                                                th = th;
                                                throw th;
                                            }
                                        } catch (Throwable th5) {
                                            th = th5;
                                            str9 = strExtractDomain3;
                                        }
                                    } catch (Throwable th6) {
                                        th = th6;
                                        str7 = str15;
                                        str8 = str20;
                                        str9 = strExtractDomain3;
                                        th = th;
                                        throw th;
                                    }
                                } else {
                                    str6 = str16;
                                    str7 = str15;
                                    str8 = str20;
                                    str9 = strExtractDomain3;
                                }
                                Unit unit7 = Unit.INSTANCE;
                                try {
                                    CloseableKt.closeFinally(responseExecute, null);
                                } catch (Exception unused) {
                                }
                            } catch (Throwable th7) {
                                th = th7;
                                str6 = str16;
                            }
                        } catch (Exception unused2) {
                            str10 = str25;
                            str6 = str16;
                            str7 = str15;
                            str8 = str20;
                            str9 = strExtractDomain3;
                        }
                    } catch (Exception unused3) {
                    }
                } catch (Exception unused4) {
                    it = it4;
                    str6 = str16;
                    str7 = str15;
                    str8 = str20;
                    str9 = strExtractDomain3;
                    str23 = str5;
                    strExtractDomain3 = str9;
                    it4 = it;
                    str16 = str6;
                    str15 = str7;
                    str20 = str8;
                }
            } catch (Exception unused5) {
                str5 = str23;
            }
            str23 = str5;
            strExtractDomain3 = str9;
            it4 = it;
            str16 = str6;
            str15 = str7;
            str20 = str8;
        }
        String str29 = str23;
        String str30 = strExtractDomain3;
        String str31 = str16;
        String str32 = str15;
        String str33 = str19;
        boolean z4 = StringsKt.contains$default((CharSequence) str33, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str33, (CharSequence) ".mpd", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str33, (CharSequence) "index-v1", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str33, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str33, (CharSequence) "playlist.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str33, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str33, (CharSequence) "m.php", false, 2, (Object) null);
        boolean z5 = (StringsKt.contains$default((CharSequence) str33, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str33, (CharSequence) "m.php", false, 2, (Object) null)) && !(StringsKt.contains$default((CharSequence) str33, (CharSequence) "token=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str33, (CharSequence) "sig=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str33, (CharSequence) "st=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str33, (CharSequence) "hash=", false, 2, (Object) null));
        if (!z4 || IframeVideoExtractorWebViewKt.isAdUrl(iframeVideoExtractor, capturedUrl.getUrl()) || z5) {
            return null;
        }
        if (!StringsKt.contains$default((CharSequence) capturedUrl.getSource(), (CharSequence) "network", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) capturedUrl.getSource(), (CharSequence) "master_derived", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) capturedUrl.getSource(), (CharSequence) "xhr", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) capturedUrl.getSource(), (CharSequence) "hook", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) capturedUrl.getSource(), (CharSequence) "video_src", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) capturedUrl.getSource(), (CharSequence) "php", false, 2, (Object) null) && !Intrinsics.areEqual(capturedUrl.getSource(), "html_json_config") && !Intrinsics.areEqual(capturedUrl.getSource(), "js_var_scan")) {
            return null;
        }
        Log.i(TAG, "⚡ Korunan video adayi ExoPlayer oturum basliklari ile hazirlaniyor: " + StringsKt.take(capturedUrl.getUrl(), 150));
        MediaSourceType mediaSourceType2 = StringsKt.contains$default((CharSequence) str33, (CharSequence) ".mpd", false, 2, (Object) null) ? MediaSourceType.DASH : MediaSourceType.HLS;
        LinkedHashMap linkedHashMap5 = new LinkedHashMap();
        if (!StringsKt.isBlank(str29)) {
            linkedHashMap5.put(HttpHeaders.COOKIE, str);
        }
        String lastProxiedFrameUrl2 = iframeVideoExtractor.getLastProxiedFrameUrl();
        if (lastProxiedFrameUrl2 == null) {
            lastProxiedFrameUrl2 = iframeVideoExtractor.getDetectedPlayerIframeUrl();
        }
        String str34 = lastProxiedFrameUrl2;
        if (str34 != null && !StringsKt.isBlank(str34)) {
            strExtractDomain = str30;
            if (!StringsKt.equals(strExtractDomain2, strExtractDomain, true)) {
                String strExtractDomain5 = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, lastProxiedFrameUrl2);
                str2 = (StringsKt.isBlank(strExtractDomain5) || StringsKt.endsWith$default(strExtractDomain5, str32, false, 2, (Object) null)) ? lastProxiedFrameUrl2 : strExtractDomain5 + str32;
            }
            if (str34 == null && !StringsKt.isBlank(str34) && !StringsKt.equals(strExtractDomain2, strExtractDomain, true)) {
                strExtractDomain = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, lastProxiedFrameUrl2);
            } else if (capturedUrl.getHeaders().containsKey(HttpHeaders.ORIGIN)) {
                strExtractDomain = capturedUrl.getHeaders().get(HttpHeaders.ORIGIN);
            }
            str3 = str2;
            if (str3 != null && !StringsKt.isBlank(str3)) {
                linkedHashMap5.put(HttpHeaders.REFERER, str2);
            }
            str4 = strExtractDomain;
            if (str4 != null && !StringsKt.isBlank(str4)) {
                linkedHashMap5.put(HttpHeaders.ORIGIN, strExtractDomain);
            }
            return new IframeVideoExtractor.ValidatedVideoCandidate(capturedUrl.getUrl(), mediaSourceType2, linkedHashMap5);
        }
        strExtractDomain = str30;
        str2 = capturedUrl.getHeaders().containsKey(HttpHeaders.REFERER) ? capturedUrl.getHeaders().get(HttpHeaders.REFERER) : str31;
        if (str34 == null) {
            if (capturedUrl.getHeaders().containsKey(HttpHeaders.ORIGIN)) {
                strExtractDomain = capturedUrl.getHeaders().get(HttpHeaders.ORIGIN);
            }
        } else if (capturedUrl.getHeaders().containsKey(HttpHeaders.ORIGIN)) {
            strExtractDomain = capturedUrl.getHeaders().get(HttpHeaders.ORIGIN);
        }
        str3 = str2;
        if (str3 != null) {
            linkedHashMap5.put(HttpHeaders.REFERER, str2);
        }
        str4 = strExtractDomain;
        if (str4 != null) {
            linkedHashMap5.put(HttpHeaders.ORIGIN, strExtractDomain);
        }
        return new IframeVideoExtractor.ValidatedVideoCandidate(capturedUrl.getUrl(), mediaSourceType2, linkedHashMap5);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int candidateSourceSortRank(String str) {
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = str.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "proxy_manifest", false, 2, (Object) null)) {
            return 0;
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "jwplayer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "dplayer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "player_hook", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "unpacked", false, 2, (Object) null)) {
            return 1;
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "network", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "xhr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "hook", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "console", false, 2, (Object) null)) {
            return 2;
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "json", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "config", false, 2, (Object) null)) {
            return 3;
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "master_derived", false, 2, (Object) null)) {
            return 4;
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "embed_scan", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "html", false, 2, (Object) null)) {
            return 5;
        }
        return StringsKt.contains$default((CharSequence) str2, (CharSequence) "script", false, 2, (Object) null) ? 6 : 7;
    }

    /* JADX WARN: Code duplicated, block: B:114:0x0350  */
    /* JADX WARN: Code duplicated, block: B:121:0x0376  */
    /* JADX WARN: Code duplicated, block: B:128:0x0393 A[Catch: all -> 0x017f, TRY_LEAVE, TryCatch #8 {all -> 0x017f, blocks: (B:55:0x01cb, B:57:0x01d3, B:58:0x01f3, B:60:0x01fb, B:67:0x020e, B:69:0x0233, B:62:0x0203, B:75:0x026a, B:77:0x0272, B:79:0x027a, B:81:0x0287, B:83:0x0294, B:85:0x02a1, B:92:0x02bd, B:94:0x02c5, B:96:0x02d6, B:98:0x02e3, B:100:0x02f0, B:108:0x0331, B:110:0x033f, B:117:0x0364, B:133:0x039e, B:135:0x03b0, B:137:0x03c4, B:143:0x03d1, B:145:0x03e3, B:147:0x03f5, B:150:0x03fe, B:152:0x0404, B:154:0x040a, B:157:0x0456, B:159:0x0465, B:161:0x047d, B:163:0x0495, B:165:0x04ad, B:167:0x04c5, B:171:0x04d9, B:173:0x04ea, B:176:0x0503, B:177:0x0506, B:126:0x037f, B:128:0x0393), top: B:276:0x01c9 }] */
    /* JADX WARN: Code duplicated, block: B:179:0x0509 A[Catch: all -> 0x0545, TRY_ENTER, TryCatch #2 {all -> 0x0545, blocks: (B:47:0x0162, B:53:0x0185, B:73:0x024e, B:90:0x02b2, B:106:0x0302, B:115:0x0351, B:155:0x0429, B:180:0x050b, B:179:0x0509), top: B:264:0x0162 }] */
    /* JADX WARN: Code duplicated, block: B:212:0x057d  */
    /* JADX WARN: Code duplicated, block: B:224:0x05ba  */
    /* JADX WARN: Code duplicated, block: B:228:0x05fd  */
    /* JADX WARN: Code duplicated, block: B:229:0x0600  */
    /* JADX WARN: Code duplicated, block: B:232:0x060f  */
    /* JADX WARN: Code duplicated, block: B:236:0x0628  */
    /* JADX WARN: Code duplicated, block: B:242:0x0642  */
    /* JADX WARN: Code duplicated, block: B:248:0x0667  */
    /* JADX WARN: Code duplicated, block: B:254:0x0682  */
    /* JADX WARN: Code duplicated, block: B:283:0x063d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:286:0x067d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:287:0x067b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:288:? A[LOOP:2: B:246:0x065f->B:288:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r15v30 */
    /* JADX WARN: Type inference failed for: r15v31, types: [com.gunes.tv.IframeVideoExtractor$ValidatedVideoCandidate, java.lang.Throwable] */
    /* JADX WARN: Type inference failed for: r15v33 */
    /* JADX WARN: Type inference failed for: r3v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v127 */
    /* JADX WARN: Type inference failed for: r3v128 */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v21 */
    /* JADX WARN: Type inference failed for: r3v22 */
    /* JADX WARN: Type inference failed for: r3v23 */
    /* JADX WARN: Type inference failed for: r3v24 */
    /* JADX WARN: Type inference failed for: r3v25 */
    /* JADX WARN: Type inference failed for: r3v32 */
    /* JADX WARN: Type inference failed for: r3v58, types: [boolean] */
    /* JADX WARN: Type inference failed for: r3v59 */
    /* JADX WARN: Type inference failed for: r3v60 */
    /* JADX WARN: Type inference failed for: r3v61 */
    public static final IframeVideoExtractor.ValidatedVideoCandidate validateVideoCandidate(IframeVideoExtractor iframeVideoExtractor, IframeVideoExtractor.CapturedUrl candidate) {
        CharSequence charSequence;
        CharSequence charSequence2;
        String str;
        String str2;
        MediaSourceType mediaSourceType;
        LinkedHashMap linkedHashMap;
        Iterator it;
        Object next;
        Map.Entry entry;
        Iterator it2;
        Object obj;
        Map.Entry entry2;
        String str3;
        Object next2;
        String str4;
        String str5;
        ?? IsBlank;
        Throwable th;
        boolean z;
        boolean z2;
        boolean z3;
        boolean z4;
        MediaSourceType mediaSourceType2;
        Map mapEmptyMap;
        ?? r15;
        IframeVideoExtractor.ValidatedVideoCandidate validatedVideoCandidateTryValidateCandidateWithAuth;
        ?? r3 = "invalid_hls_body";
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(candidate, "candidate");
        String webCookiesForCandidate = getWebCookiesForCandidate(iframeVideoExtractor, candidate.getUrl());
        String str6 = webCookiesForCandidate;
        boolean zIsBlank = StringsKt.isBlank(str6);
        String str7 = HttpHeaders.COOKIE;
        Map<String, String> headers = (zIsBlank || candidate.getHeaders().containsKey(HttpHeaders.COOKIE)) ? candidate.getHeaders() : MapsKt.plus(candidate.getHeaders(), MapsKt.mapOf(TuplesKt.to(HttpHeaders.COOKIE, webCookiesForCandidate)));
        String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
        if (StringsKt.isBlank(currentPageUrl)) {
            currentPageUrl = iframeVideoExtractor.getIframeUrl();
        }
        Map<String, String> mapBuildNavigationHeaders = IframeVideoExtractorWebViewKt.buildNavigationHeaders(iframeVideoExtractor, currentPageUrl, headers);
        String lowerCase = candidate.getUrl().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (IframeVideoExtractorNavigationKt.isAtvSecureVideoTokenEndpoint(iframeVideoExtractor, lowerCase)) {
            rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "atv_secure_token_endpoint");
            return null;
        }
        if (IframeVideoExtractorNavigationKt.isUnsignedAtvDaionManifestUrl(iframeVideoExtractor, candidate.getUrl())) {
            rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "atv_unsigned_manifest");
            return null;
        }
        try {
            charSequence = ".m3u8";
            try {
                charSequence2 = ".mpd";
                try {
                    Request.Builder builderAddHeader = new Request.Builder().url(candidate.getUrl()).get().addHeader("Accept", "*/*").addHeader("Cache-Control", "no-cache").addHeader(HttpHeaders.PRAGMA, "no-cache").addHeader(HttpHeaders.SEC_FETCH_SITE, "cross-site").addHeader(HttpHeaders.SEC_FETCH_MODE, "cors").addHeader(HttpHeaders.SEC_FETCH_DEST, "empty");
                    Iterator<Map.Entry<String, String>> it3 = mapBuildNavigationHeaders.entrySet().iterator();
                    while (it3.hasNext()) {
                        try {
                            Map.Entry<String, String> next3 = it3.next();
                            String key = next3.getKey();
                            String value = next3.getValue();
                            Iterator<Map.Entry<String, String>> it4 = it3;
                            str = str6;
                            try {
                                if (StringsKt.equals(key, HttpHeaders.X_REQUESTED_WITH, true)) {
                                    str5 = str7;
                                } else {
                                    if (StringsKt.equals(key, "sec-ch-ua", true)) {
                                        str5 = str7;
                                        try {
                                            if (!StringsKt.contains((CharSequence) value, (CharSequence) "Android WebView", true)) {
                                            }
                                        } catch (Exception e) {
                                            e = e;
                                            r3 = str5;
                                            String lowerCase2 = candidate.getUrl().toLowerCase(Locale.ROOT);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                            str2 = lowerCase2;
                                            if (!StringsKt.contains$default((CharSequence) str2, charSequence, false, 2, (Object) null)) {
                                                Log.i(TAG, "⚡ Video adayi dogrulama istisnasi [" + e.getClass().getSimpleName() + "], gercek video akisi dogrudan kabul ediliyor: " + StringsKt.take(candidate.getUrl(), 150));
                                                if (StringsKt.contains$default((CharSequence) str2, charSequence2, false, 2, (Object) null)) {
                                                    mediaSourceType = MediaSourceType.DASH;
                                                } else {
                                                    mediaSourceType = MediaSourceType.HLS;
                                                }
                                                linkedHashMap = new LinkedHashMap();
                                                if (!StringsKt.isBlank(str)) {
                                                    linkedHashMap.put(r3, webCookiesForCandidate);
                                                }
                                                it = candidate.getHeaders().entrySet().iterator();
                                                do {
                                                    if (!it.hasNext()) {
                                                        next = null;
                                                        break;
                                                    }
                                                    next = it.next();
                                                } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
                                                entry = (Map.Entry) next;
                                                if (entry != null) {
                                                    linkedHashMap.put(HttpHeaders.REFERER, str4);
                                                    Unit unit = Unit.INSTANCE;
                                                    Unit unit2 = Unit.INSTANCE;
                                                }
                                                it2 = candidate.getHeaders().entrySet().iterator();
                                                while (true) {
                                                    if (!it2.hasNext()) {
                                                        obj = null;
                                                        break;
                                                    }
                                                    next2 = it2.next();
                                                    if (StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true)) {
                                                        obj = next2;
                                                        break;
                                                    }
                                                }
                                                entry2 = (Map.Entry) obj;
                                                if (entry2 != null) {
                                                    linkedHashMap.put(HttpHeaders.ORIGIN, str3);
                                                    Unit unit3 = Unit.INSTANCE;
                                                    Unit unit4 = Unit.INSTANCE;
                                                }
                                                return new IframeVideoExtractor.ValidatedVideoCandidate(candidate.getUrl(), mediaSourceType, linkedHashMap);
                                            }
                                            Log.i(TAG, "⚡ Video adayi dogrulama istisnasi [" + e.getClass().getSimpleName() + "], gercek video akisi dogrudan kabul ediliyor: " + StringsKt.take(candidate.getUrl(), 150));
                                            if (StringsKt.contains$default((CharSequence) str2, charSequence2, false, 2, (Object) null)) {
                                                mediaSourceType = MediaSourceType.DASH;
                                            } else {
                                                mediaSourceType = MediaSourceType.HLS;
                                            }
                                            linkedHashMap = new LinkedHashMap();
                                            if (!StringsKt.isBlank(str)) {
                                                linkedHashMap.put(r3, webCookiesForCandidate);
                                            }
                                            it = candidate.getHeaders().entrySet().iterator();
                                            do {
                                                if (!it.hasNext()) {
                                                    next = null;
                                                    break;
                                                }
                                                next = it.next();
                                            } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
                                            entry = (Map.Entry) next;
                                            if (entry != null) {
                                                linkedHashMap.put(HttpHeaders.REFERER, str4);
                                                Unit unit5 = Unit.INSTANCE;
                                                Unit unit6 = Unit.INSTANCE;
                                            }
                                            it2 = candidate.getHeaders().entrySet().iterator();
                                            while (true) {
                                                if (!it2.hasNext()) {
                                                    obj = null;
                                                    break;
                                                }
                                                next2 = it2.next();
                                                if (StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true)) {
                                                    obj = next2;
                                                    break;
                                                }
                                            }
                                            entry2 = (Map.Entry) obj;
                                            if (entry2 != null) {
                                                linkedHashMap.put(HttpHeaders.ORIGIN, str3);
                                                Unit unit7 = Unit.INSTANCE;
                                                Unit unit8 = Unit.INSTANCE;
                                            }
                                            return new IframeVideoExtractor.ValidatedVideoCandidate(candidate.getUrl(), mediaSourceType, linkedHashMap);
                                            rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "exception_" + e.getClass().getSimpleName());
                                            return null;
                                        }
                                    } else {
                                        str5 = str7;
                                    }
                                    builderAddHeader.header(key, value);
                                }
                                it3 = it4;
                                str6 = str;
                                str7 = str5;
                            } catch (Exception e2) {
                                e = e2;
                                str5 = str7;
                                r3 = str5;
                                String lowerCase3 = candidate.getUrl().toLowerCase(Locale.ROOT);
                                Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                                str2 = lowerCase3;
                                if (!StringsKt.contains$default((CharSequence) str2, charSequence, false, 2, (Object) null)) {
                                    Log.i(TAG, "⚡ Video adayi dogrulama istisnasi [" + e.getClass().getSimpleName() + "], gercek video akisi dogrudan kabul ediliyor: " + StringsKt.take(candidate.getUrl(), 150));
                                    if (StringsKt.contains$default((CharSequence) str2, charSequence2, false, 2, (Object) null)) {
                                        mediaSourceType = MediaSourceType.DASH;
                                    } else {
                                        mediaSourceType = MediaSourceType.HLS;
                                    }
                                    linkedHashMap = new LinkedHashMap();
                                    if (!StringsKt.isBlank(str)) {
                                        linkedHashMap.put(r3, webCookiesForCandidate);
                                    }
                                    it = candidate.getHeaders().entrySet().iterator();
                                    do {
                                        if (!it.hasNext()) {
                                            next = null;
                                            break;
                                        }
                                        next = it.next();
                                    } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
                                    entry = (Map.Entry) next;
                                    if (entry != null) {
                                        linkedHashMap.put(HttpHeaders.REFERER, str4);
                                        Unit unit9 = Unit.INSTANCE;
                                        Unit unit10 = Unit.INSTANCE;
                                    }
                                    it2 = candidate.getHeaders().entrySet().iterator();
                                    while (true) {
                                        if (!it2.hasNext()) {
                                            obj = null;
                                            break;
                                        }
                                        next2 = it2.next();
                                        if (StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true)) {
                                            obj = next2;
                                            break;
                                        }
                                    }
                                    entry2 = (Map.Entry) obj;
                                    if (entry2 != null) {
                                        linkedHashMap.put(HttpHeaders.ORIGIN, str3);
                                        Unit unit11 = Unit.INSTANCE;
                                        Unit unit12 = Unit.INSTANCE;
                                    }
                                    return new IframeVideoExtractor.ValidatedVideoCandidate(candidate.getUrl(), mediaSourceType, linkedHashMap);
                                }
                                Log.i(TAG, "⚡ Video adayi dogrulama istisnasi [" + e.getClass().getSimpleName() + "], gercek video akisi dogrudan kabul ediliyor: " + StringsKt.take(candidate.getUrl(), 150));
                                if (StringsKt.contains$default((CharSequence) str2, charSequence2, false, 2, (Object) null)) {
                                    mediaSourceType = MediaSourceType.DASH;
                                } else {
                                    mediaSourceType = MediaSourceType.HLS;
                                }
                                linkedHashMap = new LinkedHashMap();
                                if (!StringsKt.isBlank(str)) {
                                    linkedHashMap.put(r3, webCookiesForCandidate);
                                }
                                it = candidate.getHeaders().entrySet().iterator();
                                do {
                                    if (!it.hasNext()) {
                                        next = null;
                                        break;
                                    }
                                    next = it.next();
                                } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
                                entry = (Map.Entry) next;
                                if (entry != null) {
                                    linkedHashMap.put(HttpHeaders.REFERER, str4);
                                    Unit unit13 = Unit.INSTANCE;
                                    Unit unit14 = Unit.INSTANCE;
                                }
                                it2 = candidate.getHeaders().entrySet().iterator();
                                while (true) {
                                    if (!it2.hasNext()) {
                                        obj = null;
                                        break;
                                    }
                                    next2 = it2.next();
                                    if (StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true)) {
                                        obj = next2;
                                        break;
                                    }
                                }
                                entry2 = (Map.Entry) obj;
                                if (entry2 != null) {
                                    linkedHashMap.put(HttpHeaders.ORIGIN, str3);
                                    Unit unit15 = Unit.INSTANCE;
                                    Unit unit16 = Unit.INSTANCE;
                                }
                                return new IframeVideoExtractor.ValidatedVideoCandidate(candidate.getUrl(), mediaSourceType, linkedHashMap);
                                rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "exception_" + e.getClass().getSimpleName());
                                return null;
                            }
                        } catch (Exception e3) {
                            e = e3;
                            str = str6;
                        }
                    }
                    try {
                        str = str6;
                        String str8 = str7;
                        Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderAddHeader.build()).execute();
                        try {
                            Response response = responseExecute;
                            String url = response.request().url().getUrl();
                            String strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                            if (strHeader$default == null) {
                                strHeader$default = "";
                            }
                            String lowerCase4 = strHeader$default.toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                            String string = StringsKt.trim((CharSequence) response.peekBody(2048L).string()).toString();
                            String string2 = StringsKt.trim((CharSequence) response.peekBody(32768L).string()).toString();
                            String lowerCase5 = string.toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                            try {
                                if (!response.getIsSuccessful()) {
                                    if (response.code() == 429) {
                                        Log.w(TAG, "Video adayi gecici olarak dogrulanamadi [http_429]: " + StringsKt.take(candidate.getUrl(), 180));
                                        r15 = 0;
                                    } else {
                                        if ((response.code() == 403 || response.code() == 401) && (validatedVideoCandidateTryValidateCandidateWithAuth = tryValidateCandidateWithAuth(iframeVideoExtractor, candidate, mapBuildNavigationHeaders, webCookiesForCandidate)) != null) {
                                            CloseableKt.closeFinally(responseExecute, null);
                                            return validatedVideoCandidateTryValidateCandidateWithAuth;
                                        }
                                        rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "http_" + response.code());
                                        if (!StringsKt.equals(url, candidate.getUrl(), true)) {
                                            rejectVideoCandidate(iframeVideoExtractor, url, "http_" + response.code());
                                        }
                                    }
                                    CloseableKt.closeFinally(responseExecute, r15);
                                    return r15;
                                }
                                boolean z5 = StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) NanoHTTPD.MIME_HTML, false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase5, "<!doctype html", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase5, "<html", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) "<body", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) "http 403", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) "forbidden", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) "access denied", false, 2, (Object) null);
                                if (StringsKt.startsWith$default(lowerCase5, "(function(){", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase5, "(()=>", false, 2, (Object) null)) {
                                    z = z5;
                                } else {
                                    z = z5;
                                    if (!StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) "popup_enabled", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) "bar_enabled", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) "limited-time deal", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) "claim your discount", false, 2, (Object) null)) {
                                        z2 = false;
                                    }
                                    boolean zContains$default = StringsKt.contains$default((CharSequence) lowerCase, charSequence, false, 2, (Object) null);
                                    boolean z6 = z2;
                                    boolean zContains$default2 = StringsKt.contains$default((CharSequence) lowerCase, charSequence2, false, 2, (Object) null);
                                    if (!StringsKt.contains$default((CharSequence) string, (CharSequence) "#EXTM3U", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) string, (CharSequence) "#EXT-X-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) string, (CharSequence) "#EXTINF", false, 2, (Object) null)) {
                                        z3 = true;
                                    } else {
                                        z3 = false;
                                    }
                                    boolean z7 = z3;
                                    if (!StringsKt.contains$default((CharSequence) string, (CharSequence) "<MPD", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) string, (CharSequence) "urn:mpeg:dash", false, 2, (Object) null)) {
                                        z4 = true;
                                    } else {
                                        z4 = false;
                                    }
                                    if ((z && !z6) || z7 || z4) {
                                        if (zContains$default && !z7) {
                                            if (!StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) "mpegurl", false, 2, (Object) null)) {
                                                rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "invalid_hls_body");
                                                if (!StringsKt.equals(url, candidate.getUrl(), true)) {
                                                    rejectVideoCandidate(iframeVideoExtractor, url, "invalid_hls_body");
                                                }
                                            }
                                        }
                                        if (zContains$default2 && !z4) {
                                            if (!StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) DownloadRequest.TYPE_DASH, false, 2, (Object) null)) {
                                                rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "invalid_dash_body");
                                                if (!StringsKt.equals(url, candidate.getUrl(), true)) {
                                                    rejectVideoCandidate(iframeVideoExtractor, url, "invalid_dash_body");
                                                }
                                            }
                                        }
                                        if (z7 && hasHlsReferencedAudio(iframeVideoExtractor, string2) && !validateHlsReferencedAudio(iframeVideoExtractor, candidate, string2, mapBuildNavigationHeaders)) {
                                            Log.w(TAG, "⚠️ HLS master audio doğrulaması başarısız oldu, ancak video akışı yine de kabul ediliyor: " + StringsKt.take(candidate.getUrl(), 150));
                                        }
                                        Log.d(TAG, "✅ Video adayi dogrulandi [" + response.code() + "] " + StringsKt.take(candidate.getUrl(), 150));
                                        if (z7 || StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) "mpegurl", false, 2, (Object) null)) {
                                            mediaSourceType2 = MediaSourceType.HLS;
                                        } else {
                                            String lowerCase6 = url.toLowerCase(Locale.ROOT);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase6, "toLowerCase(...)");
                                            if (StringsKt.contains$default((CharSequence) lowerCase6, charSequence, false, 2, (Object) null)) {
                                                mediaSourceType2 = MediaSourceType.HLS;
                                            } else {
                                                String lowerCase7 = url.toLowerCase(Locale.ROOT);
                                                Intrinsics.checkNotNullExpressionValue(lowerCase7, "toLowerCase(...)");
                                                if (StringsKt.contains$default((CharSequence) lowerCase7, (CharSequence) "master.txt", false, 2, (Object) null)) {
                                                    mediaSourceType2 = MediaSourceType.HLS;
                                                } else {
                                                    String lowerCase8 = url.toLowerCase(Locale.ROOT);
                                                    Intrinsics.checkNotNullExpressionValue(lowerCase8, "toLowerCase(...)");
                                                    if (StringsKt.contains$default((CharSequence) lowerCase8, (CharSequence) "playlist.txt", false, 2, (Object) null)) {
                                                        mediaSourceType2 = MediaSourceType.HLS;
                                                    } else {
                                                        String lowerCase9 = url.toLowerCase(Locale.ROOT);
                                                        Intrinsics.checkNotNullExpressionValue(lowerCase9, "toLowerCase(...)");
                                                        if (StringsKt.contains$default((CharSequence) lowerCase9, (CharSequence) "/hls/", false, 2, (Object) null)) {
                                                            String lowerCase10 = url.toLowerCase(Locale.ROOT);
                                                            Intrinsics.checkNotNullExpressionValue(lowerCase10, "toLowerCase(...)");
                                                            if (StringsKt.endsWith$default(lowerCase10, ".txt", false, 2, (Object) null)) {
                                                                mediaSourceType2 = MediaSourceType.HLS;
                                                            }
                                                        }
                                                        if (z4 == 0 && !StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) DownloadRequest.TYPE_DASH, false, 2, (Object) null)) {
                                                            String lowerCase11 = url.toLowerCase(Locale.ROOT);
                                                            Intrinsics.checkNotNullExpressionValue(lowerCase11, "toLowerCase(...)");
                                                            mediaSourceType2 = StringsKt.contains$default((CharSequence) lowerCase11, charSequence2, false, 2, (Object) null) ? MediaSourceType.DASH : MediaSourceType.PROGRESSIVE;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Log.d(TAG, "Validated video candidate format: " + mediaSourceType2);
                                        IsBlank = StringsKt.isBlank(webCookiesForCandidate);
                                        try {
                                            if (IsBlank == 0) {
                                                String str9 = str8;
                                                mapEmptyMap = MapsKt.mapOf(TuplesKt.to(str9, webCookiesForCandidate));
                                                IsBlank = str9;
                                            } else {
                                                IsBlank = str8;
                                                mapEmptyMap = MapsKt.emptyMap();
                                            }
                                            IframeVideoExtractor.ValidatedVideoCandidate validatedVideoCandidate = new IframeVideoExtractor.ValidatedVideoCandidate(url, mediaSourceType2, mapEmptyMap);
                                            CloseableKt.closeFinally(responseExecute, null);
                                            return validatedVideoCandidate;
                                        } catch (Throwable th2) {
                                            th = th2;
                                            th = th;
                                            r3 = IsBlank;
                                            try {
                                                throw th;
                                            } catch (Throwable th3) {
                                                CloseableKt.closeFinally(responseExecute, th);
                                                throw th3;
                                            }
                                        }
                                    }
                                    rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "html_or_script");
                                    if (!StringsKt.equals(url, candidate.getUrl(), true)) {
                                        rejectVideoCandidate(iframeVideoExtractor, url, "html_or_script");
                                    }
                                }
                                z2 = true;
                                boolean zContains$default3 = StringsKt.contains$default((CharSequence) lowerCase, charSequence, false, 2, (Object) null);
                                boolean z8 = z2;
                                boolean zContains$default4 = StringsKt.contains$default((CharSequence) lowerCase, charSequence2, false, 2, (Object) null);
                                if (StringsKt.contains$default((CharSequence) string, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                    z3 = true;
                                } else {
                                    z3 = true;
                                }
                                boolean z9 = z3;
                                if (StringsKt.contains$default((CharSequence) string, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                    z4 = true;
                                } else {
                                    z4 = true;
                                }
                                if (z) {
                                    rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "html_or_script");
                                    if (!StringsKt.equals(url, candidate.getUrl(), true)) {
                                        rejectVideoCandidate(iframeVideoExtractor, url, "html_or_script");
                                    }
                                } else {
                                    rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "html_or_script");
                                    if (!StringsKt.equals(url, candidate.getUrl(), true)) {
                                        rejectVideoCandidate(iframeVideoExtractor, url, "html_or_script");
                                    }
                                }
                                r15 = 0;
                                CloseableKt.closeFinally(responseExecute, r15);
                                return r15;
                            } catch (Throwable th4) {
                                th = th4;
                                r3 = str8;
                                throw th;
                            }
                        } catch (Throwable th5) {
                            th = th5;
                            IsBlank = str8;
                        }
                    } catch (Exception e4) {
                        e = e4;
                        String lowerCase12 = candidate.getUrl().toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase12, "toLowerCase(...)");
                        str2 = lowerCase12;
                        if ((!StringsKt.contains$default((CharSequence) str2, charSequence, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, charSequence2, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "index-v1", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "master.txt", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "playlist.txt", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream.php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "m.php", false, 2, (Object) null)) || IframeVideoExtractorWebViewKt.isAdUrl(iframeVideoExtractor, candidate.getUrl())) {
                            rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "exception_" + e.getClass().getSimpleName());
                            return null;
                        }
                        Log.i(TAG, "⚡ Video adayi dogrulama istisnasi [" + e.getClass().getSimpleName() + "], gercek video akisi dogrudan kabul ediliyor: " + StringsKt.take(candidate.getUrl(), 150));
                        if (StringsKt.contains$default((CharSequence) str2, charSequence2, false, 2, (Object) null)) {
                            mediaSourceType = MediaSourceType.DASH;
                        } else {
                            mediaSourceType = MediaSourceType.HLS;
                        }
                        linkedHashMap = new LinkedHashMap();
                        if (!StringsKt.isBlank(str)) {
                            linkedHashMap.put(r3, webCookiesForCandidate);
                        }
                        it = candidate.getHeaders().entrySet().iterator();
                        do {
                            if (!it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                        } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
                        entry = (Map.Entry) next;
                        if (entry != null && (str4 = (String) entry.getValue()) != null) {
                            linkedHashMap.put(HttpHeaders.REFERER, str4);
                            Unit unit17 = Unit.INSTANCE;
                            Unit unit18 = Unit.INSTANCE;
                        }
                        it2 = candidate.getHeaders().entrySet().iterator();
                        while (true) {
                            if (!it2.hasNext()) {
                                obj = null;
                                break;
                            }
                            next2 = it2.next();
                            if (StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true)) {
                                obj = next2;
                                break;
                            }
                        }
                        entry2 = (Map.Entry) obj;
                        if (entry2 != null && (str3 = (String) entry2.getValue()) != null) {
                            linkedHashMap.put(HttpHeaders.ORIGIN, str3);
                            Unit unit19 = Unit.INSTANCE;
                            Unit unit110 = Unit.INSTANCE;
                        }
                        return new IframeVideoExtractor.ValidatedVideoCandidate(candidate.getUrl(), mediaSourceType, linkedHashMap);
                    }
                } catch (Exception e5) {
                    e = e5;
                    str = str6;
                    r3 = str7;
                    String lowerCase13 = candidate.getUrl().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase13, "toLowerCase(...)");
                    str2 = lowerCase13;
                    if (!StringsKt.contains$default((CharSequence) str2, charSequence, false, 2, (Object) null)) {
                        Log.i(TAG, "⚡ Video adayi dogrulama istisnasi [" + e.getClass().getSimpleName() + "], gercek video akisi dogrudan kabul ediliyor: " + StringsKt.take(candidate.getUrl(), 150));
                        if (StringsKt.contains$default((CharSequence) str2, charSequence2, false, 2, (Object) null)) {
                            mediaSourceType = MediaSourceType.DASH;
                        } else {
                            mediaSourceType = MediaSourceType.HLS;
                        }
                        linkedHashMap = new LinkedHashMap();
                        if (!StringsKt.isBlank(str)) {
                            linkedHashMap.put(r3, webCookiesForCandidate);
                        }
                        it = candidate.getHeaders().entrySet().iterator();
                        do {
                            if (!it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                        } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
                        entry = (Map.Entry) next;
                        if (entry != null) {
                            linkedHashMap.put(HttpHeaders.REFERER, str4);
                            Unit unit111 = Unit.INSTANCE;
                            Unit unit112 = Unit.INSTANCE;
                        }
                        it2 = candidate.getHeaders().entrySet().iterator();
                        while (true) {
                            if (!it2.hasNext()) {
                                obj = null;
                                break;
                            }
                            next2 = it2.next();
                            if (StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true)) {
                                obj = next2;
                                break;
                            }
                        }
                        entry2 = (Map.Entry) obj;
                        if (entry2 != null) {
                            linkedHashMap.put(HttpHeaders.ORIGIN, str3);
                            Unit unit113 = Unit.INSTANCE;
                            Unit unit114 = Unit.INSTANCE;
                        }
                        return new IframeVideoExtractor.ValidatedVideoCandidate(candidate.getUrl(), mediaSourceType, linkedHashMap);
                    }
                    Log.i(TAG, "⚡ Video adayi dogrulama istisnasi [" + e.getClass().getSimpleName() + "], gercek video akisi dogrudan kabul ediliyor: " + StringsKt.take(candidate.getUrl(), 150));
                    if (StringsKt.contains$default((CharSequence) str2, charSequence2, false, 2, (Object) null)) {
                        mediaSourceType = MediaSourceType.DASH;
                    } else {
                        mediaSourceType = MediaSourceType.HLS;
                    }
                    linkedHashMap = new LinkedHashMap();
                    if (!StringsKt.isBlank(str)) {
                        linkedHashMap.put(r3, webCookiesForCandidate);
                    }
                    it = candidate.getHeaders().entrySet().iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
                    entry = (Map.Entry) next;
                    if (entry != null) {
                        linkedHashMap.put(HttpHeaders.REFERER, str4);
                        Unit unit115 = Unit.INSTANCE;
                        Unit unit116 = Unit.INSTANCE;
                    }
                    it2 = candidate.getHeaders().entrySet().iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            obj = null;
                            break;
                        }
                        next2 = it2.next();
                        if (StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true)) {
                            obj = next2;
                            break;
                        }
                    }
                    entry2 = (Map.Entry) obj;
                    if (entry2 != null) {
                        linkedHashMap.put(HttpHeaders.ORIGIN, str3);
                        Unit unit117 = Unit.INSTANCE;
                        Unit unit118 = Unit.INSTANCE;
                    }
                    return new IframeVideoExtractor.ValidatedVideoCandidate(candidate.getUrl(), mediaSourceType, linkedHashMap);
                    rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "exception_" + e.getClass().getSimpleName());
                    return null;
                }
            } catch (Exception e6) {
                e = e6;
                charSequence2 = ".mpd";
                str = str6;
                r3 = str7;
                String lowerCase14 = candidate.getUrl().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase14, "toLowerCase(...)");
                str2 = lowerCase14;
                if (!StringsKt.contains$default((CharSequence) str2, charSequence, false, 2, (Object) null)) {
                    Log.i(TAG, "⚡ Video adayi dogrulama istisnasi [" + e.getClass().getSimpleName() + "], gercek video akisi dogrudan kabul ediliyor: " + StringsKt.take(candidate.getUrl(), 150));
                    if (StringsKt.contains$default((CharSequence) str2, charSequence2, false, 2, (Object) null)) {
                        mediaSourceType = MediaSourceType.DASH;
                    } else {
                        mediaSourceType = MediaSourceType.HLS;
                    }
                    linkedHashMap = new LinkedHashMap();
                    if (!StringsKt.isBlank(str)) {
                        linkedHashMap.put(r3, webCookiesForCandidate);
                    }
                    it = candidate.getHeaders().entrySet().iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
                    entry = (Map.Entry) next;
                    if (entry != null) {
                        linkedHashMap.put(HttpHeaders.REFERER, str4);
                        Unit unit119 = Unit.INSTANCE;
                        Unit unit1110 = Unit.INSTANCE;
                    }
                    it2 = candidate.getHeaders().entrySet().iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            obj = null;
                            break;
                        }
                        next2 = it2.next();
                        if (StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true)) {
                            obj = next2;
                            break;
                        }
                    }
                    entry2 = (Map.Entry) obj;
                    if (entry2 != null) {
                        linkedHashMap.put(HttpHeaders.ORIGIN, str3);
                        Unit unit1111 = Unit.INSTANCE;
                        Unit unit1112 = Unit.INSTANCE;
                    }
                    return new IframeVideoExtractor.ValidatedVideoCandidate(candidate.getUrl(), mediaSourceType, linkedHashMap);
                }
                Log.i(TAG, "⚡ Video adayi dogrulama istisnasi [" + e.getClass().getSimpleName() + "], gercek video akisi dogrudan kabul ediliyor: " + StringsKt.take(candidate.getUrl(), 150));
                if (StringsKt.contains$default((CharSequence) str2, charSequence2, false, 2, (Object) null)) {
                    mediaSourceType = MediaSourceType.DASH;
                } else {
                    mediaSourceType = MediaSourceType.HLS;
                }
                linkedHashMap = new LinkedHashMap();
                if (!StringsKt.isBlank(str)) {
                    linkedHashMap.put(r3, webCookiesForCandidate);
                }
                it = candidate.getHeaders().entrySet().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
                entry = (Map.Entry) next;
                if (entry != null) {
                    linkedHashMap.put(HttpHeaders.REFERER, str4);
                    Unit unit1113 = Unit.INSTANCE;
                    Unit unit1114 = Unit.INSTANCE;
                }
                it2 = candidate.getHeaders().entrySet().iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        obj = null;
                        break;
                    }
                    next2 = it2.next();
                    if (StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true)) {
                        obj = next2;
                        break;
                    }
                }
                entry2 = (Map.Entry) obj;
                if (entry2 != null) {
                    linkedHashMap.put(HttpHeaders.ORIGIN, str3);
                    Unit unit1115 = Unit.INSTANCE;
                    Unit unit1116 = Unit.INSTANCE;
                }
                return new IframeVideoExtractor.ValidatedVideoCandidate(candidate.getUrl(), mediaSourceType, linkedHashMap);
                rejectVideoCandidate(iframeVideoExtractor, candidate.getUrl(), "exception_" + e.getClass().getSimpleName());
                return null;
            }
        } catch (Exception e7) {
            e = e7;
            charSequence = ".m3u8";
        }
    }

    private static final boolean hasHlsReferencedAudio(IframeVideoExtractor iframeVideoExtractor, String str) {
        for (String str2 : StringsKt.lineSequence(str)) {
            if (StringsKt.contains((CharSequence) str2, (CharSequence) "#EXT-X-MEDIA", true) && StringsKt.contains((CharSequence) str2, (CharSequence) "TYPE=AUDIO", true) && StringsKt.contains((CharSequence) str2, (CharSequence) "URI=", true)) {
                return true;
            }
        }
        return false;
    }

    private static final boolean validateHlsReferencedAudio(final IframeVideoExtractor iframeVideoExtractor, final IframeVideoExtractor.CapturedUrl capturedUrl, String str, Map<String, String> map) {
        List<String> list = SequencesKt.toList(SequencesKt.take(SequencesKt.distinct(SequencesKt.filter(SequencesKt.map(SequencesKt.mapNotNull(SequencesKt.filter(StringsKt.lineSequence(str), new Function1() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(IframeVideoExtractorResultKt.validateHlsReferencedAudio$lambda$0((String) obj));
            }
        }), new Function1() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return IframeVideoExtractorResultKt.validateHlsReferencedAudio$lambda$1((String) obj);
            }
        }), new Function1() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return IframeVideoExtractorResultKt.validateHlsReferencedAudio$lambda$2(iframeVideoExtractor, capturedUrl, (String) obj);
            }
        }), new Function1() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(IframeVideoExtractorResultKt.validateHlsReferencedAudio$lambda$3((String) obj));
            }
        })), 2));
        if (list.isEmpty()) {
            return true;
        }
        for (String str2 : list) {
            try {
                Request.Builder builderAddHeader = new Request.Builder().url(str2).get().addHeader("Accept", "*/*").addHeader("Cache-Control", "no-cache");
                for (Map.Entry<String, String> entry : map.entrySet()) {
                    builderAddHeader.addHeader(entry.getKey(), entry.getValue());
                }
                Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderAddHeader.build()).execute();
                try {
                    Response response = responseExecute;
                    if (response.code() == 429) {
                        Log.w(TAG, "HLS master audio gecici olarak dogrulanamadi [http_429]: " + StringsKt.take(str2, 180));
                    } else if (!response.getIsSuccessful()) {
                        Log.w(TAG, "HLS master audio dogrulanamadi [http_" + response.code() + "]: " + StringsKt.take(str2, 180));
                    } else {
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(responseExecute, null);
                    }
                    CloseableKt.closeFinally(responseExecute, null);
                    return false;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(responseExecute, th);
                        throw th2;
                    }
                }
            } catch (Exception e) {
                Log.w(TAG, "HLS master audio dogrulama hatasi: " + e.getMessage());
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean validateHlsReferencedAudio$lambda$0(String line) {
        Intrinsics.checkNotNullParameter(line, "line");
        String str = line;
        return StringsKt.contains((CharSequence) str, (CharSequence) "#EXT-X-MEDIA", true) && StringsKt.contains((CharSequence) str, (CharSequence) "TYPE=AUDIO", true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String validateHlsReferencedAudio$lambda$1(String line) {
        List<String> groupValues;
        Intrinsics.checkNotNullParameter(line, "line");
        MatchResult matchResultFind$default = Regex.find$default(new Regex("URI=\"([^\"]+)\""), line, 0, 2, null);
        if (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null) {
            return null;
        }
        return (String) CollectionsKt.getOrNull(groupValues, 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String validateHlsReferencedAudio$lambda$2(IframeVideoExtractor iframeVideoExtractor, IframeVideoExtractor.CapturedUrl capturedUrl, String rawUrl) {
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        return IframeVideoExtractorNavigationKt.normalizeCandidateUrlAgainst(iframeVideoExtractor, rawUrl, capturedUrl.getUrl());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean validateHlsReferencedAudio$lambda$3(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return !StringsKt.isBlank(it);
    }

    /* JADX WARN: Code duplicated, block: B:64:0x0114  */
    public static final boolean isApiStyleVideoEndpoint(IframeVideoExtractor iframeVideoExtractor, String lowerUrl) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(lowerUrl, "lowerUrl");
        if (IframeVideoExtractorWebViewKt.isAdUrl(iframeVideoExtractor, lowerUrl)) {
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
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(lowerUrl));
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
        String lowerCase = path.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String query = uri != null ? uri.getQuery() : null;
        String lowerCase2 = (query != null ? query : "").toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        String str = lowerCase;
        if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "/list/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/m3u/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/playlist/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/source/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/stream/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/play/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/video/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "m.php", false, 2, (Object) null)) {
            if (!StringsKt.endsWith$default(lowerCase, ".php", false, 2, (Object) null)) {
                return StringsKt.contains$default((CharSequence) str, (CharSequence) "player", false, 2, (Object) null) ? false : false;
            }
            String str2 = lowerCase2;
            if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "v=", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "id=", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "file=", false, 2, (Object) null)) {
                if (StringsKt.contains$default((CharSequence) str, (CharSequence) "player", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".js", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".css", false, 2, (Object) null)) {
                    return false;
                }
            }
        }
        return true;
    }

    public static final void resolvePhpVideoUrl(final IframeVideoExtractor iframeVideoExtractor, final String phpUrl) {
        String currentPageUrl;
        String strExtractDomain;
        String str = "";
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(phpUrl, "phpUrl");
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        final String strNormalizeCandidateUrl = IframeVideoExtractorNavigationKt.normalizeCandidateUrl(iframeVideoExtractor, phpUrl);
        if (StringsKt.isBlank(strNormalizeCandidateUrl)) {
            return;
        }
        final String lowerCase = strNormalizeCandidateUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(iframeVideoExtractor, strNormalizeCandidateUrl)) {
            Log.d(TAG, "PHP resolve atlandi [analytics]: " + StringsKt.take(strNormalizeCandidateUrl, 150));
            return;
        }
        if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "/iframe.php", false, 2, (Object) null)) {
            Log.d(TAG, "PHP resolve atlandi [iframe_page]: " + StringsKt.take(strNormalizeCandidateUrl, 150));
            return;
        }
        ConcurrentHashMap.KeySetView<String, Boolean> resolvedPhpUrls$app_release = iframeVideoExtractor.getResolvedPhpUrls$app_release();
        Intrinsics.checkNotNullExpressionValue(resolvedPhpUrls$app_release, "<get-resolvedPhpUrls>(...)");
        ConcurrentHashMap.KeySetView<String, Boolean> keySetView = resolvedPhpUrls$app_release;
        if (!(keySetView instanceof Collection) || !keySetView.isEmpty()) {
            Iterator<T> it = keySetView.iterator();
            while (it.hasNext()) {
                if (StringsKt.equals((String) it.next(), strNormalizeCandidateUrl, true)) {
                    return;
                }
            }
        }
        Long l = iframeVideoExtractor.getPhpResolveRetryAfterMs$app_release().get(lowerCase);
        if ((l != null ? l.longValue() : 0L) > System.currentTimeMillis()) {
            Log.d(TAG, "PHP resolve cooldown aktif: " + StringsKt.take(strNormalizeCandidateUrl, 150));
            return;
        }
        if (!iframeVideoExtractor.getResolvingPhpUrls$app_release().add(lowerCase)) {
            Log.d(TAG, "PHP resolve zaten suruyor: " + StringsKt.take(strNormalizeCandidateUrl, 150));
            return;
        }
        try {
            String cookie = CookieManager.getInstance().getCookie(strNormalizeCandidateUrl);
            if (cookie != null) {
                str = cookie;
            }
        } catch (Exception unused) {
        }
        String resolvedIframeUserAgent = iframeVideoExtractor.getResolvedIframeUserAgent();
        String str2 = StringsKt.isBlank(resolvedIframeUserAgent) ? null : resolvedIframeUserAgent;
        if (str2 == null) {
            str2 = IframeVideoExtractorConstantsKt.MOBILE_CHROME_USER_AGENT;
        }
        final String str3 = str2;
        IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, strNormalizeCandidateUrl);
        String lastProxiedFrameUrl = iframeVideoExtractor.getLastProxiedFrameUrl();
        if (lastProxiedFrameUrl == null || !(!StringsKt.isBlank(lastProxiedFrameUrl))) {
            currentPageUrl = !StringsKt.isBlank(iframeVideoExtractor.getCurrentPageUrl()) ? iframeVideoExtractor.getCurrentPageUrl() : iframeVideoExtractor.getIframeUrl();
        } else {
            currentPageUrl = iframeVideoExtractor.getLastProxiedFrameUrl();
            Intrinsics.checkNotNull(currentPageUrl);
        }
        final String str4 = currentPageUrl;
        if (StringsKt.isBlank(str4)) {
            String currentPageUrl2 = iframeVideoExtractor.getCurrentPageUrl();
            if (StringsKt.isBlank(currentPageUrl2)) {
                currentPageUrl2 = iframeVideoExtractor.getIframeUrl();
            }
            strExtractDomain = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, currentPageUrl2);
        } else {
            strExtractDomain = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, str4);
        }
        final String str5 = strExtractDomain;
        final String str6 = str;
        new Thread(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                IframeVideoExtractorResultKt.resolvePhpVideoUrl$lambda$3(strNormalizeCandidateUrl, str4, str3, str6, iframeVideoExtractor, lowerCase, str5, phpUrl);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:212:0x067c  */
    public static final void resolvePhpVideoUrl$lambda$3(final String str, final String str2, String str3, final String str4, final IframeVideoExtractor iframeVideoExtractor, String str5, final String str6, final String str7) throws Throwable {
        Response response;
        Throwable th;
        final IframeVideoExtractor iframeVideoExtractor2;
        final String str8;
        Throwable th2;
        int i;
        boolean z;
        Throwable th3;
        String str9;
        String strString;
        final String str10 = str2;
        try {
            try {
                Request.Builder builderAddHeader = new Request.Builder().url(str).get().addHeader(HttpHeaders.REFERER, str10).addHeader("User-Agent", str3).addHeader("Accept", "*/*");
                if (!StringsKt.isBlank(str6)) {
                    builderAddHeader.addHeader(HttpHeaders.ORIGIN, str6);
                }
                if (!StringsKt.isBlank(str4)) {
                    builderAddHeader.addHeader(HttpHeaders.COOKIE, str4);
                }
                try {
                    Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderAddHeader.build()).execute();
                    try {
                        Response response2 = responseExecute;
                        final String url = response2.request().url().getUrl();
                        try {
                            String str11 = "ifBlank(...)";
                            String strHeader$default = Response.header$default(response2, "Content-Type", null, 2, null);
                            if (strHeader$default == null) {
                                strHeader$default = "";
                            }
                            String lowerCase = strHeader$default.toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                            String strString2 = response2.peekBody(2048L).string();
                            Log.d(TAG, "🔗 PHP resolve: " + StringsKt.take(str7, 100) + " → " + StringsKt.take(url, 150) + " [" + response2.code() + "] CT=" + lowerCase);
                            try {
                                if (response2.getIsSuccessful()) {
                                    String lowerCase2 = url.toLowerCase(Locale.ROOT);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                    boolean z2 = false;
                                    boolean z3 = StringsKt.contains$default((CharSequence) strString2, (CharSequence) "#EXTM3U", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) strString2, (CharSequence) "#EXT-X-", false, 2, (Object) null);
                                    boolean z4 = StringsKt.contains$default((CharSequence) strString2, (CharSequence) "<MPD", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) strString2, (CharSequence) "urn:mpeg:dash", false, 2, (Object) null);
                                    if (z3) {
                                        try {
                                            Log.d(TAG, "📄 PHP HLS manifest (ilk 2048): " + StringsKt.take(strString2, 2048));
                                            try {
                                                strString = response2.peekBody(32768L).string();
                                            } catch (Exception unused) {
                                                strString = strString2;
                                            }
                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                            str8 = str2;
                                            parseSubtitlesFromHlsManifest(iframeVideoExtractor2, strString, str, str8, str4);
                                        } catch (Throwable th4) {
                                            th = th4;
                                            response = responseExecute;
                                            th = th;
                                            try {
                                                throw th;
                                            } catch (Throwable th5) {
                                                CloseableKt.closeFinally(response, th);
                                                throw th5;
                                            }
                                        }
                                    } else {
                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                        str8 = str2;
                                    }
                                    final boolean z5 = z3;
                                    try {
                                        final boolean zContains$default = StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "mpegurl", false, 2, (Object) null);
                                        boolean zContains$default2 = StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) DownloadRequest.TYPE_DASH, false, 2, (Object) null);
                                        List<String> video_patterns = IframeVideoExtractorConstantsKt.getVIDEO_PATTERNS();
                                        if ((video_patterns instanceof Collection) && video_patterns.isEmpty()) {
                                            boolean z6 = zContains$default2;
                                            if (z5) {
                                                th2 = null;
                                                i = 200;
                                                Log.d(TAG, "🎯 PHP endpoint HLS/DASH içerik döndü, URL'i stream olarak kullan: " + StringsKt.take(str7, i));
                                                str10 = str5;
                                                Boolean.valueOf(iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda1
                                                    @Override // java.lang.Runnable
                                                    public final void run() {
                                                        IframeVideoExtractorResultKt.resolvePhpVideoUrl$lambda$3$1$2(z5, zContains$default, iframeVideoExtractor, str10, str, str7, str2, str6, str4);
                                                    }
                                                }));
                                            } else {
                                                th2 = null;
                                                i = 200;
                                                Log.d(TAG, "🎯 PHP endpoint HLS/DASH içerik döndü, URL'i stream olarak kullan: " + StringsKt.take(str7, i));
                                                str10 = str5;
                                                Boolean.valueOf(iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda1
                                                    @Override // java.lang.Runnable
                                                    public final void run() {
                                                        IframeVideoExtractorResultKt.resolvePhpVideoUrl$lambda$3$1$2(z5, zContains$default, iframeVideoExtractor, str10, str, str7, str2, str6, str4);
                                                    }
                                                }));
                                            }
                                            Unit unit = Unit.INSTANCE;
                                            CloseableKt.closeFinally(responseExecute, th2);
                                        } else {
                                            Iterator it = video_patterns.iterator();
                                            while (true) {
                                                if (it.hasNext()) {
                                                    String str12 = (String) it.next();
                                                    Iterator it2 = it;
                                                    boolean z7 = zContains$default2;
                                                    if (StringsKt.contains$default((CharSequence) str12, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str12, (CharSequence) ".srt", false, 2, (Object) null) || !StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) str12, false, 2, (Object) null)) {
                                                        it = it2;
                                                        zContains$default2 = z7;
                                                    } else {
                                                        Log.d(TAG, "🎯 PHP → Video URL: " + StringsKt.take(url, 200));
                                                        Boolean.valueOf(iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda16
                                                            @Override // java.lang.Runnable
                                                            public final void run() {
                                                                IframeVideoExtractorResultKt.resolvePhpVideoUrl$lambda$3$1$1(iframeVideoExtractor2, url, str8);
                                                            }
                                                        }));
                                                    }
                                                } else {
                                                    boolean z8 = zContains$default2;
                                                    try {
                                                        if (z5 || z4 || zContains$default) {
                                                            th2 = null;
                                                            i = 200;
                                                        } else {
                                                            if (z8) {
                                                                i = 200;
                                                                th2 = null;
                                                            } else if (!StringsKt.equals(url, str, true) && !StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) ".php", false, 2, (Object) null)) {
                                                                Log.d(TAG, "🔗 PHP redirect → " + StringsKt.take(url, 200));
                                                                Boolean.valueOf(iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda2
                                                                    @Override // java.lang.Runnable
                                                                    public final void run() {
                                                                        IframeVideoExtractorResultKt.resolvePhpVideoUrl$lambda$3$1$3(iframeVideoExtractor2, url, str8);
                                                                    }
                                                                }));
                                                            } else if (StringsKt.startsWith$default(StringsKt.trim((CharSequence) strString2).toString(), "{", false, 2, (Object) null) || StringsKt.startsWith$default(StringsKt.trim((CharSequence) strString2).toString(), "[", false, 2, (Object) null)) {
                                                                Iterator it3 = Regex.findAll$default(new Regex("(?:\"file\"|\"url\"|\"src\")\\s*:\\s*\"([^\"]+\\.(?:vtt|srt)(?:\\?[^\"]*)?)\"", RegexOption.IGNORE_CASE), strString2, 0, 2, null).iterator();
                                                                while (it3.hasNext()) {
                                                                    final String strReplace$default = StringsKt.replace$default(((MatchResult) it3.next()).getGroupValues().get(1), "\\/", "/", false, 4, (Object) null);
                                                                    if (StringsKt.startsWith$default(strReplace$default, "//", false, 2, (Object) null)) {
                                                                        strReplace$default = "https:" + strReplace$default;
                                                                    }
                                                                    Pair pairGuessSubtitleLanguage$default = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(strReplace$default, null, null, 6, null);
                                                                    final String str13 = (String) pairGuessSubtitleLanguage$default.component1();
                                                                    final String str14 = (String) pairGuessSubtitleLanguage$default.component2();
                                                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda3
                                                                        @Override // java.lang.Runnable
                                                                        public final void run() {
                                                                            IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor2, strReplace$default, str14, str13, "PHP JSON Altyazı");
                                                                        }
                                                                    });
                                                                }
                                                                MatchResult matchResultFind$default = Regex.find$default(new Regex("\"(?:file|url|stream|src)\"\\s*:\\s*\"([^\"]+)\""), strString2, 0, 2, null);
                                                                if (matchResultFind$default != null) {
                                                                    final String strReplace$default2 = StringsKt.replace$default(matchResultFind$default.getGroupValues().get(1), "\\/", "/", false, 4, (Object) null);
                                                                    final String lowerCase3 = strReplace$default2.toLowerCase(Locale.ROOT);
                                                                    Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                                                                    List<String> video_patterns2 = IframeVideoExtractorConstantsKt.getVIDEO_PATTERNS();
                                                                    if (!(video_patterns2 instanceof Collection) || !video_patterns2.isEmpty()) {
                                                                        Iterator<T> it4 = video_patterns2.iterator();
                                                                        while (true) {
                                                                            if (!it4.hasNext()) {
                                                                                z = false;
                                                                                break;
                                                                            } else if (StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) it4.next(), false, 2, (Object) null)) {
                                                                                z = true;
                                                                                break;
                                                                            }
                                                                        }
                                                                    } else {
                                                                        z = false;
                                                                        break;
                                                                    }
                                                                    boolean z9 = z || StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) ".php?", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase3, ".php", false, 2, (Object) null) || isApiStyleVideoEndpoint(iframeVideoExtractor2, lowerCase3);
                                                                    if (IframeVideoExtractorWebViewKt.isAdUrl(iframeVideoExtractor2, strReplace$default2)) {
                                                                        th2 = null;
                                                                    } else {
                                                                        List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
                                                                        if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
                                                                            Iterator<T> it5 = ad_video_domains.iterator();
                                                                            while (true) {
                                                                                if (!it5.hasNext()) {
                                                                                    th3 = null;
                                                                                    break;
                                                                                }
                                                                                th3 = null;
                                                                                if (StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) it5.next(), false, 2, (Object) null)) {
                                                                                    z2 = true;
                                                                                    break;
                                                                                }
                                                                            }
                                                                        } else {
                                                                            th3 = null;
                                                                            break;
                                                                        }
                                                                        if (z2 || !z9) {
                                                                            th2 = th3;
                                                                        } else {
                                                                            Log.d(TAG, "🎯 PHP JSON içinden video URL çıkarıldı: " + StringsKt.take(strReplace$default2, 200));
                                                                            th2 = th3;
                                                                            final IframeVideoExtractor iframeVideoExtractor3 = iframeVideoExtractor2;
                                                                            Boolean.valueOf(iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda4
                                                                                @Override // java.lang.Runnable
                                                                                public final void run() {
                                                                                    IframeVideoExtractorResultKt.resolvePhpVideoUrl$lambda$3$1$7(lowerCase3, strReplace$default2, iframeVideoExtractor3, str8, str6, str4);
                                                                                }
                                                                            }));
                                                                        }
                                                                    }
                                                                    Integer.valueOf(Log.d(TAG, "🚫 PHP JSON içindeki URL video değil veya reklam: " + StringsKt.take(strReplace$default2, 150)));
                                                                } else {
                                                                    th2 = null;
                                                                    Integer.valueOf(Log.d(TAG, "❌ PHP resolve: JSON içinde video linki bulunamadı. Preview=" + StringsKt.take(strString2, 300)));
                                                                }
                                                                str10 = str5;
                                                            } else if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) NanoHTTPD.MIME_HTML, false, 2, (Object) null) || StringsKt.contains((CharSequence) strString2, (CharSequence) "<html", true) || StringsKt.contains((CharSequence) strString2, (CharSequence) "<!doctype", true)) {
                                                                try {
                                                                    strString2 = response2.peekBody(65536L).string();
                                                                } catch (Exception unused2) {
                                                                }
                                                                MatchResult matchResultFind$default2 = Regex.find$default(new Regex("(?:window\\.__PLAYER__|var playerConfig|window\\.playerConfig)\\s*=\\s*(\\{.*?\\})\\s*;?", RegexOption.DOT_MATCHES_ALL), strString2, 0, 2, null);
                                                                if (matchResultFind$default2 != null) {
                                                                    try {
                                                                        Result.Companion companion = Result.INSTANCE;
                                                                        JSONObject jSONObject = new JSONObject(matchResultFind$default2.getGroupValues().get(1));
                                                                        final String strOptString = jSONObject.optString("stream");
                                                                        Intrinsics.checkNotNull(strOptString);
                                                                        if (StringsKt.isBlank(strOptString)) {
                                                                            strOptString = null;
                                                                        }
                                                                        if (strOptString == null) {
                                                                            strOptString = jSONObject.optString("file");
                                                                            Intrinsics.checkNotNull(strOptString);
                                                                            if (StringsKt.isBlank(strOptString)) {
                                                                                strOptString = null;
                                                                            }
                                                                        }
                                                                        String str15 = strOptString;
                                                                        if (!(str15 == null || StringsKt.isBlank(str15))) {
                                                                            try {
                                                                                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("subs");
                                                                                if (jSONArrayOptJSONArray == null) {
                                                                                    jSONArrayOptJSONArray = jSONObject.optJSONArray("tracks");
                                                                                }
                                                                                if (jSONArrayOptJSONArray != null) {
                                                                                    int length = jSONArrayOptJSONArray.length();
                                                                                    int i2 = 0;
                                                                                    while (i2 < length) {
                                                                                        JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i2);
                                                                                        if (jSONObjectOptJSONObject == null) {
                                                                                            str9 = str11;
                                                                                        } else {
                                                                                            String strOptString2 = jSONObjectOptJSONObject.optString("src");
                                                                                            if (StringsKt.isBlank(strOptString2)) {
                                                                                                strOptString2 = jSONObjectOptJSONObject.optString("file");
                                                                                            }
                                                                                            str9 = str11;
                                                                                            Intrinsics.checkNotNullExpressionValue(strOptString2, str9);
                                                                                            final String string = StringsKt.trim((CharSequence) strOptString2).toString();
                                                                                            if (!StringsKt.isBlank(string)) {
                                                                                                String strOptString3 = jSONObjectOptJSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                                                                                                if (StringsKt.isBlank(strOptString3)) {
                                                                                                    strOptString3 = jSONObjectOptJSONObject.optString("kind");
                                                                                                }
                                                                                                Intrinsics.checkNotNullExpressionValue(strOptString3, str9);
                                                                                                final String string2 = StringsKt.trim((CharSequence) strOptString3).toString();
                                                                                                String strOptString4 = jSONObjectOptJSONObject.optString("lang");
                                                                                                if (StringsKt.isBlank(strOptString4)) {
                                                                                                    strOptString4 = jSONObjectOptJSONObject.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                                                                                                }
                                                                                                Intrinsics.checkNotNullExpressionValue(strOptString4, str9);
                                                                                                Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(string, string2, StringsKt.trim((CharSequence) strOptString4).toString());
                                                                                                final String strComponent1 = pairGuessSubtitleLanguage.component1();
                                                                                                String strComponent2 = pairGuessSubtitleLanguage.component2();
                                                                                                if (StringsKt.isBlank(string2) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(string2)) {
                                                                                                    string2 = strComponent2;
                                                                                                }
                                                                                                iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda5
                                                                                                    @Override // java.lang.Runnable
                                                                                                    public final void run() {
                                                                                                        IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor2, string, string2, strComponent1, "Embedded HTML Player");
                                                                                                    }
                                                                                                });
                                                                                            }
                                                                                        }
                                                                                        i2++;
                                                                                        str11 = str9;
                                                                                    }
                                                                                }
                                                                                final Map mapMapOf = MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, url), TuplesKt.to(HttpHeaders.ORIGIN, IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor2, url)));
                                                                                iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda6
                                                                                    @Override // java.lang.Runnable
                                                                                    public final void run() {
                                                                                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, strOptString, "php_html_player_resolved", mapMapOf);
                                                                                    }
                                                                                });
                                                                                z2 = true;
                                                                            } catch (Throwable th6) {
                                                                                th = th6;
                                                                                z2 = true;
                                                                                Result.Companion companion2 = Result.INSTANCE;
                                                                                Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                            }
                                                                        }
                                                                        Result.m11376constructorimpl(Unit.INSTANCE);
                                                                    } catch (Throwable th7) {
                                                                        th = th7;
                                                                    }
                                                                }
                                                                if (!z2) {
                                                                    Log.d(TAG, "🔗 PHP resolve HTML sayfası döndü, follow-up kuyruğuna alınıyor: " + StringsKt.take(url, 150));
                                                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda7
                                                                        @Override // java.lang.Runnable
                                                                        public final void run() {
                                                                            IframeVideoExtractorResultKt.resolvePhpVideoUrl$lambda$3$1$9(iframeVideoExtractor2, url, str8);
                                                                        }
                                                                    });
                                                                }
                                                                Unit unit2 = Unit.INSTANCE;
                                                            } else {
                                                                Integer.valueOf(Log.d(TAG, "❌ PHP resolve: video içeriği bulunamadı. CT=" + lowerCase + " preview=" + StringsKt.take(strString2, 300)));
                                                            }
                                                            Unit unit3 = Unit.INSTANCE;
                                                            CloseableKt.closeFinally(responseExecute, th2);
                                                        }
                                                        Boolean.valueOf(iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorResultKt$$ExternalSyntheticLambda1
                                                            @Override // java.lang.Runnable
                                                            public final void run() {
                                                                IframeVideoExtractorResultKt.resolvePhpVideoUrl$lambda$3$1$2(z5, zContains$default, iframeVideoExtractor, str10, str, str7, str2, str6, str4);
                                                            }
                                                        }));
                                                        Unit unit4 = Unit.INSTANCE;
                                                        CloseableKt.closeFinally(responseExecute, th2);
                                                    } catch (Throwable th8) {
                                                        th = th8;
                                                        response = responseExecute;
                                                        th = th;
                                                        throw th;
                                                    }
                                                    Log.d(TAG, "🎯 PHP endpoint HLS/DASH içerik döndü, URL'i stream olarak kullan: " + StringsKt.take(str7, i));
                                                    str10 = str5;
                                                }
                                                str10 = str5;
                                            }
                                        }
                                        iframeVideoExtractor.getResolvingPhpUrls$app_release().remove(str10);
                                    } catch (Throwable th9) {
                                        th = th9;
                                        response = responseExecute;
                                        th = th;
                                        throw th;
                                    }
                                }
                                Log.w(TAG, "❌ PHP resolve HTTP hatası: " + response2.code());
                                iframeVideoExtractor.getPhpResolveRetryAfterMs$app_release().put(str5, Long.valueOf(System.currentTimeMillis() + (response2.code() == 429 ? 8000L : 2000L)));
                                str10 = str5;
                                th2 = null;
                                Unit unit5 = Unit.INSTANCE;
                                CloseableKt.closeFinally(responseExecute, th2);
                            } catch (Throwable th10) {
                                th = th10;
                            }
                        } catch (Throwable th11) {
                            th = th11;
                            response = responseExecute;
                        }
                    } catch (Throwable th12) {
                        th = th12;
                        response = responseExecute;
                    }
                } catch (Exception e) {
                    e = e;
                    Log.e(TAG, "❌ PHP resolve hatası: " + e.getMessage());
                }
            } catch (Throwable th13) {
                th = th13;
                iframeVideoExtractor.getResolvingPhpUrls$app_release().remove(str10);
                throw th;
            }
        } catch (Exception e2) {
            e = e2;
            str10 = str5;
        } catch (Throwable th14) {
            th = th14;
            str10 = str5;
            iframeVideoExtractor.getResolvingPhpUrls$app_release().remove(str10);
            throw th;
        }
        iframeVideoExtractor.getResolvingPhpUrls$app_release().remove(str10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void resolvePhpVideoUrl$lambda$3$1$1(IframeVideoExtractor iframeVideoExtractor, String str, String str2) {
        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, str, "php_resolve", MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, str2)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void resolvePhpVideoUrl$lambda$3$1$2(boolean z, boolean z2, IframeVideoExtractor iframeVideoExtractor, String str, String str2, String str3, String str4, String str5, String str6) {
        int iCalculatePriority = IframeVideoExtractorNavigationKt.calculatePriority(iframeVideoExtractor, str, (z || z2) ? ".m3u8" : ".mpd");
        iframeVideoExtractor.getResolvedPhpUrls$app_release().add(str);
        CopyOnWriteArrayList<IframeVideoExtractor.CapturedUrl> capturedVideoUrls$app_release = iframeVideoExtractor.getCapturedVideoUrls$app_release();
        boolean z3 = true;
        if (!(capturedVideoUrls$app_release instanceof Collection) || !capturedVideoUrls$app_release.isEmpty()) {
            Iterator<T> it = capturedVideoUrls$app_release.iterator();
            while (it.hasNext()) {
                if (StringsKt.equals(((IframeVideoExtractor.CapturedUrl) it.next()).getUrl(), str2, true)) {
                    return;
                }
            }
        }
        Map mapCreateMapBuilder = MapsKt.createMapBuilder();
        mapCreateMapBuilder.put(HttpHeaders.REFERER, str4);
        if (!StringsKt.isBlank(str5)) {
            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, str5);
        }
        if (!StringsKt.isBlank(str6)) {
            mapCreateMapBuilder.put(HttpHeaders.COOKIE, str6);
        }
        iframeVideoExtractor.getCapturedVideoUrls$app_release().add(new IframeVideoExtractor.CapturedUrl(str2, "php_hls_resolve", iCalculatePriority, MapsKt.build(mapCreateMapBuilder)));
        Log.d(TAG, "✅ PHP HLS video eklendi: " + StringsKt.take(str3, 200));
        IframeVideoExtractorNavigationKt.cancelPendingPageNavigation(iframeVideoExtractor);
        if (iframeVideoExtractor.getPendingDeliveryRunnable() != null && !iframeVideoExtractor.getCapturedSubtitles$app_release().isEmpty()) {
            z3 = false;
        }
        IframeVideoExtractorNavigationKt.scheduleResultDelivery(iframeVideoExtractor, 800L, "php_resolved_stream", z3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void resolvePhpVideoUrl$lambda$3$1$3(IframeVideoExtractor iframeVideoExtractor, String str, String str2) {
        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, str, "php_redirect", MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, str2)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void resolvePhpVideoUrl$lambda$3$1$7(String str, String str2, IframeVideoExtractor iframeVideoExtractor, String str3, String str4, String str5) {
        String str6;
        Map mapCreateMapBuilder = MapsKt.createMapBuilder();
        mapCreateMapBuilder.put(HttpHeaders.REFERER, str3);
        if (!StringsKt.isBlank(str4)) {
            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, str4);
        }
        if (!StringsKt.isBlank(str5)) {
            mapCreateMapBuilder.put(HttpHeaders.COOKIE, str5);
        }
        Map mapBuild = MapsKt.build(mapCreateMapBuilder);
        String str7 = str;
        if (!StringsKt.contains$default((CharSequence) str7, (CharSequence) "m.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str7, (CharSequence) "master.m3u8", false, 2, (Object) null)) {
            str6 = str2;
        } else {
            str6 = str2;
            String strReplace$default = StringsKt.replace$default(str6, "m.php", "master.m3u8", false, 4, (Object) null);
            Log.d(TAG, "🎯 PHP JSON m.php -> master.m3u8 türetildi: " + StringsKt.take(strReplace$default, 200));
            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, strReplace$default, "php_json_m3u8", mapBuild);
        }
        if (StringsKt.contains$default((CharSequence) str7, (CharSequence) ".php?", false, 2, (Object) null) || StringsKt.endsWith$default(str, ".php", false, 2, (Object) null) || isApiStyleVideoEndpoint(iframeVideoExtractor, str)) {
            resolvePhpVideoUrl(iframeVideoExtractor, str6);
        } else {
            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, str6, "php_json_resolve", mapBuild);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void resolvePhpVideoUrl$lambda$3$1$9(IframeVideoExtractor iframeVideoExtractor, String str, String str2) {
        IframeVideoExtractorNavigationKt.maybeQueueFollowUpPage(iframeVideoExtractor, str, "php_resolve_html", MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, str2)));
    }

    public static final void parseSubtitlesFromHlsManifest(IframeVideoExtractor iframeVideoExtractor, String manifest, String baseUrl, String referer, String cookies) {
        List<String> groupValues;
        String str;
        List<String> groupValues2;
        String str2;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(manifest, "manifest");
        Intrinsics.checkNotNullParameter(baseUrl, "baseUrl");
        Intrinsics.checkNotNullParameter(referer, "referer");
        Intrinsics.checkNotNullParameter(cookies, "cookies");
        try {
            Sequence sequenceFindAll$default = Regex.findAll$default(new Regex("#EXT-X-MEDIA:TYPE=SUBTITLES[^\\n]*"), manifest, 0, 2, null);
            Iterator it = sequenceFindAll$default.iterator();
            while (it.hasNext()) {
                String value = ((MatchResult) it.next()).getValue();
                Log.d(TAG, "📝 HLS altyazı satırı: " + value);
                MatchResult matchResultFind$default = Regex.find$default(new Regex("URI=\"([^\"]+)\""), value, 0, 2, null);
                if (matchResultFind$default != null) {
                    String string = StringsKt.trim((CharSequence) matchResultFind$default.getGroupValues().get(1)).toString();
                    if (!StringsKt.isBlank(string)) {
                        String lowerCase = string.toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                        if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".m3u8", false, 2, (Object) null)) {
                            Log.d(TAG, "ℹ️ HLS altyazı akışı (.m3u8) tespit edildi, ExoPlayer yerleşik işleyecek: " + string);
                        } else {
                            if (!StringsKt.startsWith$default(string, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                string = IframeVideoExtractorNavigationKt.normalizeCandidateUrlAgainst(iframeVideoExtractor, string, baseUrl);
                            }
                            MatchResult matchResultFind$default2 = Regex.find$default(new Regex("NAME=\"([^\"]+)\""), value, 0, 2, null);
                            MatchResult matchResultFind$default3 = Regex.find$default(new Regex("LANGUAGE=\"([^\"]+)\""), value, 0, 2, null);
                            String string2 = (matchResultFind$default2 == null || (groupValues2 = matchResultFind$default2.getGroupValues()) == null || (str2 = groupValues2.get(1)) == null) ? null : StringsKt.trim((CharSequence) str2).toString();
                            String str3 = "";
                            if (string2 == null) {
                                string2 = "";
                            }
                            String string3 = (matchResultFind$default3 == null || (groupValues = matchResultFind$default3.getGroupValues()) == null || (str = groupValues.get(1)) == null) ? null : StringsKt.trim((CharSequence) str).toString();
                            if (string3 != null) {
                                str3 = string3;
                            }
                            Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(string, string2, str3);
                            String strComponent1 = pairGuessSubtitleLanguage.component1();
                            String strComponent2 = pairGuessSubtitleLanguage.component2();
                            if (StringsKt.isBlank(string2) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(string2)) {
                                string2 = strComponent2;
                            }
                            CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> capturedSubtitles$app_release = iframeVideoExtractor.getCapturedSubtitles$app_release();
                            if (!(capturedSubtitles$app_release instanceof Collection) || !capturedSubtitles$app_release.isEmpty()) {
                                Iterator<T> it2 = capturedSubtitles$app_release.iterator();
                                do {
                                    if (it2.hasNext()) {
                                    }
                                } while (!Intrinsics.areEqual(((IframeVideoExtractor.ExtractedSubtitle) it2.next()).getUrl(), string));
                            }
                            IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, string, string2, strComponent1, "HLS manifest altyazı eklendi");
                            Log.d(TAG, "📝 HLS manifest altyazı eklendi: " + ((Object) string) + " (" + string2 + " / " + strComponent1 + ")");
                            break;
                        }
                    }
                }
            }
            if (SequencesKt.none(sequenceFindAll$default)) {
                Log.d(TAG, "ℹ️ HLS manifest'te #EXT-X-MEDIA:TYPE=SUBTITLES bulunamadı");
            }
        } catch (Exception e) {
            Log.e(TAG, "❌ HLS manifest altyazı parse hatası: " + e.getMessage());
        }
    }
}
