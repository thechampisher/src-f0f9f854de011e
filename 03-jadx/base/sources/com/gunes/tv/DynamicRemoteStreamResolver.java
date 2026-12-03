package com.gunes.tv;

import android.util.Log;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import java.io.IOException;
import java.net.URI;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: IframeResolverPipeline.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016J&\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0006\u0010\n\u001a\u00020\u00052\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u000eH\u0016R\u0014\u0010\u0004\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u000f"}, d2 = {"Lcom/gunes/tv/DynamicRemoteStreamResolver;", "Lcom/gunes/tv/NativeStreamResolver;", "<init>", "()V", "id", "", "getId", "()Ljava/lang/String;", "canHandle", "", ImagesContract.URL, "resolveSync", "Lcom/gunes/tv/ResolvedStreamCandidate;", "initialHeaders", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DynamicRemoteStreamResolver implements NativeStreamResolver {
    public static final int $stable = 0;
    public static final DynamicRemoteStreamResolver INSTANCE = new DynamicRemoteStreamResolver();
    private static final String id = "NATIVE_DYNAMIC_REMOTE";

    private DynamicRemoteStreamResolver() {
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public String getId() {
        return id;
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public boolean canHandle(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        List<RemoteResolverManager.DynamicSiteRecipe> dynamicSites = RemoteResolverManager.INSTANCE.getDynamicSites();
        if ((dynamicSites instanceof Collection) && dynamicSites.isEmpty()) {
            return false;
        }
        Iterator<T> it = dynamicSites.iterator();
        while (it.hasNext()) {
            if (((RemoteResolverManager.DynamicSiteRecipe) it.next()).matches(url)) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:205:0x051f  */
    /* JADX WARN: Code duplicated, block: B:208:0x0546  */
    /* JADX WARN: Code duplicated, block: B:209:0x0548  */
    /* JADX WARN: Code duplicated, block: B:30:0x0081 A[Catch: all -> 0x050b, TryCatch #5 {all -> 0x050b, blocks: (B:12:0x0039, B:13:0x0049, B:16:0x0052, B:20:0x0067, B:22:0x006b, B:24:0x0073, B:31:0x0087, B:32:0x00b1, B:35:0x00b9, B:39:0x00ce, B:41:0x00d2, B:43:0x00da, B:48:0x00e7, B:49:0x00ea, B:50:0x00f4, B:53:0x00fc, B:57:0x0111, B:59:0x0115, B:61:0x011d, B:66:0x012a, B:67:0x012d, B:68:0x0139, B:70:0x013f, B:71:0x0165, B:81:0x0198, B:84:0x01a3, B:87:0x01ad, B:30:0x0081), top: B:220:0x0039 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:205:0x051f, please report this as an issue */
    /* JADX WARN: Type inference failed for: r12v2 */
    /* JADX WARN: Type inference failed for: r12v3, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r12v4 */
    /* JADX WARN: Type inference failed for: r12v5 */
    /* JADX WARN: Type inference failed for: r12v6 */
    @Override // com.gunes.tv.NativeStreamResolver
    public ResolvedStreamCandidate resolveSync(String url, Map<String, String> initialHeaders) throws IOException {
        String str;
        Object next;
        Object objM11376constructorimpl;
        Throwable thM11379exceptionOrNullimpl;
        Object obj;
        Object next2;
        String strFirefoxMobileUserAgent;
        Object next3;
        Object next4;
        Throwable th;
        ResponseBody responseBodyBody;
        String strString;
        String str2;
        String str3;
        int i;
        ?? r12;
        Object objM11376constructorimpl2;
        MediaSourceType mediaSourceType;
        Object resolvedStreamCandidate;
        String host;
        String referer;
        String streamUrl;
        String str4;
        String str5;
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        Iterator<T> it = RemoteResolverManager.INSTANCE.getDynamicSites().iterator();
        do {
            str = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!((RemoteResolverManager.DynamicSiteRecipe) next).matches(url));
        RemoteResolverManager.DynamicSiteRecipe dynamicSiteRecipe = (RemoteResolverManager.DynamicSiteRecipe) next;
        if (dynamicSiteRecipe == null) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            DynamicRemoteStreamResolver dynamicRemoteStreamResolver = this;
            Iterator<T> it2 = initialHeaders.entrySet().iterator();
            do {
                str = "User-Agent";
                if (!it2.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it2.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next2).getKey(), "User-Agent", true));
            Map.Entry entry = (Map.Entry) next2;
            if (entry == null || (strFirefoxMobileUserAgent = (String) entry.getValue()) == null) {
                strFirefoxMobileUserAgent = BrowserIdentityProfile.INSTANCE.firefoxMobileUserAgent();
            } else {
                if (StringsKt.isBlank(strFirefoxMobileUserAgent)) {
                    strFirefoxMobileUserAgent = null;
                }
                if (strFirefoxMobileUserAgent == null) {
                    strFirefoxMobileUserAgent = BrowserIdentityProfile.INSTANCE.firefoxMobileUserAgent();
                }
            }
            String str6 = strFirefoxMobileUserAgent;
            Request.Builder builderHeader = new Request.Builder().url(url).header("User-Agent", str6).header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8").header(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7");
            Iterator<T> it3 = initialHeaders.entrySet().iterator();
            do {
                if (!it3.hasNext()) {
                    next3 = null;
                    break;
                }
                next3 = it3.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next3).getKey(), HttpHeaders.REFERER, true));
            Map.Entry entry2 = (Map.Entry) next3;
            if (entry2 != null && (str5 = (String) entry2.getValue()) != null) {
                if (StringsKt.isBlank(str5)) {
                    str5 = null;
                }
                if (str5 != null) {
                    builderHeader.header(HttpHeaders.REFERER, str5);
                }
            }
            Iterator<T> it4 = initialHeaders.entrySet().iterator();
            do {
                if (!it4.hasNext()) {
                    next4 = null;
                    break;
                }
                next4 = it4.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next4).getKey(), HttpHeaders.COOKIE, true));
            Map.Entry entry3 = (Map.Entry) next4;
            if (entry3 != null && (str4 = (String) entry3.getValue()) != null) {
                if (StringsKt.isBlank(str4)) {
                    str4 = null;
                }
                if (str4 != null) {
                    builderHeader.header(HttpHeaders.COOKIE, str4);
                }
            }
            for (Map.Entry<String, String> entry4 : dynamicSiteRecipe.getHeaders().entrySet()) {
                builderHeader.header(entry4.getKey(), StringsKt.replace$default(entry4.getValue(), "{page_url}", url, false, 4, (Object) null));
            }
            try {
                Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderHeader.build()).execute();
                try {
                    Response response = responseExecute;
                    if (response.getIsSuccessful() && (responseBodyBody = response.body()) != null) {
                        try {
                            strString = responseBodyBody.string();
                        } catch (Throwable th2) {
                            th = th2;
                            try {
                                throw th;
                            } catch (Throwable th3) {
                                CloseableKt.closeFinally(responseExecute, th);
                                throw th3;
                            }
                        }
                    } else {
                        strString = null;
                    }
                    CloseableKt.closeFinally(responseExecute, null);
                    if (strString == null || StringsKt.isBlank(strString)) {
                        resolvedStreamCandidate = null;
                        str = null;
                        dynamicSiteRecipe = dynamicSiteRecipe;
                    } else {
                        String str7 = "";
                        if (dynamicSiteRecipe.getSteps().isEmpty()) {
                            str2 = "): ";
                            i = 2;
                            str3 = HttpHeaders.REFERER;
                            dynamicSiteRecipe = dynamicSiteRecipe;
                            r12 = 0;
                        } else {
                            try {
                                List<String> listUnpackAll$default = DeanEdwardsUnpacker.unpackAll$default(DeanEdwardsUnpacker.INSTANCE, strString, 0, 2, null);
                                DeclarativeRecipeEngine.RecipePipeline recipePipeline = new DeclarativeRecipeEngine.RecipePipeline(dynamicSiteRecipe.getId(), dynamicSiteRecipe.getSteps(), dynamicSiteRecipe.getResultVar(), dynamicSiteRecipe.getRefererVar());
                                Function1<DeclarativeRecipeEngine.HttpSpec, String> function1BuildRecipeHttpExecutor$app_release = CloseLoadResolver.INSTANCE.buildRecipeHttpExecutor$app_release(url, initialHeaders);
                                DeclarativeRecipeEngine declarativeRecipeEngine = DeclarativeRecipeEngine.INSTANCE;
                                str2 = "): ";
                                dynamicSiteRecipe = dynamicSiteRecipe;
                                str3 = HttpHeaders.REFERER;
                                i = 2;
                                r12 = 0;
                                r12 = 0;
                                r12 = 0;
                                try {
                                    DeclarativeRecipeEngine.ExecutionResult executionResultExecute$default = DeclarativeRecipeEngine.execute$default(declarativeRecipeEngine, recipePipeline, url, strString, listUnpackAll$default, null, function1BuildRecipeHttpExecutor$app_release, 16, null);
                                    String string = (executionResultExecute$default == null || (streamUrl = executionResultExecute$default.getStreamUrl()) == null) ? null : StringsKt.trim((CharSequence) streamUrl).toString();
                                    if (string == null) {
                                        string = "";
                                    }
                                    if (!StringsKt.isBlank(string) && !UnifiedNetworkInterceptor.INSTANCE.isAdOrPreviewMediaUrl(string)) {
                                        String str8 = (executionResultExecute$default == null || (referer = executionResultExecute$default.getReferer()) == null) ? url : referer;
                                        try {
                                            Result.Companion companion2 = Result.INSTANCE;
                                            URI uri = new URI(str8);
                                            String scheme = uri.getScheme();
                                            objM11376constructorimpl2 = Result.m11376constructorimpl((scheme == null || StringsKt.isBlank(scheme) || (host = uri.getHost()) == null || StringsKt.isBlank(host)) ? null : uri.getScheme() + "://" + uri.getHost());
                                        } catch (Throwable th4) {
                                            Result.Companion companion3 = Result.INSTANCE;
                                            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th4));
                                        }
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                            objM11376constructorimpl2 = null;
                                        }
                                        String str9 = (String) objM11376constructorimpl2;
                                        LinkedHashMap linkedHashMap = new LinkedHashMap();
                                        linkedHashMap.put("User-Agent", str6);
                                        linkedHashMap.put(str3, str8);
                                        String str10 = str9;
                                        if (str10 != null && !StringsKt.isBlank(str10)) {
                                            linkedHashMap.put(HttpHeaders.ORIGIN, str9);
                                        }
                                        StreamProbeValidator.ValidationResult validationResultProbeStreamSync = StreamProbeValidator.INSTANCE.probeStreamSync(string, linkedHashMap);
                                        if (validationResultProbeStreamSync instanceof StreamProbeValidator.ValidationResult.Invalid) {
                                            Log.w("IframeResolverPipeline", "⚠️ [DynamicPipeline] Aday elendi (" + dynamicSiteRecipe.getId() + ", " + ((StreamProbeValidator.ValidationResult.Invalid) validationResultProbeStreamSync).getReason() + str2 + StringsKt.take(string, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA));
                                        } else {
                                            List<IframeVideoExtractor.ExtractedSubtitle> listExtractSubtitlesFromHtml = CloseLoadResolver.INSTANCE.extractSubtitlesFromHtml(strString, url, listUnpackAll$default);
                                            String lowerCase = string.toLowerCase(Locale.ROOT);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                            if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".mpd", false, 2, (Object) null)) {
                                                mediaSourceType = MediaSourceType.DASH;
                                            } else {
                                                mediaSourceType = StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".mp4", false, 2, (Object) null) ? MediaSourceType.PROGRESSIVE : MediaSourceType.HLS;
                                            }
                                            MediaSourceType mediaSourceType2 = mediaSourceType;
                                            Log.i("IframeResolverPipeline", "⚡ [DynamicPipeline] Akış çözüldü (" + dynamicSiteRecipe.getId() + str2 + StringsKt.take(string, 120) + " (altyazı=" + listExtractSubtitlesFromHtml.size() + ")");
                                            String id2 = dynamicSiteRecipe.getId();
                                            StringBuilder sb = new StringBuilder();
                                            sb.append("DYNAMIC_PIPELINE_");
                                            sb.append(id2);
                                            resolvedStreamCandidate = new ResolvedStreamCandidate(string, linkedHashMap, str8, mediaSourceType2, listExtractSubtitlesFromHtml, sb.toString(), null, 64, null);
                                        }
                                        str = null;
                                    }
                                } catch (Throwable th5) {
                                    th = th5;
                                    str = null;
                                    Result.Companion companion4 = Result.INSTANCE;
                                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                }
                            } catch (Throwable th6) {
                                th = th6;
                                dynamicSiteRecipe = dynamicSiteRecipe;
                            }
                        }
                        Regex streamRegexObj = dynamicSiteRecipe.getStreamRegexObj();
                        MatchResult matchResultFind$default = streamRegexObj != null ? Regex.find$default(streamRegexObj, strString, r12, i, null) : null;
                        if (matchResultFind$default != null) {
                            String str11 = (String) CollectionsKt.getOrNull(matchResultFind$default.getGroupValues(), 1);
                            if (str11 == null) {
                                str11 = "";
                            }
                            String strReplace$default = StringsKt.replace$default(StringsKt.trim((CharSequence) str11).toString(), "\\/", "/", false, 4, (Object) null);
                            if (StringsKt.startsWith$default(strReplace$default, "//", (boolean) r12, i, (Object) null)) {
                                strReplace$default = "https:" + strReplace$default;
                            }
                            if (!StringsKt.isBlank(strReplace$default)) {
                                LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                                linkedHashMap2.put("User-Agent", str6);
                                linkedHashMap2.put(str3, url);
                                Log.i("IframeResolverPipeline", "⚡ [DynamicResolver] Akış başarıyla çözüldü (" + dynamicSiteRecipe.getId() + str2 + StringsKt.take(strReplace$default, 120));
                                String id3 = dynamicSiteRecipe.getId();
                                StringBuilder sb2 = new StringBuilder();
                                sb2.append("DYNAMIC_");
                                sb2.append(id3);
                                resolvedStreamCandidate = new ResolvedStreamCandidate(strReplace$default, linkedHashMap2, url, null, null, sb2.toString(), null, 88, null);
                                str = null;
                            }
                        }
                        Regex iframeRegexObj = dynamicSiteRecipe.getIframeRegexObj();
                        MatchResult matchResultFind$default2 = iframeRegexObj != null ? Regex.find$default(iframeRegexObj, strString, r12, i, null) : null;
                        if (matchResultFind$default2 != null) {
                            String str12 = (String) CollectionsKt.getOrNull(matchResultFind$default2.getGroupValues(), 1);
                            if (str12 != null) {
                                str7 = str12;
                            }
                            String strReplace$default2 = StringsKt.replace$default(StringsKt.trim((CharSequence) str7).toString(), "\\/", "/", false, 4, (Object) null);
                            str = null;
                            if (StringsKt.startsWith$default(strReplace$default2, "//", (boolean) r12, i, (Object) null)) {
                                strReplace$default2 = "https:" + strReplace$default2;
                            }
                            String str13 = strReplace$default2;
                            if (!StringsKt.isBlank(str13)) {
                                Map<String, String> mutableMap = MapsKt.toMutableMap(initialHeaders);
                                mutableMap.put(str3, url);
                                resolvedStreamCandidate = IframeResolverPipeline.INSTANCE.tryResolveNativeSync(str13, mutableMap);
                                if (resolvedStreamCandidate == null) {
                                    Log.i("IframeResolverPipeline", "⚡ [DynamicResolver] Iframe başarıyla çözüldü (" + dynamicSiteRecipe.getId() + str2 + str13);
                                    resolvedStreamCandidate = new ResolvedStreamCandidate("", mutableMap, url, null, null, "DYNAMIC_" + dynamicSiteRecipe.getId() + "_IFRAME", str13, 24, null);
                                }
                            }
                        } else {
                            str = null;
                        }
                        resolvedStreamCandidate = str;
                    }
                    objM11376constructorimpl = Result.m11376constructorimpl(resolvedStreamCandidate);
                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                    if (thM11379exceptionOrNullimpl != null) {
                        Log.w("IframeResolverPipeline", "DynamicRemoteStreamResolver (" + dynamicSiteRecipe.getId() + ") hatası: " + thM11379exceptionOrNullimpl.getMessage());
                    }
                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                        obj = str;
                    } else {
                        obj = objM11376constructorimpl;
                    }
                    return (ResolvedStreamCandidate) obj;
                } catch (Throwable th7) {
                    th = th7;
                }
            } catch (Throwable th8) {
                th = th8;
                Result.Companion companion5 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                if (thM11379exceptionOrNullimpl != null) {
                    Log.w("IframeResolverPipeline", "DynamicRemoteStreamResolver (" + dynamicSiteRecipe.getId() + ") hatası: " + thM11379exceptionOrNullimpl.getMessage());
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    obj = str;
                } else {
                    obj = objM11376constructorimpl;
                }
                return (ResolvedStreamCandidate) obj;
            }
        } catch (Throwable th9) {
            th = th9;
            str = null;
            dynamicSiteRecipe = dynamicSiteRecipe;
        }
    }
}
