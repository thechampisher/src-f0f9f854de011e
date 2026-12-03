package com.gunes.tv;

import android.net.Uri;
import android.util.Base64;
import android.util.Log;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;

/* JADX INFO: compiled from: RapidVidResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001\u001eB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\f\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0010\u001a\u00020\u0005J\u0012\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0012\u001a\u00020\u0005H\u0002J\"\u0010\u0013\u001a\u0016\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00160\u0015\u0018\u00010\u00142\u0006\u0010\u0017\u001a\u00020\u0005J$\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u00052\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u0005H\u0086@¢\u0006\u0002\u0010\u001cJ\u001c\u0010\u001d\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u00052\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n \b*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001f"}, d2 = {"Lcom/gunes/tv/RapidVidResolver;", "", "<init>", "()V", "TAG", "", "P8_PATTERN", "Ljava/util/regex/Pattern;", "kotlin.jvm.PlatformType", "isRapidVidUrl", "", ImagesContract.URL, "isFullHdFilmIzleseneUrl", "SCX_TOKEN_REGEX", "Lkotlin/text/Regex;", "extractScxIframeUrlFromHtml", "html", "decodeRot13Base64Url", TvContractCompat.PARAM_INPUT, "decodeP8", "Lkotlin/Pair;", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "p8", "resolve", "Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;", "rapidVidUrl", "parentPageUrl", "(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveSync", "ResolvedMedia", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class RapidVidResolver {
    private static final String TAG = "RapidVidResolver";
    public static final RapidVidResolver INSTANCE = new RapidVidResolver();
    private static final Pattern P8_PATTERN = Pattern.compile("(?:window\\.)?_p8\\s*=\\s*['\"]([^'\"]+)['\"]");
    private static final Regex SCX_TOKEN_REGEX = new Regex("\"t\"\\s*:\\s*\\[\\s*\"([^\"]{16,})\"");
    public static final int $stable = 8;

    private RapidVidResolver() {
    }

    /* JADX INFO: compiled from: RapidVidResolver.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\u000f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\b0\u0007HÆ\u0003J9\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0017\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;", "", "streamUrl", "", "headers", "", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "<init>", "(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V", "getStreamUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "getSubtitles", "()Ljava/util/List;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ResolvedMedia {
        public static final int $stable = 8;
        private final Map<String, String> headers;
        private final String streamUrl;
        private final List<IframeVideoExtractor.ExtractedSubtitle> subtitles;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ResolvedMedia copy$default(ResolvedMedia resolvedMedia, String str, Map map, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                str = resolvedMedia.streamUrl;
            }
            if ((i & 2) != 0) {
                map = resolvedMedia.headers;
            }
            if ((i & 4) != 0) {
                list = resolvedMedia.subtitles;
            }
            return resolvedMedia.copy(str, map, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final Map<String, String> component2() {
            return this.headers;
        }

        public final List<IframeVideoExtractor.ExtractedSubtitle> component3() {
            return this.subtitles;
        }

        public final ResolvedMedia copy(String streamUrl, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            return new ResolvedMedia(streamUrl, headers, subtitles);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ResolvedMedia)) {
                return false;
            }
            ResolvedMedia resolvedMedia = (ResolvedMedia) other;
            return Intrinsics.areEqual(this.streamUrl, resolvedMedia.streamUrl) && Intrinsics.areEqual(this.headers, resolvedMedia.headers) && Intrinsics.areEqual(this.subtitles, resolvedMedia.subtitles);
        }

        public int hashCode() {
            return (((this.streamUrl.hashCode() * 31) + this.headers.hashCode()) * 31) + this.subtitles.hashCode();
        }

        public String toString() {
            return "ResolvedMedia(streamUrl=" + this.streamUrl + ", headers=" + this.headers + ", subtitles=" + this.subtitles + ")";
        }

        public ResolvedMedia(String streamUrl, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            this.streamUrl = streamUrl;
            this.headers = headers;
            this.subtitles = subtitles;
        }

        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }

        public /* synthetic */ ResolvedMedia(String str, Map map, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, map, (i & 4) != 0 ? CollectionsKt.emptyList() : list);
        }

        public final List<IframeVideoExtractor.ExtractedSubtitle> getSubtitles() {
            return this.subtitles;
        }
    }

    public final boolean isRapidVidUrl(String url) {
        String str = url;
        if (str == null || StringsKt.isBlank(str)) {
            return false;
        }
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        return StringsKt.contains$default((CharSequence) str2, (CharSequence) "rapidvid.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/rapidvid", false, 2, (Object) null);
    }

    public final boolean isFullHdFilmIzleseneUrl(String url) {
        String str = url;
        if (str == null || StringsKt.isBlank(str)) {
            return false;
        }
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "fullhdfilmizlesene.", false, 2, (Object) null);
    }

    public final String extractScxIframeUrlFromHtml(String html) {
        Intrinsics.checkNotNullParameter(html, "html");
        String str = html;
        if (!StringsKt.isBlank(str) && StringsKt.contains$default((CharSequence) str, (CharSequence) "scx", false, 2, (Object) null)) {
            Matcher matcher = RemoteResolverManager.INSTANCE.getRapidVidConfig().getScxPattern().matcher(str);
            while (matcher.find()) {
                String strGroup = matcher.group(1);
                String string = strGroup != null ? StringsKt.trim((CharSequence) strGroup).toString() : null;
                if (string == null) {
                    string = "";
                }
                if (!StringsKt.isBlank(string)) {
                    String strDecodeRot13Base64Url = decodeRot13Base64Url(string);
                    String str2 = strDecodeRot13Base64Url;
                    if (str2 != null && !StringsKt.isBlank(str2)) {
                        return strDecodeRot13Base64Url;
                    }
                }
            }
        }
        return null;
    }

    private final String decodeRot13Base64Url(String input) {
        Object objM11376constructorimpl;
        int i;
        try {
            Result.Companion companion = Result.INSTANCE;
            RapidVidResolver rapidVidResolver = this;
            StringBuilder sb = new StringBuilder(input.length());
            int length = input.length();
            for (int i2 = 0; i2 < length; i2++) {
                char cCharAt = input.charAt(i2);
                int i3 = 97;
                if ('a' <= cCharAt && cCharAt < '{') {
                    i = (cCharAt - 'T') % 26;
                } else {
                    i3 = 65;
                    if ('A' <= cCharAt && cCharAt < '[') {
                        i = (cCharAt - '4') % 26;
                    }
                    sb.append(cCharAt);
                }
                cCharAt = (char) (i + i3);
                sb.append(cCharAt);
            }
            byte[] bArrDecode = Base64.decode(sb.toString(), 0);
            Intrinsics.checkNotNull(bArrDecode);
            String string = StringsKt.trim((CharSequence) new String(bArrDecode, Charsets.UTF_8)).toString();
            if (!StringsKt.startsWith(string, "http://", true) && !StringsKt.startsWith(string, "https://", true)) {
                string = StringsKt.startsWith$default(string, "//", false, 2, (Object) null) ? "https:" + string : null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(string);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x00b3  */
    public final Pair<String, List<IframeVideoExtractor.ExtractedSubtitle>> decodeP8(String p8) {
        boolean z;
        boolean z2;
        Intrinsics.checkNotNullParameter(p8, "p8");
        try {
            byte[] bArrDecode = Base64.decode(StringsKt.reversed((CharSequence) p8).toString(), 0);
            String p8ShiftKey = RemoteResolverManager.INSTANCE.getRapidVidConfig().getP8ShiftKey();
            if (StringsKt.isBlank(p8ShiftKey)) {
                p8ShiftKey = "K9L";
            }
            String str = p8ShiftKey;
            char[] cArr = new char[bArrDecode.length];
            int length = bArrDecode.length;
            int i = 0;
            while (true) {
                z = true;
                if (i >= length) {
                    break;
                }
                cArr[i] = (char) ((bArrDecode[i] & 255) - ((str.charAt(i % 3) % 5) + 1));
                i++;
            }
            byte[] bArrDecode2 = Base64.decode(new String(cArr), 0);
            Intrinsics.checkNotNull(bArrDecode2);
            JSONObject jSONObject = new JSONObject(new String(bArrDecode2, Charsets.UTF_8));
            String strOptString = jSONObject.optString("tm");
            Intrinsics.checkNotNull(strOptString);
            if (StringsKt.isBlank(strOptString)) {
                strOptString = null;
            }
            if (strOptString == null) {
                strOptString = jSONObject.optString("cm");
                Intrinsics.checkNotNull(strOptString);
                if (StringsKt.isBlank(strOptString)) {
                    strOptString = null;
                }
                if (strOptString == null) {
                    return null;
                }
            }
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("ct");
            if (jSONArrayOptJSONArray != null) {
                int length2 = jSONArrayOptJSONArray.length();
                int i2 = 0;
                while (i2 < length2) {
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i2);
                    if (jSONObjectOptJSONObject == null) {
                        z2 = z;
                    } else {
                        String strOptString2 = jSONObjectOptJSONObject.optString("file");
                        String strOptString3 = jSONObjectOptJSONObject.optString("kind");
                        Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
                        String string = StringsKt.trim((CharSequence) strOptString3).toString();
                        String strOptString4 = jSONObjectOptJSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                        Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
                        String string2 = StringsKt.trim((CharSequence) strOptString4).toString();
                        String strOptString5 = jSONObjectOptJSONObject.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                        if (StringsKt.isBlank(strOptString5)) {
                            strOptString5 = jSONObjectOptJSONObject.optString("srclang");
                        }
                        Intrinsics.checkNotNullExpressionValue(strOptString5, "ifBlank(...)");
                        String string3 = StringsKt.trim((CharSequence) strOptString5).toString();
                        Intrinsics.checkNotNull(strOptString2);
                        if (StringsKt.isBlank(strOptString2)) {
                            z2 = z;
                        } else if (StringsKt.startsWith$default(strOptString2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                            z2 = true;
                            if (!StringsKt.equals(string, "chapters", true)) {
                                if (StringsKt.equals(string, "thumbnails", true) || StringsKt.contains((CharSequence) string2, (CharSequence) "thumb", true) || StringsKt.contains((CharSequence) strOptString2, (CharSequence) "thumb", true) || StringsKt.contains((CharSequence) strOptString2, (CharSequence) "sprite", true)) {
                                    arrayList.add(new IframeVideoExtractor.ExtractedSubtitle(strOptString2, "thumbnails", "thumbnails"));
                                } else {
                                    Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strOptString2, string2, string3);
                                    String strComponent1 = pairGuessSubtitleLanguage.component1();
                                    String strComponent2 = pairGuessSubtitleLanguage.component2();
                                    if (!StringsKt.isBlank(string2) && !IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(string2)) {
                                        strComponent2 = IframeVideoExtractorNavigationKt.unescapeUnicode(string2);
                                    }
                                    arrayList.add(new IframeVideoExtractor.ExtractedSubtitle(strOptString2, strComponent2, strComponent1));
                                }
                            }
                        } else {
                            z2 = true;
                        }
                    }
                    i2++;
                    z = z2;
                }
            }
            return new Pair<>(strOptString, arrayList);
        } catch (Exception e) {
            Log.e(TAG, "RapidVid _p8 çözme hatası: " + e.getMessage(), e);
            return null;
        }
    }

    public static /* synthetic */ Object resolve$default(RapidVidResolver rapidVidResolver, String str, String str2, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        return rapidVidResolver.resolve(str, str2, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.RapidVidResolver$resolve$2, reason: invalid class name */
    /* JADX INFO: compiled from: RapidVidResolver.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.RapidVidResolver$resolve$2", f = "RapidVidResolver.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ResolvedMedia>, Object> {
        final /* synthetic */ String $parentPageUrl;
        final /* synthetic */ String $rapidVidUrl;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$rapidVidUrl = str;
            this.$parentPageUrl = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$rapidVidUrl, this.$parentPageUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ResolvedMedia> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return RapidVidResolver.INSTANCE.resolveSync(this.$rapidVidUrl, this.$parentPageUrl);
        }
    }

    public final Object resolve(String str, String str2, Continuation<? super ResolvedMedia> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, str2, null), continuation);
    }

    public static /* synthetic */ ResolvedMedia resolveSync$default(RapidVidResolver rapidVidResolver, String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        return rapidVidResolver.resolveSync(str, str2);
    }

    /* JADX WARN: Code duplicated, block: B:14:0x003d  */
    public final ResolvedMedia resolveSync(String rapidVidUrl, String parentPageUrl) {
        String str;
        Object objM11376constructorimpl;
        String strString;
        Object objM11376constructorimpl2;
        Intrinsics.checkNotNullParameter(rapidVidUrl, "rapidVidUrl");
        if (!isRapidVidUrl(rapidVidUrl)) {
            return null;
        }
        if (parentPageUrl != null) {
            String str2 = parentPageUrl;
            str = (StringsKt.isBlank(str2) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "about:blank", false, 2, (Object) null)) ? null : parentPageUrl;
            if (str == null) {
                str = "https://www.fullhdfilmizlesene.now/";
            }
        } else {
            str = "https://www.fullhdfilmizlesene.now/";
        }
        String str3 = str;
        try {
            Result.Companion companion = Result.INSTANCE;
            RapidVidResolver rapidVidResolver = this;
            Uri uri = Uri.parse(str3);
            objM11376constructorimpl = Result.m11376constructorimpl(uri.getScheme() + "://" + uri.getHost());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        String str4 = (String) objM11376constructorimpl;
        if (str4 == null) {
            str4 = "https://www.fullhdfilmizlesene.now";
        }
        Log.d(TAG, "⚡ RapidVid çözümü başlatılıyor: " + rapidVidUrl + " (Referer: " + str3 + ")");
        try {
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url(rapidVidUrl).header("User-Agent", IframeVideoExtractorConstantsKt.DESKTOP_CHROME_USER_AGENT).header(HttpHeaders.REFERER, str3).header(HttpHeaders.ORIGIN, str4).header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8").header(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7").build()).execute();
            try {
                Response response = responseExecute;
                if (!response.getIsSuccessful()) {
                    Log.w(TAG, "RapidVid HTTP başarısız (" + response.code() + "): " + rapidVidUrl);
                    CloseableKt.closeFinally(responseExecute, null);
                    return null;
                }
                ResponseBody responseBodyBody = response.body();
                if (responseBodyBody != null && (strString = responseBodyBody.string()) != null) {
                    Matcher matcher = RemoteResolverManager.INSTANCE.getRapidVidConfig().getP8Pattern().matcher(strString);
                    if (matcher.find()) {
                        String strGroup = matcher.group(1);
                        if (strGroup == null) {
                            CloseableKt.closeFinally(responseExecute, null);
                            return null;
                        }
                        Pair<String, List<IframeVideoExtractor.ExtractedSubtitle>> pairDecodeP8 = INSTANCE.decodeP8(strGroup);
                        if (pairDecodeP8 != null) {
                            String strComponent1 = pairDecodeP8.component1();
                            List<IframeVideoExtractor.ExtractedSubtitle> listComponent2 = pairDecodeP8.component2();
                            Log.d(TAG, "✅ RapidVid başarıyla çözüldü! Stream: " + StringsKt.take(strComponent1, 120) + ", Altyazı: " + listComponent2.size());
                            try {
                                Result.Companion companion3 = Result.INSTANCE;
                                Uri uri2 = Uri.parse(rapidVidUrl);
                                objM11376constructorimpl2 = Result.m11376constructorimpl(uri2.getScheme() + "://" + uri2.getHost());
                            } catch (Throwable th2) {
                                Result.Companion companion4 = Result.INSTANCE;
                                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                            }
                            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                objM11376constructorimpl2 = null;
                            }
                            String str5 = (String) objM11376constructorimpl2;
                            if (str5 == null) {
                                str5 = "https://rapidvid.org";
                            }
                            ResolvedMedia resolvedMedia = new ResolvedMedia(strComponent1, MapsKt.mapOf(TuplesKt.to(HttpHeaders.REFERER, str5 + "/"), TuplesKt.to(HttpHeaders.ORIGIN, str5), TuplesKt.to("User-Agent", IframeVideoExtractorConstantsKt.DESKTOP_CHROME_USER_AGENT)), listComponent2);
                            CloseableKt.closeFinally(responseExecute, null);
                            return resolvedMedia;
                        }
                    } else {
                        Log.w(TAG, "RapidVid HTML içinde _p8 bulunamadı!");
                    }
                    CloseableKt.closeFinally(responseExecute, null);
                    return null;
                }
                CloseableKt.closeFinally(responseExecute, null);
                return null;
            } catch (Throwable th3) {
                try {
                    throw th3;
                } catch (Throwable th4) {
                    CloseableKt.closeFinally(responseExecute, th3);
                    throw th4;
                }
            }
        } catch (Exception e) {
            Log.e(TAG, "RapidVid ağ çözümü başarısız: " + e.getMessage(), e);
        }
        Log.e(TAG, "RapidVid ağ çözümü başarısız: " + e.getMessage(), e);
        return null;
    }
}
