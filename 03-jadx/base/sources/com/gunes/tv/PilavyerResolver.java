package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: PilavyerResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\b\u0004\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001\u0017B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0006\u001a\u00020\u00072\b\u0010\b\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\t\u001a\u00020\u00072\b\u0010\b\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\n\u001a\u00020\u00072\b\u0010\b\u001a\u0004\u0018\u00010\u0005J0\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0011\u001a\u00020\u00052\b\u0010\u0012\u001a\u0004\u0018\u00010\u00052\u0014\b\u0002\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0014J&\u0010\u0015\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0016\u001a\u00020\u00052\u0014\b\u0002\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0014R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/PilavyerResolver;", "", "<init>", "()V", "TAG", "", "isSupportedUrl", "", ImagesContract.URL, "isPilavyerPlayerUrl", "isFilmModuPageUrl", "DATA_PV_REGEX", "Lkotlin/text/Regex;", "SCRIPT_SRC_REGEX", "PLAYER_JSON_REGEX", "resolveFromPilavyerPlayerSync", "Lcom/gunes/tv/PilavyerResolver$ResolvedMedia;", "playerUrl", "parentReferer", "initialHeaders", "", "resolveFromFilmModuPageSync", "pageUrl", "ResolvedMedia", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PilavyerResolver {
    private static final String TAG = "PilavyerResolver";
    public static final PilavyerResolver INSTANCE = new PilavyerResolver();
    private static final Regex DATA_PV_REGEX = new Regex("data-pv\\s*=\\s*[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE);
    private static final Regex SCRIPT_SRC_REGEX = new Regex("<script[^>]+src\\s*=\\s*[\"']([^\"']*(?:assets/js/core\\.js|assets/js/s\\.php|e/c\\.js)[^\"']*)[\"']", RegexOption.IGNORE_CASE);
    private static final Regex PLAYER_JSON_REGEX = new Regex("window\\.__PLAYER__\\s*=\\s*(\\{.+?\\});", RegexOption.DOT_MATCHES_ALL);
    public static final int $stable = 8;

    private PilavyerResolver() {
    }

    /* JADX INFO: compiled from: PilavyerResolver.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u000e\b\u0002\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\b¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\t0\bHÆ\u0003JC\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\u000e\b\u0002\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\bHÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\rR\u0017\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\b¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/PilavyerResolver$ResolvedMedia;", "", "streamUrl", "", "headers", "", "detectedReferer", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "<init>", "(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;)V", "getStreamUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "getDetectedReferer", "getSubtitles", "()Ljava/util/List;", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ResolvedMedia {
        public static final int $stable = 8;
        private final String detectedReferer;
        private final Map<String, String> headers;
        private final String streamUrl;
        private final List<IframeVideoExtractor.ExtractedSubtitle> subtitles;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ResolvedMedia copy$default(ResolvedMedia resolvedMedia, String str, Map map, String str2, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                str = resolvedMedia.streamUrl;
            }
            if ((i & 2) != 0) {
                map = resolvedMedia.headers;
            }
            if ((i & 4) != 0) {
                str2 = resolvedMedia.detectedReferer;
            }
            if ((i & 8) != 0) {
                list = resolvedMedia.subtitles;
            }
            return resolvedMedia.copy(str, map, str2, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final Map<String, String> component2() {
            return this.headers;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getDetectedReferer() {
            return this.detectedReferer;
        }

        public final List<IframeVideoExtractor.ExtractedSubtitle> component4() {
            return this.subtitles;
        }

        public final ResolvedMedia copy(String streamUrl, Map<String, String> headers, String detectedReferer, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(detectedReferer, "detectedReferer");
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            return new ResolvedMedia(streamUrl, headers, detectedReferer, subtitles);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ResolvedMedia)) {
                return false;
            }
            ResolvedMedia resolvedMedia = (ResolvedMedia) other;
            return Intrinsics.areEqual(this.streamUrl, resolvedMedia.streamUrl) && Intrinsics.areEqual(this.headers, resolvedMedia.headers) && Intrinsics.areEqual(this.detectedReferer, resolvedMedia.detectedReferer) && Intrinsics.areEqual(this.subtitles, resolvedMedia.subtitles);
        }

        public int hashCode() {
            return (((((this.streamUrl.hashCode() * 31) + this.headers.hashCode()) * 31) + this.detectedReferer.hashCode()) * 31) + this.subtitles.hashCode();
        }

        public String toString() {
            return "ResolvedMedia(streamUrl=" + this.streamUrl + ", headers=" + this.headers + ", detectedReferer=" + this.detectedReferer + ", subtitles=" + this.subtitles + ")";
        }

        public ResolvedMedia(String streamUrl, Map<String, String> headers, String detectedReferer, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(detectedReferer, "detectedReferer");
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            this.streamUrl = streamUrl;
            this.headers = headers;
            this.detectedReferer = detectedReferer;
            this.subtitles = subtitles;
        }

        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }

        public final String getDetectedReferer() {
            return this.detectedReferer;
        }

        public /* synthetic */ ResolvedMedia(String str, Map map, String str2, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, map, str2, (i & 8) != 0 ? CollectionsKt.emptyList() : list);
        }

        public final List<IframeVideoExtractor.ExtractedSubtitle> getSubtitles() {
            return this.subtitles;
        }
    }

    public final boolean isSupportedUrl(String url) {
        String str = url;
        if (str == null || StringsKt.isBlank(str)) {
            return false;
        }
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        return StringsKt.contains$default((CharSequence) str2, (CharSequence) "pilavyer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/assets/js/s.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/e/c.js", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "filmmodu.", false, 2, (Object) null);
    }

    public final boolean isPilavyerPlayerUrl(String url) {
        String str = url;
        if (str == null || StringsKt.isBlank(str)) {
            return false;
        }
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        return StringsKt.contains$default((CharSequence) str2, (CharSequence) "pilavyer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/assets/js/s.php", false, 2, (Object) null);
    }

    public final boolean isFilmModuPageUrl(String url) {
        String str = url;
        if (str == null || StringsKt.isBlank(str)) {
            return false;
        }
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "filmmodu.", false, 2, (Object) null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ResolvedMedia resolveFromPilavyerPlayerSync$default(PilavyerResolver pilavyerResolver, String str, String str2, Map map, int i, Object obj) {
        if ((i & 4) != 0) {
            map = MapsKt.emptyMap();
        }
        return pilavyerResolver.resolveFromPilavyerPlayerSync(str, str2, map);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0076 A[Catch: all -> 0x02f6, TryCatch #1 {all -> 0x02f6, blocks: (B:3:0x001d, B:8:0x0055, B:11:0x005c, B:16:0x0066, B:22:0x0085, B:24:0x008d, B:25:0x0093, B:32:0x00dd, B:35:0x00e3, B:38:0x00f8, B:44:0x0120, B:46:0x0148, B:48:0x0151, B:71:0x0246, B:51:0x0163, B:53:0x0181, B:55:0x01d9, B:57:0x01e8, B:59:0x01f5, B:62:0x0204, B:64:0x021d, B:66:0x0223, B:67:0x0227, B:70:0x0232, B:69:0x022e, B:73:0x0255, B:79:0x02f2, B:80:0x02f5, B:21:0x0076, B:7:0x004b, B:77:0x02f0, B:4:0x0023, B:26:0x00c8, B:29:0x00d3, B:31:0x00d9), top: B:91:0x001d, inners: #0, #2, #3 }] */
    /* JADX WARN: Code duplicated, block: B:50:0x0159  */
    /* JADX WARN: Instruction removed from duplicated block: B:21:0x0076, please report this as an issue */
    public final ResolvedMedia resolveFromPilavyerPlayerSync(String playerUrl, String parentReferer, Map<String, String> initialHeaders) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        String str;
        ResponseBody responseBodyBody;
        String str2;
        String str3;
        Pair pair;
        String str4 = "thumb";
        String str5 = "optString(...)";
        Intrinsics.checkNotNullParameter(playerUrl, "playerUrl");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        try {
            Result.Companion companion = Result.INSTANCE;
            PilavyerResolver pilavyerResolver = this;
            try {
                Result.Companion companion2 = Result.INSTANCE;
                Uri uri = Uri.parse(playerUrl);
                objM11376constructorimpl2 = Result.m11376constructorimpl(uri.getScheme() + "://" + uri.getHost());
            } catch (Throwable th) {
                Result.Companion companion3 = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                objM11376constructorimpl2 = null;
            }
            String str6 = (String) objM11376constructorimpl2;
            if (str6 == null) {
                str6 = "https://pilavyerplay.top";
            }
            if (parentReferer == null) {
                str = str6 + "/";
            } else {
                str = !StringsKt.isBlank(parentReferer) ? parentReferer : null;
                if (str == null) {
                    str = str6 + "/";
                }
            }
            String strFirefoxMobileUserAgent = initialHeaders.get("User-Agent");
            if (strFirefoxMobileUserAgent == null) {
                strFirefoxMobileUserAgent = BrowserIdentityProfile.INSTANCE.firefoxMobileUserAgent();
            }
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url(playerUrl).header("User-Agent", strFirefoxMobileUserAgent).header(HttpHeaders.REFERER, str).header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8").header(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7").build()).execute();
            try {
                Response response = responseExecute;
                String strString = (response.getIsSuccessful() && (responseBodyBody = response.body()) != null) ? responseBodyBody.string() : null;
                CloseableKt.closeFinally(responseExecute, null);
                if (strString == null) {
                    return null;
                }
                boolean z = false;
                MatchResult matchResultFind$default = Regex.find$default(RemoteResolverManager.INSTANCE.getPilavyerConfig().getPlayerJsonRegexObj(), strString, 0, 2, null);
                if (matchResultFind$default == null) {
                    return null;
                }
                JSONObject jSONObject = new JSONObject(matchResultFind$default.getGroupValues().get(1));
                String strOptString = jSONObject.optString("stream");
                Intrinsics.checkNotNull(strOptString);
                if (StringsKt.isBlank(strOptString)) {
                    strOptString = null;
                }
                if (strOptString == null) {
                    return null;
                }
                String strNormalizeStreamUrl = FormatDetector.INSTANCE.normalizeStreamUrl(StringsKt.replace$default(IframeVideoExtractorNavigationKt.unescapeUnicode(strOptString), "\\/", "/", false, 4, (Object) null));
                ArrayList arrayList = new ArrayList();
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("subs");
                if (jSONArrayOptJSONArray != null) {
                    int length = jSONArrayOptJSONArray.length();
                    int i = 0;
                    while (i < length) {
                        boolean z2 = z;
                        JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                        if (jSONObjectOptJSONObject == null) {
                            str2 = str4;
                            str3 = str5;
                        } else {
                            String strOptString2 = jSONObjectOptJSONObject.optString("src");
                            Intrinsics.checkNotNullExpressionValue(strOptString2, str5);
                            String string = StringsKt.trim((CharSequence) strOptString2).toString();
                            if (StringsKt.isBlank(string)) {
                                str2 = str4;
                                str3 = str5;
                            } else {
                                String strReplace$default = StringsKt.replace$default(IframeVideoExtractorNavigationKt.unescapeUnicode(string), "\\/", "/", false, 4, (Object) null);
                                str2 = str4;
                                String strOptString3 = jSONObjectOptJSONObject.optString("kind");
                                Intrinsics.checkNotNullExpressionValue(strOptString3, str5);
                                String string2 = StringsKt.trim((CharSequence) strOptString3).toString();
                                String strOptString4 = jSONObjectOptJSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                                Intrinsics.checkNotNullExpressionValue(strOptString4, str5);
                                String string3 = StringsKt.trim((CharSequence) strOptString4).toString();
                                String strOptString5 = jSONObjectOptJSONObject.optString("lang");
                                Intrinsics.checkNotNullExpressionValue(strOptString5, str5);
                                String string4 = StringsKt.trim((CharSequence) strOptString5).toString();
                                if (StringsKt.equals(string2, "thumbnails", true)) {
                                    str3 = str5;
                                } else {
                                    str3 = str5;
                                    if (!StringsKt.contains((CharSequence) string3, (CharSequence) str2, true) && !StringsKt.contains((CharSequence) strReplace$default, (CharSequence) str2, true) && !StringsKt.contains((CharSequence) strReplace$default, (CharSequence) "sprite", true)) {
                                        Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default, string3, string4);
                                        String strComponent1 = pairGuessSubtitleLanguage.component1();
                                        String strComponent2 = pairGuessSubtitleLanguage.component2();
                                        if (!StringsKt.isBlank(string3) && !IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(string3)) {
                                            strComponent2 = IframeVideoExtractorNavigationKt.unescapeUnicode(string3);
                                        }
                                        pair = TuplesKt.to(strComponent1, strComponent2);
                                    }
                                    arrayList.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pair.component2(), (String) pair.component1()));
                                }
                                pair = TuplesKt.to("thumbnails", "thumbnails");
                                arrayList.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pair.component2(), (String) pair.component1()));
                            }
                        }
                        i++;
                        z = z2;
                        str4 = str2;
                        jSONArrayOptJSONArray = jSONArrayOptJSONArray;
                        str5 = str3;
                    }
                }
                Pair[] pairArr = new Pair[7];
                pairArr[z ? 1 : 0] = TuplesKt.to(HttpHeaders.ORIGIN, str6);
                pairArr[1] = TuplesKt.to(HttpHeaders.REFERER, str6 + "/");
                pairArr[2] = TuplesKt.to("User-Agent", strFirefoxMobileUserAgent);
                pairArr[3] = TuplesKt.to("Accept", "*/*");
                pairArr[4] = TuplesKt.to(HttpHeaders.SEC_FETCH_DEST, "empty");
                pairArr[5] = TuplesKt.to(HttpHeaders.SEC_FETCH_MODE, "cors");
                pairArr[6] = TuplesKt.to(HttpHeaders.SEC_FETCH_SITE, HttpHeaders.ReferrerPolicyValues.SAME_ORIGIN);
                Map mapMapOf = MapsKt.mapOf(pairArr);
                Log.i(TAG, "⚡ [PilavyerResolver] Başarıyla çözüldü: " + strNormalizeStreamUrl + " (Altyazı: " + arrayList.size() + ")");
                StringBuilder sb = new StringBuilder();
                sb.append(str6);
                sb.append("/");
                objM11376constructorimpl = Result.m11376constructorimpl(new ResolvedMedia(strNormalizeStreamUrl, mapMapOf, sb.toString(), arrayList));
                return (ResolvedMedia) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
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

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ResolvedMedia resolveFromFilmModuPageSync$default(PilavyerResolver pilavyerResolver, String str, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return pilavyerResolver.resolveFromFilmModuPageSync(str, map);
    }

    public final ResolvedMedia resolveFromFilmModuPageSync(String pageUrl, Map<String, String> initialHeaders) {
        Object objM11376constructorimpl;
        ResponseBody responseBodyBody;
        String str;
        List<String> groupValues;
        Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        try {
            Result.Companion companion = Result.INSTANCE;
            PilavyerResolver pilavyerResolver = this;
            String strFirefoxMobileUserAgent = initialHeaders.get("User-Agent");
            if (strFirefoxMobileUserAgent == null) {
                strFirefoxMobileUserAgent = BrowserIdentityProfile.INSTANCE.firefoxMobileUserAgent();
            }
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url(pageUrl).header("User-Agent", strFirefoxMobileUserAgent).header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8").header(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7").build()).execute();
            try {
                Response response = responseExecute;
                String strString = (response.getIsSuccessful() && (responseBodyBody = response.body()) != null) ? responseBodyBody.string() : null;
                CloseableKt.closeFinally(responseExecute, null);
                if (strString == null) {
                    return null;
                }
                RemoteResolverManager.PilavyerConfig pilavyerConfig = RemoteResolverManager.INSTANCE.getPilavyerConfig();
                MatchResult matchResultFind$default = Regex.find$default(pilavyerConfig.getDataPvRegexObj(), strString, 0, 2, null);
                if (matchResultFind$default == null) {
                    return null;
                }
                String string = StringsKt.trim((CharSequence) matchResultFind$default.getGroupValues().get(1)).toString();
                if (!StringsKt.startsWith$default(string, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                    MatchResult matchResultFind$default2 = Regex.find$default(pilavyerConfig.getScriptSrcRegexObj(), strString, 0, 2, null);
                    String str2 = (matchResultFind$default2 == null || (groupValues = matchResultFind$default2.getGroupValues()) == null) ? null : (String) CollectionsKt.getOrNull(groupValues, 1);
                    if (str2 == null) {
                        str2 = "";
                    }
                    if (StringsKt.startsWith$default(str2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                        Uri uri = Uri.parse(str2);
                        str = uri.getScheme() + "://" + uri.getHost();
                    } else {
                        str = "https://play2.pilavyerplay.top";
                    }
                    string = str + "/assets/js/s.php?s=" + Uri.encode(string);
                }
                objM11376constructorimpl = Result.m11376constructorimpl(resolveFromPilavyerPlayerSync(string, pageUrl, initialHeaders));
                return (ResolvedMedia) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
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
    }
}
