package com.gunes.tv;

import android.net.Uri;
import android.util.Base64;
import android.util.Log;
import androidx.media3.exoplayer.upstream.CmcdData;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import java.net.URLEncoder;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.crypto.Cipher;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.PBEKeySpec;
import javax.crypto.spec.SecretKeySpec;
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
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: DizipalResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\u0012\n\u0002\b\b\n\u0002\u0010$\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\u0003\bÇ\u0002\u0018\u00002\u00020\u0001:\u00018B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\u0012\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\u0013\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0005H\u0002J\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0018\u001a\u00020\u0005J\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001a\u001a\u00020\u0005J.\u0010\u001b\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001c\u001a\u00020\u00052\u0014\b\u0002\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001eH\u0086@¢\u0006\u0002\u0010\u001fJ&\u0010 \u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001c\u001a\u00020\u00052\u0014\b\u0002\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001eJ.\u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010\u001c\u001a\u00020\u00052\u0014\b\u0002\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001eH\u0086@¢\u0006\u0002\u0010\u001fJ&\u0010#\u001a\u0004\u0018\u00010\"2\u0006\u0010\u001c\u001a\u00020\u00052\u0014\b\u0002\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001eJ.\u0010$\u001a\u0004\u0018\u00010\"2\u0006\u0010%\u001a\u00020\u00052\u0006\u0010&\u001a\u00020\u00052\u0014\b\u0002\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001eJ\u0010\u0010'\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001a\u001a\u00020\u0005JK\u0010(\u001a\u00020\u00052\u0006\u0010)\u001a\u00020\u00052\b\b\u0002\u0010*\u001a\u00020+2\b\b\u0002\u0010,\u001a\u00020\u00052\n\b\u0002\u0010-\u001a\u0004\u0018\u00010+2\n\b\u0002\u0010.\u001a\u0004\u0018\u00010+2\n\b\u0002\u0010/\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u00100J\"\u00101\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00052\u0012\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001eJ(\u00102\u001a\u0002032\u0006\u0010\u001a\u001a\u00020\u00052\f\u00104\u001a\b\u0012\u0004\u0012\u000206052\n\b\u0002\u00107\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u0016\u0010\u0007\u001a\n \t*\u0004\u0018\u00010\b0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\n\u001a\n \t*\u0004\u0018\u00010\b0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u000b\u001a\n \t*\u0004\u0018\u00010\b0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\f\u001a\n \t*\u0004\u0018\u00010\b0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\r\u001a\n \t*\u0004\u0018\u00010\b0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u000e\u001a\n \t*\u0004\u0018\u00010\b0\bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u00069"}, d2 = {"Lcom/gunes/tv/DizipalResolver;", "", "<init>", "()V", "TAG", "", "HARDCODED_AES_KEY", "TRACK_OBJECT_PATTERN", "Ljava/util/regex/Pattern;", "kotlin.jvm.PlatformType", "PLAYERJS_SUBTITLE_PATTERN", "STANDALONE_SUBTITLE_PATTERN", "NP_CONFIG_PATTERN", "NP_GATE_SALT_PATTERN", "VIMX_PATTERN", "isDizipalUrl", "", ImagesContract.URL, "isDplayerUrl", "isSupportedUrl", "hexToBytes", "", CmcdData.STREAMING_FORMAT_SS, "decryptDataRmK", "rawJson", "extractAndDecryptIframeUrlFromHtml", "html", "extractAndDecryptFromDizipalPage", "pageUrl", "headers", "", "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "extractAndDecryptFromDizipalPageSync", "resolveDirectStream", "Lcom/gunes/tv/DizipalResolver$DirectStreamResult;", "resolveDirectStreamSync", "resolveStreamFromDplayerIframeSync", "iframeUrl", "parentPageUrl", "extractVimxFromHtml", "solveNpGate", "gateN", "gateB", "", "vimx", "overrideWordIndex", "overrideMask", "overrideFormat", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;", "verifyStreamUrl", "extractSubtitlesFromDplayerHtml", "", "targetList", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "origin", "DirectStreamResult", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DizipalResolver {
    public static final int $stable;
    public static final String HARDCODED_AES_KEY = "3hPn4uCjTVtfYWcjIcoJQ4cL1WWk1qxXI39egLYOmNv6IblA7eKJz68uU3eLzux1biZLCms0quEjTYniGv5z1JcKbNIsDQFSeIZOBZJz4is6pD7UyWDggWWzTLBQbHcQFpBQdClnuQaMNUHtLHTpzCvZy33p6I7wFBvL4fnXBYH84aUIyWGTRvM2G5cfoNf4705tO2kv";
    private static final Pattern NP_GATE_SALT_PATTERN;
    private static final String TAG = "DizipalResolver";
    private static final Pattern VIMX_PATTERN;
    public static final DizipalResolver INSTANCE = new DizipalResolver();
    private static final Pattern TRACK_OBJECT_PATTERN = Pattern.compile("\\{[^{}]*\"(?:file|src)\"\\s*:\\s*\"([^\"]+)\"[^{}]*\\}");
    private static final Pattern PLAYERJS_SUBTITLE_PATTERN = Pattern.compile("(?:[\"']?subtitle[\"']?\\s*:\\s*[\"'])([^\"']+)[\"']", 2);
    private static final Pattern STANDALONE_SUBTITLE_PATTERN = Pattern.compile("https?:\\\\?/\\\\?/[^\"'\\s<>]+\\.(?:vtt|srt|ass)(?:\\?[^\"'\\s<>]*)?", 2);
    private static final Pattern NP_CONFIG_PATTERN = Pattern.compile("(?:window\\.)?NP_CONFIG\\s*=\\s*(\\{.*?\\});", 32);

    private DizipalResolver() {
    }

    static {
        Pattern patternCompile = Pattern.compile("String\\.fromCharCode\\(([\\d,\\s]+)\\)");
        NP_GATE_SALT_PATTERN = patternCompile;
        VIMX_PATTERN = patternCompile;
        $stable = 8;
    }

    public final boolean isDizipalUrl(String url) {
        String str = url;
        if (str == null || StringsKt.isBlank(str)) {
            return false;
        }
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "dizipal", false, 2, (Object) null);
    }

    public final boolean isDplayerUrl(String url) {
        String str = url;
        if (str == null || StringsKt.isBlank(str)) {
            return false;
        }
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        return StringsKt.contains$default((CharSequence) str2, (CharSequence) "dplayer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "source2.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/iframe.php", false, 2, (Object) null);
    }

    public final boolean isSupportedUrl(String url) {
        return isDizipalUrl(url) || isDplayerUrl(url);
    }

    private final byte[] hexToBytes(String s) {
        int length = s.length();
        byte[] bArr = new byte[length / 2];
        for (int i = 0; i < length; i += 2) {
            int iDigit = Character.digit(s.charAt(i), 16);
            int iDigit2 = Character.digit(s.charAt(i + 1), 16);
            if (iDigit == -1 || iDigit2 == -1) {
                break;
            }
            bArr[i / 2] = (byte) ((iDigit << 4) + iDigit2);
        }
        return bArr;
    }

    public final String decryptDataRmK(String rawJson) {
        Intrinsics.checkNotNullParameter(rawJson, "rawJson");
        try {
            JSONObject jSONObject = new JSONObject(StringsKt.trim((CharSequence) StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(rawJson, "&quot;", "\"", false, 4, (Object) null), "&amp;", "&", false, 4, (Object) null), "\\\"", "\"", false, 4, (Object) null), "\\\\", "\\", false, 4, (Object) null)).toString());
            String string = jSONObject.getString("ciphertext");
            String string2 = jSONObject.getString("iv");
            String string3 = jSONObject.getString("salt");
            Intrinsics.checkNotNull(string3);
            byte[] bArrHexToBytes = hexToBytes(string3);
            Intrinsics.checkNotNull(string2);
            byte[] bArrHexToBytes2 = hexToBytes(string2);
            byte[] bArrDecode = Base64.decode(string, 0);
            RemoteResolverManager.DizipalConfig dizipalConfig = RemoteResolverManager.INSTANCE.getDizipalConfig();
            String aesKey = dizipalConfig.getAesKey();
            if (StringsKt.isBlank(aesKey)) {
                aesKey = HARDCODED_AES_KEY;
            }
            String str = aesKey;
            int pbkdf2Iterations = dizipalConfig.getPbkdf2Iterations() > 0 ? dizipalConfig.getPbkdf2Iterations() : 999;
            SecretKeyFactory secretKeyFactory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA512");
            char[] charArray = str.toCharArray();
            Intrinsics.checkNotNullExpressionValue(charArray, "toCharArray(...)");
            SecretKeySpec secretKeySpec = new SecretKeySpec(secretKeyFactory.generateSecret(new PBEKeySpec(charArray, bArrHexToBytes, pbkdf2Iterations, 256)).getEncoded(), "AES");
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
            cipher.init(2, secretKeySpec, new IvParameterSpec(bArrHexToBytes2));
            byte[] bArrDoFinal = cipher.doFinal(bArrDecode);
            Intrinsics.checkNotNull(bArrDoFinal);
            Charset UTF_8 = StandardCharsets.UTF_8;
            Intrinsics.checkNotNullExpressionValue(UTF_8, "UTF_8");
            String string4 = StringsKt.trim((CharSequence) new String(bArrDoFinal, UTF_8)).toString();
            if (StringsKt.startsWith$default(string4, "//", false, 2, (Object) null)) {
                string4 = "https:" + string4;
            }
            Log.d(TAG, "🔓 Dizipal şifreli iframe URL'si başarıyla çözüldü: " + string4);
            return string4;
        } catch (Exception e) {
            Log.e(TAG, "Dizipal data-rm-k / enc çözme hatası: " + e.getMessage(), e);
            return null;
        }
    }

    public final String extractAndDecryptIframeUrlFromHtml(String html) {
        Intrinsics.checkNotNullParameter(html, "html");
        String str = html;
        if (StringsKt.isBlank(str)) {
            return null;
        }
        RemoteResolverManager.DizipalConfig dizipalConfig = RemoteResolverManager.INSTANCE.getDizipalConfig();
        Matcher matcher = dizipalConfig.getDataRmKPattern().matcher(str);
        if (matcher.find()) {
            String strGroup = matcher.group(1);
            if (strGroup == null) {
                strGroup = "";
            }
            String strDecryptDataRmK = decryptDataRmK(strGroup);
            String str2 = strDecryptDataRmK;
            if (str2 != null && !StringsKt.isBlank(str2)) {
                return strDecryptDataRmK;
            }
        }
        Matcher matcher2 = dizipalConfig.getEncPattern().matcher(str);
        if (matcher2.find()) {
            String strGroup2 = matcher2.group(1);
            String strDecryptDataRmK2 = decryptDataRmK(strGroup2 != null ? strGroup2 : "");
            String str3 = strDecryptDataRmK2;
            if (str3 != null && !StringsKt.isBlank(str3)) {
                return strDecryptDataRmK2;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: com.gunes.tv.DizipalResolver$extractAndDecryptFromDizipalPage$2, reason: invalid class name */
    /* JADX INFO: compiled from: DizipalResolver.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.DizipalResolver$extractAndDecryptFromDizipalPage$2", f = "DizipalResolver.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $pageUrl;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Map<String, String> map, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$pageUrl = str;
            this.$headers = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$pageUrl, this.$headers, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return DizipalResolver.INSTANCE.extractAndDecryptFromDizipalPageSync(this.$pageUrl, this.$headers);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object extractAndDecryptFromDizipalPage$default(DizipalResolver dizipalResolver, String str, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return dizipalResolver.extractAndDecryptFromDizipalPage(str, map, continuation);
    }

    public final Object extractAndDecryptFromDizipalPage(String str, Map<String, String> map, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, map, null), continuation);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ String extractAndDecryptFromDizipalPageSync$default(DizipalResolver dizipalResolver, String str, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return dizipalResolver.extractAndDecryptFromDizipalPageSync(str, map);
    }

    public final String extractAndDecryptFromDizipalPageSync(String pageUrl, Map<String, String> headers) {
        Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        if (!isDizipalUrl(pageUrl)) {
            return null;
        }
        try {
            String str = headers.get("User-Agent");
            if (str == null) {
                str = IframeVideoExtractorConstantsKt.DESKTOP_CHROME_USER_AGENT;
            }
            Request.Builder builderAddHeader = new Request.Builder().url(pageUrl).get().addHeader("User-Agent", str).addHeader("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8").addHeader(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7");
            String str2 = headers.get(HttpHeaders.REFERER);
            if (str2 != null) {
                pageUrl = str2;
            }
            Request.Builder builderAddHeader2 = builderAddHeader.addHeader(HttpHeaders.REFERER, pageUrl);
            String str3 = headers.get(HttpHeaders.COOKIE);
            if (str3 != null) {
                if (StringsKt.isBlank(str3)) {
                    str3 = null;
                }
                if (str3 != null) {
                    builderAddHeader2.addHeader(HttpHeaders.COOKIE, str3);
                }
            }
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderAddHeader2.build()).execute();
            try {
                Response response = responseExecute;
                if (!response.getIsSuccessful()) {
                    CloseableKt.closeFinally(responseExecute, null);
                    return null;
                }
                ResponseBody responseBodyBody = response.body();
                String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                if (strString == null) {
                    strString = "";
                }
                String strExtractAndDecryptIframeUrlFromHtml = INSTANCE.extractAndDecryptIframeUrlFromHtml(strString);
                CloseableKt.closeFinally(responseExecute, null);
                return strExtractAndDecryptIframeUrlFromHtml;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(responseExecute, th);
                    throw th2;
                }
            }
        } catch (Exception e) {
            Log.w(TAG, "Dizipal hızlı sayfa çekme başarısız: " + e.getMessage());
            return null;
        }
        Log.w(TAG, "Dizipal hızlı sayfa çekme başarısız: " + e.getMessage());
        return null;
    }

    /* JADX INFO: compiled from: DizipalResolver.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\u000f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\b0\u0007HÆ\u0003J9\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0017\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/DizipalResolver$DirectStreamResult;", "", "streamUrl", "", "headers", "", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "<init>", "(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V", "getStreamUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "getSubtitles", "()Ljava/util/List;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class DirectStreamResult {
        public static final int $stable = 8;
        private final Map<String, String> headers;
        private final String streamUrl;
        private final List<IframeVideoExtractor.ExtractedSubtitle> subtitles;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ DirectStreamResult copy$default(DirectStreamResult directStreamResult, String str, Map map, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                str = directStreamResult.streamUrl;
            }
            if ((i & 2) != 0) {
                map = directStreamResult.headers;
            }
            if ((i & 4) != 0) {
                list = directStreamResult.subtitles;
            }
            return directStreamResult.copy(str, map, list);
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

        public final DirectStreamResult copy(String streamUrl, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            return new DirectStreamResult(streamUrl, headers, subtitles);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof DirectStreamResult)) {
                return false;
            }
            DirectStreamResult directStreamResult = (DirectStreamResult) other;
            return Intrinsics.areEqual(this.streamUrl, directStreamResult.streamUrl) && Intrinsics.areEqual(this.headers, directStreamResult.headers) && Intrinsics.areEqual(this.subtitles, directStreamResult.subtitles);
        }

        public int hashCode() {
            return (((this.streamUrl.hashCode() * 31) + this.headers.hashCode()) * 31) + this.subtitles.hashCode();
        }

        public String toString() {
            return "DirectStreamResult(streamUrl=" + this.streamUrl + ", headers=" + this.headers + ", subtitles=" + this.subtitles + ")";
        }

        public DirectStreamResult(String streamUrl, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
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

        public /* synthetic */ DirectStreamResult(String str, Map map, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, map, (i & 4) != 0 ? CollectionsKt.emptyList() : list);
        }

        public final List<IframeVideoExtractor.ExtractedSubtitle> getSubtitles() {
            return this.subtitles;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.DizipalResolver$resolveDirectStream$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: DizipalResolver.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/DizipalResolver$DirectStreamResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.DizipalResolver$resolveDirectStream$2", f = "DizipalResolver.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05772 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super DirectStreamResult>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $pageUrl;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05772(String str, Map<String, String> map, Continuation<? super C05772> continuation) {
            super(2, continuation);
            this.$pageUrl = str;
            this.$headers = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05772(this.$pageUrl, this.$headers, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super DirectStreamResult> continuation) {
            return ((C05772) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return DizipalResolver.INSTANCE.resolveDirectStreamSync(this.$pageUrl, this.$headers);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object resolveDirectStream$default(DizipalResolver dizipalResolver, String str, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return dizipalResolver.resolveDirectStream(str, map, continuation);
    }

    public final Object resolveDirectStream(String str, Map<String, String> map, Continuation<? super DirectStreamResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05772(str, map, null), continuation);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ DirectStreamResult resolveDirectStreamSync$default(DizipalResolver dizipalResolver, String str, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return dizipalResolver.resolveDirectStreamSync(str, map);
    }

    public final DirectStreamResult resolveDirectStreamSync(String pageUrl, Map<String, String> headers) {
        Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        if (!isDizipalUrl(pageUrl)) {
            return null;
        }
        try {
            String strExtractAndDecryptFromDizipalPageSync = extractAndDecryptFromDizipalPageSync(pageUrl, headers);
            if (strExtractAndDecryptFromDizipalPageSync == null) {
                return null;
            }
            return resolveStreamFromDplayerIframeSync(strExtractAndDecryptFromDizipalPageSync, pageUrl, headers);
        } catch (Exception e) {
            Log.w(TAG, "Dizipal direkt akış çözülemedi: " + e.getMessage());
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ DirectStreamResult resolveStreamFromDplayerIframeSync$default(DizipalResolver dizipalResolver, String str, String str2, Map map, int i, Object obj) {
        if ((i & 4) != 0) {
            map = MapsKt.emptyMap();
        }
        return dizipalResolver.resolveStreamFromDplayerIframeSync(str, str2, map);
    }

    /* JADX WARN: Code duplicated, block: B:229:0x051e  */
    /* JADX WARN: Code duplicated, block: B:233:0x0541 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:235:0x0544  */
    /* JADX WARN: Code duplicated, block: B:238:0x054d  */
    /* JADX WARN: Code duplicated, block: B:241:0x0558 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:242:0x0559 A[Catch: Exception -> 0x097b, TRY_ENTER, TRY_LEAVE, TryCatch #17 {Exception -> 0x097b, blocks: (B:231:0x0530, B:242:0x0559), top: B:470:0x0530 }] */
    /* JADX WARN: Code duplicated, block: B:247:0x059b A[Catch: Exception -> 0x0974, TRY_LEAVE, TryCatch #13 {Exception -> 0x0974, blocks: (B:244:0x0569, B:245:0x0595, B:247:0x059b, B:270:0x0613, B:273:0x061a, B:275:0x0621, B:279:0x062a, B:281:0x062f, B:284:0x0637, B:288:0x0647, B:291:0x0650, B:294:0x065c, B:297:0x0663, B:301:0x0673, B:309:0x0698, B:312:0x069f, B:313:0x06b1, B:315:0x06b7, B:317:0x06c3, B:319:0x06d1, B:321:0x06d7, B:324:0x06de, B:330:0x06f4, B:332:0x0704, B:334:0x070d, B:336:0x0713, B:338:0x071a, B:340:0x072a, B:341:0x0731, B:345:0x073a, B:348:0x0754, B:351:0x0764, B:353:0x0774, B:355:0x0783, B:356:0x0789, B:357:0x078b, B:360:0x0791, B:362:0x079a, B:364:0x07a5, B:366:0x07b0, B:371:0x07e6, B:373:0x080d, B:377:0x081f, B:379:0x0846, B:381:0x084d, B:383:0x085b, B:385:0x0869, B:388:0x0878, B:390:0x0891, B:394:0x0899, B:396:0x08a2, B:398:0x08b5, B:407:0x08db, B:410:0x08ee, B:401:0x08bf, B:402:0x08c3, B:404:0x08c9, B:395:0x089e, B:367:0x07c8, B:369:0x07d5, B:411:0x0900, B:308:0x068e, B:269:0x0609, B:248:0x05c6, B:260:0x05f8, B:266:0x0604, B:267:0x0607, B:249:0x05dc, B:251:0x05e5, B:253:0x05eb, B:264:0x0602, B:305:0x067f), top: B:462:0x0569, inners: #8, #14 }] */
    /* JADX WARN: Code duplicated, block: B:251:0x05e5 A[Catch: all -> 0x0600, TryCatch #0 {all -> 0x0600, blocks: (B:249:0x05dc, B:251:0x05e5, B:253:0x05eb), top: B:438:0x05dc, outer: #8 }] */
    /* JADX WARN: Code duplicated, block: B:253:0x05eb A[Catch: all -> 0x0600, TRY_LEAVE, TryCatch #0 {all -> 0x0600, blocks: (B:249:0x05dc, B:251:0x05e5, B:253:0x05eb), top: B:438:0x05dc, outer: #8 }] */
    /* JADX WARN: Code duplicated, block: B:255:0x05f0  */
    /* JADX WARN: Code duplicated, block: B:257:0x05f3  */
    /* JADX WARN: Code duplicated, block: B:258:0x05f6  */
    /* JADX WARN: Code duplicated, block: B:272:0x0619  */
    /* JADX WARN: Code duplicated, block: B:481:0x0629 A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v11, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v12 */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r3v6 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r4v58 */
    /* JADX WARN: Type inference failed for: r4v59 */
    /* JADX WARN: Type inference failed for: r4v81, types: [boolean] */
    public final DirectStreamResult resolveStreamFromDplayerIframeSync(String iframeUrl, String parentPageUrl, Map<String, String> headers) {
        ?? r3;
        DirectStreamResult directStreamResult;
        Object objM11376constructorimpl;
        Matcher matcher;
        String strGroup;
        Iterator it;
        String str;
        String str2;
        JSONObject jSONObject;
        JSONArray jSONArrayOptJSONArray;
        JSONObject jSONObject2;
        JSONArray jSONArrayOptJSONArray2;
        Object objM11376constructorimpl2;
        Uri uri;
        Iterator it2;
        String str3;
        String str4;
        Pair pair;
        Object obj;
        int i;
        Pair pair2;
        Object obj2;
        String str5;
        String str6;
        String str7;
        Pair pair3;
        Object objM11376constructorimpl3;
        String str8;
        Response responseExecute;
        Response response;
        String strString;
        ResponseBody responseBodyBody;
        Object objM11376constructorimpl4;
        JSONObject jSONObjectOptJSONObject;
        ?? VerifyStreamUrl;
        Integer num;
        Integer intOrNull;
        String str9;
        String str10;
        String str11;
        Intrinsics.checkNotNullParameter(iframeUrl, "iframeUrl");
        Intrinsics.checkNotNullParameter(parentPageUrl, "parentPageUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        try {
            String str12 = headers.get("User-Agent");
            if (str12 == null) {
                str12 = IframeVideoExtractorConstantsKt.DESKTOP_CHROME_USER_AGENT;
            }
            String str13 = str12;
            try {
                Result.Companion companion = Result.INSTANCE;
                DizipalResolver dizipalResolver = this;
                Uri uri2 = Uri.parse(parentPageUrl);
                objM11376constructorimpl = Result.m11376constructorimpl(uri2.getScheme() + "://" + uri2.getHost());
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            String str14 = (String) objM11376constructorimpl;
            if (str14 == null) {
                str14 = parentPageUrl;
            }
            Response responseExecute2 = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url(iframeUrl).get().addHeader("User-Agent", str13).addHeader("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8").addHeader(HttpHeaders.REFERER, parentPageUrl).addHeader(HttpHeaders.ORIGIN, str14).build()).execute();
            try {
                Response response2 = responseExecute2;
                if (!response2.getIsSuccessful()) {
                    CloseableKt.closeFinally(responseExecute2, null);
                    return null;
                }
                ResponseBody responseBodyBody2 = response2.body();
                String strString2 = responseBodyBody2 != null ? responseBodyBody2.string() : null;
                String str15 = strString2 == null ? "" : strString2;
                CloseableKt.closeFinally(responseExecute2, null);
                if (StringsKt.isBlank(str15)) {
                    return null;
                }
                Uri uri3 = Uri.parse(iframeUrl);
                String str16 = uri3.getScheme() + "://" + uri3.getHost();
                RemoteResolverManager.DizipalConfig dizipalConfig = RemoteResolverManager.INSTANCE.getDizipalConfig();
                if (!dizipalConfig.getDplayerNativeEnabled()) {
                    Log.d(TAG, "DPlayer yerel çözücü uzaktan devre dışı bırakılmış (Gecko web fallback devrede).");
                    return null;
                }
                Matcher matcher2 = NP_CONFIG_PATTERN.matcher(str15);
                boolean zFind = matcher2.find();
                String str17 = TAG;
                String str18 = "/";
                String str19 = "//";
                String str20 = HttpHeaders.ORIGIN;
                String str21 = "file";
                String str22 = "https:";
                if (zFind) {
                    try {
                        String strGroup2 = matcher2.group(1);
                        if (strGroup2 == null) {
                            strGroup2 = "";
                        }
                        try {
                            Result.Companion companion3 = Result.INSTANCE;
                            DizipalResolver dizipalResolver2 = this;
                            objM11376constructorimpl4 = Result.m11376constructorimpl(new JSONObject(strGroup2));
                        } catch (Throwable th2) {
                            Result.Companion companion4 = Result.INSTANCE;
                            objM11376constructorimpl4 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                        }
                        if (Result.m11382isFailureimpl(objM11376constructorimpl4)) {
                            objM11376constructorimpl4 = null;
                        }
                        JSONObject jSONObject3 = (JSONObject) objM11376constructorimpl4;
                        if (jSONObject3 != null) {
                            JSONArray jSONArrayOptJSONArray3 = jSONObject3.optJSONArray("sources");
                            if (jSONArrayOptJSONArray3 != null) {
                                try {
                                    jSONObjectOptJSONObject = jSONArrayOptJSONArray3.optJSONObject(0);
                                } catch (Exception e) {
                                    e = e;
                                }
                            } else {
                                jSONObjectOptJSONObject = null;
                            }
                            String strOptString = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("master") : null;
                            if (strOptString == null) {
                                strOptString = "";
                            }
                            if (StringsKt.isBlank(strOptString)) {
                                strOptString = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("file") : null;
                                if (strOptString == null) {
                                    strOptString = "";
                                }
                            }
                            if (!StringsKt.isBlank(strOptString)) {
                                try {
                                    JSONObject jSONObjectOptJSONObject2 = jSONObject3.optJSONObject("gate");
                                    String strOptString2 = jSONObjectOptJSONObject2 != null ? jSONObjectOptJSONObject2.optString("n") : null;
                                    if (strOptString2 == null) {
                                        strOptString2 = "";
                                    }
                                    int iOptInt = jSONObjectOptJSONObject2 != null ? jSONObjectOptJSONObject2.optInt("b", 12) : 12;
                                    String strExtractVimxFromHtml = extractVimxFromHtml(str15);
                                    if (strExtractVimxFromHtml == null) {
                                        strExtractVimxFromHtml = "";
                                    }
                                    try {
                                        Matcher matcher3 = Pattern.compile("\\[(\\d+)\\]\\s*&\\s*(\\d+)").matcher(str15);
                                        if (matcher3.find()) {
                                            try {
                                                String strGroup3 = matcher3.group(1);
                                                Integer intOrNull2 = strGroup3 != null ? StringsKt.toIntOrNull(strGroup3) : null;
                                                String strGroup4 = matcher3.group(2);
                                                intOrNull = strGroup4 != null ? StringsKt.toIntOrNull(strGroup4) : null;
                                                num = intOrNull2;
                                            } catch (Exception e2) {
                                                e = e2;
                                            }
                                        } else {
                                            num = null;
                                            intOrNull = null;
                                        }
                                        String str23 = str15;
                                        String str24 = strOptString2;
                                        String strSolveNpGate = !StringsKt.isBlank(str24) ? solveNpGate(str24, iOptInt, strExtractVimxFromHtml, num, intOrNull, (StringsKt.contains$default((CharSequence) str15, (CharSequence) "+_qqng+_qfc+_qqng", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str23, (CharSequence) ")+_", false, 2, (Object) null) || (!StringsKt.contains$default((CharSequence) str23, (CharSequence) "|", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str23, (CharSequence) "+", false, 2, (Object) null))) ? "{n}{salt}{clt}{salt}" : null) : "";
                                        if (StringsKt.startsWith$default(strOptString, "//", false, 2, (Object) null)) {
                                            str9 = "https:" + strOptString;
                                        } else if (StringsKt.startsWith$default(strOptString, "/", false, 2, (Object) null)) {
                                            str9 = str16 + strOptString;
                                        } else {
                                            str9 = strOptString;
                                        }
                                        if (!StringsKt.isBlank(strSolveNpGate) && !StringsKt.contains$default((CharSequence) str9, (CharSequence) "p=", false, 2, (Object) null)) {
                                            str9 = str9 + (StringsKt.contains$default((CharSequence) str9, (CharSequence) "?", false, 2, (Object) null) ? "&" : "?") + "p=" + strSolveNpGate;
                                        }
                                        ArrayList arrayList = new ArrayList();
                                        JSONArray jSONArrayOptJSONArray4 = jSONObject3.optJSONArray("subtitles");
                                        if (jSONArrayOptJSONArray4 != null) {
                                            int length = jSONArrayOptJSONArray4.length();
                                            int i2 = 0;
                                            while (i2 < length) {
                                                JSONObject jSONObject4 = jSONArrayOptJSONArray4.getJSONObject(i2);
                                                String strOptString3 = jSONObject4.optString(ImagesContract.URL);
                                                if (StringsKt.isBlank(strOptString3)) {
                                                    strOptString3 = jSONObject4.optString(str21);
                                                }
                                                String str25 = strOptString3;
                                                if (str25 == null) {
                                                    str25 = "";
                                                }
                                                String strOptString4 = jSONObject4.optString(Constants.ScionAnalytics.PARAM_LABEL);
                                                if (strOptString4 == null) {
                                                    strOptString4 = "";
                                                }
                                                String strUnescapeUnicode = IframeVideoExtractorNavigationKt.unescapeUnicode(strOptString4);
                                                int i3 = length;
                                                String strOptString5 = jSONObject4.optString("lang");
                                                if (StringsKt.isBlank(strOptString5)) {
                                                    strOptString5 = jSONObject4.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                                                }
                                                String str26 = strOptString5;
                                                if (str26 == null) {
                                                    str26 = "";
                                                }
                                                int i4 = i2;
                                                String str27 = str21;
                                                boolean zOptBoolean = jSONObject4.optBoolean("forced", false);
                                                if (!StringsKt.isBlank(str25)) {
                                                    if (StringsKt.startsWith$default(str25, "//", false, 2, (Object) null)) {
                                                        str25 = str22 + str25;
                                                    } else if (StringsKt.startsWith$default(str25, str18, false, 2, (Object) null)) {
                                                        str25 = str16 + str25;
                                                    }
                                                    if (StringsKt.isBlank(strSolveNpGate)) {
                                                        str10 = str22;
                                                        str11 = str18;
                                                    } else {
                                                        str10 = str22;
                                                        str11 = str18;
                                                        if (!StringsKt.contains$default((CharSequence) str25, (CharSequence) "p=", false, 2, (Object) null)) {
                                                            str25 = ((Object) str25) + (StringsKt.contains$default((CharSequence) str25, (CharSequence) "?", false, 2, (Object) null) ? "&" : "?") + "p=" + strSolveNpGate;
                                                        }
                                                    }
                                                    Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(str25, strUnescapeUnicode, str26);
                                                    String strComponent1 = pairGuessSubtitleLanguage.component1();
                                                    String strComponent2 = pairGuessSubtitleLanguage.component2();
                                                    if (StringsKt.isBlank(strUnescapeUnicode) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(strUnescapeUnicode)) {
                                                        strUnescapeUnicode = strComponent2;
                                                    }
                                                    if (zOptBoolean && !StringsKt.contains((CharSequence) strUnescapeUnicode, (CharSequence) "forced", true)) {
                                                        strUnescapeUnicode = strUnescapeUnicode + " Forced";
                                                    }
                                                    ArrayList arrayList2 = arrayList;
                                                    if (!(arrayList2 instanceof Collection) || !arrayList2.isEmpty()) {
                                                        Iterator it3 = arrayList2.iterator();
                                                        do {
                                                            if (it3.hasNext()) {
                                                            }
                                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str25, true));
                                                    }
                                                    arrayList.add(new IframeVideoExtractor.ExtractedSubtitle(str25, strUnescapeUnicode, strComponent1));
                                                    break;
                                                }
                                                str10 = str22;
                                                str11 = str18;
                                                i2 = i4 + 1;
                                                length = i3;
                                                str21 = str27;
                                                str18 = str11;
                                                str22 = str10;
                                            }
                                        }
                                        try {
                                            extractSubtitlesFromDplayerHtml(str23, arrayList, str16);
                                            Map<String, String> mapMapOf = MapsKt.mapOf(TuplesKt.to("User-Agent", str13), TuplesKt.to(HttpHeaders.REFERER, iframeUrl), TuplesKt.to(str20, str16), TuplesKt.to("IframeUrl", iframeUrl), TuplesKt.to("WebPageUrl", parentPageUrl));
                                            VerifyStreamUrl = verifyStreamUrl(str9, mapMapOf);
                                            try {
                                                if (VerifyStreamUrl == 0) {
                                                    Log.w(str17, "⚠️ DPlayer akışı çözüldü ancak sunucu doğrulaması başarısız (404/403/hata): " + str9);
                                                    return null;
                                                }
                                                Log.d(str17, "⚡ DPlayer NP_CONFIG doğrudan akış başarıyla doğrulandı ve çözüldü: " + str9 + " (Altyazı: " + arrayList.size() + ", Gate: " + strSolveNpGate + ")");
                                                return new DirectStreamResult(str9, mapMapOf, arrayList);
                                            } catch (Exception e3) {
                                                e = e3;
                                            }
                                        } catch (Exception e4) {
                                            e = e4;
                                            VerifyStreamUrl = str17;
                                        }
                                    } catch (Exception e5) {
                                        e = e5;
                                    }
                                } catch (Exception e6) {
                                    e = e6;
                                }
                                r3 = VerifyStreamUrl;
                                directStreamResult = null;
                            }
                            r3 = str17;
                            directStreamResult = null;
                        }
                        try {
                            matcher = dizipalConfig.getOpenPlayerPattern().matcher(str15);
                            if (!matcher.find()) {
                                return null;
                            }
                            directStreamResult = null;
                            try {
                                strGroup = matcher.group(1);
                                if (strGroup == null) {
                                    strGroup = "";
                                }
                                if (StringsKt.isBlank(strGroup)) {
                                    return null;
                                }
                                String strEncode = URLEncoder.encode(strGroup, "UTF-8");
                                StringBuilder sb = new StringBuilder();
                                sb.append(str16);
                                str17 = str17;
                                try {
                                    sb.append("/source2.php?v=");
                                    sb.append(strEncode);
                                    it = CollectionsKt.listOf((Object[]) new String[]{sb.toString(), str16 + "/source.php?v=" + strEncode}).iterator();
                                    while (true) {
                                        if (it.hasNext()) {
                                            str = null;
                                            break;
                                        }
                                        Request requestBuild = new Request.Builder().url((String) it.next()).get().addHeader("User-Agent", str13).addHeader(HttpHeaders.REFERER, iframeUrl).addHeader(str20, str16).addHeader(HttpHeaders.X_REQUESTED_WITH, "XMLHttpRequest").build();
                                        try {
                                            Result.Companion companion5 = Result.INSTANCE;
                                            DizipalResolver dizipalResolver3 = this;
                                            responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(requestBuild).execute();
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
                                                        strString = "";
                                                    }
                                                } else {
                                                    strString = null;
                                                }
                                                CloseableKt.closeFinally(responseExecute, null);
                                                objM11376constructorimpl3 = Result.m11376constructorimpl(strString);
                                            } catch (Throwable th3) {
                                                try {
                                                    throw th3;
                                                } catch (Throwable th4) {
                                                    CloseableKt.closeFinally(responseExecute, th3);
                                                    throw th4;
                                                }
                                            }
                                        } catch (Throwable th5) {
                                            Result.Companion companion6 = Result.INSTANCE;
                                            objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th5));
                                        }
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl3)) {
                                            objM11376constructorimpl3 = null;
                                        }
                                        str = (String) objM11376constructorimpl3;
                                        str8 = str;
                                        if (str8 != null && !StringsKt.isBlank(str8)) {
                                            break;
                                        }
                                    }
                                    str2 = str;
                                    if (str2 != null || StringsKt.isBlank(str2) || (jSONArrayOptJSONArray = (jSONObject = new JSONObject(str)).optJSONArray("playlist")) == null || jSONArrayOptJSONArray.length() == 0 || (jSONArrayOptJSONArray2 = (jSONObject2 = jSONArrayOptJSONArray.getJSONObject(0)).optJSONArray("sources")) == null || jSONArrayOptJSONArray2.length() == 0) {
                                        return null;
                                    }
                                    String str28 = "file";
                                    String strOptString6 = jSONArrayOptJSONArray2.getJSONObject(0).optString(str28);
                                    String str29 = strOptString6 == null ? "" : strOptString6;
                                    if (StringsKt.isBlank(str29)) {
                                        return null;
                                    }
                                    try {
                                        Result.Companion companion7 = Result.INSTANCE;
                                        DizipalResolver dizipalResolver4 = this;
                                        objM11376constructorimpl2 = Result.m11376constructorimpl(Uri.parse(str29));
                                        while (true) {
                                            if (!it2.hasNext()) {
                                                str3 = str3;
                                                str4 = str29;
                                                pair = null;
                                                break;
                                            }
                                            str4 = str29;
                                            String str30 = (String) it2.next();
                                            String queryParameter = uri != null ? uri.getQueryParameter(str30) : null;
                                            String str31 = queryParameter;
                                            pair = (str31 == null || StringsKt.isBlank(str31)) ? null : new Pair(str30, queryParameter);
                                            if (pair != null) {
                                                break;
                                            }
                                            str3 = str3;
                                            str29 = str4;
                                        }
                                    } catch (Throwable th6) {
                                        Result.Companion companion8 = Result.INSTANCE;
                                        objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th6));
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                        objM11376constructorimpl2 = null;
                                    }
                                    uri = (Uri) objM11376constructorimpl2;
                                    it2 = RemoteResolverManager.INSTANCE.getSubtitleRules().getGateParamKeys().iterator();
                                    str3 = str20;
                                    ArrayList arrayList3 = new ArrayList();
                                    JSONArray jSONArrayOptJSONArray5 = jSONObject2.optJSONArray("tracks");
                                    if (jSONArrayOptJSONArray5 == null && (jSONArrayOptJSONArray5 = jSONObject.optJSONArray("tracks")) == null) {
                                        jSONArrayOptJSONArray5 = jSONObject.optJSONArray("subtitles");
                                    }
                                    if (jSONArrayOptJSONArray5 != null) {
                                        int length2 = jSONArrayOptJSONArray5.length();
                                        int i5 = 0;
                                        while (i5 < length2) {
                                            JSONObject jSONObject5 = jSONArrayOptJSONArray5.getJSONObject(i5);
                                            String strOptString7 = jSONObject5.optString(str28);
                                            if (StringsKt.isBlank(strOptString7)) {
                                                strOptString7 = jSONObject5.optString("src");
                                            }
                                            String str32 = strOptString7;
                                            String strReplace$default = StringsKt.replace$default(str32 == null ? "" : str32, "\\/", "/", false, 4, (Object) null);
                                            int i6 = length2;
                                            String strOptString8 = jSONObject5.optString(Constants.ScionAnalytics.PARAM_LABEL);
                                            if (strOptString8 == null) {
                                                strOptString8 = "";
                                            }
                                            String strUnescapeUnicode2 = IframeVideoExtractorNavigationKt.unescapeUnicode(strOptString8);
                                            JSONArray jSONArray = jSONArrayOptJSONArray5;
                                            String strOptString9 = jSONObject5.optString("kind");
                                            if (strOptString9 == null) {
                                                strOptString9 = "";
                                            }
                                            String str33 = str28;
                                            String strOptString10 = jSONObject5.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                                            if (StringsKt.isBlank(strOptString10)) {
                                                String strOptString11 = jSONObject5.optString("srclang");
                                                if (StringsKt.isBlank(strOptString11)) {
                                                    strOptString11 = jSONObject5.optString("lang");
                                                }
                                                strOptString10 = strOptString11;
                                            }
                                            String str34 = strOptString10;
                                            if (str34 == null) {
                                                str34 = "";
                                            }
                                            if (StringsKt.isBlank(strReplace$default)) {
                                                i = i5;
                                            } else {
                                                i = i5;
                                                if (!StringsKt.equals(strOptString9, "chapters", true)) {
                                                    pair2 = pair;
                                                    if (StringsKt.startsWith$default(strReplace$default, str19, false, 2, (Object) null)) {
                                                        StringBuilder sb2 = new StringBuilder();
                                                        String str35 = str22;
                                                        sb2.append(str35);
                                                        sb2.append(strReplace$default);
                                                        strReplace$default = sb2.toString();
                                                        str22 = str35;
                                                        str7 = str18;
                                                        str6 = str19;
                                                    } else {
                                                        str7 = str18;
                                                        str6 = str19;
                                                        if (StringsKt.startsWith$default(strReplace$default, str7, false, 2, (Object) null)) {
                                                            strReplace$default = str16 + strReplace$default;
                                                        }
                                                    }
                                                    if (pair2 != null) {
                                                        str5 = str7;
                                                        obj2 = obj;
                                                        if (!StringsKt.contains$default((CharSequence) strReplace$default, (CharSequence) (pair2.getFirst() + "="), false, 2, (Object) null)) {
                                                            String str36 = StringsKt.contains$default((CharSequence) strReplace$default, (CharSequence) "?", false, 2, (Object) null) ? "&" : "?";
                                                            strReplace$default = ((Object) strReplace$default) + str36 + pair2.getFirst() + "=" + pair2.getSecond();
                                                        }
                                                    } else {
                                                        str5 = str7;
                                                        obj2 = obj;
                                                    }
                                                    if (StringsKt.equals(strOptString9, "thumbnails", true) || StringsKt.contains((CharSequence) strUnescapeUnicode2, (CharSequence) "thumb", true) || StringsKt.contains((CharSequence) strReplace$default, (CharSequence) "thumb", true) || StringsKt.contains((CharSequence) strReplace$default, (CharSequence) "sprite", true)) {
                                                        pair3 = TuplesKt.to("thumbnails", "thumbnails");
                                                    } else {
                                                        Pair<String, String> pairGuessSubtitleLanguage2 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default, strUnescapeUnicode2, str34);
                                                        String strComponent3 = pairGuessSubtitleLanguage2.component1();
                                                        String strComponent4 = pairGuessSubtitleLanguage2.component2();
                                                        if (StringsKt.isBlank(strUnescapeUnicode2) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(strUnescapeUnicode2)) {
                                                            strUnescapeUnicode2 = strComponent4;
                                                        }
                                                        pair3 = TuplesKt.to(strComponent3, strUnescapeUnicode2);
                                                    }
                                                    String str37 = (String) pair3.component1();
                                                    String str38 = (String) pair3.component2();
                                                    ArrayList arrayList4 = arrayList3;
                                                    if (!(arrayList4 instanceof Collection) || !arrayList4.isEmpty()) {
                                                        Iterator it4 = arrayList4.iterator();
                                                        do {
                                                            if (it4.hasNext()) {
                                                            }
                                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default, true));
                                                    }
                                                    arrayList3.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, str38, str37));
                                                    break;
                                                }
                                                i5 = i + 1;
                                                length2 = i6;
                                                jSONArrayOptJSONArray5 = jSONArray;
                                                str28 = str33;
                                                str19 = str6;
                                                pair = pair2;
                                                str18 = str5;
                                                obj = obj2;
                                            }
                                            pair2 = pair;
                                            obj2 = obj;
                                            str5 = str18;
                                            str6 = str19;
                                            i5 = i + 1;
                                            length2 = i6;
                                            jSONArrayOptJSONArray5 = jSONArray;
                                            str28 = str33;
                                            str19 = str6;
                                            pair = pair2;
                                            str18 = str5;
                                            obj = obj2;
                                        }
                                    }
                                    extractSubtitlesFromDplayerHtml(str15, arrayList3, str16);
                                    Map mapMapOf2 = MapsKt.mapOf(TuplesKt.to(r13, str13), TuplesKt.to(obj, iframeUrl), TuplesKt.to(str3, str16), TuplesKt.to("IframeUrl", iframeUrl), TuplesKt.to("WebPageUrl", parentPageUrl));
                                    int size = arrayList3.size();
                                    StringBuilder sb3 = new StringBuilder();
                                    sb3.append("⚡ Dizipal/Dplayer doğrudan akış başarıyla çözüldü: ");
                                    String str39 = str4;
                                    sb3.append(str39);
                                    sb3.append(" (Altyazı: ");
                                    sb3.append(size);
                                    sb3.append(")");
                                    String string = sb3.toString();
                                    r3 = str17;
                                    try {
                                        Log.d(r3, string);
                                        return new DirectStreamResult(str39, mapMapOf2, arrayList3);
                                    } catch (Exception e7) {
                                        e = e7;
                                    }
                                } catch (Exception e8) {
                                    e = e8;
                                    r3 = str17;
                                }
                            } catch (Exception e9) {
                                e = e9;
                                r3 = str17;
                            }
                        } catch (Exception e10) {
                            e = e10;
                            r3 = str17;
                        }
                    } catch (Exception e11) {
                        e = e11;
                        str17 = str17;
                        r3 = str17;
                        directStreamResult = null;
                        Log.w((String) r3, "Dizipal dplayer iframe çözülemedi: " + e.getMessage());
                        return directStreamResult;
                    }
                    directStreamResult = null;
                } else {
                    matcher = dizipalConfig.getOpenPlayerPattern().matcher(str15);
                    if (!matcher.find()) {
                        return null;
                    }
                    directStreamResult = null;
                    strGroup = matcher.group(1);
                    if (strGroup == null) {
                        strGroup = "";
                    }
                    if (StringsKt.isBlank(strGroup)) {
                        return null;
                    }
                    String strEncode2 = URLEncoder.encode(strGroup, "UTF-8");
                    StringBuilder sb4 = new StringBuilder();
                    sb4.append(str16);
                    str17 = str17;
                    sb4.append("/source2.php?v=");
                    sb4.append(strEncode2);
                    it = CollectionsKt.listOf((Object[]) new String[]{sb4.toString(), str16 + "/source.php?v=" + strEncode2}).iterator();
                    while (true) {
                        if (it.hasNext()) {
                            str = null;
                            break;
                        }
                        Request requestBuild2 = new Request.Builder().url((String) it.next()).get().addHeader("User-Agent", str13).addHeader(HttpHeaders.REFERER, iframeUrl).addHeader(str20, str16).addHeader(HttpHeaders.X_REQUESTED_WITH, "XMLHttpRequest").build();
                        Result.Companion companion9 = Result.INSTANCE;
                        DizipalResolver dizipalResolver5 = this;
                        responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(requestBuild2).execute();
                        response = responseExecute;
                        if (response.getIsSuccessful()) {
                            responseBodyBody = response.body();
                            if (responseBodyBody != null) {
                                strString = responseBodyBody.string();
                            } else {
                                strString = null;
                            }
                            if (strString == null) {
                                strString = "";
                            }
                        } else {
                            strString = null;
                        }
                        CloseableKt.closeFinally(responseExecute, null);
                        objM11376constructorimpl3 = Result.m11376constructorimpl(strString);
                        if (Result.m11382isFailureimpl(objM11376constructorimpl3)) {
                            objM11376constructorimpl3 = null;
                        }
                        str = (String) objM11376constructorimpl3;
                        str8 = str;
                        if (str8 != null) {
                            break;
                            break;
                        }
                    }
                    str2 = str;
                    return str2 != null ? null : null;
                    directStreamResult = null;
                }
            } catch (Throwable th7) {
                r3 = TAG;
                directStreamResult = null;
                try {
                    throw th7;
                } catch (Throwable th8) {
                    try {
                        CloseableKt.closeFinally(responseExecute2, th7);
                        throw th8;
                    } catch (Exception e12) {
                        e = e12;
                    }
                }
            }
        } catch (Exception e13) {
            e = e13;
            r3 = TAG;
            directStreamResult = null;
        }
        Log.w((String) r3, "Dizipal dplayer iframe çözülemedi: " + e.getMessage());
        return directStreamResult;
    }

    public final String extractVimxFromHtml(String html) {
        Intrinsics.checkNotNullParameter(html, "html");
        Matcher matcher = RemoteResolverManager.INSTANCE.getDizipalConfig().getNpGateSaltPattern().matcher(html);
        if (matcher.find()) {
            String strGroup = matcher.group(1);
            if (strGroup == null) {
                strGroup = "";
            }
            List listSplit$default = StringsKt.split$default((CharSequence) strGroup, new char[]{AbstractJsonLexerKt.COMMA}, false, 0, 6, (Object) null);
            ArrayList arrayList = new ArrayList();
            Iterator it = listSplit$default.iterator();
            while (it.hasNext()) {
                Integer intOrNull = StringsKt.toIntOrNull(StringsKt.trim((CharSequence) it.next()).toString());
                Character chValueOf = intOrNull != null ? Character.valueOf((char) intOrNull.intValue()) : null;
                if (chValueOf != null) {
                    arrayList.add(chValueOf);
                }
            }
            ArrayList arrayList2 = arrayList;
            if (!arrayList2.isEmpty()) {
                return new String(CollectionsKt.toCharArray(arrayList2));
            }
        }
        return null;
    }

    public static /* synthetic */ String solveNpGate$default(DizipalResolver dizipalResolver, String str, int i, String str2, Integer num, Integer num2, String str3, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 12;
        }
        int i3 = i;
        if ((i2 & 4) != 0) {
            str2 = "";
        }
        return dizipalResolver.solveNpGate(str, i3, str2, (i2 & 8) != 0 ? null : num, (i2 & 16) != 0 ? null : num2, (i2 & 32) != 0 ? null : str3);
    }

    public final String solveNpGate(String gateN, int gateB, String vimx, Integer overrideWordIndex, Integer overrideMask, String overrideFormat) {
        int iIntValue;
        String str;
        int i;
        String str2;
        String strReplace$default;
        int npGateBits = gateB;
        Intrinsics.checkNotNullParameter(gateN, "gateN");
        Intrinsics.checkNotNullParameter(vimx, "vimx");
        if (StringsKt.isBlank(gateN)) {
            return "";
        }
        try {
            RemoteResolverManager.DizipalConfig dizipalConfig = RemoteResolverManager.INSTANCE.getDizipalConfig();
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            if (overrideMask != null) {
                iIntValue = overrideMask.intValue();
            } else {
                int npGateBits2 = dizipalConfig.getNpGateBits();
                if (1 <= npGateBits2 && npGateBits2 < 25) {
                    npGateBits = dizipalConfig.getNpGateBits();
                } else if (1 > npGateBits || npGateBits >= 25) {
                    npGateBits = 12;
                }
                iIntValue = (1 << npGateBits) - 1;
            }
            int i2 = iIntValue;
            String string = StringsKt.trim((CharSequence) vimx).toString();
            int npGateRadix = dizipalConfig.getNpGateRadix();
            int npGateRadix2 = (2 > npGateRadix || npGateRadix >= 37) ? 10 : dizipalConfig.getNpGateRadix();
            if (overrideFormat == null) {
                String npGateFormat = dizipalConfig.getNpGateFormat();
                if (StringsKt.isBlank(npGateFormat)) {
                    npGateFormat = "{n}{salt}{clt}{salt}";
                }
                str = npGateFormat;
            } else {
                str = overrideFormat;
            }
            int iCoerceIn = RangesKt.coerceIn(overrideWordIndex != null ? overrideWordIndex.intValue() : dizipalConfig.getNpGateWordIndex(), 0, 7) * 4;
            int i3 = 0;
            while (i3 < 10000000) {
                String string2 = Long.toString(i3, npGateRadix2);
                if (!StringsKt.isBlank(string)) {
                    Intrinsics.checkNotNull(string2);
                    i = i3;
                    str2 = string2;
                    strReplace$default = StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(str, "{clt}", string2, false, 4, (Object) null), "{salt}", string, false, 4, (Object) null), "{n}", gateN, false, 4, (Object) null);
                } else {
                    i = i3;
                    str2 = string2;
                    strReplace$default = gateN + ":" + str2;
                }
                Charset UTF_8 = StandardCharsets.UTF_8;
                Intrinsics.checkNotNullExpressionValue(UTF_8, "UTF_8");
                byte[] bytes = strReplace$default.getBytes(UTF_8);
                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                byte[] bArrDigest = messageDigest.digest(bytes);
                if ((((bArrDigest[iCoerceIn + 3] & 255) | ((bArrDigest[iCoerceIn] & 255) << 24) | ((bArrDigest[iCoerceIn + 1] & 255) << 16) | ((bArrDigest[iCoerceIn + 2] & 255) << 8)) & i2) == 0) {
                    Intrinsics.checkNotNull(str2);
                    return str2;
                }
                i3 = i + 1;
            }
            return "";
        } catch (Exception e) {
            Log.w(TAG, "NP_GATE hesaplanırken hata: " + e.getMessage());
            return "";
        }
    }

    public final boolean verifyStreamUrl(String url, Map<String, String> headers) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(headers, "headers");
        try {
            Result.Companion companion = Result.INSTANCE;
            DizipalResolver dizipalResolver = this;
            Request.Builder builderHeader = new Request.Builder().url(url).header("Range", "bytes=0-1024");
            Iterator<Map.Entry<String, String>> it = headers.entrySet().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                Map.Entry<String, String> next = it.next();
                String key = next.getKey();
                String value = next.getValue();
                if (!StringsKt.equals(key, "Range", true)) {
                    builderHeader.header(key, value);
                }
            }
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newBuilder().connectTimeout(1500L, TimeUnit.MILLISECONDS).readTimeout(1500L, TimeUnit.MILLISECONDS).build().newCall(builderHeader.build()).execute();
            try {
                int iCode = responseExecute.code();
                boolean z = 200 <= iCode && iCode < 300;
                CloseableKt.closeFinally(responseExecute, null);
                objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(z));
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
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(TAG, "DPlayer akış doğrulama bağlantı hatası: " + thM11379exceptionOrNullimpl.getMessage());
            objM11376constructorimpl = false;
        }
        return ((Boolean) objM11376constructorimpl).booleanValue();
    }

    public static /* synthetic */ void extractSubtitlesFromDplayerHtml$default(DizipalResolver dizipalResolver, String str, List list, String str2, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = null;
        }
        dizipalResolver.extractSubtitlesFromDplayerHtml(str, list, str2);
    }

    /* JADX WARN: Code duplicated, block: B:149:0x02eb  */
    /* JADX WARN: Code duplicated, block: B:151:0x02f2  */
    /* JADX WARN: Code duplicated, block: B:152:0x02f5  */
    /* JADX WARN: Code duplicated, block: B:156:0x031c A[Catch: all -> 0x0526, TryCatch #4 {all -> 0x0526, blocks: (B:154:0x0305, B:156:0x031c, B:157:0x0323, B:161:0x032c), top: B:370:0x0305 }] */
    /* JADX WARN: Code duplicated, block: B:159:0x0327  */
    /* JADX WARN: Code duplicated, block: B:160:0x032a  */
    /* JADX WARN: Code duplicated, block: B:163:0x0342  */
    /* JADX WARN: Code duplicated, block: B:167:0x0351  */
    /* JADX WARN: Code duplicated, block: B:168:0x035b A[Catch: all -> 0x0522, TryCatch #0 {all -> 0x0522, blocks: (B:165:0x0346, B:168:0x035b, B:171:0x0363, B:173:0x0373, B:175:0x037f, B:176:0x0386, B:177:0x0388, B:180:0x038e), top: B:362:0x0346 }] */
    /* JADX WARN: Code duplicated, block: B:170:0x0361  */
    /* JADX WARN: Code duplicated, block: B:173:0x0373 A[Catch: all -> 0x0522, TryCatch #0 {all -> 0x0522, blocks: (B:165:0x0346, B:168:0x035b, B:171:0x0363, B:173:0x0373, B:175:0x037f, B:176:0x0386, B:177:0x0388, B:180:0x038e), top: B:362:0x0346 }] */
    /* JADX WARN: Code duplicated, block: B:175:0x037f A[Catch: all -> 0x0522, TryCatch #0 {all -> 0x0522, blocks: (B:165:0x0346, B:168:0x035b, B:171:0x0363, B:173:0x0373, B:175:0x037f, B:176:0x0386, B:177:0x0388, B:180:0x038e), top: B:362:0x0346 }] */
    /* JADX WARN: Code duplicated, block: B:179:0x038c  */
    /* JADX WARN: Code duplicated, block: B:186:0x03a7 A[Catch: all -> 0x03c4, TryCatch #1 {all -> 0x03c4, blocks: (B:184:0x03a1, B:186:0x03a7, B:188:0x03b4), top: B:364:0x03a1 }] */
    /* JADX WARN: Code duplicated, block: B:197:0x03cd  */
    /* JADX WARN: Code duplicated, block: B:202:0x03e2 A[Catch: all -> 0x043b, TryCatch #11 {all -> 0x043b, blocks: (B:200:0x03d2, B:202:0x03e2, B:204:0x03ef, B:206:0x03fc, B:208:0x040a, B:210:0x0417, B:212:0x0424), top: B:384:0x03d2 }] */
    /* JADX WARN: Code duplicated, block: B:218:0x0435 A[PHI: r9
      0x0435: PHI (r9v40 java.lang.String) = (r9v39 java.lang.String), (r9v41 java.lang.String) binds: [B:216:0x0432, B:229:0x045b] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:222:0x0444  */
    /* JADX WARN: Code duplicated, block: B:226:0x0451 A[Catch: all -> 0x051f, TryCatch #14 {all -> 0x051f, blocks: (B:215:0x042e, B:224:0x0448, B:226:0x0451, B:228:0x0457, B:230:0x045d), top: B:390:0x042e }] */
    /* JADX WARN: Code duplicated, block: B:239:0x047e A[Catch: all -> 0x051c, TryCatch #13 {all -> 0x051c, blocks: (B:234:0x046a, B:239:0x047e, B:241:0x0489, B:243:0x048f, B:246:0x0496), top: B:388:0x046a }] */
    /* JADX WARN: Code duplicated, block: B:241:0x0489 A[Catch: all -> 0x051c, TryCatch #13 {all -> 0x051c, blocks: (B:234:0x046a, B:239:0x047e, B:241:0x0489, B:243:0x048f, B:246:0x0496), top: B:388:0x046a }] */
    /* JADX WARN: Code duplicated, block: B:250:0x04a9 A[Catch: all -> 0x051a, TryCatch #10 {all -> 0x051a, blocks: (B:270:0x0514, B:250:0x04a9, B:258:0x04d3, B:260:0x04e6, B:269:0x050c, B:263:0x04f0, B:264:0x04f4, B:266:0x04fa, B:251:0x04ae, B:253:0x04c7, B:257:0x04cf, B:248:0x049d), top: B:382:0x0514 }] */
    /* JADX WARN: Code duplicated, block: B:251:0x04ae A[Catch: all -> 0x051a, TryCatch #10 {all -> 0x051a, blocks: (B:270:0x0514, B:250:0x04a9, B:258:0x04d3, B:260:0x04e6, B:269:0x050c, B:263:0x04f0, B:264:0x04f4, B:266:0x04fa, B:251:0x04ae, B:253:0x04c7, B:257:0x04cf, B:248:0x049d), top: B:382:0x0514 }] */
    /* JADX WARN: Code duplicated, block: B:253:0x04c7 A[Catch: all -> 0x051a, TryCatch #10 {all -> 0x051a, blocks: (B:270:0x0514, B:250:0x04a9, B:258:0x04d3, B:260:0x04e6, B:269:0x050c, B:263:0x04f0, B:264:0x04f4, B:266:0x04fa, B:251:0x04ae, B:253:0x04c7, B:257:0x04cf, B:248:0x049d), top: B:382:0x0514 }] */
    /* JADX WARN: Code duplicated, block: B:256:0x04ce  */
    /* JADX WARN: Code duplicated, block: B:260:0x04e6 A[Catch: all -> 0x051a, TryCatch #10 {all -> 0x051a, blocks: (B:270:0x0514, B:250:0x04a9, B:258:0x04d3, B:260:0x04e6, B:269:0x050c, B:263:0x04f0, B:264:0x04f4, B:266:0x04fa, B:251:0x04ae, B:253:0x04c7, B:257:0x04cf, B:248:0x049d), top: B:382:0x0514 }] */
    /* JADX WARN: Code duplicated, block: B:263:0x04f0 A[Catch: all -> 0x051a, TryCatch #10 {all -> 0x051a, blocks: (B:270:0x0514, B:250:0x04a9, B:258:0x04d3, B:260:0x04e6, B:269:0x050c, B:263:0x04f0, B:264:0x04f4, B:266:0x04fa, B:251:0x04ae, B:253:0x04c7, B:257:0x04cf, B:248:0x049d), top: B:382:0x0514 }] */
    /* JADX WARN: Code duplicated, block: B:266:0x04fa A[Catch: all -> 0x051a, TryCatch #10 {all -> 0x051a, blocks: (B:270:0x0514, B:250:0x04a9, B:258:0x04d3, B:260:0x04e6, B:269:0x050c, B:263:0x04f0, B:264:0x04f4, B:266:0x04fa, B:251:0x04ae, B:253:0x04c7, B:257:0x04cf, B:248:0x049d), top: B:382:0x0514 }] */
    /* JADX WARN: Code duplicated, block: B:289:0x0556  */
    /* JADX WARN: Code duplicated, block: B:291:0x055d  */
    /* JADX WARN: Code duplicated, block: B:292:0x0560  */
    /* JADX WARN: Code duplicated, block: B:296:0x058b  */
    /* JADX WARN: Code duplicated, block: B:300:0x05b9  */
    /* JADX WARN: Code duplicated, block: B:303:0x05f0  */
    /* JADX WARN: Code duplicated, block: B:306:0x060c  */
    /* JADX WARN: Code duplicated, block: B:310:0x0617  */
    /* JADX WARN: Code duplicated, block: B:312:0x061d  */
    /* JADX WARN: Code duplicated, block: B:315:0x0643  */
    /* JADX WARN: Code duplicated, block: B:318:0x064a  */
    /* JADX WARN: Code duplicated, block: B:321:0x0652  */
    /* JADX WARN: Code duplicated, block: B:324:0x065c  */
    /* JADX WARN: Code duplicated, block: B:327:0x0666  */
    /* JADX WARN: Code duplicated, block: B:334:0x068f  */
    /* JADX WARN: Code duplicated, block: B:336:0x0696  */
    /* JADX WARN: Code duplicated, block: B:337:0x0698  */
    /* JADX WARN: Code duplicated, block: B:340:0x06ab  */
    /* JADX WARN: Code duplicated, block: B:343:0x06b6  */
    /* JADX WARN: Code duplicated, block: B:346:0x06c0  */
    /* JADX WARN: Code duplicated, block: B:351:0x06df  */
    /* JADX WARN: Code duplicated, block: B:359:0x0706  */
    /* JADX WARN: Code duplicated, block: B:368:0x0395 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:378:0x0463 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:384:0x03d2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:395:0x050c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:400:0x05a4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:402:0x0585 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:404:0x0678 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:409:0x06b4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:412:0x0689 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:413:? A[LOOP:6: B:344:0x06ba->B:413:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:312:0x061d, please report this as an issue */
    public final void extractSubtitlesFromDplayerHtml(String html, List<IframeVideoExtractor.ExtractedSubtitle> targetList, String origin) {
        String str;
        String str2;
        String str3;
        Integer num;
        Integer intOrNull;
        String str4;
        String str5;
        Matcher matcher;
        String str6;
        Matcher matcher2;
        String str7;
        Matcher matcher3;
        String strGroup;
        String str8;
        String strReplace$default;
        List<IframeVideoExtractor.ExtractedSubtitle> list;
        Iterator<T> it;
        String str9;
        Pair pairGuessSubtitleLanguage$default;
        String strGroup2;
        String str10;
        Iterator it2;
        String string;
        String str11;
        Pair pair;
        String str12;
        String str13;
        String str14;
        String str15;
        String str16;
        List<IframeVideoExtractor.ExtractedSubtitle> list2;
        Iterator<T> it3;
        String strGroup3;
        String str17;
        Matcher matcher4;
        String str18;
        String str19;
        String str20;
        JSONObject jSONObject;
        String strOptString;
        String str21;
        String str22;
        String strReplace$default2;
        String strOptString2;
        String strOptString3;
        String strUnescapeUnicode;
        String strOptString4;
        String str23;
        boolean z;
        boolean z2;
        String strComponent2;
        Pair pair2;
        List<IframeVideoExtractor.ExtractedSubtitle> list3;
        Iterator<T> it4;
        String str24;
        String strOptString5;
        List<IframeVideoExtractor.ExtractedSubtitle> targetList2 = targetList;
        String str25 = "forced";
        Intrinsics.checkNotNullParameter(html, "html");
        Intrinsics.checkNotNullParameter(targetList2, "targetList");
        String str26 = html;
        if (StringsKt.isBlank(str26)) {
            return;
        }
        Matcher matcher5 = NP_CONFIG_PATTERN.matcher(str26);
        boolean zFind = matcher5.find();
        String str27 = TranslationsController.RuntimeTranslation.LANGUAGE;
        String str28 = "https:";
        String str29 = "";
        if (zFind) {
            try {
                Result.Companion companion = Result.INSTANCE;
                DizipalResolver dizipalResolver = this;
                String strGroup4 = matcher5.group(1);
                if (strGroup4 == null) {
                    strGroup4 = str29;
                }
                JSONObject jSONObject2 = new JSONObject(strGroup4);
                JSONArray jSONArrayOptJSONArray = jSONObject2.optJSONArray("subtitles");
                if (jSONArrayOptJSONArray != null) {
                    JSONObject jSONObjectOptJSONObject = jSONObject2.optJSONObject("gate");
                    String strOptString6 = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("n") : null;
                    String str30 = strOptString6 == null ? str29 : strOptString6;
                    int iOptInt = 12;
                    if (jSONObjectOptJSONObject != null) {
                        str2 = "subtitles";
                        try {
                            iOptInt = jSONObjectOptJSONObject.optInt("b", 12);
                        } catch (Throwable th) {
                            th = th;
                            str = str26;
                            str3 = str28;
                            Result.Companion companion2 = Result.INSTANCE;
                            Result.m11376constructorimpl(ResultKt.createFailure(th));
                            String str31 = str;
                            matcher = TRACK_OBJECT_PATTERN.matcher(str31);
                            while (matcher.find()) {
                                strGroup3 = matcher.group(0);
                                if (strGroup3 == null) {
                                    str17 = str29;
                                } else {
                                    str17 = strGroup3;
                                }
                                String strReplace$default3 = StringsKt.replace$default(str17, "\\/", "/", false, 4, (Object) null);
                                try {
                                    Result.Companion companion3 = Result.INSTANCE;
                                    DizipalResolver dizipalResolver2 = this;
                                    jSONObject = new JSONObject(strReplace$default3);
                                    strOptString = jSONObject.optString("file");
                                    if (StringsKt.isBlank(strOptString)) {
                                        strOptString = jSONObject.optString("src");
                                    }
                                    str21 = strOptString;
                                    if (str21 == null) {
                                        str22 = str29;
                                    } else {
                                        str22 = str21;
                                    }
                                    strReplace$default2 = StringsKt.replace$default(str22, "\\/", "/", false, 4, (Object) null);
                                    strOptString2 = jSONObject.optString("kind");
                                    if (strOptString2 == null) {
                                        strOptString2 = str29;
                                    }
                                    matcher4 = matcher;
                                    try {
                                        if (!StringsKt.equals(strOptString2, "chapters", true)) {
                                            strOptString3 = jSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                                            if (strOptString3 == null) {
                                                strOptString3 = str29;
                                            }
                                            strUnescapeUnicode = IframeVideoExtractorNavigationKt.unescapeUnicode(strOptString3);
                                            strOptString4 = jSONObject.optString("lang");
                                            if (StringsKt.isBlank(strOptString4)) {
                                                strOptString5 = jSONObject.optString(str27);
                                                if (StringsKt.isBlank(strOptString5)) {
                                                    strOptString5 = jSONObject.optString("srclang");
                                                }
                                                strOptString4 = strOptString5;
                                            }
                                            str23 = strOptString4;
                                            if (str23 == null) {
                                                str23 = str29;
                                            }
                                            if (StringsKt.equals(strOptString2, "thumbnails", true)) {
                                                str18 = str27;
                                            } else {
                                                try {
                                                    str18 = str27;
                                                    try {
                                                        if (StringsKt.contains((CharSequence) strUnescapeUnicode, (CharSequence) "thumb", true)) {
                                                        }
                                                        if (z) {
                                                            z2 = z;
                                                        } else {
                                                            try {
                                                                z2 = z;
                                                                if (StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true)) {
                                                                }
                                                                str19 = str3;
                                                            } catch (Throwable th2) {
                                                                th = th2;
                                                                str20 = str2;
                                                            }
                                                        }
                                                        str20 = str2;
                                                        if (StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                                        }
                                                        if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                                                            str19 = str3;
                                                            if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                                                            }
                                                            if (z2) {
                                                                pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                                            } else {
                                                                Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                                String strComponent1 = pairGuessSubtitleLanguage.component1();
                                                                strComponent2 = pairGuessSubtitleLanguage.component2();
                                                                if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                                    strUnescapeUnicode = strComponent2;
                                                                } else {
                                                                    strUnescapeUnicode = strComponent2;
                                                                }
                                                                pair2 = TuplesKt.to(strComponent1, strUnescapeUnicode);
                                                            }
                                                            String str32 = (String) pair2.component1();
                                                            String str33 = (String) pair2.component2();
                                                            list3 = targetList2;
                                                            if (list3 instanceof Collection) {
                                                                it4 = list3.iterator();
                                                                do {
                                                                    if (it4.hasNext()) {
                                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str33, str32));
                                                                        break;
                                                                    }
                                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                            } else {
                                                                it4 = list3.iterator();
                                                                do {
                                                                    if (it4.hasNext()) {
                                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str33, str32));
                                                                        break;
                                                                    }
                                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                            }
                                                        } else {
                                                            try {
                                                                StringBuilder sb = new StringBuilder();
                                                                str19 = str3;
                                                                try {
                                                                    sb.append(str19);
                                                                    sb.append(strReplace$default2);
                                                                    strReplace$default2 = sb.toString();
                                                                } catch (Throwable th3) {
                                                                    th = th3;
                                                                    Result.Companion companion4 = Result.INSTANCE;
                                                                    Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                    matcher = matcher4;
                                                                    str3 = str19;
                                                                    str2 = str20;
                                                                    str27 = str18;
                                                                }
                                                            } catch (Throwable th4) {
                                                                th = th4;
                                                                str19 = str3;
                                                            }
                                                        }
                                                        if (z2) {
                                                            pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                                        } else {
                                                            Pair<String, String> pairGuessSubtitleLanguage2 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                            String strComponent3 = pairGuessSubtitleLanguage2.component1();
                                                            strComponent2 = pairGuessSubtitleLanguage2.component2();
                                                            if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                                strUnescapeUnicode = strComponent2;
                                                            } else {
                                                                strUnescapeUnicode = strComponent2;
                                                            }
                                                            pair2 = TuplesKt.to(strComponent3, strUnescapeUnicode);
                                                        }
                                                        String str34 = (String) pair2.component1();
                                                        String str35 = (String) pair2.component2();
                                                        list3 = targetList2;
                                                        if (list3 instanceof Collection) {
                                                            it4 = list3.iterator();
                                                            do {
                                                                if (it4.hasNext()) {
                                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str35, str34));
                                                                    break;
                                                                }
                                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                        } else {
                                                            it4 = list3.iterator();
                                                            do {
                                                                if (it4.hasNext()) {
                                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str35, str34));
                                                                    break;
                                                                }
                                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                        }
                                                    } catch (Throwable th5) {
                                                        th = th5;
                                                        str19 = str3;
                                                        str20 = str2;
                                                        Result.Companion companion5 = Result.INSTANCE;
                                                        Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                        matcher = matcher4;
                                                        str3 = str19;
                                                        str2 = str20;
                                                        str27 = str18;
                                                    }
                                                } catch (Throwable th6) {
                                                    th = th6;
                                                    str18 = str27;
                                                }
                                            }
                                            z = true;
                                            if (z) {
                                                z2 = z;
                                                if (StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true)) {
                                                }
                                                str19 = str3;
                                            } else {
                                                z2 = z;
                                            }
                                            str20 = str2;
                                            if (StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                            }
                                            if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                                                str19 = str3;
                                                if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                                                }
                                                if (z2) {
                                                    pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                                } else {
                                                    Pair<String, String> pairGuessSubtitleLanguage3 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                    String strComponent4 = pairGuessSubtitleLanguage3.component1();
                                                    strComponent2 = pairGuessSubtitleLanguage3.component2();
                                                    if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                        strUnescapeUnicode = strComponent2;
                                                    } else {
                                                        strUnescapeUnicode = strComponent2;
                                                    }
                                                    pair2 = TuplesKt.to(strComponent4, strUnescapeUnicode);
                                                }
                                                String str36 = (String) pair2.component1();
                                                String str37 = (String) pair2.component2();
                                                list3 = targetList2;
                                                if (list3 instanceof Collection) {
                                                    it4 = list3.iterator();
                                                    do {
                                                        if (it4.hasNext()) {
                                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str37, str36));
                                                            break;
                                                        }
                                                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                } else {
                                                    it4 = list3.iterator();
                                                    do {
                                                        if (it4.hasNext()) {
                                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str37, str36));
                                                            break;
                                                        }
                                                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                }
                                            } else {
                                                StringBuilder sb2 = new StringBuilder();
                                                str19 = str3;
                                                sb2.append(str19);
                                                sb2.append(strReplace$default2);
                                                strReplace$default2 = sb2.toString();
                                            }
                                            if (z2) {
                                                pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                            } else {
                                                Pair<String, String> pairGuessSubtitleLanguage4 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                String strComponent5 = pairGuessSubtitleLanguage4.component1();
                                                strComponent2 = pairGuessSubtitleLanguage4.component2();
                                                if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                    strUnescapeUnicode = strComponent2;
                                                } else {
                                                    strUnescapeUnicode = strComponent2;
                                                }
                                                pair2 = TuplesKt.to(strComponent5, strUnescapeUnicode);
                                            }
                                            String str38 = (String) pair2.component1();
                                            String str39 = (String) pair2.component2();
                                            list3 = targetList2;
                                            if (list3 instanceof Collection) {
                                                it4 = list3.iterator();
                                                do {
                                                    if (it4.hasNext()) {
                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str39, str38));
                                                        break;
                                                    }
                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                            } else {
                                                it4 = list3.iterator();
                                                do {
                                                    if (it4.hasNext()) {
                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str39, str38));
                                                        break;
                                                    }
                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                            }
                                        } else {
                                            str18 = str27;
                                            str19 = str3;
                                            str20 = str2;
                                        }
                                        try {
                                            Result.m11376constructorimpl(Unit.INSTANCE);
                                        } catch (Throwable th7) {
                                            th = th7;
                                            Result.Companion companion6 = Result.INSTANCE;
                                            Result.m11376constructorimpl(ResultKt.createFailure(th));
                                        }
                                    } catch (Throwable th8) {
                                        th = th8;
                                        str18 = str27;
                                        str19 = str3;
                                        str20 = str2;
                                        Result.Companion companion7 = Result.INSTANCE;
                                        Result.m11376constructorimpl(ResultKt.createFailure(th));
                                        matcher = matcher4;
                                        str3 = str19;
                                        str2 = str20;
                                        str27 = str18;
                                    }
                                } catch (Throwable th9) {
                                    th = th9;
                                    matcher4 = matcher;
                                }
                                matcher = matcher4;
                                str3 = str19;
                                str2 = str20;
                                str27 = str18;
                            }
                            str6 = str3;
                            matcher2 = PLAYERJS_SUBTITLE_PATTERN.matcher(str31);
                            while (matcher2.find()) {
                                strGroup2 = matcher2.group(1);
                                if (strGroup2 == null) {
                                    str10 = str29;
                                } else {
                                    str10 = strGroup2;
                                }
                                it2 = StringsKt.split$default((CharSequence) StringsKt.replace$default(str10, "\\/", "/", false, 4, (Object) null), new String[]{","}, false, 0, 6, (Object) null).iterator();
                                while (it2.hasNext()) {
                                    string = StringsKt.trim((CharSequence) it2.next()).toString();
                                    str11 = string;
                                    if (!StringsKt.isBlank(str11)) {
                                        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str11, AbstractJsonLexerKt.END_LIST, 0, false, 6, (Object) null);
                                        if (!StringsKt.startsWith$default(string, "[", false, 2, (Object) null)) {
                                            str12 = str29;
                                            pair = new Pair(str12, string);
                                        } else {
                                            str12 = str29;
                                            pair = new Pair(str12, string);
                                        }
                                        str13 = (String) pair.component1();
                                        str14 = (String) pair.component2();
                                        if (!StringsKt.startsWith$default(str14, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                            if (StringsKt.startsWith$default(str14, "//", false, 2, (Object) null)) {
                                                str14 = str6 + str14;
                                            }
                                            Pair pairGuessSubtitleLanguage$default2 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str14, str13, null, 4, null);
                                            str15 = (String) pairGuessSubtitleLanguage$default2.component1();
                                            str16 = (String) pairGuessSubtitleLanguage$default2.component2();
                                            if (StringsKt.isBlank(str13)) {
                                                str13 = str16;
                                            } else {
                                                str13 = str16;
                                            }
                                            list2 = targetList2;
                                            if (!(list2 instanceof Collection)) {
                                                it3 = list2.iterator();
                                                do {
                                                    if (!it3.hasNext()) {
                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                        break;
                                                    }
                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                            } else {
                                                it3 = list2.iterator();
                                                do {
                                                    if (!it3.hasNext()) {
                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                        break;
                                                    }
                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                            }
                                        } else {
                                            if (StringsKt.startsWith$default(str14, "//", false, 2, (Object) null)) {
                                                str14 = str6 + str14;
                                            }
                                            Pair pairGuessSubtitleLanguage$default3 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str14, str13, null, 4, null);
                                            str15 = (String) pairGuessSubtitleLanguage$default3.component1();
                                            str16 = (String) pairGuessSubtitleLanguage$default3.component2();
                                            if (StringsKt.isBlank(str13)) {
                                                str13 = str16;
                                            } else {
                                                str13 = str16;
                                            }
                                            list2 = targetList2;
                                            if (!(list2 instanceof Collection)) {
                                                it3 = list2.iterator();
                                                do {
                                                    if (!it3.hasNext()) {
                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                        break;
                                                    }
                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                            } else {
                                                it3 = list2.iterator();
                                                do {
                                                    if (!it3.hasNext()) {
                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                        break;
                                                    }
                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                            }
                                        }
                                        str29 = str12;
                                    }
                                }
                            }
                            str7 = str29;
                            matcher3 = STANDALONE_SUBTITLE_PATTERN.matcher(str31);
                            while (matcher3.find()) {
                                strGroup = matcher3.group(0);
                                if (strGroup == null) {
                                    str8 = str7;
                                } else {
                                    str8 = strGroup;
                                }
                                strReplace$default = StringsKt.replace$default(str8, "\\/", "/", false, 4, (Object) null);
                                list = targetList2;
                                if (list instanceof Collection) {
                                    it = list.iterator();
                                    while (true) {
                                        if (it.hasNext()) {
                                            if (StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl(), strReplace$default, true)) {
                                            }
                                        } else {
                                            str9 = strReplace$default;
                                            if (!StringsKt.contains((CharSequence) str9, (CharSequence) "thumb", true)) {
                                                pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                            } else {
                                                pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                            }
                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pairGuessSubtitleLanguage$default.component2(), (String) pairGuessSubtitleLanguage$default.component1()));
                                        }
                                    }
                                } else {
                                    it = list.iterator();
                                    while (true) {
                                        if (it.hasNext()) {
                                            if (StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl(), strReplace$default, true)) {
                                            }
                                        } else {
                                            str9 = strReplace$default;
                                            if (!StringsKt.contains((CharSequence) str9, (CharSequence) "thumb", true)) {
                                                pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                            } else {
                                                pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                            }
                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pairGuessSubtitleLanguage$default.component2(), (String) pairGuessSubtitleLanguage$default.component1()));
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        str2 = "subtitles";
                    }
                    int i = iOptInt;
                    String strExtractVimxFromHtml = extractVimxFromHtml(html);
                    String str40 = strExtractVimxFromHtml == null ? str29 : strExtractVimxFromHtml;
                    Matcher matcher6 = Pattern.compile("\\[(\\d+)\\]\\s*&\\s*(\\d+)").matcher(html);
                    if (matcher6.find()) {
                        String strGroup5 = matcher6.group(1);
                        Integer intOrNull2 = strGroup5 != null ? StringsKt.toIntOrNull(strGroup5) : null;
                        String strGroup6 = matcher6.group(2);
                        intOrNull = strGroup6 != null ? StringsKt.toIntOrNull(strGroup6) : null;
                        num = intOrNull2;
                    } else {
                        num = null;
                        intOrNull = null;
                    }
                    str = str26;
                    try {
                        String strSolveNpGate = !StringsKt.isBlank(str30) ? solveNpGate(str30, i, str40, num, intOrNull, (StringsKt.contains$default((CharSequence) html, (CharSequence) "+_qqng+_qfc+_qqng", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) html, (CharSequence) ")+_", false, 2, (Object) null) || (!StringsKt.contains$default((CharSequence) html, (CharSequence) "|", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) html, (CharSequence) "+", false, 2, (Object) null))) ? "{n}{salt}{clt}{salt}" : null) : str29;
                        int length = jSONArrayOptJSONArray.length();
                        int i2 = 0;
                        while (i2 < length) {
                            JSONObject jSONObject3 = jSONArrayOptJSONArray.getJSONObject(i2);
                            String strOptString7 = jSONObject3.optString(ImagesContract.URL);
                            if (StringsKt.isBlank(strOptString7)) {
                                strOptString7 = jSONObject3.optString("file");
                            }
                            String str41 = strOptString7;
                            if (str41 == null) {
                                str41 = str29;
                            }
                            String strOptString8 = jSONObject3.optString(Constants.ScionAnalytics.PARAM_LABEL);
                            if (strOptString8 == null) {
                                strOptString8 = str29;
                            }
                            int i3 = length;
                            String strUnescapeUnicode2 = IframeVideoExtractorNavigationKt.unescapeUnicode(strOptString8);
                            String strOptString9 = jSONObject3.optString("lang");
                            if (StringsKt.isBlank(strOptString9)) {
                                strOptString9 = jSONObject3.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                            }
                            String str42 = strOptString9;
                            int i4 = i2;
                            String str43 = str42 == null ? str29 : str42;
                            JSONArray jSONArray = jSONArrayOptJSONArray;
                            boolean zOptBoolean = jSONObject3.optBoolean(str25, false);
                            if (StringsKt.isBlank(str41)) {
                                str4 = str25;
                                str3 = str28;
                            } else {
                                str4 = str25;
                                if (StringsKt.startsWith$default(str41, "//", false, 2, (Object) null)) {
                                    str41 = str28 + str41;
                                } else if (StringsKt.startsWith$default(str41, "/", false, 2, (Object) null) && (str5 = origin) != null && !StringsKt.isBlank(str5)) {
                                    str41 = origin + str41;
                                }
                                if (StringsKt.isBlank(strSolveNpGate)) {
                                    str3 = str28;
                                } else {
                                    try {
                                        str3 = str28;
                                        try {
                                            if (!StringsKt.contains$default((CharSequence) str41, (CharSequence) "p=", false, 2, (Object) null)) {
                                                str41 = ((Object) str41) + (StringsKt.contains$default((CharSequence) str41, (CharSequence) "?", false, 2, (Object) null) ? "&" : "?") + "p=" + strSolveNpGate;
                                            }
                                        } catch (Throwable th10) {
                                            th = th10;
                                            targetList2 = targetList;
                                            Result.Companion companion8 = Result.INSTANCE;
                                            Result.m11376constructorimpl(ResultKt.createFailure(th));
                                            String str310 = str;
                                            matcher = TRACK_OBJECT_PATTERN.matcher(str310);
                                            while (matcher.find()) {
                                                strGroup3 = matcher.group(0);
                                                if (strGroup3 == null) {
                                                    str17 = str29;
                                                } else {
                                                    str17 = strGroup3;
                                                }
                                                String strReplace$default4 = StringsKt.replace$default(str17, "\\/", "/", false, 4, (Object) null);
                                                Result.Companion companion9 = Result.INSTANCE;
                                                DizipalResolver dizipalResolver3 = this;
                                                jSONObject = new JSONObject(strReplace$default4);
                                                strOptString = jSONObject.optString("file");
                                                if (StringsKt.isBlank(strOptString)) {
                                                    strOptString = jSONObject.optString("src");
                                                }
                                                str21 = strOptString;
                                                if (str21 == null) {
                                                    str22 = str29;
                                                } else {
                                                    str22 = str21;
                                                }
                                                strReplace$default2 = StringsKt.replace$default(str22, "\\/", "/", false, 4, (Object) null);
                                                strOptString2 = jSONObject.optString("kind");
                                                if (strOptString2 == null) {
                                                    strOptString2 = str29;
                                                }
                                                matcher4 = matcher;
                                                if (!StringsKt.equals(strOptString2, "chapters", true)) {
                                                    strOptString3 = jSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                                                    if (strOptString3 == null) {
                                                        strOptString3 = str29;
                                                    }
                                                    strUnescapeUnicode = IframeVideoExtractorNavigationKt.unescapeUnicode(strOptString3);
                                                    strOptString4 = jSONObject.optString("lang");
                                                    if (StringsKt.isBlank(strOptString4)) {
                                                        strOptString5 = jSONObject.optString(str27);
                                                        if (StringsKt.isBlank(strOptString5)) {
                                                            strOptString5 = jSONObject.optString("srclang");
                                                        }
                                                        strOptString4 = strOptString5;
                                                    }
                                                    str23 = strOptString4;
                                                    if (str23 == null) {
                                                        str23 = str29;
                                                    }
                                                    if (StringsKt.equals(strOptString2, "thumbnails", true)) {
                                                        str18 = str27;
                                                        if (StringsKt.contains((CharSequence) strUnescapeUnicode, (CharSequence) "thumb", true)) {
                                                        }
                                                        if (z) {
                                                            z2 = z;
                                                            if (StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true)) {
                                                            }
                                                            str19 = str3;
                                                        } else {
                                                            z2 = z;
                                                        }
                                                        str20 = str2;
                                                        if (StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                                        }
                                                        if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                                                            str19 = str3;
                                                            if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                                                            }
                                                            if (z2) {
                                                                pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                                            } else {
                                                                Pair<String, String> pairGuessSubtitleLanguage5 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                                String strComponent6 = pairGuessSubtitleLanguage5.component1();
                                                                strComponent2 = pairGuessSubtitleLanguage5.component2();
                                                                if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                                    strUnescapeUnicode = strComponent2;
                                                                } else {
                                                                    strUnescapeUnicode = strComponent2;
                                                                }
                                                                pair2 = TuplesKt.to(strComponent6, strUnescapeUnicode);
                                                            }
                                                            String str311 = (String) pair2.component1();
                                                            String str312 = (String) pair2.component2();
                                                            list3 = targetList2;
                                                            if (list3 instanceof Collection) {
                                                                it4 = list3.iterator();
                                                                do {
                                                                    if (it4.hasNext()) {
                                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str312, str311));
                                                                        break;
                                                                    }
                                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                            } else {
                                                                it4 = list3.iterator();
                                                                do {
                                                                    if (it4.hasNext()) {
                                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str312, str311));
                                                                        break;
                                                                    }
                                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                            }
                                                        } else {
                                                            StringBuilder sb3 = new StringBuilder();
                                                            str19 = str3;
                                                            sb3.append(str19);
                                                            sb3.append(strReplace$default2);
                                                            strReplace$default2 = sb3.toString();
                                                        }
                                                        if (z2) {
                                                            pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                                        } else {
                                                            Pair<String, String> pairGuessSubtitleLanguage6 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                            String strComponent7 = pairGuessSubtitleLanguage6.component1();
                                                            strComponent2 = pairGuessSubtitleLanguage6.component2();
                                                            if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                                strUnescapeUnicode = strComponent2;
                                                            } else {
                                                                strUnescapeUnicode = strComponent2;
                                                            }
                                                            pair2 = TuplesKt.to(strComponent7, strUnescapeUnicode);
                                                        }
                                                        String str313 = (String) pair2.component1();
                                                        String str314 = (String) pair2.component2();
                                                        list3 = targetList2;
                                                        if (list3 instanceof Collection) {
                                                            it4 = list3.iterator();
                                                            do {
                                                                if (it4.hasNext()) {
                                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str314, str313));
                                                                    break;
                                                                }
                                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                        } else {
                                                            it4 = list3.iterator();
                                                            do {
                                                                if (it4.hasNext()) {
                                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str314, str313));
                                                                    break;
                                                                }
                                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                        }
                                                    } else {
                                                        str18 = str27;
                                                    }
                                                    z = true;
                                                    if (z) {
                                                        z2 = z;
                                                        if (StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true)) {
                                                        }
                                                        str19 = str3;
                                                    } else {
                                                        z2 = z;
                                                    }
                                                    str20 = str2;
                                                    if (StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                                    }
                                                    if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                                                        str19 = str3;
                                                        if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                                                        }
                                                        if (z2) {
                                                            pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                                        } else {
                                                            Pair<String, String> pairGuessSubtitleLanguage7 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                            String strComponent8 = pairGuessSubtitleLanguage7.component1();
                                                            strComponent2 = pairGuessSubtitleLanguage7.component2();
                                                            if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                                strUnescapeUnicode = strComponent2;
                                                            } else {
                                                                strUnescapeUnicode = strComponent2;
                                                            }
                                                            pair2 = TuplesKt.to(strComponent8, strUnescapeUnicode);
                                                        }
                                                        String str315 = (String) pair2.component1();
                                                        String str316 = (String) pair2.component2();
                                                        list3 = targetList2;
                                                        if (list3 instanceof Collection) {
                                                            it4 = list3.iterator();
                                                            do {
                                                                if (it4.hasNext()) {
                                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str316, str315));
                                                                    break;
                                                                }
                                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                        } else {
                                                            it4 = list3.iterator();
                                                            do {
                                                                if (it4.hasNext()) {
                                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str316, str315));
                                                                    break;
                                                                }
                                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                        }
                                                    } else {
                                                        StringBuilder sb4 = new StringBuilder();
                                                        str19 = str3;
                                                        sb4.append(str19);
                                                        sb4.append(strReplace$default2);
                                                        strReplace$default2 = sb4.toString();
                                                    }
                                                    if (z2) {
                                                        pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                                    } else {
                                                        Pair<String, String> pairGuessSubtitleLanguage8 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                        String strComponent9 = pairGuessSubtitleLanguage8.component1();
                                                        strComponent2 = pairGuessSubtitleLanguage8.component2();
                                                        if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                            strUnescapeUnicode = strComponent2;
                                                        } else {
                                                            strUnescapeUnicode = strComponent2;
                                                        }
                                                        pair2 = TuplesKt.to(strComponent9, strUnescapeUnicode);
                                                    }
                                                    String str317 = (String) pair2.component1();
                                                    String str318 = (String) pair2.component2();
                                                    list3 = targetList2;
                                                    if (list3 instanceof Collection) {
                                                        it4 = list3.iterator();
                                                        do {
                                                            if (it4.hasNext()) {
                                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str318, str317));
                                                                break;
                                                            }
                                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                    } else {
                                                        it4 = list3.iterator();
                                                        do {
                                                            if (it4.hasNext()) {
                                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str318, str317));
                                                                break;
                                                            }
                                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                    }
                                                } else {
                                                    str18 = str27;
                                                    str19 = str3;
                                                    str20 = str2;
                                                }
                                                Result.m11376constructorimpl(Unit.INSTANCE);
                                                matcher = matcher4;
                                                str3 = str19;
                                                str2 = str20;
                                                str27 = str18;
                                            }
                                            str6 = str3;
                                            matcher2 = PLAYERJS_SUBTITLE_PATTERN.matcher(str310);
                                            while (matcher2.find()) {
                                                strGroup2 = matcher2.group(1);
                                                if (strGroup2 == null) {
                                                    str10 = str29;
                                                } else {
                                                    str10 = strGroup2;
                                                }
                                                it2 = StringsKt.split$default((CharSequence) StringsKt.replace$default(str10, "\\/", "/", false, 4, (Object) null), new String[]{","}, false, 0, 6, (Object) null).iterator();
                                                while (it2.hasNext()) {
                                                    string = StringsKt.trim((CharSequence) it2.next()).toString();
                                                    str11 = string;
                                                    if (!StringsKt.isBlank(str11)) {
                                                        int iIndexOf$default2 = StringsKt.indexOf$default((CharSequence) str11, AbstractJsonLexerKt.END_LIST, 0, false, 6, (Object) null);
                                                        if (!StringsKt.startsWith$default(string, "[", false, 2, (Object) null)) {
                                                            str12 = str29;
                                                            pair = new Pair(str12, string);
                                                        } else {
                                                            str12 = str29;
                                                            pair = new Pair(str12, string);
                                                        }
                                                        str13 = (String) pair.component1();
                                                        str14 = (String) pair.component2();
                                                        if (!StringsKt.startsWith$default(str14, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                                            if (StringsKt.startsWith$default(str14, "//", false, 2, (Object) null)) {
                                                                str14 = str6 + str14;
                                                            }
                                                            Pair pairGuessSubtitleLanguage$default4 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str14, str13, null, 4, null);
                                                            str15 = (String) pairGuessSubtitleLanguage$default4.component1();
                                                            str16 = (String) pairGuessSubtitleLanguage$default4.component2();
                                                            if (StringsKt.isBlank(str13)) {
                                                                str13 = str16;
                                                            } else {
                                                                str13 = str16;
                                                            }
                                                            list2 = targetList2;
                                                            if (!(list2 instanceof Collection)) {
                                                                it3 = list2.iterator();
                                                                do {
                                                                    if (!it3.hasNext()) {
                                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                                        break;
                                                                    }
                                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                                            } else {
                                                                it3 = list2.iterator();
                                                                do {
                                                                    if (!it3.hasNext()) {
                                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                                        break;
                                                                    }
                                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                                            }
                                                        } else {
                                                            if (StringsKt.startsWith$default(str14, "//", false, 2, (Object) null)) {
                                                                str14 = str6 + str14;
                                                            }
                                                            Pair pairGuessSubtitleLanguage$default5 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str14, str13, null, 4, null);
                                                            str15 = (String) pairGuessSubtitleLanguage$default5.component1();
                                                            str16 = (String) pairGuessSubtitleLanguage$default5.component2();
                                                            if (StringsKt.isBlank(str13)) {
                                                                str13 = str16;
                                                            } else {
                                                                str13 = str16;
                                                            }
                                                            list2 = targetList2;
                                                            if (!(list2 instanceof Collection)) {
                                                                it3 = list2.iterator();
                                                                do {
                                                                    if (!it3.hasNext()) {
                                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                                        break;
                                                                    }
                                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                                            } else {
                                                                it3 = list2.iterator();
                                                                do {
                                                                    if (!it3.hasNext()) {
                                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                                        break;
                                                                    }
                                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                                            }
                                                        }
                                                        str29 = str12;
                                                    }
                                                }
                                            }
                                            str7 = str29;
                                            matcher3 = STANDALONE_SUBTITLE_PATTERN.matcher(str310);
                                            while (matcher3.find()) {
                                                strGroup = matcher3.group(0);
                                                if (strGroup == null) {
                                                    str8 = str7;
                                                } else {
                                                    str8 = strGroup;
                                                }
                                                strReplace$default = StringsKt.replace$default(str8, "\\/", "/", false, 4, (Object) null);
                                                list = targetList2;
                                                if (list instanceof Collection) {
                                                    it = list.iterator();
                                                    while (true) {
                                                        if (it.hasNext()) {
                                                            if (StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl(), strReplace$default, true)) {
                                                            }
                                                        } else {
                                                            str9 = strReplace$default;
                                                            if (!StringsKt.contains((CharSequence) str9, (CharSequence) "thumb", true)) {
                                                                pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                                            } else {
                                                                pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                                            }
                                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pairGuessSubtitleLanguage$default.component2(), (String) pairGuessSubtitleLanguage$default.component1()));
                                                        }
                                                    }
                                                } else {
                                                    it = list.iterator();
                                                    while (true) {
                                                        if (it.hasNext()) {
                                                            if (StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl(), strReplace$default, true)) {
                                                            }
                                                        } else {
                                                            str9 = strReplace$default;
                                                            if (!StringsKt.contains((CharSequence) str9, (CharSequence) "thumb", true)) {
                                                                pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                                            } else {
                                                                pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                                            }
                                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pairGuessSubtitleLanguage$default.component2(), (String) pairGuessSubtitleLanguage$default.component1()));
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    } catch (Throwable th11) {
                                        th = th11;
                                        str3 = str28;
                                    }
                                }
                                Pair<String, String> pairGuessSubtitleLanguage9 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(str41, strUnescapeUnicode2, str43);
                                String strComponent10 = pairGuessSubtitleLanguage9.component1();
                                String strComponent11 = pairGuessSubtitleLanguage9.component2();
                                if (StringsKt.isBlank(strUnescapeUnicode2) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(strUnescapeUnicode2)) {
                                    strUnescapeUnicode2 = strComponent11;
                                }
                                if (zOptBoolean && !StringsKt.contains((CharSequence) strUnescapeUnicode2, (CharSequence) str4, true)) {
                                    strUnescapeUnicode2 = strUnescapeUnicode2 + " Forced";
                                }
                                List<IframeVideoExtractor.ExtractedSubtitle> list4 = targetList;
                                if (!(list4 instanceof Collection) || !list4.isEmpty()) {
                                    Iterator<T> it5 = list4.iterator();
                                    while (true) {
                                        if (it5.hasNext()) {
                                            if (StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it5.next()).getUrl(), str41, true)) {
                                            }
                                        }
                                    }
                                }
                                IframeVideoExtractor.ExtractedSubtitle extractedSubtitle = new IframeVideoExtractor.ExtractedSubtitle(str41, strUnescapeUnicode2, strComponent10);
                                targetList2 = targetList;
                                try {
                                    targetList2.add(extractedSubtitle);
                                } catch (Throwable th12) {
                                    th = th12;
                                    Result.Companion companion10 = Result.INSTANCE;
                                    Result.m11376constructorimpl(ResultKt.createFailure(th));
                                    String str319 = str;
                                    matcher = TRACK_OBJECT_PATTERN.matcher(str319);
                                    while (matcher.find()) {
                                        strGroup3 = matcher.group(0);
                                        if (strGroup3 == null) {
                                            str17 = str29;
                                        } else {
                                            str17 = strGroup3;
                                        }
                                        String strReplace$default5 = StringsKt.replace$default(str17, "\\/", "/", false, 4, (Object) null);
                                        Result.Companion companion11 = Result.INSTANCE;
                                        DizipalResolver dizipalResolver4 = this;
                                        jSONObject = new JSONObject(strReplace$default5);
                                        strOptString = jSONObject.optString("file");
                                        if (StringsKt.isBlank(strOptString)) {
                                            strOptString = jSONObject.optString("src");
                                        }
                                        str21 = strOptString;
                                        if (str21 == null) {
                                            str22 = str29;
                                        } else {
                                            str22 = str21;
                                        }
                                        strReplace$default2 = StringsKt.replace$default(str22, "\\/", "/", false, 4, (Object) null);
                                        strOptString2 = jSONObject.optString("kind");
                                        if (strOptString2 == null) {
                                            strOptString2 = str29;
                                        }
                                        matcher4 = matcher;
                                        if (!StringsKt.equals(strOptString2, "chapters", true)) {
                                            strOptString3 = jSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                                            if (strOptString3 == null) {
                                                strOptString3 = str29;
                                            }
                                            strUnescapeUnicode = IframeVideoExtractorNavigationKt.unescapeUnicode(strOptString3);
                                            strOptString4 = jSONObject.optString("lang");
                                            if (StringsKt.isBlank(strOptString4)) {
                                                strOptString5 = jSONObject.optString(str27);
                                                if (StringsKt.isBlank(strOptString5)) {
                                                    strOptString5 = jSONObject.optString("srclang");
                                                }
                                                strOptString4 = strOptString5;
                                            }
                                            str23 = strOptString4;
                                            if (str23 == null) {
                                                str23 = str29;
                                            }
                                            if (StringsKt.equals(strOptString2, "thumbnails", true)) {
                                                str18 = str27;
                                                if (StringsKt.contains((CharSequence) strUnescapeUnicode, (CharSequence) "thumb", true)) {
                                                }
                                                if (z) {
                                                    z2 = z;
                                                    if (StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true)) {
                                                    }
                                                    str19 = str3;
                                                } else {
                                                    z2 = z;
                                                }
                                                str20 = str2;
                                                if (StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                                }
                                                if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                                                    str19 = str3;
                                                    if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                                                    }
                                                    if (z2) {
                                                        pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                                    } else {
                                                        Pair<String, String> pairGuessSubtitleLanguage10 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                        String strComponent12 = pairGuessSubtitleLanguage10.component1();
                                                        strComponent2 = pairGuessSubtitleLanguage10.component2();
                                                        if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                            strUnescapeUnicode = strComponent2;
                                                        } else {
                                                            strUnescapeUnicode = strComponent2;
                                                        }
                                                        pair2 = TuplesKt.to(strComponent12, strUnescapeUnicode);
                                                    }
                                                    String str3110 = (String) pair2.component1();
                                                    String str3111 = (String) pair2.component2();
                                                    list3 = targetList2;
                                                    if (list3 instanceof Collection) {
                                                        it4 = list3.iterator();
                                                        do {
                                                            if (it4.hasNext()) {
                                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str3111, str3110));
                                                                break;
                                                            }
                                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                    } else {
                                                        it4 = list3.iterator();
                                                        do {
                                                            if (it4.hasNext()) {
                                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str3111, str3110));
                                                                break;
                                                            }
                                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                    }
                                                } else {
                                                    StringBuilder sb5 = new StringBuilder();
                                                    str19 = str3;
                                                    sb5.append(str19);
                                                    sb5.append(strReplace$default2);
                                                    strReplace$default2 = sb5.toString();
                                                }
                                                if (z2) {
                                                    pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                                } else {
                                                    Pair<String, String> pairGuessSubtitleLanguage11 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                    String strComponent13 = pairGuessSubtitleLanguage11.component1();
                                                    strComponent2 = pairGuessSubtitleLanguage11.component2();
                                                    if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                        strUnescapeUnicode = strComponent2;
                                                    } else {
                                                        strUnescapeUnicode = strComponent2;
                                                    }
                                                    pair2 = TuplesKt.to(strComponent13, strUnescapeUnicode);
                                                }
                                                String str3112 = (String) pair2.component1();
                                                String str3113 = (String) pair2.component2();
                                                list3 = targetList2;
                                                if (list3 instanceof Collection) {
                                                    it4 = list3.iterator();
                                                    do {
                                                        if (it4.hasNext()) {
                                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str3113, str3112));
                                                            break;
                                                        }
                                                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                } else {
                                                    it4 = list3.iterator();
                                                    do {
                                                        if (it4.hasNext()) {
                                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str3113, str3112));
                                                            break;
                                                        }
                                                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                }
                                            } else {
                                                str18 = str27;
                                            }
                                            z = true;
                                            if (z) {
                                                z2 = z;
                                                if (StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true)) {
                                                }
                                                str19 = str3;
                                            } else {
                                                z2 = z;
                                            }
                                            str20 = str2;
                                            if (StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                            }
                                            if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                                                str19 = str3;
                                                if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                                                }
                                                if (z2) {
                                                    pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                                } else {
                                                    Pair<String, String> pairGuessSubtitleLanguage12 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                    String strComponent14 = pairGuessSubtitleLanguage12.component1();
                                                    strComponent2 = pairGuessSubtitleLanguage12.component2();
                                                    if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                        strUnescapeUnicode = strComponent2;
                                                    } else {
                                                        strUnescapeUnicode = strComponent2;
                                                    }
                                                    pair2 = TuplesKt.to(strComponent14, strUnescapeUnicode);
                                                }
                                                String str3114 = (String) pair2.component1();
                                                String str3115 = (String) pair2.component2();
                                                list3 = targetList2;
                                                if (list3 instanceof Collection) {
                                                    it4 = list3.iterator();
                                                    do {
                                                        if (it4.hasNext()) {
                                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str3115, str3114));
                                                            break;
                                                        }
                                                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                } else {
                                                    it4 = list3.iterator();
                                                    do {
                                                        if (it4.hasNext()) {
                                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str3115, str3114));
                                                            break;
                                                        }
                                                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                                }
                                            } else {
                                                StringBuilder sb6 = new StringBuilder();
                                                str19 = str3;
                                                sb6.append(str19);
                                                sb6.append(strReplace$default2);
                                                strReplace$default2 = sb6.toString();
                                            }
                                            if (z2) {
                                                pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                            } else {
                                                Pair<String, String> pairGuessSubtitleLanguage13 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                                String strComponent15 = pairGuessSubtitleLanguage13.component1();
                                                strComponent2 = pairGuessSubtitleLanguage13.component2();
                                                if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                    strUnescapeUnicode = strComponent2;
                                                } else {
                                                    strUnescapeUnicode = strComponent2;
                                                }
                                                pair2 = TuplesKt.to(strComponent15, strUnescapeUnicode);
                                            }
                                            String str3116 = (String) pair2.component1();
                                            String str3117 = (String) pair2.component2();
                                            list3 = targetList2;
                                            if (list3 instanceof Collection) {
                                                it4 = list3.iterator();
                                                do {
                                                    if (it4.hasNext()) {
                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str3117, str3116));
                                                        break;
                                                    }
                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                            } else {
                                                it4 = list3.iterator();
                                                do {
                                                    if (it4.hasNext()) {
                                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str3117, str3116));
                                                        break;
                                                    }
                                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                            }
                                        } else {
                                            str18 = str27;
                                            str19 = str3;
                                            str20 = str2;
                                        }
                                        Result.m11376constructorimpl(Unit.INSTANCE);
                                        matcher = matcher4;
                                        str3 = str19;
                                        str2 = str20;
                                        str27 = str18;
                                    }
                                    str6 = str3;
                                    matcher2 = PLAYERJS_SUBTITLE_PATTERN.matcher(str319);
                                    while (matcher2.find()) {
                                        strGroup2 = matcher2.group(1);
                                        if (strGroup2 == null) {
                                            str10 = str29;
                                        } else {
                                            str10 = strGroup2;
                                        }
                                        it2 = StringsKt.split$default((CharSequence) StringsKt.replace$default(str10, "\\/", "/", false, 4, (Object) null), new String[]{","}, false, 0, 6, (Object) null).iterator();
                                        while (it2.hasNext()) {
                                            string = StringsKt.trim((CharSequence) it2.next()).toString();
                                            str11 = string;
                                            if (!StringsKt.isBlank(str11)) {
                                                int iIndexOf$default3 = StringsKt.indexOf$default((CharSequence) str11, AbstractJsonLexerKt.END_LIST, 0, false, 6, (Object) null);
                                                if (!StringsKt.startsWith$default(string, "[", false, 2, (Object) null)) {
                                                    str12 = str29;
                                                    pair = new Pair(str12, string);
                                                } else {
                                                    str12 = str29;
                                                    pair = new Pair(str12, string);
                                                }
                                                str13 = (String) pair.component1();
                                                str14 = (String) pair.component2();
                                                if (!StringsKt.startsWith$default(str14, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                                    if (StringsKt.startsWith$default(str14, "//", false, 2, (Object) null)) {
                                                        str14 = str6 + str14;
                                                    }
                                                    Pair pairGuessSubtitleLanguage$default6 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str14, str13, null, 4, null);
                                                    str15 = (String) pairGuessSubtitleLanguage$default6.component1();
                                                    str16 = (String) pairGuessSubtitleLanguage$default6.component2();
                                                    if (StringsKt.isBlank(str13)) {
                                                        str13 = str16;
                                                    } else {
                                                        str13 = str16;
                                                    }
                                                    list2 = targetList2;
                                                    if (!(list2 instanceof Collection)) {
                                                        it3 = list2.iterator();
                                                        do {
                                                            if (!it3.hasNext()) {
                                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                                break;
                                                            }
                                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                                    } else {
                                                        it3 = list2.iterator();
                                                        do {
                                                            if (!it3.hasNext()) {
                                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                                break;
                                                            }
                                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                                    }
                                                } else {
                                                    if (StringsKt.startsWith$default(str14, "//", false, 2, (Object) null)) {
                                                        str14 = str6 + str14;
                                                    }
                                                    Pair pairGuessSubtitleLanguage$default7 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str14, str13, null, 4, null);
                                                    str15 = (String) pairGuessSubtitleLanguage$default7.component1();
                                                    str16 = (String) pairGuessSubtitleLanguage$default7.component2();
                                                    if (StringsKt.isBlank(str13)) {
                                                        str13 = str16;
                                                    } else {
                                                        str13 = str16;
                                                    }
                                                    list2 = targetList2;
                                                    if (!(list2 instanceof Collection)) {
                                                        it3 = list2.iterator();
                                                        do {
                                                            if (!it3.hasNext()) {
                                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                                break;
                                                            }
                                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                                    } else {
                                                        it3 = list2.iterator();
                                                        do {
                                                            if (!it3.hasNext()) {
                                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                                break;
                                                            }
                                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                                    }
                                                }
                                                str29 = str12;
                                            }
                                        }
                                    }
                                    str7 = str29;
                                    matcher3 = STANDALONE_SUBTITLE_PATTERN.matcher(str319);
                                    while (matcher3.find()) {
                                        strGroup = matcher3.group(0);
                                        if (strGroup == null) {
                                            str8 = str7;
                                        } else {
                                            str8 = strGroup;
                                        }
                                        strReplace$default = StringsKt.replace$default(str8, "\\/", "/", false, 4, (Object) null);
                                        list = targetList2;
                                        if (list instanceof Collection) {
                                            it = list.iterator();
                                            while (true) {
                                                if (it.hasNext()) {
                                                    if (StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl(), strReplace$default, true)) {
                                                    }
                                                } else {
                                                    str9 = strReplace$default;
                                                    if (!StringsKt.contains((CharSequence) str9, (CharSequence) "thumb", true)) {
                                                        pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                                    } else {
                                                        pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                                    }
                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pairGuessSubtitleLanguage$default.component2(), (String) pairGuessSubtitleLanguage$default.component1()));
                                                }
                                            }
                                        } else {
                                            it = list.iterator();
                                            while (true) {
                                                if (it.hasNext()) {
                                                    if (StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl(), strReplace$default, true)) {
                                                    }
                                                } else {
                                                    str9 = strReplace$default;
                                                    if (!StringsKt.contains((CharSequence) str9, (CharSequence) "thumb", true)) {
                                                        pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                                    } else {
                                                        pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                                    }
                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pairGuessSubtitleLanguage$default.component2(), (String) pairGuessSubtitleLanguage$default.component1()));
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            i2 = i4 + 1;
                            length = i3;
                            jSONArrayOptJSONArray = jSONArray;
                            str25 = str4;
                            str28 = str3;
                        }
                        targetList2 = targetList;
                    } catch (Throwable th13) {
                        th = th13;
                        targetList2 = targetList;
                        str3 = str28;
                        Result.Companion companion12 = Result.INSTANCE;
                        Result.m11376constructorimpl(ResultKt.createFailure(th));
                        String str3118 = str;
                        matcher = TRACK_OBJECT_PATTERN.matcher(str3118);
                        while (matcher.find()) {
                            strGroup3 = matcher.group(0);
                            if (strGroup3 == null) {
                                str17 = str29;
                            } else {
                                str17 = strGroup3;
                            }
                            String strReplace$default6 = StringsKt.replace$default(str17, "\\/", "/", false, 4, (Object) null);
                            Result.Companion companion13 = Result.INSTANCE;
                            DizipalResolver dizipalResolver5 = this;
                            jSONObject = new JSONObject(strReplace$default6);
                            strOptString = jSONObject.optString("file");
                            if (StringsKt.isBlank(strOptString)) {
                                strOptString = jSONObject.optString("src");
                            }
                            str21 = strOptString;
                            if (str21 == null) {
                                str22 = str29;
                            } else {
                                str22 = str21;
                            }
                            strReplace$default2 = StringsKt.replace$default(str22, "\\/", "/", false, 4, (Object) null);
                            strOptString2 = jSONObject.optString("kind");
                            if (strOptString2 == null) {
                                strOptString2 = str29;
                            }
                            matcher4 = matcher;
                            if (!StringsKt.equals(strOptString2, "chapters", true)) {
                                strOptString3 = jSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                                if (strOptString3 == null) {
                                    strOptString3 = str29;
                                }
                                strUnescapeUnicode = IframeVideoExtractorNavigationKt.unescapeUnicode(strOptString3);
                                strOptString4 = jSONObject.optString("lang");
                                if (StringsKt.isBlank(strOptString4)) {
                                    strOptString5 = jSONObject.optString(str27);
                                    if (StringsKt.isBlank(strOptString5)) {
                                        strOptString5 = jSONObject.optString("srclang");
                                    }
                                    strOptString4 = strOptString5;
                                }
                                str23 = strOptString4;
                                if (str23 == null) {
                                    str23 = str29;
                                }
                                if (StringsKt.equals(strOptString2, "thumbnails", true)) {
                                    str18 = str27;
                                    if (StringsKt.contains((CharSequence) strUnescapeUnicode, (CharSequence) "thumb", true)) {
                                    }
                                    if (z) {
                                        z2 = z;
                                        if (StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true)) {
                                        }
                                        str19 = str3;
                                    } else {
                                        z2 = z;
                                    }
                                    str20 = str2;
                                    if (StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                    }
                                    if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                                        str19 = str3;
                                        if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                                        }
                                        if (z2) {
                                            pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                        } else {
                                            Pair<String, String> pairGuessSubtitleLanguage14 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                            String strComponent16 = pairGuessSubtitleLanguage14.component1();
                                            strComponent2 = pairGuessSubtitleLanguage14.component2();
                                            if (StringsKt.isBlank(strUnescapeUnicode)) {
                                                strUnescapeUnicode = strComponent2;
                                            } else {
                                                strUnescapeUnicode = strComponent2;
                                            }
                                            pair2 = TuplesKt.to(strComponent16, strUnescapeUnicode);
                                        }
                                        String str3119 = (String) pair2.component1();
                                        String str31110 = (String) pair2.component2();
                                        list3 = targetList2;
                                        if (list3 instanceof Collection) {
                                            it4 = list3.iterator();
                                            do {
                                                if (it4.hasNext()) {
                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str31110, str3119));
                                                    break;
                                                }
                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                        } else {
                                            it4 = list3.iterator();
                                            do {
                                                if (it4.hasNext()) {
                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str31110, str3119));
                                                    break;
                                                }
                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                        }
                                    } else {
                                        StringBuilder sb7 = new StringBuilder();
                                        str19 = str3;
                                        sb7.append(str19);
                                        sb7.append(strReplace$default2);
                                        strReplace$default2 = sb7.toString();
                                    }
                                    if (z2) {
                                        pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                    } else {
                                        Pair<String, String> pairGuessSubtitleLanguage15 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                        String strComponent17 = pairGuessSubtitleLanguage15.component1();
                                        strComponent2 = pairGuessSubtitleLanguage15.component2();
                                        if (StringsKt.isBlank(strUnescapeUnicode)) {
                                            strUnescapeUnicode = strComponent2;
                                        } else {
                                            strUnescapeUnicode = strComponent2;
                                        }
                                        pair2 = TuplesKt.to(strComponent17, strUnescapeUnicode);
                                    }
                                    String str31111 = (String) pair2.component1();
                                    String str31112 = (String) pair2.component2();
                                    list3 = targetList2;
                                    if (list3 instanceof Collection) {
                                        it4 = list3.iterator();
                                        do {
                                            if (it4.hasNext()) {
                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str31112, str31111));
                                                break;
                                            }
                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                    } else {
                                        it4 = list3.iterator();
                                        do {
                                            if (it4.hasNext()) {
                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str31112, str31111));
                                                break;
                                            }
                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                    }
                                } else {
                                    str18 = str27;
                                }
                                z = true;
                                if (z) {
                                    z2 = z;
                                    if (StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true)) {
                                    }
                                    str19 = str3;
                                } else {
                                    z2 = z;
                                }
                                str20 = str2;
                                if (StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                }
                                if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                                    str19 = str3;
                                    if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                                    }
                                    if (z2) {
                                        pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                    } else {
                                        Pair<String, String> pairGuessSubtitleLanguage16 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                        String strComponent18 = pairGuessSubtitleLanguage16.component1();
                                        strComponent2 = pairGuessSubtitleLanguage16.component2();
                                        if (StringsKt.isBlank(strUnescapeUnicode)) {
                                            strUnescapeUnicode = strComponent2;
                                        } else {
                                            strUnescapeUnicode = strComponent2;
                                        }
                                        pair2 = TuplesKt.to(strComponent18, strUnescapeUnicode);
                                    }
                                    String str31113 = (String) pair2.component1();
                                    String str31114 = (String) pair2.component2();
                                    list3 = targetList2;
                                    if (list3 instanceof Collection) {
                                        it4 = list3.iterator();
                                        do {
                                            if (it4.hasNext()) {
                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str31114, str31113));
                                                break;
                                            }
                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                    } else {
                                        it4 = list3.iterator();
                                        do {
                                            if (it4.hasNext()) {
                                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str31114, str31113));
                                                break;
                                            }
                                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                    }
                                } else {
                                    StringBuilder sb8 = new StringBuilder();
                                    str19 = str3;
                                    sb8.append(str19);
                                    sb8.append(strReplace$default2);
                                    strReplace$default2 = sb8.toString();
                                }
                                if (z2) {
                                    pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                } else {
                                    Pair<String, String> pairGuessSubtitleLanguage17 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                    String strComponent19 = pairGuessSubtitleLanguage17.component1();
                                    strComponent2 = pairGuessSubtitleLanguage17.component2();
                                    if (StringsKt.isBlank(strUnescapeUnicode)) {
                                        strUnescapeUnicode = strComponent2;
                                    } else {
                                        strUnescapeUnicode = strComponent2;
                                    }
                                    pair2 = TuplesKt.to(strComponent19, strUnescapeUnicode);
                                }
                                String str31115 = (String) pair2.component1();
                                String str31116 = (String) pair2.component2();
                                list3 = targetList2;
                                if (list3 instanceof Collection) {
                                    it4 = list3.iterator();
                                    do {
                                        if (it4.hasNext()) {
                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str31116, str31115));
                                            break;
                                        }
                                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                } else {
                                    it4 = list3.iterator();
                                    do {
                                        if (it4.hasNext()) {
                                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str31116, str31115));
                                            break;
                                        }
                                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                }
                            } else {
                                str18 = str27;
                                str19 = str3;
                                str20 = str2;
                            }
                            Result.m11376constructorimpl(Unit.INSTANCE);
                            matcher = matcher4;
                            str3 = str19;
                            str2 = str20;
                            str27 = str18;
                        }
                        str6 = str3;
                        matcher2 = PLAYERJS_SUBTITLE_PATTERN.matcher(str3118);
                        while (matcher2.find()) {
                            strGroup2 = matcher2.group(1);
                            if (strGroup2 == null) {
                                str10 = str29;
                            } else {
                                str10 = strGroup2;
                            }
                            it2 = StringsKt.split$default((CharSequence) StringsKt.replace$default(str10, "\\/", "/", false, 4, (Object) null), new String[]{","}, false, 0, 6, (Object) null).iterator();
                            while (it2.hasNext()) {
                                string = StringsKt.trim((CharSequence) it2.next()).toString();
                                str11 = string;
                                if (!StringsKt.isBlank(str11)) {
                                    int iIndexOf$default4 = StringsKt.indexOf$default((CharSequence) str11, AbstractJsonLexerKt.END_LIST, 0, false, 6, (Object) null);
                                    if (!StringsKt.startsWith$default(string, "[", false, 2, (Object) null)) {
                                        str12 = str29;
                                        pair = new Pair(str12, string);
                                    } else {
                                        str12 = str29;
                                        pair = new Pair(str12, string);
                                    }
                                    str13 = (String) pair.component1();
                                    str14 = (String) pair.component2();
                                    if (!StringsKt.startsWith$default(str14, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                        if (StringsKt.startsWith$default(str14, "//", false, 2, (Object) null)) {
                                            str14 = str6 + str14;
                                        }
                                        Pair pairGuessSubtitleLanguage$default8 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str14, str13, null, 4, null);
                                        str15 = (String) pairGuessSubtitleLanguage$default8.component1();
                                        str16 = (String) pairGuessSubtitleLanguage$default8.component2();
                                        if (StringsKt.isBlank(str13)) {
                                            str13 = str16;
                                        } else {
                                            str13 = str16;
                                        }
                                        list2 = targetList2;
                                        if (!(list2 instanceof Collection)) {
                                            it3 = list2.iterator();
                                            do {
                                                if (!it3.hasNext()) {
                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                    break;
                                                }
                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                        } else {
                                            it3 = list2.iterator();
                                            do {
                                                if (!it3.hasNext()) {
                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                    break;
                                                }
                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                        }
                                    } else {
                                        if (StringsKt.startsWith$default(str14, "//", false, 2, (Object) null)) {
                                            str14 = str6 + str14;
                                        }
                                        Pair pairGuessSubtitleLanguage$default9 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str14, str13, null, 4, null);
                                        str15 = (String) pairGuessSubtitleLanguage$default9.component1();
                                        str16 = (String) pairGuessSubtitleLanguage$default9.component2();
                                        if (StringsKt.isBlank(str13)) {
                                            str13 = str16;
                                        } else {
                                            str13 = str16;
                                        }
                                        list2 = targetList2;
                                        if (!(list2 instanceof Collection)) {
                                            it3 = list2.iterator();
                                            do {
                                                if (!it3.hasNext()) {
                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                    break;
                                                }
                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                        } else {
                                            it3 = list2.iterator();
                                            do {
                                                if (!it3.hasNext()) {
                                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                                    break;
                                                }
                                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                                        }
                                    }
                                    str29 = str12;
                                }
                            }
                        }
                        str7 = str29;
                        matcher3 = STANDALONE_SUBTITLE_PATTERN.matcher(str3118);
                        while (matcher3.find()) {
                            strGroup = matcher3.group(0);
                            if (strGroup == null) {
                                str8 = str7;
                            } else {
                                str8 = strGroup;
                            }
                            strReplace$default = StringsKt.replace$default(str8, "\\/", "/", false, 4, (Object) null);
                            list = targetList2;
                            if (list instanceof Collection) {
                                it = list.iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        if (StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl(), strReplace$default, true)) {
                                        }
                                    } else {
                                        str9 = strReplace$default;
                                        if (!StringsKt.contains((CharSequence) str9, (CharSequence) "thumb", true)) {
                                            pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                        } else {
                                            pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                        }
                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pairGuessSubtitleLanguage$default.component2(), (String) pairGuessSubtitleLanguage$default.component1()));
                                    }
                                }
                            } else {
                                it = list.iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        if (StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl(), strReplace$default, true)) {
                                        }
                                    } else {
                                        str9 = strReplace$default;
                                        if (!StringsKt.contains((CharSequence) str9, (CharSequence) "thumb", true)) {
                                            pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                        } else {
                                            pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
                                        }
                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pairGuessSubtitleLanguage$default.component2(), (String) pairGuessSubtitleLanguage$default.component1()));
                                    }
                                }
                            }
                        }
                    }
                } else {
                    str = str26;
                    str2 = "subtitles";
                }
                str3 = str28;
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th14) {
                th = th14;
                str = str26;
                str2 = "subtitles";
            }
        } else {
            str = str26;
            str2 = "subtitles";
            str3 = "https:";
        }
        String str31117 = str;
        matcher = TRACK_OBJECT_PATTERN.matcher(str31117);
        while (matcher.find()) {
            strGroup3 = matcher.group(0);
            if (strGroup3 == null) {
                str17 = str29;
            } else {
                str17 = strGroup3;
            }
            String strReplace$default7 = StringsKt.replace$default(str17, "\\/", "/", false, 4, (Object) null);
            Result.Companion companion14 = Result.INSTANCE;
            DizipalResolver dizipalResolver6 = this;
            jSONObject = new JSONObject(strReplace$default7);
            strOptString = jSONObject.optString("file");
            if (StringsKt.isBlank(strOptString)) {
                strOptString = jSONObject.optString("src");
            }
            str21 = strOptString;
            if (str21 == null) {
                str22 = str29;
            } else {
                str22 = str21;
            }
            strReplace$default2 = StringsKt.replace$default(str22, "\\/", "/", false, 4, (Object) null);
            strOptString2 = jSONObject.optString("kind");
            if (strOptString2 == null) {
                strOptString2 = str29;
            }
            matcher4 = matcher;
            if (!StringsKt.equals(strOptString2, "chapters", true)) {
                strOptString3 = jSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                if (strOptString3 == null) {
                    strOptString3 = str29;
                }
                strUnescapeUnicode = IframeVideoExtractorNavigationKt.unescapeUnicode(strOptString3);
                strOptString4 = jSONObject.optString("lang");
                if (StringsKt.isBlank(strOptString4)) {
                    strOptString5 = jSONObject.optString(str27);
                    if (StringsKt.isBlank(strOptString5)) {
                        strOptString5 = jSONObject.optString("srclang");
                    }
                    strOptString4 = strOptString5;
                }
                str23 = strOptString4;
                if (str23 == null) {
                    str23 = str29;
                }
                if (StringsKt.equals(strOptString2, "thumbnails", true)) {
                    str18 = str27;
                    if (StringsKt.contains((CharSequence) strUnescapeUnicode, (CharSequence) "thumb", true) && !StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) "thumb", true) && !StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) "sprite", true)) {
                        z = false;
                    }
                    if (z) {
                        z2 = z;
                        if (StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true) && !StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) ".srt", true) && !StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) ".ass", true) && !StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) "sub.php", true) && !StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) "nsub.php", true) && !StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) "/sub/", true) && !StringsKt.equals(strOptString2, "captions", true)) {
                            str20 = str2;
                            try {
                                if (!StringsKt.equals(strOptString2, str20, true)) {
                                    str19 = str3;
                                }
                            } catch (Throwable th15) {
                                th = th15;
                                str19 = str3;
                                Result.Companion companion15 = Result.INSTANCE;
                                Result.m11376constructorimpl(ResultKt.createFailure(th));
                                matcher = matcher4;
                                str3 = str19;
                                str2 = str20;
                                str27 = str18;
                            }
                        }
                        if (!StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null) || StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null) || StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                            if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                                str19 = str3;
                                if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null) && (str24 = origin) != null && !StringsKt.isBlank(str24)) {
                                    StringBuilder sb9 = new StringBuilder();
                                    sb9.append(origin);
                                    sb9.append(strReplace$default2);
                                    strReplace$default2 = sb9.toString();
                                }
                                if (z2) {
                                    pair2 = TuplesKt.to("thumbnails", "thumbnails");
                                } else {
                                    Pair<String, String> pairGuessSubtitleLanguage18 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                    String strComponent110 = pairGuessSubtitleLanguage18.component1();
                                    strComponent2 = pairGuessSubtitleLanguage18.component2();
                                    if (StringsKt.isBlank(strUnescapeUnicode) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(strUnescapeUnicode)) {
                                        strUnescapeUnicode = strComponent2;
                                    }
                                    pair2 = TuplesKt.to(strComponent110, strUnescapeUnicode);
                                }
                                String str31118 = (String) pair2.component1();
                                String str31119 = (String) pair2.component2();
                                list3 = targetList2;
                                if ((list3 instanceof Collection) || !list3.isEmpty()) {
                                    it4 = list3.iterator();
                                    do {
                                        if (it4.hasNext()) {
                                        }
                                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                                }
                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str31119, str31118));
                                break;
                            }
                            StringBuilder sb10 = new StringBuilder();
                            str19 = str3;
                            sb10.append(str19);
                            sb10.append(strReplace$default2);
                            strReplace$default2 = sb10.toString();
                            if (z2) {
                                pair2 = TuplesKt.to("thumbnails", "thumbnails");
                            } else {
                                Pair<String, String> pairGuessSubtitleLanguage19 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                                String strComponent111 = pairGuessSubtitleLanguage19.component1();
                                strComponent2 = pairGuessSubtitleLanguage19.component2();
                                if (StringsKt.isBlank(strUnescapeUnicode)) {
                                    strUnescapeUnicode = strComponent2;
                                } else {
                                    strUnescapeUnicode = strComponent2;
                                }
                                pair2 = TuplesKt.to(strComponent111, strUnescapeUnicode);
                            }
                            String str311110 = (String) pair2.component1();
                            String str311111 = (String) pair2.component2();
                            list3 = targetList2;
                            if (list3 instanceof Collection) {
                                it4 = list3.iterator();
                                do {
                                    if (it4.hasNext()) {
                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str311111, str311110));
                                        break;
                                    }
                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                            } else {
                                it4 = list3.iterator();
                                do {
                                    if (it4.hasNext()) {
                                        targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str311111, str311110));
                                        break;
                                    }
                                } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                            }
                        } else {
                            str19 = str3;
                        }
                    } else {
                        z2 = z;
                    }
                    str20 = str2;
                    if (StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                    }
                    if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                        str19 = str3;
                        if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                        }
                        if (z2) {
                            pair2 = TuplesKt.to("thumbnails", "thumbnails");
                        } else {
                            Pair<String, String> pairGuessSubtitleLanguage110 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                            String strComponent112 = pairGuessSubtitleLanguage110.component1();
                            strComponent2 = pairGuessSubtitleLanguage110.component2();
                            if (StringsKt.isBlank(strUnescapeUnicode)) {
                                strUnescapeUnicode = strComponent2;
                            } else {
                                strUnescapeUnicode = strComponent2;
                            }
                            pair2 = TuplesKt.to(strComponent112, strUnescapeUnicode);
                        }
                        String str311112 = (String) pair2.component1();
                        String str311113 = (String) pair2.component2();
                        list3 = targetList2;
                        if (list3 instanceof Collection) {
                            it4 = list3.iterator();
                            do {
                                if (it4.hasNext()) {
                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str311113, str311112));
                                    break;
                                }
                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                        } else {
                            it4 = list3.iterator();
                            do {
                                if (it4.hasNext()) {
                                    targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str311113, str311112));
                                    break;
                                }
                            } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                        }
                    } else {
                        StringBuilder sb11 = new StringBuilder();
                        str19 = str3;
                        sb11.append(str19);
                        sb11.append(strReplace$default2);
                        strReplace$default2 = sb11.toString();
                    }
                    if (z2) {
                        pair2 = TuplesKt.to("thumbnails", "thumbnails");
                    } else {
                        Pair<String, String> pairGuessSubtitleLanguage111 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                        String strComponent113 = pairGuessSubtitleLanguage111.component1();
                        strComponent2 = pairGuessSubtitleLanguage111.component2();
                        if (StringsKt.isBlank(strUnescapeUnicode)) {
                            strUnescapeUnicode = strComponent2;
                        } else {
                            strUnescapeUnicode = strComponent2;
                        }
                        pair2 = TuplesKt.to(strComponent113, strUnescapeUnicode);
                    }
                    String str311114 = (String) pair2.component1();
                    String str311115 = (String) pair2.component2();
                    list3 = targetList2;
                    if (list3 instanceof Collection) {
                        it4 = list3.iterator();
                        do {
                            if (it4.hasNext()) {
                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str311115, str311114));
                                break;
                            }
                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                    } else {
                        it4 = list3.iterator();
                        do {
                            if (it4.hasNext()) {
                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str311115, str311114));
                                break;
                            }
                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                    }
                } else {
                    str18 = str27;
                }
                z = true;
                if (z) {
                    z2 = z;
                    if (StringsKt.contains((CharSequence) strReplace$default2, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, true)) {
                    }
                    str19 = str3;
                } else {
                    z2 = z;
                }
                str20 = str2;
                if (StringsKt.startsWith$default(strReplace$default2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                }
                if (!StringsKt.startsWith$default(strReplace$default2, "//", false, 2, (Object) null)) {
                    str19 = str3;
                    if (!StringsKt.startsWith$default(strReplace$default2, "/", false, 2, (Object) null)) {
                    }
                    if (z2) {
                        pair2 = TuplesKt.to("thumbnails", "thumbnails");
                    } else {
                        Pair<String, String> pairGuessSubtitleLanguage112 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                        String strComponent114 = pairGuessSubtitleLanguage112.component1();
                        strComponent2 = pairGuessSubtitleLanguage112.component2();
                        if (StringsKt.isBlank(strUnescapeUnicode)) {
                            strUnescapeUnicode = strComponent2;
                        } else {
                            strUnescapeUnicode = strComponent2;
                        }
                        pair2 = TuplesKt.to(strComponent114, strUnescapeUnicode);
                    }
                    String str311116 = (String) pair2.component1();
                    String str311117 = (String) pair2.component2();
                    list3 = targetList2;
                    if (list3 instanceof Collection) {
                        it4 = list3.iterator();
                        do {
                            if (it4.hasNext()) {
                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str311117, str311116));
                                break;
                            }
                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                    } else {
                        it4 = list3.iterator();
                        do {
                            if (it4.hasNext()) {
                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str311117, str311116));
                                break;
                            }
                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                    }
                } else {
                    StringBuilder sb12 = new StringBuilder();
                    str19 = str3;
                    sb12.append(str19);
                    sb12.append(strReplace$default2);
                    strReplace$default2 = sb12.toString();
                }
                if (z2) {
                    pair2 = TuplesKt.to("thumbnails", "thumbnails");
                } else {
                    Pair<String, String> pairGuessSubtitleLanguage113 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strReplace$default2, strUnescapeUnicode, str23);
                    String strComponent115 = pairGuessSubtitleLanguage113.component1();
                    strComponent2 = pairGuessSubtitleLanguage113.component2();
                    if (StringsKt.isBlank(strUnescapeUnicode)) {
                        strUnescapeUnicode = strComponent2;
                    } else {
                        strUnescapeUnicode = strComponent2;
                    }
                    pair2 = TuplesKt.to(strComponent115, strUnescapeUnicode);
                }
                String str311118 = (String) pair2.component1();
                String str311119 = (String) pair2.component2();
                list3 = targetList2;
                if (list3 instanceof Collection) {
                    it4 = list3.iterator();
                    do {
                        if (it4.hasNext()) {
                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str311119, str311118));
                            break;
                        }
                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                } else {
                    it4 = list3.iterator();
                    do {
                        if (it4.hasNext()) {
                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default2, str311119, str311118));
                            break;
                        }
                    } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it4.next()).getUrl(), strReplace$default2, true));
                }
            } else {
                str18 = str27;
                str19 = str3;
                str20 = str2;
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
            matcher = matcher4;
            str3 = str19;
            str2 = str20;
            str27 = str18;
        }
        str6 = str3;
        matcher2 = PLAYERJS_SUBTITLE_PATTERN.matcher(str31117);
        while (matcher2.find()) {
            strGroup2 = matcher2.group(1);
            if (strGroup2 == null) {
                str10 = str29;
            } else {
                str10 = strGroup2;
            }
            it2 = StringsKt.split$default((CharSequence) StringsKt.replace$default(str10, "\\/", "/", false, 4, (Object) null), new String[]{","}, false, 0, 6, (Object) null).iterator();
            while (it2.hasNext()) {
                string = StringsKt.trim((CharSequence) it2.next()).toString();
                str11 = string;
                if (!StringsKt.isBlank(str11)) {
                    int iIndexOf$default5 = StringsKt.indexOf$default((CharSequence) str11, AbstractJsonLexerKt.END_LIST, 0, false, 6, (Object) null);
                    if (!StringsKt.startsWith$default(string, "[", false, 2, (Object) null) && iIndexOf$default5 != -1) {
                        String strSubstring = string.substring(1, iIndexOf$default5);
                        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                        String strUnescapeUnicode3 = IframeVideoExtractorNavigationKt.unescapeUnicode(StringsKt.trim((CharSequence) strSubstring).toString());
                        String strSubstring2 = string.substring(iIndexOf$default5 + 1);
                        Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                        pair = new Pair(strUnescapeUnicode3, StringsKt.trim((CharSequence) strSubstring2).toString());
                        str12 = str29;
                    } else {
                        str12 = str29;
                        pair = new Pair(str12, string);
                    }
                    str13 = (String) pair.component1();
                    str14 = (String) pair.component2();
                    if (!StringsKt.startsWith$default(str14, ProxyConfig.MATCH_HTTP, false, 2, (Object) null) || StringsKt.startsWith$default(str14, "//", false, 2, (Object) null)) {
                        if (StringsKt.startsWith$default(str14, "//", false, 2, (Object) null)) {
                            str14 = str6 + str14;
                        }
                        Pair pairGuessSubtitleLanguage$default10 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str14, str13, null, 4, null);
                        str15 = (String) pairGuessSubtitleLanguage$default10.component1();
                        str16 = (String) pairGuessSubtitleLanguage$default10.component2();
                        if (StringsKt.isBlank(str13) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(str13)) {
                            str13 = str16;
                        }
                        list2 = targetList2;
                        if (!(list2 instanceof Collection) && list2.isEmpty()) {
                            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                            break;
                        }
                        it3 = list2.iterator();
                        do {
                            if (!it3.hasNext()) {
                                targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(str14, str13, str15));
                                break;
                            }
                        } while (!StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str14, true));
                    }
                    str29 = str12;
                }
            }
        }
        str7 = str29;
        matcher3 = STANDALONE_SUBTITLE_PATTERN.matcher(str31117);
        while (matcher3.find()) {
            strGroup = matcher3.group(0);
            if (strGroup == null) {
                str8 = str7;
            } else {
                str8 = strGroup;
            }
            strReplace$default = StringsKt.replace$default(str8, "\\/", "/", false, 4, (Object) null);
            list = targetList2;
            if ((list instanceof Collection) || !list.isEmpty()) {
                it = list.iterator();
                while (true) {
                    if (it.hasNext()) {
                        if (StringsKt.equals(((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl(), strReplace$default, true)) {
                        }
                    }
                }
            }
            str9 = strReplace$default;
            if (!StringsKt.contains((CharSequence) str9, (CharSequence) "thumb", true) || StringsKt.contains((CharSequence) str9, (CharSequence) "sprite", true) || StringsKt.contains((CharSequence) str9, (CharSequence) "preview", true) || StringsKt.contains((CharSequence) str9, (CharSequence) "storyboard", true)) {
                pairGuessSubtitleLanguage$default = TuplesKt.to("thumbnails", "thumbnails");
            } else {
                pairGuessSubtitleLanguage$default = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(strReplace$default, null, null, 6, null);
            }
            targetList2.add(new IframeVideoExtractor.ExtractedSubtitle(strReplace$default, (String) pairGuessSubtitleLanguage$default.component2(), (String) pairGuessSubtitleLanguage$default.component1()));
        }
    }
}
