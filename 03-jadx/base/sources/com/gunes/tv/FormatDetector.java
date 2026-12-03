package com.gunes.tv;

import android.util.Log;
import androidx.media3.common.MimeTypes;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import java.io.IOException;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: FormatDetector.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0005\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001*B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J&\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000e2\u0014\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0011H\u0002J.\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00052\u0016\b\u0002\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0011H\u0087@¢\u0006\u0002\u0010\u0015J\u000e\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0005J\u000e\u0010\u0017\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0005J(\u0010\u0018\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0014\u001a\u00020\u00052\u0014\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0011H\u0002J(\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u0014\u001a\u00020\u00052\u0014\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0011H\u0003J0\u0010\u001b\u001a\u0004\u0018\u00010\u001c2\u0006\u0010\u0014\u001a\u00020\u00052\u0014\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u00112\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u0010\u0010\u001f\u001a\u00020\u00132\u0006\u0010 \u001a\u00020\u0005H\u0002J\u0010\u0010!\u001a\u00020\u00132\u0006\u0010\"\u001a\u00020\u001cH\u0002J\u0010\u0010#\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0005H\u0002J\u0010\u0010$\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0005H\u0002J\u0010\u0010%\u001a\u00020&2\u0006\u0010\u0014\u001a\u00020\u0005H\u0002J\u0010\u0010'\u001a\u00020&2\u0006\u0010\u0014\u001a\u00020\u0005H\u0002J\u000e\u0010(\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0005J\u000e\u0010)\u001a\u00020&2\u0006\u0010\u0014\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u001b\u0010\u0006\u001a\u00020\u00078BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\n\u0010\u000b\u001a\u0004\b\b\u0010\tR\u000e\u0010\f\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006+"}, d2 = {"Lcom/gunes/tv/FormatDetector;", "", "<init>", "()V", "TAG", "", "okHttpClient", "Lokhttp3/OkHttpClient;", "getOkHttpClient", "()Lokhttp3/OkHttpClient;", "okHttpClient$delegate", "Lkotlin/Lazy;", "DEFAULT_BROWSER_UA", "applyBrowserHeaders", "Lokhttp3/Request$Builder;", "builder", "headers", "", "detectFormat", "Lcom/gunes/tv/MediaSourceType;", ImagesContract.URL, "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "guessFormatFromUrl", "guessFormatFromUrlStrict", "getContentType", "getContentTypeViaGet", "Lcom/gunes/tv/FormatDetector$GetProbeResult;", "readFirstBytes", "", "count", "", "detectFromContentType", "contentType", "detectFromMagicBytes", "bytes", "quickGuessFromUrl", "guessFromUrl", "isKnownMovieOrEmbedDomain", "", "isKnownStreamDomain", "normalizeStreamUrl", "isAudioOnlyStreamUrl", "GetProbeResult", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class FormatDetector {
    private static final String DEFAULT_BROWSER_UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36";
    private static final String TAG = "FormatDetector";
    public static final FormatDetector INSTANCE = new FormatDetector();

    /* JADX INFO: renamed from: okHttpClient$delegate, reason: from kotlin metadata */
    private static final Lazy okHttpClient = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.FormatDetector$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return FormatDetector.okHttpClient_delegate$lambda$0();
        }
    });
    public static final int $stable = 8;

    private FormatDetector() {
    }

    private final OkHttpClient getOkHttpClient() {
        return (OkHttpClient) okHttpClient.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient okHttpClient_delegate$lambda$0() {
        return ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newBuilder().connectTimeout(8L, TimeUnit.SECONDS).readTimeout(3L, TimeUnit.SECONDS).build();
    }

    private final Request.Builder applyBrowserHeaders(Request.Builder builder, Map<String, String> headers) {
        String str;
        String str2;
        String str3;
        if (headers == null || (str = headers.get("User-Agent")) == null) {
            str = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36";
        }
        builder.addHeader("User-Agent", str);
        if (headers == null || (str2 = headers.get("Accept")) == null) {
            str2 = "text/html,application/xhtml+xml,application/xml;q=0.9,video/*,audio/*,*/*;q=0.8";
        }
        builder.addHeader("Accept", str2);
        if (headers == null || (str3 = headers.get(HttpHeaders.ACCEPT_LANGUAGE)) == null) {
            str3 = "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7";
        }
        builder.addHeader(HttpHeaders.ACCEPT_LANGUAGE, str3);
        if (headers != null) {
            for (Map.Entry<String, String> entry : headers.entrySet()) {
                String key = entry.getKey();
                String value = entry.getValue();
                if (!StringsKt.equals(key, "User-Agent", true) && !StringsKt.equals(key, "Accept", true) && !StringsKt.equals(key, HttpHeaders.ACCEPT_LANGUAGE, true)) {
                    builder.addHeader(key, value);
                }
            }
        }
        return builder;
    }

    /* JADX INFO: renamed from: com.gunes.tv.FormatDetector$detectFormat$2, reason: invalid class name */
    /* JADX INFO: compiled from: FormatDetector.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/MediaSourceType;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.FormatDetector$detectFormat$2", f = "FormatDetector.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super MediaSourceType>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $url;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Map<String, String> map, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$url = str;
            this.$headers = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$url, this.$headers, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super MediaSourceType> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String lowerCase;
            MediaSourceType mediaSourceTypeDetectFromMagicBytes;
            String string;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            try {
                Log.d(FormatDetector.TAG, "Format tespiti başlatıldı: " + this.$url);
                MediaSourceType mediaSourceTypeQuickGuessFromUrl = FormatDetector.INSTANCE.quickGuessFromUrl(this.$url);
                if (mediaSourceTypeQuickGuessFromUrl == MediaSourceType.UNKNOWN) {
                    GetProbeResult contentTypeViaGet = FormatDetector.INSTANCE.getContentTypeViaGet(this.$url, this.$headers);
                    if (contentTypeViaGet != null) {
                        byte[] rawBytes = contentTypeViaGet.getRawBytes();
                        String bodySnippet = contentTypeViaGet.getBodySnippet();
                        if (bodySnippet == null || (string = StringsKt.trimStart((CharSequence) bodySnippet).toString()) == null) {
                            lowerCase = null;
                        } else {
                            lowerCase = string.toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                        }
                        if (rawBytes != null) {
                            if (!(rawBytes.length == 0) && (mediaSourceTypeDetectFromMagicBytes = FormatDetector.INSTANCE.detectFromMagicBytes(rawBytes)) != MediaSourceType.UNKNOWN) {
                                Log.d(FormatDetector.TAG, "✅ Magic bytes ile tespit edildi: " + mediaSourceTypeDetectFromMagicBytes);
                                return mediaSourceTypeDetectFromMagicBytes;
                            }
                        }
                        if (lowerCase != null) {
                            if (StringsKt.startsWith$default(lowerCase, "#extm3u", false, 2, (Object) null)) {
                                Log.d(FormatDetector.TAG, "✅ Snippet #EXTM3U → HLS");
                                return MediaSourceType.HLS;
                            }
                            if (StringsKt.startsWith$default(lowerCase, "<?xml", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "<mpd", false, 2, (Object) null)) {
                                Log.d(FormatDetector.TAG, "✅ Snippet DASH → DASH");
                                return MediaSourceType.DASH;
                            }
                        }
                        String contentType = contentTypeViaGet.getContentType();
                        if (contentType != null) {
                            MediaSourceType mediaSourceTypeDetectFromContentType = FormatDetector.INSTANCE.detectFromContentType(contentType);
                            if (mediaSourceTypeDetectFromContentType != MediaSourceType.UNKNOWN) {
                                Log.d(FormatDetector.TAG, "✅ Content-Type ile tespit: " + mediaSourceTypeDetectFromContentType + " (" + contentType + ")");
                                return mediaSourceTypeDetectFromContentType;
                            }
                            String lowerCase2 = contentType.toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                            if (StringsKt.startsWith$default(lowerCase2, "audio/", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase2, "video/", false, 2, (Object) null)) {
                                Log.d(FormatDetector.TAG, "✅ Content-Type audio/video ailesi → PROGRESSIVE: " + contentType);
                                return MediaSourceType.PROGRESSIVE;
                            }
                        }
                        if (lowerCase != null && (StringsKt.startsWith$default(lowerCase, "<!doctype html", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "<html", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "<head", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "<body", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "<iframe", false, 2, (Object) null))) {
                            MediaSourceType mediaSourceTypeGuessFromUrl = FormatDetector.INSTANCE.guessFromUrl(this.$url);
                            if (mediaSourceTypeGuessFromUrl != MediaSourceType.UNKNOWN && mediaSourceTypeGuessFromUrl != MediaSourceType.IFRAME) {
                                return mediaSourceTypeGuessFromUrl;
                            }
                            Log.d(FormatDetector.TAG, "🔗 HTML sayfası tespit edildi → IFRAME modu");
                            return MediaSourceType.IFRAME;
                        }
                    }
                    MediaSourceType mediaSourceTypeGuessFromUrl2 = FormatDetector.INSTANCE.guessFromUrl(this.$url);
                    Log.d(FormatDetector.TAG, "⚠️ Fallback URL tahmini: " + mediaSourceTypeGuessFromUrl2);
                    return mediaSourceTypeGuessFromUrl2;
                }
                Log.d(FormatDetector.TAG, "⚡ Hızlı URL tespiti (Ağ atlandı): " + mediaSourceTypeQuickGuessFromUrl);
                return mediaSourceTypeQuickGuessFromUrl;
            } catch (Exception e) {
                Log.w(FormatDetector.TAG, "Format tespiti başarısız: " + e.getMessage() + ", URL'den tahmin yapılıyor");
                return FormatDetector.INSTANCE.guessFromUrl(this.$url);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object detectFormat$default(FormatDetector formatDetector, String str, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            map = null;
        }
        return formatDetector.detectFormat(str, map, continuation);
    }

    public final Object detectFormat(String str, Map<String, String> map, Continuation<? super MediaSourceType> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, map, null), continuation);
    }

    public final MediaSourceType guessFormatFromUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        MediaSourceType mediaSourceTypeQuickGuessFromUrl = quickGuessFromUrl(url);
        return mediaSourceTypeQuickGuessFromUrl != MediaSourceType.UNKNOWN ? mediaSourceTypeQuickGuessFromUrl : guessFromUrl(url);
    }

    public final MediaSourceType guessFormatFromUrlStrict(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return quickGuessFromUrl(url);
    }

    private final String getContentType(String url, Map<String, String> headers) {
        try {
            Request.Builder builderHead = new Request.Builder().url(url).head();
            applyBrowserHeaders(builderHead, headers);
            Response responseExecute = getOkHttpClient().newCall(builderHead.build()).execute();
            String strHeader$default = Response.header$default(responseExecute, "Content-Type", null, 2, null);
            boolean z = responseExecute.getIsSuccessful() || responseExecute.code() == 304;
            responseExecute.close();
            Log.d(TAG, "HEAD Response (code=" + responseExecute.code() + ") - Content-Type: " + strHeader$default);
            if (z) {
                return strHeader$default;
            }
            return null;
        } catch (IOException e) {
            Log.w(TAG, "HEAD request başarısız: " + e.getMessage());
            return null;
        }
    }

    /* JADX INFO: compiled from: FormatDetector.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0012\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B)\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\u0004\b\u0007\u0010\bJ\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0006HÆ\u0003J-\u0010\u0011\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/FormatDetector$GetProbeResult;", "", "contentType", "", "bodySnippet", "rawBytes", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;[B)V", "getContentType", "()Ljava/lang/String;", "getBodySnippet", "getRawBytes", "()[B", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class GetProbeResult {
        private final String bodySnippet;
        private final String contentType;
        private final byte[] rawBytes;

        public static /* synthetic */ GetProbeResult copy$default(GetProbeResult getProbeResult, String str, String str2, byte[] bArr, int i, Object obj) {
            if ((i & 1) != 0) {
                str = getProbeResult.contentType;
            }
            if ((i & 2) != 0) {
                str2 = getProbeResult.bodySnippet;
            }
            if ((i & 4) != 0) {
                bArr = getProbeResult.rawBytes;
            }
            return getProbeResult.copy(str, str2, bArr);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getContentType() {
            return this.contentType;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getBodySnippet() {
            return this.bodySnippet;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final byte[] getRawBytes() {
            return this.rawBytes;
        }

        public final GetProbeResult copy(String contentType, String bodySnippet, byte[] rawBytes) {
            return new GetProbeResult(contentType, bodySnippet, rawBytes);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof GetProbeResult)) {
                return false;
            }
            GetProbeResult getProbeResult = (GetProbeResult) other;
            return Intrinsics.areEqual(this.contentType, getProbeResult.contentType) && Intrinsics.areEqual(this.bodySnippet, getProbeResult.bodySnippet) && Intrinsics.areEqual(this.rawBytes, getProbeResult.rawBytes);
        }

        public int hashCode() {
            String str = this.contentType;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.bodySnippet;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            byte[] bArr = this.rawBytes;
            return iHashCode2 + (bArr != null ? Arrays.hashCode(bArr) : 0);
        }

        public String toString() {
            return "GetProbeResult(contentType=" + this.contentType + ", bodySnippet=" + this.bodySnippet + ", rawBytes=" + Arrays.toString(this.rawBytes) + ")";
        }

        public GetProbeResult(String str, String str2, byte[] bArr) {
            this.contentType = str;
            this.bodySnippet = str2;
            this.rawBytes = bArr;
        }

        public /* synthetic */ GetProbeResult(String str, String str2, byte[] bArr, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : bArr);
        }

        public final String getContentType() {
            return this.contentType;
        }

        public final String getBodySnippet() {
            return this.bodySnippet;
        }

        public final byte[] getRawBytes() {
            return this.rawBytes;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final GetProbeResult getContentTypeViaGet(String url, Map<String, String> headers) {
        byte[] bArrBytes;
        String string;
        try {
            OkHttpClient okHttpClientBuild = getOkHttpClient().newBuilder().connectTimeout(5L, TimeUnit.SECONDS).readTimeout(3L, TimeUnit.SECONDS).build();
            Request.Builder builderAddHeader = new Request.Builder().url(url).get().addHeader("Icy-MetaData", "1");
            applyBrowserHeaders(builderAddHeader, headers);
            if (headers != null) {
                for (Map.Entry<String, String> entry : headers.entrySet()) {
                    builderAddHeader.addHeader(entry.getKey(), entry.getValue());
                }
            }
            Response responseExecute = okHttpClientBuild.newCall(builderAddHeader.build()).execute();
            String strHeader$default = Response.header$default(responseExecute, "Content-Type", null, 2, null);
            String strHeader$default2 = Response.header$default(responseExecute, "icy-name", null, 2, null);
            String strHeader$default3 = Response.header$default(responseExecute, "icy-genre", null, 2, null);
            String strHeader$default4 = Response.header$default(responseExecute, "icy-br", null, 2, null);
            try {
                bArrBytes = responseExecute.peekBody(4096L).bytes();
            } catch (Exception unused) {
                bArrBytes = null;
            }
            String strDecodeToString$default = bArrBytes != null ? StringsKt.decodeToString$default(bArrBytes, 0, 0, false, 3, null) : null;
            if (bArrBytes != null) {
                if (!(bArrBytes.length == 0) && strDecodeToString$default != null && (string = StringsKt.trimStart((CharSequence) strDecodeToString$default).toString()) != null && StringsKt.startsWith(string, "#EXTM3U", true)) {
                    try {
                        SharedPlaybackSegmentCache.INSTANCE.putManifestOrResource(url, bArrBytes, strHeader$default);
                        Log.d(TAG, "⚡ Manifest RAM cache'e önceden kaydedildi (" + bArrBytes.length + " B): " + url);
                    } catch (Throwable unused2) {
                    }
                }
            }
            ResponseBody responseBodyBody = responseExecute.body();
            if (responseBodyBody != null) {
                responseBodyBody.close();
            }
            responseExecute.close();
            if (strHeader$default2 == null && strHeader$default3 == null && strHeader$default4 == null) {
                Log.d(TAG, "GET probe Content-Type: " + strHeader$default + ", body snippet: " + (strDecodeToString$default != null ? StringsKt.take(strDecodeToString$default, 30) : null));
                return new GetProbeResult(strHeader$default, strDecodeToString$default, bArrBytes);
            }
            Log.d(TAG, "🎵 Icy header'lar bulundu → Radyo stream: icy-name=" + strHeader$default2 + ", icy-br=" + strHeader$default4);
            if (strHeader$default == null) {
                strHeader$default = "audio/mpeg";
            }
            return new GetProbeResult(strHeader$default, strDecodeToString$default, bArrBytes);
        } catch (IOException e) {
            Log.w(TAG, "GET probe başarısız: " + e.getMessage());
            return null;
        }
    }

    private final byte[] readFirstBytes(String url, Map<String, String> headers, int count) {
        try {
            Request.Builder builderUrl = new Request.Builder().url(url);
            StringBuilder sb = new StringBuilder("bytes=0-");
            sb.append(count - 1);
            Request.Builder builderAddHeader = builderUrl.addHeader("Range", sb.toString());
            applyBrowserHeaders(builderAddHeader, headers);
            Response responseExecute = getOkHttpClient().newCall(builderAddHeader.build()).execute();
            ResponseBody responseBodyBody = responseExecute.body();
            byte[] bArrBytes = responseBodyBody != null ? responseBodyBody.bytes() : null;
            responseExecute.close();
            Log.d(TAG, "Range Request - İlk " + count + " byte okundu: " + (bArrBytes != null ? bArrBytes.length : 0) + " byte");
            return bArrBytes;
        } catch (IOException e) {
            Log.w(TAG, "Range request başarısız: " + e.getMessage());
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MediaSourceType detectFromContentType(String contentType) {
        String str = contentType;
        if (!StringsKt.contains((CharSequence) str, (CharSequence) "mpegurl", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "vnd.apple.mpegurl", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "x-mpegURL", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "application/m3u8", true)) {
            if (!StringsKt.contains((CharSequence) str, (CharSequence) "application/dash+xml", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "application/dash", true)) {
                if (!StringsKt.contains((CharSequence) str, (CharSequence) "video/mp4", true) && !StringsKt.contains((CharSequence) str, (CharSequence) MimeTypes.VIDEO_MATROSKA, true) && !StringsKt.contains((CharSequence) str, (CharSequence) "video/avi", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "video/webm", true) && !StringsKt.contains((CharSequence) str, (CharSequence) MimeTypes.VIDEO_FLV, true) && !StringsKt.contains((CharSequence) str, (CharSequence) "video/MP2T", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "video/", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "audio/aac", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "audio/mpeg", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "audio/mp3", true) && !StringsKt.contains((CharSequence) str, (CharSequence) MimeTypes.AUDIO_OGG, true) && !StringsKt.contains((CharSequence) str, (CharSequence) "audio/opus", true) && !StringsKt.contains((CharSequence) str, (CharSequence) MimeTypes.AUDIO_WAV, true) && !StringsKt.contains((CharSequence) str, (CharSequence) "audio/x-wav", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "audio/flac", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "audio/mp4", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "audio/x-m4a", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "audio/", true)) {
                    return MediaSourceType.UNKNOWN;
                }
                return MediaSourceType.PROGRESSIVE;
            }
            return MediaSourceType.DASH;
        }
        return MediaSourceType.HLS;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MediaSourceType detectFromMagicBytes(byte[] bytes) {
        if (bytes.length == 0) {
            return MediaSourceType.UNKNOWN;
        }
        String strDecodeToString$default = StringsKt.decodeToString$default(bytes, 0, 0, false, 3, null);
        if (StringsKt.startsWith$default(strDecodeToString$default, "#EXTM3U", false, 2, (Object) null)) {
            return MediaSourceType.HLS;
        }
        String str = strDecodeToString$default;
        String lowerCase = StringsKt.trimStart((CharSequence) str).toString().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (StringsKt.startsWith$default(lowerCase, "<!doctype html", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "<html", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "<head", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "<body", false, 2, (Object) null)) {
            Log.d(TAG, "⚠️ Magic bytes HTML sayfası tespit etti → IFRAME modu");
            return MediaSourceType.IFRAME;
        }
        if (StringsKt.startsWith$default(StringsKt.trimStart((CharSequence) str).toString(), "<?xml", false, 2, (Object) null) || StringsKt.startsWith$default(StringsKt.trimStart((CharSequence) str).toString(), "<MPD", false, 2, (Object) null)) {
            return MediaSourceType.DASH;
        }
        if (bytes.length >= 8 && bytes[4] == 102 && bytes[5] == 116 && bytes[6] == 121 && bytes[7] == 112) {
            return MediaSourceType.PROGRESSIVE;
        }
        if (bytes[0] == 71) {
            return MediaSourceType.PROGRESSIVE;
        }
        if (bytes.length >= 3 && StringsKt.startsWith$default(strDecodeToString$default, "FLV", false, 2, (Object) null)) {
            return MediaSourceType.PROGRESSIVE;
        }
        if (bytes.length >= 4 && StringsKt.startsWith$default(strDecodeToString$default, "OggS", false, 2, (Object) null)) {
            return MediaSourceType.PROGRESSIVE;
        }
        if (bytes.length >= 3 && StringsKt.startsWith$default(strDecodeToString$default, "ID3", false, 2, (Object) null)) {
            return MediaSourceType.PROGRESSIVE;
        }
        if (bytes.length >= 2 && bytes[0] == -1 && (bytes[1] & 224) == 224) {
            return MediaSourceType.PROGRESSIVE;
        }
        if (bytes.length >= 4 && StringsKt.startsWith$default(strDecodeToString$default, "fLaC", false, 2, (Object) null)) {
            return MediaSourceType.PROGRESSIVE;
        }
        if (bytes.length >= 4 && StringsKt.startsWith$default(strDecodeToString$default, "RIFF", false, 2, (Object) null)) {
            return MediaSourceType.PROGRESSIVE;
        }
        return MediaSourceType.UNKNOWN;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:37:0x0096  */
    /* JADX WARN: Code duplicated, block: B:54:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:62:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:69:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:73:0x0106  */
    /* JADX WARN: Code duplicated, block: B:74:0x0109  */
    public final MediaSourceType quickGuessFromUrl(String url) {
        MediaSourceType mediaSourceType;
        MediaSourceType mediaSourceType2;
        List<String> groupValues;
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        MatchResult matchResultFind$default = Regex.find$default(new Regex("[?&](?:extension|type|format)=([^&]+)"), str, 0, 2, null);
        String str2 = (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null) ? null : groupValues.get(1);
        if (str2 != null) {
            switch (StringsKt.trimEnd(str2, '/')) {
                case "mpegts":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "4":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "ts":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "aac":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "flv":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "hls":
                    mediaSourceType2 = MediaSourceType.HLS;
                    break;
                case "m4a":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "mkv":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "mp3":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "mp4":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "mpd":
                    mediaSourceType2 = MediaSourceType.DASH;
                    break;
                case "ogg":
                case "wav":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "dash":
                    mediaSourceType2 = MediaSourceType.DASH;
                    break;
                case "flac":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "m3u8":
                    mediaSourceType2 = MediaSourceType.HLS;
                    break;
                case "opus":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                case "mpeg2ts":
                    mediaSourceType2 = MediaSourceType.PROGRESSIVE;
                    break;
                default:
                    mediaSourceType2 = MediaSourceType.UNKNOWN;
                    break;
            }
            if (mediaSourceType2 != MediaSourceType.UNKNOWN) {
                Log.d(TAG, "⚡ Query param tespiti (extension=" + str2 + "): " + mediaSourceType2);
                return mediaSourceType2;
            }
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "dt-switch.akamaized.net", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "dt-vod-beinsports.akamaized.net", false, 2, (Object) null) || (StringsKt.contains$default((CharSequence) str, (CharSequence) "akamaized.net", false, 2, (Object) null) && (StringsKt.contains$default((CharSequence) str, (CharSequence) "switch=beinsports", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "format=4", false, 2, (Object) null)))) {
            Log.d(TAG, "⚡ beIN SPORTS Akamai Switch MP4 video akışı tespit edildi: PROGRESSIVE");
            return MediaSourceType.PROGRESSIVE;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "m.php?v=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/m.php?", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "nm.php?v=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/nm.php?", false, 2, (Object) null) || ((StringsKt.contains$default((CharSequence) str, (CharSequence) "dplayer", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str, (CharSequence) ".php", false, 2, (Object) null)) || StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/api/stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/sheila/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed/sheila", false, 2, (Object) null))) {
            Log.d(TAG, "⚡ DPlayer / Pilavyer / MolyStream Sheila HLS akış endpointi tespit edildi: HLS");
            return MediaSourceType.HLS;
        }
        String str3 = (String) CollectionsKt.first(StringsKt.split$default((CharSequence) str, new char[]{'?'}, false, 0, 6, (Object) null));
        if (StringsKt.endsWith$default(str3, ".m3u8", false, 2, (Object) null) || StringsKt.endsWith$default(str3, "master.txt", false, 2, (Object) null) || StringsKt.endsWith$default(str3, "playlist.txt", false, 2, (Object) null) || StringsKt.endsWith$default(str3, "index.txt", false, 2, (Object) null) || StringsKt.endsWith$default(str3, "manifest.txt", false, 2, (Object) null) || (StringsKt.contains$default((CharSequence) str3, (CharSequence) "/hls/", false, 2, (Object) null) && StringsKt.endsWith$default(str3, ".txt", false, 2, (Object) null))) {
            mediaSourceType = MediaSourceType.HLS;
        } else if (StringsKt.endsWith$default(str3, ".mpd", false, 2, (Object) null)) {
            mediaSourceType = MediaSourceType.DASH;
        } else {
            mediaSourceType = (StringsKt.endsWith$default(str3, ".mp4", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".mkv", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".avi", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".webm", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".flv", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".mov", false, 2, (Object) null) || StringsKt.endsWith$default(str3, DefaultHlsExtractorFactory.AAC_FILE_EXTENSION, false, 2, (Object) null) || StringsKt.endsWith$default(str3, DefaultHlsExtractorFactory.MP3_FILE_EXTENSION, false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".ogg", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".opus", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".wav", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".flac", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".m4a", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".wma", false, 2, (Object) null) || StringsKt.endsWith$default(str3, ".ts", false, 2, (Object) null)) ? MediaSourceType.PROGRESSIVE : MediaSourceType.UNKNOWN;
        }
        if (mediaSourceType != MediaSourceType.UNKNOWN) {
            return mediaSourceType;
        }
        return isKnownMovieOrEmbedDomain(url) ? MediaSourceType.IFRAME : MediaSourceType.UNKNOWN;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x005d, code lost:
    
        if (r0.equals("mpeg2ts") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0067, code lost:
    
        if (r0.equals("opus") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x0071, code lost:
    
        if (r0.equals("m3u8") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x007b, code lost:
    
        if (r0.equals("flac") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0085, code lost:
    
        if (r0.equals(org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest.TYPE_DASH) == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0090, code lost:
    
        if (r0.equals("wav") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x009a, code lost:
    
        if (r0.equals("ogg") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x00a4, code lost:
    
        if (r0.equals("mpd") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00a9, code lost:
    
        return com.gunes.tv.MediaSourceType.DASH;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00b0, code lost:
    
        if (r0.equals("mp4") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x00b9, code lost:
    
        if (r0.equals(com.google.android.gms.cast.HlsSegmentFormat.MP3) == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x00c2, code lost:
    
        if (r0.equals("mkv") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x00cb, code lost:
    
        if (r0.equals("m4a") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x00d4, code lost:
    
        if (r0.equals(org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest.TYPE_HLS) == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:54:0x00d9, code lost:
    
        return com.gunes.tv.MediaSourceType.HLS;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x00e0, code lost:
    
        if (r0.equals("flv") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:59:0x00e9, code lost:
    
        if (r0.equals(com.google.android.gms.cast.HlsSegmentFormat.AAC) == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:62:0x00ee, code lost:
    
        return com.gunes.tv.MediaSourceType.PROGRESSIVE;
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:0x00f6, code lost:
    
        if (r0.equals(com.google.android.gms.cast.HlsSegmentFormat.TS) == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x00ff, code lost:
    
        if (r0.equals("mpegts") == false) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:70:0x0104, code lost:
    
        return com.gunes.tv.MediaSourceType.PROGRESSIVE;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final com.gunes.tv.MediaSourceType guessFromUrl(java.lang.String r9) {
        /*
            Method dump skipped, instruction units count: 958
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.FormatDetector.guessFromUrl(java.lang.String):com.gunes.tv.MediaSourceType");
    }

    private final boolean isKnownMovieOrEmbedDomain(String url) {
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        List listListOf = CollectionsKt.listOf((Object[]) new String[]{"hdfilmcehennemi", "filmmodu", "fullhdfilm", "hdfilmizle", "dizipal", "dizigom", "sezonlukdizi", "sinefy", "filmakinesi", "webteizle", "diziroll", "dizibox", "dizioz", "vidmoly", "rapidrame", "doodstream", "streamtape", "streamwish", "filemoon", "vidsrc", "superembed", "2embed", "smashystream", "autoembed"});
        if ((listListOf instanceof Collection) && listListOf.isEmpty()) {
            return false;
        }
        Iterator it = listListOf.iterator();
        while (it.hasNext()) {
            if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it.next(), false, 2, (Object) null)) {
                return true;
            }
        }
        return false;
    }

    private final boolean isKnownStreamDomain(String url) {
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        List listListOf = CollectionsKt.listOf((Object[]) new String[]{"radyotvonline.net", "radyotvonline.com", "shoutcast.com", "icecast.", "radyo.", "radio.", "cast.my", "streamserver.", "live365.com", "securenetsystems.net", "radionomy.com", "zeno.fm", "airtime.pro", "myradiostream.com", "radiojar.com", "laut.fm", "stream.laut.fm", "radiotürk", "radiotuerk", "canliradyo", "dinle."});
        if ((listListOf instanceof Collection) && listListOf.isEmpty()) {
            return false;
        }
        Iterator it = listListOf.iterator();
        while (it.hasNext()) {
            if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it.next(), false, 2, (Object) null)) {
                return true;
            }
        }
        return false;
    }

    public final String normalizeStreamUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        String str = url;
        if (!StringsKt.isBlank(str)) {
            String lowerCase = url.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            String str2 = lowerCase;
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream.php", false, 2, (Object) null) && (StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream_v", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream_a", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream_", false, 2, (Object) null))) {
                String strReplace = new Regex("\\?p=stream_[^&]*$", RegexOption.IGNORE_CASE).replace(new Regex("\\?p=stream_[^&]*&", RegexOption.IGNORE_CASE).replace(new Regex("&p=stream_[^&]*", RegexOption.IGNORE_CASE).replace(str, ""), "?"), "");
                if (!Intrinsics.areEqual(strReplace, url)) {
                    return strReplace;
                }
            }
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "/txt/sublist", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/sublist_aud", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/sublist_vid", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/sublist_", false, 2, (Object) null)) {
                String strReplace2 = new Regex("/sublist_[0-9]+\\.(?:txt|m3u8)", RegexOption.IGNORE_CASE).replace(new Regex("/sublist_aud[^/?#]*\\.(?:txt|m3u8)", RegexOption.IGNORE_CASE).replace(new Regex("/txt/sublist_[^/?#]+\\.txt", RegexOption.IGNORE_CASE).replace(str, "/txt/master.txt"), "/master.txt"), "/master.txt");
                if (!Intrinsics.areEqual(strReplace2, url)) {
                    return strReplace2;
                }
            }
        }
        return url;
    }

    public final boolean isAudioOnlyStreamUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        if (StringsKt.isBlank(url)) {
            return false;
        }
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if ((StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_a", false, 2, (Object) null)) || StringsKt.endsWith$default(lowerCase, "master.txt", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, "master.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "master.m3u8?", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "master.txt?", false, 2, (Object) null)) {
            return false;
        }
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_a", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/audio/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "audio.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/audio.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "_audio.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/a0/index.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "audio-only", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "sublist_aud", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "_aud1.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "_aud2.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "_audio1.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "_audio2.", false, 2, (Object) null);
    }
}
