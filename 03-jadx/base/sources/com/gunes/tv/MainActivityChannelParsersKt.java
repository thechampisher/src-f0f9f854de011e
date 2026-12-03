package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.crashlytics.internal.metadata.UserMetadata;
import com.google.firebase.messaging.Constants;
import java.io.File;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlin.text.Typography;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okio.Utf8;
import org.json.JSONArray;
import org.json.JSONObject;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: MainActivityChannelParsers.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000n\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0011\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010$\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\u001a\u0016\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0002\u001a'\u0010\u0003\u001a\u0004\u0018\u00010\u0001*\u00020\u00012\u0012\u0010\u0004\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00010\u0005\"\u00020\u0001H\u0002¢\u0006\u0002\u0010\u0006\u001a'\u0010\u0007\u001a\u0004\u0018\u00010\u0001*\u00020\b2\u0012\u0010\u0004\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00010\u0005\"\u00020\u0001H\u0002¢\u0006\u0002\u0010\t\u001a'\u0010\n\u001a\u0004\u0018\u00010\u0001*\u00020\b2\u0012\u0010\u0004\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00010\u0005\"\u00020\u0001H\u0002¢\u0006\u0002\u0010\t\u001a'\u0010\u000b\u001a\u0004\u0018\u00010\u0001*\u00020\b2\u0012\u0010\u0004\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00010\u0005\"\u00020\u0001H\u0002¢\u0006\u0002\u0010\t\u001a\u001e\u0010\f\u001a\u0010\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u00010\r2\u0006\u0010\u000e\u001a\u00020\u0001H\u0002\u001a\u0010\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0001H\u0002\u001a\u0010\u0010\u0012\u001a\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u0014H\u0002\u001a:\u0010\u0015\u001a\u00020\u0016*\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00012\u0006\u0010\u0019\u001a\u00020\u001a2\u0016\b\u0002\u0010\u001b\u001a\u0010\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u001cH\u0081@¢\u0006\u0002\u0010\u001d\u001a\u0012\u0010\u001e\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u001f\u001a\u00020\u0001H\u0000\u001a\u0010\u0010%\u001a\u00020\u00012\u0006\u0010&\u001a\u00020\u0001H\u0002\u001a\u0012\u0010'\u001a\u0004\u0018\u00010(2\u0006\u0010)\u001a\u00020\u0001H\u0002\u001a6\u0010*\u001a\b\u0012\u0004\u0012\u00020,0+2\u0006\u0010\u001f\u001a\u00020\u00012\u0006\u0010-\u001a\u00020\u00012\u0016\b\u0002\u0010\u001b\u001a\u0010\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u001cH\u0000\u001a>\u0010.\u001a\b\u0012\u0004\u0012\u00020/0+2\u0006\u00100\u001a\u00020\b2\b\u00101\u001a\u0004\u0018\u00010\u00012\b\u00102\u001a\u0004\u0018\u00010\u00012\b\u00103\u001a\u0004\u0018\u00010\u00012\b\u00104\u001a\u0004\u0018\u00010\u0001H\u0002\u001a\u001c\u00105\u001a\b\u0012\u0004\u0012\u00020,0+2\f\u00106\u001a\b\u0012\u0004\u0012\u00020,0+H\u0002\u001a6\u00107\u001a\b\u0012\u0004\u0012\u00020,0+2\u0006\u00108\u001a\u00020\u00012\u0006\u00109\u001a\u00020\u00012\u0016\b\u0002\u0010\u001b\u001a\u0010\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u001cH\u0000\"\u000e\u0010 \u001a\u00020!X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\"\u001a\u00020!X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010#\u001a\u00020!X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010$\u001a\u00020!X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006:"}, d2 = {"extractValue", "", "key", "extractFirstValue", UserMetadata.KEYDATA_FILENAME, "", "(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;", "optFirstNonBlank", "Lorg/json/JSONObject;", "(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;", "optNestedHeaderValue", "optHeaderValue", "parseM3uHeaderLine", "Lkotlin/Pair;", "rawLine", "parseInlineUrlHeaders", "Lcom/gunes/tv/InlineUrlHeaders;", "rawUrl", "decodeBytesWithFallback", "bytes", "", "parseM3u8", "Lcom/gunes/tv/M3u8Data;", "Lcom/gunes/tv/MainActivity;", "source", "isFile", "", "defaultHeaders", "", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;ZLjava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "extractEpgUrlFromJsonPayload", "json", "JSON_TRAILING_COMMA_ARRAY_REGEX", "Lkotlin/text/Regex;", "JSON_TRAILING_COMMA_OBJECT_REGEX", "JSON_MISSING_COMMA_BEFORE_QUOTE_REGEX", "JSON_MISSING_COMMA_BETWEEN_OBJECTS_REGEX", "repairCommonJsonSyntaxErrors", TvContractCompat.PARAM_INPUT, "extractChannelArrayLenient", "Lorg/json/JSONArray;", "jsonString", "parseChannels", "", "Lcom/gunes/tv/Channel;", "sourceUrl", "extractChannelStreamSourcesFromJson", "Lcom/gunes/tv/ChannelStreamSource;", "jsonObject", "defaultUserAgent", "defaultReferer", "defaultOrigin", "defaultCookie", "mergeDuplicateChannelsWithBackups", "rawChannels", "parseHtmlChannels", "html", "providerName", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityChannelParsersKt {
    private static final Regex JSON_TRAILING_COMMA_ARRAY_REGEX = new Regex(",\\s*]");
    private static final Regex JSON_TRAILING_COMMA_OBJECT_REGEX = new Regex(",\\s*\\}");
    private static final Regex JSON_MISSING_COMMA_BEFORE_QUOTE_REGEX = new Regex("([\"\\d\\]}]|true|false|null)[ \\t]*\\r?\\n([ \\t]*\")");
    private static final Regex JSON_MISSING_COMMA_BETWEEN_OBJECTS_REGEX = new Regex("(\\})[ \\t]*\\r?\\n([ \\t]*\\{)");

    /* JADX INFO: Access modifiers changed from: private */
    public static final String extractValue(String str, String str2) {
        String strGroup;
        Matcher matcher = Pattern.compile(Pattern.quote(str2) + "\\s*=\\s*\"([^\"]*)\"").matcher(str);
        if (!matcher.find() || (strGroup = matcher.group(1)) == null) {
            return null;
        }
        return StringsKt.trim((CharSequence) strGroup).toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String extractFirstValue(String str, String... strArr) {
        int length = strArr.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                return null;
            }
            String strExtractValue = extractValue(str, strArr[i]);
            if (strExtractValue != null) {
                String str2 = strExtractValue.length() > 0 ? strExtractValue : null;
                if (str2 != null) {
                    return str2;
                }
            }
            i++;
        }
    }

    private static final String optNestedHeaderValue(JSONObject jSONObject, String... strArr) {
        String strOptFirstNonBlank;
        Iterator it = CollectionsKt.listOf((Object[]) new String[]{"headers", "httpHeaders", "requestHeaders"}).iterator();
        while (it.hasNext()) {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject((String) it.next());
            if (jSONObjectOptJSONObject != null && (strOptFirstNonBlank = optFirstNonBlank(jSONObjectOptJSONObject, (String[]) Arrays.copyOf(strArr, strArr.length))) != null) {
                return strOptFirstNonBlank;
            }
        }
        return null;
    }

    private static final String optHeaderValue(JSONObject jSONObject, String... strArr) {
        String strOptFirstNonBlank = optFirstNonBlank(jSONObject, (String[]) Arrays.copyOf(strArr, strArr.length));
        return strOptFirstNonBlank == null ? optNestedHeaderValue(jSONObject, (String[]) Arrays.copyOf(strArr, strArr.length)) : strOptFirstNonBlank;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Pair<String, String> parseM3uHeaderLine(String str) {
        String m3uHeaderLine$valueAfterEquals;
        String string = StringsKt.trim((CharSequence) str).toString();
        if (string.length() == 0) {
            return null;
        }
        String lowerCase = string.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (StringsKt.startsWith$default(lowerCase, "#ext-x-user-agent:", false, 2, (Object) null)) {
            String m3uHeaderLine$valueAfterColon = parseM3uHeaderLine$valueAfterColon(string);
            if (m3uHeaderLine$valueAfterColon != null) {
                return TuplesKt.to("User-Agent", m3uHeaderLine$valueAfterColon);
            }
            return null;
        }
        if (StringsKt.startsWith$default(lowerCase, "#ext-x-referer:", false, 2, (Object) null)) {
            String m3uHeaderLine$valueAfterColon2 = parseM3uHeaderLine$valueAfterColon(string);
            if (m3uHeaderLine$valueAfterColon2 != null) {
                return TuplesKt.to(HttpHeaders.REFERER, m3uHeaderLine$valueAfterColon2);
            }
            return null;
        }
        if (StringsKt.startsWith$default(lowerCase, "#ext-x-origin:", false, 2, (Object) null)) {
            String m3uHeaderLine$valueAfterColon3 = parseM3uHeaderLine$valueAfterColon(string);
            if (m3uHeaderLine$valueAfterColon3 != null) {
                return TuplesKt.to(HttpHeaders.ORIGIN, m3uHeaderLine$valueAfterColon3);
            }
            return null;
        }
        if (StringsKt.startsWith$default(lowerCase, "#ext-x-cookie:", false, 2, (Object) null)) {
            String m3uHeaderLine$valueAfterColon4 = parseM3uHeaderLine$valueAfterColon(string);
            if (m3uHeaderLine$valueAfterColon4 != null) {
                return TuplesKt.to(HttpHeaders.COOKIE, m3uHeaderLine$valueAfterColon4);
            }
            return null;
        }
        if (StringsKt.startsWith$default(lowerCase, "#extvlcopt:http-user-agent=", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "#kodiprop:http-user-agent=", false, 2, (Object) null)) {
            String m3uHeaderLine$valueAfterEquals2 = parseM3uHeaderLine$valueAfterEquals(string);
            if (m3uHeaderLine$valueAfterEquals2 != null) {
                return TuplesKt.to("User-Agent", m3uHeaderLine$valueAfterEquals2);
            }
            return null;
        }
        if (StringsKt.startsWith$default(lowerCase, "#extvlcopt:http-referrer=", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "#extvlcopt:http-referer=", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "#kodiprop:http-referrer=", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "#kodiprop:http-referer=", false, 2, (Object) null)) {
            String m3uHeaderLine$valueAfterEquals3 = parseM3uHeaderLine$valueAfterEquals(string);
            if (m3uHeaderLine$valueAfterEquals3 != null) {
                return TuplesKt.to(HttpHeaders.REFERER, m3uHeaderLine$valueAfterEquals3);
            }
            return null;
        }
        if (StringsKt.startsWith$default(lowerCase, "#extvlcopt:http-origin=", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "#kodiprop:http-origin=", false, 2, (Object) null)) {
            String m3uHeaderLine$valueAfterEquals4 = parseM3uHeaderLine$valueAfterEquals(string);
            if (m3uHeaderLine$valueAfterEquals4 != null) {
                return TuplesKt.to(HttpHeaders.ORIGIN, m3uHeaderLine$valueAfterEquals4);
            }
            return null;
        }
        if ((StringsKt.startsWith$default(lowerCase, "#extvlcopt:http-cookie=", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "#kodiprop:http-cookie=", false, 2, (Object) null)) && (m3uHeaderLine$valueAfterEquals = parseM3uHeaderLine$valueAfterEquals(string)) != null) {
            return TuplesKt.to(HttpHeaders.COOKIE, m3uHeaderLine$valueAfterEquals);
        }
        return null;
    }

    private static final String parseM3uHeaderLine$valueAfterColon(String str) {
        String string = StringsKt.trim((CharSequence) StringsKt.substringAfter(str, AbstractJsonLexerKt.COLON, "")).toString();
        if (string.length() > 0) {
            return string;
        }
        return null;
    }

    private static final String parseM3uHeaderLine$valueAfterEquals(String str) {
        String string = StringsKt.trim((CharSequence) StringsKt.substringAfter(str, '=', "")).toString();
        if (string.length() > 0) {
            return string;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static final InlineUrlHeaders parseInlineUrlHeaders(String str) throws UnsupportedEncodingException {
        String string = StringsKt.trim((CharSequence) str).toString();
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) string, '|', 0, false, 6, (Object) null);
        if (iIndexOf$default == -1) {
            return new InlineUrlHeaders(string, MapsKt.emptyMap());
        }
        String strSubstring = string.substring(0, iIndexOf$default);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        String string2 = StringsKt.trim((CharSequence) strSubstring).toString();
        String strSubstring2 = string.substring(iIndexOf$default + 1);
        Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
        String string3 = StringsKt.trim((CharSequence) strSubstring2).toString();
        String str2 = string2;
        if (str2.length() != 0) {
            String str3 = string3;
            if (str3.length() != 0) {
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                for (String str4 : StringsKt.split$default((CharSequence) str3, new char[]{Typography.amp}, false, 0, 6, (Object) null)) {
                    int iIndexOf$default2 = StringsKt.indexOf$default((CharSequence) str4, '=', 0, false, 6, (Object) null);
                    if (iIndexOf$default2 > 0) {
                        String strSubstring3 = str4.substring(0, iIndexOf$default2);
                        Intrinsics.checkNotNullExpressionValue(strSubstring3, "substring(...)");
                        String strSubstring4 = str4.substring(iIndexOf$default2 + 1);
                        Intrinsics.checkNotNullExpressionValue(strSubstring4, "substring(...)");
                        String strDecode = URLDecoder.decode(strSubstring3, StandardCharsets.UTF_8.name());
                        Intrinsics.checkNotNullExpressionValue(strDecode, "decode(...)");
                        String string4 = StringsKt.trim((CharSequence) strDecode).toString();
                        String strDecode2 = URLDecoder.decode(strSubstring4, StandardCharsets.UTF_8.name());
                        Intrinsics.checkNotNullExpressionValue(strDecode2, "decode(...)");
                        String string5 = StringsKt.trim((CharSequence) strDecode2).toString();
                        if (string4.length() != 0 && string5.length() != 0) {
                            String lowerCase = string4.toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                            switch (lowerCase.hashCode()) {
                                case -1354757532:
                                    if (lowerCase.equals("cookie")) {
                                        linkedHashMap.put(HttpHeaders.COOKIE, string5);
                                    }
                                    break;
                                case -1127124704:
                                    if (lowerCase.equals("channel_cookie")) {
                                        linkedHashMap.put(HttpHeaders.COOKIE, string5);
                                    }
                                    break;
                                case -1010752549:
                                    if (lowerCase.equals("channel_referrer")) {
                                        linkedHashMap.put(HttpHeaders.REFERER, string5);
                                    }
                                    break;
                                case -1008619738:
                                    if (lowerCase.equals("origin")) {
                                        linkedHashMap.put(HttpHeaders.ORIGIN, string5);
                                    }
                                    break;
                                case -780986910:
                                    if (lowerCase.equals("channel_origin")) {
                                        linkedHashMap.put(HttpHeaders.ORIGIN, string5);
                                    }
                                    break;
                                case -722568161:
                                    if (lowerCase.equals("referrer")) {
                                        linkedHashMap.put(HttpHeaders.REFERER, string5);
                                    }
                                    break;
                                case -448247311:
                                    if (lowerCase.equals("channel_referer")) {
                                        linkedHashMap.put(HttpHeaders.REFERER, string5);
                                    }
                                    break;
                                case 3724:
                                    if (lowerCase.equals("ua")) {
                                        linkedHashMap.put("User-Agent", string5);
                                    }
                                    break;
                                case 340983322:
                                    if (lowerCase.equals("useragent")) {
                                        linkedHashMap.put("User-Agent", string5);
                                    }
                                    break;
                                case 486342275:
                                    if (lowerCase.equals("user-agent")) {
                                        linkedHashMap.put("User-Agent", string5);
                                    }
                                    break;
                                case 952189583:
                                    if (lowerCase.equals("cookies")) {
                                        linkedHashMap.put(HttpHeaders.COOKIE, string5);
                                    }
                                    break;
                                case 1085069613:
                                    if (lowerCase.equals("referer")) {
                                        linkedHashMap.put(HttpHeaders.REFERER, string5);
                                    }
                                    break;
                                case 1917799825:
                                    if (lowerCase.equals("user_agent")) {
                                        linkedHashMap.put("User-Agent", string5);
                                    }
                                    break;
                            }
                        }
                    }
                }
                if (str2.length() != 0) {
                    string = str2;
                }
                return new InlineUrlHeaders(string, linkedHashMap);
            }
        }
        return new InlineUrlHeaders(string, MapsKt.emptyMap());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String decodeBytesWithFallback(byte[] bArr) {
        if (bArr.length == 0) {
            return "";
        }
        try {
            try {
                try {
                    String string = StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT).decode(ByteBuffer.wrap(bArr)).toString();
                    Intrinsics.checkNotNull(string);
                    return string;
                } catch (Exception unused) {
                    Charset ISO_8859_1 = StandardCharsets.ISO_8859_1;
                    Intrinsics.checkNotNullExpressionValue(ISO_8859_1, "ISO_8859_1");
                    return new String(bArr, ISO_8859_1);
                }
            } catch (Exception unused2) {
                Charset charsetForName = Charset.forName("ISO-8859-9");
                Intrinsics.checkNotNullExpressionValue(charsetForName, "forName(...)");
                return new String(bArr, charsetForName);
            }
        } catch (Exception unused3) {
            Charset charsetForName2 = Charset.forName("windows-1254");
            Intrinsics.checkNotNullExpressionValue(charsetForName2, "forName(...)");
            return new String(bArr, charsetForName2);
        }
    }

    public static /* synthetic */ Object parseM3u8$default(MainActivity mainActivity, String str, boolean z, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            map = null;
        }
        return parseM3u8(mainActivity, str, z, map, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelParsersKt$parseM3u8$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityChannelParsers.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/M3u8Data;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelParsersKt$parseM3u8$2", f = "MainActivityChannelParsers.kt", i = {}, l = {167}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super M3u8Data>, Object> {
        final /* synthetic */ Map<String, String> $defaultHeaders;
        final /* synthetic */ boolean $isFile;
        final /* synthetic */ String $source;
        final /* synthetic */ MainActivity $this_parseM3u8;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(boolean z, String str, MainActivity mainActivity, Map<String, String> map, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$isFile = z;
            this.$source = str;
            this.$this_parseM3u8 = mainActivity;
            this.$defaultHeaders = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$isFile, this.$source, this.$this_parseM3u8, this.$defaultHeaders, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super M3u8Data> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:100:0x0268  */
        /* JADX WARN: Code duplicated, block: B:102:0x026b A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:104:0x0274  */
        /* JADX WARN: Code duplicated, block: B:105:0x0275  */
        /* JADX WARN: Code duplicated, block: B:107:0x0278  */
        /* JADX WARN: Code duplicated, block: B:108:0x027a A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:111:0x0285  */
        /* JADX WARN: Code duplicated, block: B:113:0x0289  */
        /* JADX WARN: Code duplicated, block: B:114:0x028c A[PHI: r11
          0x028c: PHI (r11v25 java.lang.String) = (r11v13 java.lang.String), (r11v27 java.lang.String) binds: [B:113:0x0289, B:106:0x0276] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:115:0x028f  */
        /* JADX WARN: Code duplicated, block: B:117:0x0293  */
        /* JADX WARN: Code duplicated, block: B:118:0x0295 A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:123:0x02a7  */
        /* JADX WARN: Code duplicated, block: B:125:0x02aa  */
        /* JADX WARN: Code duplicated, block: B:126:0x02ad  */
        /* JADX WARN: Code duplicated, block: B:127:0x02b0  */
        /* JADX WARN: Code duplicated, block: B:130:0x02be A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:137:0x02da A[PHI: r9
          0x02da: PHI (r9v10 java.lang.String) = (r9v9 java.lang.String), (r9v40 java.lang.String), (r9v42 java.lang.String), (r9v44 java.lang.String) binds: [B:129:0x02bc, B:131:0x02c4, B:133:0x02cc, B:135:0x02d0] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:140:0x02e8 A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:147:0x0304 A[PHI: r9
          0x0304: PHI (r9v14 java.lang.String) = (r9v13 java.lang.String), (r9v34 java.lang.String), (r9v36 java.lang.String), (r9v38 java.lang.String) binds: [B:139:0x02e6, B:141:0x02ee, B:143:0x02f6, B:145:0x02fa] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:150:0x0312 A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:157:0x032e A[PHI: r9
          0x032e: PHI (r9v18 java.lang.String) = (r9v17 java.lang.String), (r9v28 java.lang.String), (r9v30 java.lang.String), (r9v32 java.lang.String) binds: [B:149:0x0310, B:151:0x0318, B:153:0x0320, B:155:0x0324] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:160:0x033c A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:162:0x0344 A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:167:0x0358 A[PHI: r8
          0x0358: PHI (r8v19 java.lang.String) = (r8v18 java.lang.String), (r8v21 java.lang.String), (r8v23 java.lang.String) binds: [B:161:0x0342, B:163:0x034a, B:165:0x034e] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:168:0x035b  */
        /* JADX WARN: Code duplicated, block: B:171:0x0375 A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:173:0x038d  */
        /* JADX WARN: Code duplicated, block: B:174:0x038e  */
        /* JADX WARN: Code duplicated, block: B:176:0x0393  */
        /* JADX WARN: Code duplicated, block: B:181:0x03aa  */
        /* JADX WARN: Code duplicated, block: B:182:0x03ad  */
        /* JADX WARN: Code duplicated, block: B:185:0x03b9  */
        /* JADX WARN: Code duplicated, block: B:186:0x03bc  */
        /* JADX WARN: Code duplicated, block: B:188:0x03e4  */
        /* JADX WARN: Code duplicated, block: B:190:0x03ee  */
        /* JADX WARN: Code duplicated, block: B:194:0x0408 A[Catch: Exception -> 0x0022, TRY_LEAVE, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:203:0x0103 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:204:0x0113 A[EDGE_INSN: B:204:0x0113->B:50:0x0113 BREAK  A[LOOP:0: B:42:0x00df->B:206:0x00df], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:205:0x0113 A[EDGE_INSN: B:205:0x0113->B:50:0x0113 BREAK  A[LOOP:0: B:42:0x00df->B:206:0x00df], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:207:0x00df A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:212:0x019d A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:213:0x01b5 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:214:0x01ba A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:215:0x01af A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:31:0x0083  */
        /* JADX WARN: Code duplicated, block: B:41:0x00a4 A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:45:0x00e7 A[Catch: Exception -> 0x0022, TRY_ENTER, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:47:0x00fd A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:53:0x011a A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:55:0x0130 A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:58:0x0145 A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:60:0x015b A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:61:0x0173 A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:70:0x019f A[Catch: Exception -> 0x0022, EDGE_INSN: B:70:0x019f->B:78:0x01be BREAK  A[LOOP:2: B:56:0x013f->B:216:0x013f], TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:71:0x01a2 A[EDGE_INSN: B:71:0x01a2->B:78:0x01be BREAK  A[LOOP:2: B:56:0x013f->B:216:0x013f]] */
        /* JADX WARN: Code duplicated, block: B:79:0x01c0 A[Catch: Exception -> 0x0022, TRY_LEAVE, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:87:0x01ec  */
        /* JADX WARN: Code duplicated, block: B:90:0x0218 A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:92:0x0227  */
        /* JADX WARN: Code duplicated, block: B:93:0x022a  */
        /* JADX WARN: Code duplicated, block: B:97:0x024b A[Catch: Exception -> 0x0022, TryCatch #2 {Exception -> 0x0022, blocks: (B:5:0x001b, B:38:0x009f, B:41:0x00a4, B:42:0x00df, B:45:0x00e7, B:47:0x00fd, B:49:0x0103, B:51:0x0114, B:53:0x011a, B:55:0x0130, B:56:0x013f, B:58:0x0145, B:60:0x015b, B:73:0x01a7, B:61:0x0173, B:63:0x0184, B:67:0x0194, B:70:0x019f, B:79:0x01c0, B:82:0x01db, B:84:0x01e4, B:88:0x01ed, B:90:0x0218, B:95:0x0230, B:97:0x024b, B:99:0x0253, B:102:0x026b, B:118:0x0295, B:120:0x029e, B:128:0x02b2, B:130:0x02be, B:132:0x02c6, B:135:0x02d0, B:138:0x02dc, B:140:0x02e8, B:142:0x02f0, B:145:0x02fa, B:148:0x0306, B:150:0x0312, B:152:0x031a, B:155:0x0324, B:158:0x0330, B:160:0x033c, B:162:0x0344, B:165:0x034e, B:169:0x035d, B:171:0x0375, B:178:0x0399, B:183:0x03af, B:187:0x03be, B:191:0x03f4, B:108:0x027a, B:192:0x0402, B:194:0x0408, B:12:0x0030, B:14:0x0034, B:16:0x003e, B:18:0x0054, B:20:0x0061, B:26:0x0069, B:27:0x006c, B:28:0x006d, B:30:0x007a, B:32:0x0085, B:34:0x008f, B:35:0x0093, B:19:0x0056, B:24:0x0067), top: B:202:0x0017, inners: #0, #1 }] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objExecuteCronetRequest;
            String strDecodeBytesWithFallback;
            String str;
            ArrayList arrayList;
            LinkedHashMap linkedHashMap;
            List<String> listLines;
            Iterator<String> it;
            String str2;
            int i;
            String string;
            int i2;
            boolean z;
            LinkedHashMap linkedHashMap2;
            String str3;
            int i3;
            InlineUrlHeaders inlineUrlHeaders;
            String strExtractFirstValue;
            String str4;
            String strExtractFirstValue2;
            String strExtractValue;
            String strExtractValue2;
            ArrayList arrayList2;
            String str5;
            String strExtractValue3;
            int iLastIndexOf$default;
            String string2;
            String str6;
            String str7;
            String str8;
            String str9;
            String str10;
            String str11;
            String str12;
            String str13;
            String str14;
            String str15;
            String lowerCase;
            String str16;
            String strExtractValue4;
            String str17;
            String str18;
            String lowerCase2;
            String str19;
            String str20;
            int i4;
            String string3;
            Pair m3uHeaderLine;
            int i5;
            int i6;
            String string4;
            Pair m3uHeaderLine2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i7 = this.label;
            int i8 = 2;
            boolean z2 = false;
            String str21 = null;
            try {
                if (i7 == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.$isFile) {
                        if (StringsKt.startsWith$default(this.$source, "content://", false, 2, (Object) null)) {
                            InputStream inputStreamOpenInputStream = this.$this_parseM3u8.getApplicationContext().getContentResolver().openInputStream(Uri.parse(this.$source));
                            if (inputStreamOpenInputStream != null) {
                                InputStream inputStream = inputStreamOpenInputStream;
                                try {
                                    strDecodeBytesWithFallback = MainActivityChannelParsersKt.decodeBytesWithFallback(ByteStreamsKt.readBytes(inputStream));
                                    CloseableKt.closeFinally(inputStream, null);
                                    str = strDecodeBytesWithFallback;
                                } catch (Throwable th) {
                                    try {
                                        throw th;
                                    } catch (Throwable th2) {
                                        CloseableKt.closeFinally(inputStream, th);
                                        throw th2;
                                    }
                                }
                            } else {
                                str = null;
                            }
                        } else {
                            File file = new File(this.$source);
                            if (file.exists()) {
                                strDecodeBytesWithFallback = MainActivityChannelParsersKt.decodeBytesWithFallback(FilesKt.readBytes(file));
                                str = strDecodeBytesWithFallback;
                            } else {
                                str = null;
                            }
                        }
                    } else {
                        MainActivity mainActivity = this.$this_parseM3u8;
                        String str22 = this.$source;
                        Map<String, String> mapEmptyMap = this.$defaultHeaders;
                        if (mapEmptyMap == null) {
                            mapEmptyMap = MapsKt.emptyMap();
                        }
                        this.label = 1;
                        objExecuteCronetRequest = MainActivityChannelFetchKt.executeCronetRequest(mainActivity, str22, mapEmptyMap, this);
                        if (objExecuteCronetRequest == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    if (str != null) {
                        Map<String, String> map = this.$defaultHeaders;
                        arrayList = new ArrayList();
                        linkedHashMap = new LinkedHashMap();
                        listLines = StringsKt.lines(StringsKt.replace$default(StringsKt.replace$default(str, "\r\n", "\n", false, 4, (Object) null), "\r", "\n", false, 4, (Object) null));
                        it = listLines.iterator();
                        while (true) {
                            str2 = "#EXTINF";
                            if (it.hasNext()) {
                                break;
                            }
                            string4 = StringsKt.trim((CharSequence) it.next()).toString();
                            if (!StringsKt.startsWith$default(string4, "#EXTINF", false, 2, (Object) null)) {
                                break;
                            }
                            m3uHeaderLine2 = MainActivityChannelParsersKt.parseM3uHeaderLine(string4);
                            if (m3uHeaderLine2 != null) {
                                linkedHashMap.put((String) m3uHeaderLine2.component1(), (String) m3uHeaderLine2.component2());
                            }
                        }
                        i = 0;
                        while (i < listLines.size()) {
                            string = StringsKt.trim((CharSequence) listLines.get(i)).toString();
                            if (StringsKt.startsWith$default(string, str2, z2, i8, (Object) str21)) {
                                linkedHashMap2 = new LinkedHashMap();
                                str3 = str21;
                                i3 = i + 1;
                                while (true) {
                                    if (i3 < listLines.size()) {
                                        listLines = listLines;
                                        break;
                                    }
                                    string3 = StringsKt.trim((CharSequence) listLines.get(i3)).toString();
                                    m3uHeaderLine = MainActivityChannelParsersKt.parseM3uHeaderLine(string3);
                                    if (m3uHeaderLine != null) {
                                        linkedHashMap2.put((String) m3uHeaderLine.component1(), (String) m3uHeaderLine.component2());
                                        i5 = i3;
                                        listLines = listLines;
                                        i6 = i;
                                    } else {
                                        i5 = i3;
                                        listLines = listLines;
                                        i6 = i;
                                        if (!StringsKt.startsWith$default(string3, "#", false, 2, (Object) null) || string3.length() <= 0) {
                                            if (StringsKt.startsWith$default(string3, str2, false, 2, (Object) null)) {
                                                if (str3 == null) {
                                                    i = i6;
                                                    break;
                                                }
                                                i = i5 - 1;
                                                break;
                                            }
                                        } else {
                                            if (str3 == null) {
                                                str3 = string3;
                                                i = i5;
                                            }
                                            i3 = i5 + 1;
                                            if (i3 == listLines.size()) {
                                                i = i3;
                                            }
                                        }
                                    }
                                    i = i6;
                                    i3 = i5 + 1;
                                    if (i3 == listLines.size()) {
                                        i = i3;
                                    }
                                }
                                if (str3 != null) {
                                    inlineUrlHeaders = MainActivityChannelParsersKt.parseInlineUrlHeaders(str3);
                                    strExtractFirstValue = MainActivityChannelParsersKt.extractFirstValue(string, "channel-id", "channel_id", "gunes-id", "gunes_id");
                                    if (strExtractFirstValue != null || strExtractFirstValue.length() <= 0 || StringsKt.equals(strExtractFirstValue, "test", true)) {
                                        strExtractFirstValue = null;
                                    }
                                    str4 = strExtractFirstValue;
                                    strExtractFirstValue2 = MainActivityChannelParsersKt.extractFirstValue(string, "tvg-id", "epg-id", "epg_id", "xmltv-id", "xmltv_id");
                                    strExtractValue = MainActivityChannelParsersKt.extractValue(string, "tvg-name");
                                    strExtractValue2 = MainActivityChannelParsersKt.extractValue(string, "tvg-logo");
                                    if (strExtractValue2 != null) {
                                        arrayList2 = arrayList;
                                        str5 = strExtractValue;
                                        String str23 = StringsKt.startsWith$default(strExtractValue2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null) ? strExtractValue2 : null;
                                        strExtractValue3 = MainActivityChannelParsersKt.extractValue(string, "group-title");
                                        iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) string, AbstractJsonLexerKt.COMMA, 0, false, 6, (Object) null);
                                        if (iLastIndexOf$default != -1 || string.length() <= (i4 = iLastIndexOf$default + 1)) {
                                            string2 = null;
                                        } else {
                                            String strSubstring = string.substring(i4);
                                            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                                            string2 = StringsKt.trim((CharSequence) strSubstring).toString();
                                        }
                                        if (string2 != null) {
                                            if (string2.length() > 0) {
                                                string2 = null;
                                            }
                                            if (string2 == null) {
                                                if (str5 != null) {
                                                    str5 = null;
                                                } else {
                                                    str5 = null;
                                                }
                                                if (str5 == null) {
                                                    string2 = "İsimsiz Kanal";
                                                    str6 = string2;
                                                } else {
                                                    str6 = str5;
                                                }
                                            } else {
                                                str6 = string2;
                                            }
                                        } else {
                                            if (str5 != null || str5.length() <= 0) {
                                                str5 = null;
                                            }
                                            if (str5 == null) {
                                                string2 = "İsimsiz Kanal";
                                                str6 = string2;
                                            } else {
                                                str6 = str5;
                                            }
                                        }
                                        if (str4 == null) {
                                            if (strExtractFirstValue2 != null || strExtractFirstValue2.length() <= 0 || StringsKt.equals(strExtractFirstValue2, "test", true)) {
                                                str20 = null;
                                            } else {
                                                str20 = strExtractFirstValue2;
                                            }
                                            if (str20 == null) {
                                                str7 = str6;
                                            } else {
                                                str7 = str20;
                                            }
                                        } else {
                                            str7 = str4;
                                        }
                                        str8 = inlineUrlHeaders.getHeaders().get("User-Agent");
                                        if (str8 == null || (str8 = (String) linkedHashMap2.get("User-Agent")) != null || (str8 = (String) linkedHashMap.get("User-Agent")) != null) {
                                            str9 = str8;
                                        } else if (map != null) {
                                            str8 = map.get("User-Agent");
                                            str9 = str8;
                                        } else {
                                            str9 = null;
                                        }
                                        str10 = inlineUrlHeaders.getHeaders().get(HttpHeaders.REFERER);
                                        if (str10 == null || (str10 = (String) linkedHashMap2.get(HttpHeaders.REFERER)) != null || (str10 = (String) linkedHashMap.get(HttpHeaders.REFERER)) != null) {
                                            str11 = str10;
                                        } else if (map != null) {
                                            str10 = map.get(HttpHeaders.REFERER);
                                            str11 = str10;
                                        } else {
                                            str11 = null;
                                        }
                                        str12 = inlineUrlHeaders.getHeaders().get(HttpHeaders.ORIGIN);
                                        if (str12 == null || (str12 = (String) linkedHashMap2.get(HttpHeaders.ORIGIN)) != null || (str12 = (String) linkedHashMap.get(HttpHeaders.ORIGIN)) != null) {
                                            str13 = str12;
                                        } else if (map != null) {
                                            str12 = map.get(HttpHeaders.ORIGIN);
                                            str13 = str12;
                                        } else {
                                            str13 = null;
                                        }
                                        str14 = inlineUrlHeaders.getHeaders().get(HttpHeaders.COOKIE);
                                        if (str14 == null) {
                                            str19 = (String) linkedHashMap2.get(HttpHeaders.COOKIE);
                                            if (str19 == null || (str19 = (String) linkedHashMap.get(HttpHeaders.COOKIE)) != null) {
                                                str15 = str19;
                                            } else if (map != null) {
                                                str19 = map.get(HttpHeaders.COOKIE);
                                                str15 = str19;
                                            } else {
                                                str15 = null;
                                            }
                                        } else {
                                            str15 = str14;
                                        }
                                        lowerCase = inlineUrlHeaders.getUrl().toLowerCase(Locale.ROOT);
                                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                        if (StringsKt.endsWith$default(lowerCase, ".mp4", false, 2, (Object) null)) {
                                            str21 = null;
                                            z = false;
                                            i2 = 2;
                                        } else {
                                            lowerCase2 = inlineUrlHeaders.getUrl().toLowerCase(Locale.ROOT);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                            str21 = null;
                                            z = false;
                                            i2 = 2;
                                            if (StringsKt.endsWith$default(lowerCase2, ".mkv", false, 2, (Object) null)) {
                                                str16 = "live";
                                            }
                                            String str24 = str16;
                                            String url = inlineUrlHeaders.getUrl();
                                            strExtractValue4 = MainActivityChannelParsersKt.extractValue(string, "tvg-country");
                                            if (strExtractValue4 == null) {
                                                str17 = "Diğer";
                                            } else {
                                                str17 = strExtractValue4;
                                            }
                                            int size = arrayList2.size() + 1;
                                            if (strExtractValue3 == null) {
                                                str18 = "Diğer";
                                            } else {
                                                str18 = strExtractValue3;
                                            }
                                            arrayList = arrayList2;
                                            arrayList.add(new Channel(str7, str6, url, str17, size, str23, str18, str9, str11, str13, str24, null, strExtractFirstValue2, null, str15, null, null, null, false, null, null, null, null, 8366080, null));
                                        }
                                        str16 = "movie";
                                        String str25 = str16;
                                        String url2 = inlineUrlHeaders.getUrl();
                                        strExtractValue4 = MainActivityChannelParsersKt.extractValue(string, "tvg-country");
                                        if (strExtractValue4 == null) {
                                            str17 = "Diğer";
                                        } else {
                                            str17 = strExtractValue4;
                                        }
                                        int size2 = arrayList2.size() + 1;
                                        if (strExtractValue3 == null) {
                                            str18 = "Diğer";
                                        } else {
                                            str18 = strExtractValue3;
                                        }
                                        arrayList = arrayList2;
                                        arrayList.add(new Channel(str7, str6, url2, str17, size2, str23, str18, str9, str11, str13, str25, null, strExtractFirstValue2, null, str15, null, null, null, false, null, null, null, null, 8366080, null));
                                    } else {
                                        arrayList2 = arrayList;
                                        str5 = strExtractValue;
                                    }
                                    strExtractValue3 = MainActivityChannelParsersKt.extractValue(string, "group-title");
                                    iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) string, AbstractJsonLexerKt.COMMA, 0, false, 6, (Object) null);
                                    if (iLastIndexOf$default != -1) {
                                        string2 = null;
                                    } else {
                                        string2 = null;
                                    }
                                    if (string2 != null) {
                                        if (str5 != null) {
                                            str5 = null;
                                        } else {
                                            str5 = null;
                                        }
                                        if (str5 == null) {
                                            string2 = "İsimsiz Kanal";
                                            str6 = string2;
                                        } else {
                                            str6 = str5;
                                        }
                                    } else {
                                        if (string2.length() > 0) {
                                            string2 = null;
                                        }
                                        if (string2 == null) {
                                            if (str5 != null) {
                                                str5 = null;
                                            } else {
                                                str5 = null;
                                            }
                                            if (str5 == null) {
                                                string2 = "İsimsiz Kanal";
                                                str6 = string2;
                                            } else {
                                                str6 = str5;
                                            }
                                        } else {
                                            str6 = string2;
                                        }
                                    }
                                    if (str4 == null) {
                                        if (strExtractFirstValue2 != null) {
                                            str20 = null;
                                        } else {
                                            str20 = null;
                                        }
                                        if (str20 == null) {
                                            str7 = str6;
                                        } else {
                                            str7 = str20;
                                        }
                                    } else {
                                        str7 = str4;
                                    }
                                    str8 = inlineUrlHeaders.getHeaders().get("User-Agent");
                                    if (str8 == null) {
                                        str9 = str8;
                                    } else {
                                        str9 = str8;
                                    }
                                    str10 = inlineUrlHeaders.getHeaders().get(HttpHeaders.REFERER);
                                    if (str10 == null) {
                                        str11 = str10;
                                    } else {
                                        str11 = str10;
                                    }
                                    str12 = inlineUrlHeaders.getHeaders().get(HttpHeaders.ORIGIN);
                                    if (str12 == null) {
                                        str13 = str12;
                                    } else {
                                        str13 = str12;
                                    }
                                    str14 = inlineUrlHeaders.getHeaders().get(HttpHeaders.COOKIE);
                                    if (str14 == null) {
                                        str19 = (String) linkedHashMap2.get(HttpHeaders.COOKIE);
                                        if (str19 == null) {
                                            str15 = str19;
                                        } else {
                                            str15 = str19;
                                        }
                                    } else {
                                        str15 = str14;
                                    }
                                    lowerCase = inlineUrlHeaders.getUrl().toLowerCase(Locale.ROOT);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                    if (StringsKt.endsWith$default(lowerCase, ".mp4", false, 2, (Object) null)) {
                                        lowerCase2 = inlineUrlHeaders.getUrl().toLowerCase(Locale.ROOT);
                                        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                        str21 = null;
                                        z = false;
                                        i2 = 2;
                                        if (StringsKt.endsWith$default(lowerCase2, ".mkv", false, 2, (Object) null)) {
                                            str16 = "live";
                                        }
                                        String str26 = str16;
                                        String url3 = inlineUrlHeaders.getUrl();
                                        strExtractValue4 = MainActivityChannelParsersKt.extractValue(string, "tvg-country");
                                        if (strExtractValue4 == null) {
                                            str17 = "Diğer";
                                        } else {
                                            str17 = strExtractValue4;
                                        }
                                        int size3 = arrayList2.size() + 1;
                                        if (strExtractValue3 == null) {
                                            str18 = "Diğer";
                                        } else {
                                            str18 = strExtractValue3;
                                        }
                                        arrayList = arrayList2;
                                        arrayList.add(new Channel(str7, str6, url3, str17, size3, str23, str18, str9, str11, str13, str26, null, strExtractFirstValue2, null, str15, null, null, null, false, null, null, null, null, 8366080, null));
                                    } else {
                                        str21 = null;
                                        z = false;
                                        i2 = 2;
                                    }
                                    str16 = "movie";
                                    String str27 = str16;
                                    String url4 = inlineUrlHeaders.getUrl();
                                    strExtractValue4 = MainActivityChannelParsersKt.extractValue(string, "tvg-country");
                                    if (strExtractValue4 == null) {
                                        str17 = "Diğer";
                                    } else {
                                        str17 = strExtractValue4;
                                    }
                                    int size4 = arrayList2.size() + 1;
                                    if (strExtractValue3 == null) {
                                        str18 = "Diğer";
                                    } else {
                                        str18 = strExtractValue3;
                                    }
                                    arrayList = arrayList2;
                                    arrayList.add(new Channel(str7, str6, url4, str17, size4, str23, str18, str9, str11, str13, str27, null, strExtractFirstValue2, null, str15, null, null, null, false, null, null, null, null, 8366080, null));
                                } else {
                                    str21 = null;
                                    z = false;
                                    i2 = 2;
                                }
                                i = i;
                            } else {
                                listLines = listLines;
                                str2 = str2;
                                i2 = i8;
                                z = z2;
                            }
                            i++;
                            z2 = z;
                            i8 = i2;
                            str2 = str2;
                            listLines = listLines;
                        }
                        return new M3u8Data(arrayList, linkedHashMap);
                    }
                    return new M3u8Data(CollectionsKt.emptyList(), MapsKt.emptyMap());
                }
                if (i7 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                objExecuteCronetRequest = obj;
                strDecodeBytesWithFallback = (String) objExecuteCronetRequest;
                str = strDecodeBytesWithFallback;
                if (str != null) {
                    Map<String, String> map2 = this.$defaultHeaders;
                    arrayList = new ArrayList();
                    linkedHashMap = new LinkedHashMap();
                    listLines = StringsKt.lines(StringsKt.replace$default(StringsKt.replace$default(str, "\r\n", "\n", false, 4, (Object) null), "\r", "\n", false, 4, (Object) null));
                    it = listLines.iterator();
                    while (true) {
                        str2 = "#EXTINF";
                        if (it.hasNext()) {
                            break;
                            break;
                        }
                        string4 = StringsKt.trim((CharSequence) it.next()).toString();
                        if (!StringsKt.startsWith$default(string4, "#EXTINF", false, 2, (Object) null)) {
                            break;
                            break;
                        }
                        m3uHeaderLine2 = MainActivityChannelParsersKt.parseM3uHeaderLine(string4);
                        if (m3uHeaderLine2 != null) {
                            linkedHashMap.put((String) m3uHeaderLine2.component1(), (String) m3uHeaderLine2.component2());
                        }
                    }
                    i = 0;
                    while (i < listLines.size()) {
                        string = StringsKt.trim((CharSequence) listLines.get(i)).toString();
                        if (StringsKt.startsWith$default(string, str2, z2, i8, (Object) str21)) {
                            linkedHashMap2 = new LinkedHashMap();
                            str3 = str21;
                            i3 = i + 1;
                            while (true) {
                                if (i3 < listLines.size()) {
                                    listLines = listLines;
                                    break;
                                }
                                string3 = StringsKt.trim((CharSequence) listLines.get(i3)).toString();
                                m3uHeaderLine = MainActivityChannelParsersKt.parseM3uHeaderLine(string3);
                                if (m3uHeaderLine != null) {
                                    linkedHashMap2.put((String) m3uHeaderLine.component1(), (String) m3uHeaderLine.component2());
                                    i5 = i3;
                                    listLines = listLines;
                                    i6 = i;
                                } else {
                                    i5 = i3;
                                    listLines = listLines;
                                    i6 = i;
                                    if (!StringsKt.startsWith$default(string3, "#", false, 2, (Object) null)) {
                                    }
                                    if (StringsKt.startsWith$default(string3, str2, false, 2, (Object) null)) {
                                        if (str3 == null) {
                                            i = i6;
                                            break;
                                        }
                                        i = i5 - 1;
                                        break;
                                    }
                                }
                                i = i6;
                                i3 = i5 + 1;
                                if (i3 == listLines.size()) {
                                    i = i3;
                                }
                            }
                            if (str3 != null) {
                                inlineUrlHeaders = MainActivityChannelParsersKt.parseInlineUrlHeaders(str3);
                                strExtractFirstValue = MainActivityChannelParsersKt.extractFirstValue(string, "channel-id", "channel_id", "gunes-id", "gunes_id");
                                if (strExtractFirstValue != null) {
                                    strExtractFirstValue = null;
                                } else {
                                    strExtractFirstValue = null;
                                }
                                str4 = strExtractFirstValue;
                                strExtractFirstValue2 = MainActivityChannelParsersKt.extractFirstValue(string, "tvg-id", "epg-id", "epg_id", "xmltv-id", "xmltv_id");
                                strExtractValue = MainActivityChannelParsersKt.extractValue(string, "tvg-name");
                                strExtractValue2 = MainActivityChannelParsersKt.extractValue(string, "tvg-logo");
                                if (strExtractValue2 != null) {
                                    arrayList2 = arrayList;
                                    str5 = strExtractValue;
                                    if (StringsKt.startsWith$default(strExtractValue2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                    }
                                    strExtractValue3 = MainActivityChannelParsersKt.extractValue(string, "group-title");
                                    iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) string, AbstractJsonLexerKt.COMMA, 0, false, 6, (Object) null);
                                    if (iLastIndexOf$default != -1) {
                                        string2 = null;
                                    } else {
                                        string2 = null;
                                    }
                                    if (string2 != null) {
                                        if (str5 != null) {
                                            str5 = null;
                                        } else {
                                            str5 = null;
                                        }
                                        if (str5 == null) {
                                            string2 = "İsimsiz Kanal";
                                            str6 = string2;
                                        } else {
                                            str6 = str5;
                                        }
                                    } else {
                                        if (string2.length() > 0) {
                                            string2 = null;
                                        }
                                        if (string2 == null) {
                                            if (str5 != null) {
                                                str5 = null;
                                            } else {
                                                str5 = null;
                                            }
                                            if (str5 == null) {
                                                string2 = "İsimsiz Kanal";
                                                str6 = string2;
                                            } else {
                                                str6 = str5;
                                            }
                                        } else {
                                            str6 = string2;
                                        }
                                    }
                                    if (str4 == null) {
                                        if (strExtractFirstValue2 != null) {
                                            str20 = null;
                                        } else {
                                            str20 = null;
                                        }
                                        if (str20 == null) {
                                            str7 = str6;
                                        } else {
                                            str7 = str20;
                                        }
                                    } else {
                                        str7 = str4;
                                    }
                                    str8 = inlineUrlHeaders.getHeaders().get("User-Agent");
                                    if (str8 == null) {
                                        str9 = str8;
                                    } else {
                                        str9 = str8;
                                    }
                                    str10 = inlineUrlHeaders.getHeaders().get(HttpHeaders.REFERER);
                                    if (str10 == null) {
                                        str11 = str10;
                                    } else {
                                        str11 = str10;
                                    }
                                    str12 = inlineUrlHeaders.getHeaders().get(HttpHeaders.ORIGIN);
                                    if (str12 == null) {
                                        str13 = str12;
                                    } else {
                                        str13 = str12;
                                    }
                                    str14 = inlineUrlHeaders.getHeaders().get(HttpHeaders.COOKIE);
                                    if (str14 == null) {
                                        str19 = (String) linkedHashMap2.get(HttpHeaders.COOKIE);
                                        if (str19 == null) {
                                            str15 = str19;
                                        } else {
                                            str15 = str19;
                                        }
                                    } else {
                                        str15 = str14;
                                    }
                                    lowerCase = inlineUrlHeaders.getUrl().toLowerCase(Locale.ROOT);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                    if (StringsKt.endsWith$default(lowerCase, ".mp4", false, 2, (Object) null)) {
                                        lowerCase2 = inlineUrlHeaders.getUrl().toLowerCase(Locale.ROOT);
                                        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                        str21 = null;
                                        z = false;
                                        i2 = 2;
                                        if (StringsKt.endsWith$default(lowerCase2, ".mkv", false, 2, (Object) null)) {
                                            str16 = "live";
                                        }
                                        String str28 = str16;
                                        String url5 = inlineUrlHeaders.getUrl();
                                        strExtractValue4 = MainActivityChannelParsersKt.extractValue(string, "tvg-country");
                                        if (strExtractValue4 == null) {
                                            str17 = "Diğer";
                                        } else {
                                            str17 = strExtractValue4;
                                        }
                                        int size5 = arrayList2.size() + 1;
                                        if (strExtractValue3 == null) {
                                            str18 = "Diğer";
                                        } else {
                                            str18 = strExtractValue3;
                                        }
                                        arrayList = arrayList2;
                                        arrayList.add(new Channel(str7, str6, url5, str17, size5, str23, str18, str9, str11, str13, str28, null, strExtractFirstValue2, null, str15, null, null, null, false, null, null, null, null, 8366080, null));
                                    } else {
                                        str21 = null;
                                        z = false;
                                        i2 = 2;
                                    }
                                    str16 = "movie";
                                    String str29 = str16;
                                    String url6 = inlineUrlHeaders.getUrl();
                                    strExtractValue4 = MainActivityChannelParsersKt.extractValue(string, "tvg-country");
                                    if (strExtractValue4 == null) {
                                        str17 = "Diğer";
                                    } else {
                                        str17 = strExtractValue4;
                                    }
                                    int size6 = arrayList2.size() + 1;
                                    if (strExtractValue3 == null) {
                                        str18 = "Diğer";
                                    } else {
                                        str18 = strExtractValue3;
                                    }
                                    arrayList = arrayList2;
                                    arrayList.add(new Channel(str7, str6, url6, str17, size6, str23, str18, str9, str11, str13, str29, null, strExtractFirstValue2, null, str15, null, null, null, false, null, null, null, null, 8366080, null));
                                } else {
                                    arrayList2 = arrayList;
                                    str5 = strExtractValue;
                                }
                                strExtractValue3 = MainActivityChannelParsersKt.extractValue(string, "group-title");
                                iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) string, AbstractJsonLexerKt.COMMA, 0, false, 6, (Object) null);
                                if (iLastIndexOf$default != -1) {
                                    string2 = null;
                                } else {
                                    string2 = null;
                                }
                                if (string2 != null) {
                                    if (str5 != null) {
                                        str5 = null;
                                    } else {
                                        str5 = null;
                                    }
                                    if (str5 == null) {
                                        string2 = "İsimsiz Kanal";
                                        str6 = string2;
                                    } else {
                                        str6 = str5;
                                    }
                                } else {
                                    if (string2.length() > 0) {
                                        string2 = null;
                                    }
                                    if (string2 == null) {
                                        if (str5 != null) {
                                            str5 = null;
                                        } else {
                                            str5 = null;
                                        }
                                        if (str5 == null) {
                                            string2 = "İsimsiz Kanal";
                                            str6 = string2;
                                        } else {
                                            str6 = str5;
                                        }
                                    } else {
                                        str6 = string2;
                                    }
                                }
                                if (str4 == null) {
                                    if (strExtractFirstValue2 != null) {
                                        str20 = null;
                                    } else {
                                        str20 = null;
                                    }
                                    if (str20 == null) {
                                        str7 = str6;
                                    } else {
                                        str7 = str20;
                                    }
                                } else {
                                    str7 = str4;
                                }
                                str8 = inlineUrlHeaders.getHeaders().get("User-Agent");
                                if (str8 == null) {
                                    str9 = str8;
                                } else {
                                    str9 = str8;
                                }
                                str10 = inlineUrlHeaders.getHeaders().get(HttpHeaders.REFERER);
                                if (str10 == null) {
                                    str11 = str10;
                                } else {
                                    str11 = str10;
                                }
                                str12 = inlineUrlHeaders.getHeaders().get(HttpHeaders.ORIGIN);
                                if (str12 == null) {
                                    str13 = str12;
                                } else {
                                    str13 = str12;
                                }
                                str14 = inlineUrlHeaders.getHeaders().get(HttpHeaders.COOKIE);
                                if (str14 == null) {
                                    str19 = (String) linkedHashMap2.get(HttpHeaders.COOKIE);
                                    if (str19 == null) {
                                        str15 = str19;
                                    } else {
                                        str15 = str19;
                                    }
                                } else {
                                    str15 = str14;
                                }
                                lowerCase = inlineUrlHeaders.getUrl().toLowerCase(Locale.ROOT);
                                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                if (StringsKt.endsWith$default(lowerCase, ".mp4", false, 2, (Object) null)) {
                                    lowerCase2 = inlineUrlHeaders.getUrl().toLowerCase(Locale.ROOT);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                    str21 = null;
                                    z = false;
                                    i2 = 2;
                                    if (StringsKt.endsWith$default(lowerCase2, ".mkv", false, 2, (Object) null)) {
                                        str16 = "live";
                                    }
                                    String str210 = str16;
                                    String url7 = inlineUrlHeaders.getUrl();
                                    strExtractValue4 = MainActivityChannelParsersKt.extractValue(string, "tvg-country");
                                    if (strExtractValue4 == null) {
                                        str17 = "Diğer";
                                    } else {
                                        str17 = strExtractValue4;
                                    }
                                    int size7 = arrayList2.size() + 1;
                                    if (strExtractValue3 == null) {
                                        str18 = "Diğer";
                                    } else {
                                        str18 = strExtractValue3;
                                    }
                                    arrayList = arrayList2;
                                    arrayList.add(new Channel(str7, str6, url7, str17, size7, str23, str18, str9, str11, str13, str210, null, strExtractFirstValue2, null, str15, null, null, null, false, null, null, null, null, 8366080, null));
                                } else {
                                    str21 = null;
                                    z = false;
                                    i2 = 2;
                                }
                                str16 = "movie";
                                String str211 = str16;
                                String url8 = inlineUrlHeaders.getUrl();
                                strExtractValue4 = MainActivityChannelParsersKt.extractValue(string, "tvg-country");
                                if (strExtractValue4 == null) {
                                    str17 = "Diğer";
                                } else {
                                    str17 = strExtractValue4;
                                }
                                int size8 = arrayList2.size() + 1;
                                if (strExtractValue3 == null) {
                                    str18 = "Diğer";
                                } else {
                                    str18 = strExtractValue3;
                                }
                                arrayList = arrayList2;
                                arrayList.add(new Channel(str7, str6, url8, str17, size8, str23, str18, str9, str11, str13, str211, null, strExtractFirstValue2, null, str15, null, null, null, false, null, null, null, null, 8366080, null));
                            } else {
                                str21 = null;
                                z = false;
                                i2 = 2;
                            }
                            i = i;
                        } else {
                            listLines = listLines;
                            str2 = str2;
                            i2 = i8;
                            z = z2;
                        }
                        i++;
                        z2 = z;
                        i8 = i2;
                        str2 = str2;
                        listLines = listLines;
                    }
                    return new M3u8Data(arrayList, linkedHashMap);
                }
                return new M3u8Data(CollectionsKt.emptyList(), MapsKt.emptyMap());
            } catch (Exception e) {
                Log.e("MainActivity", "M3U8 ayrıştırma hatası: " + e.getMessage(), e);
                return new M3u8Data(CollectionsKt.emptyList(), MapsKt.emptyMap());
            }
        }
    }

    public static final Object parseM3u8(MainActivity mainActivity, String str, boolean z, Map<String, String> map, Continuation<? super M3u8Data> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(z, str, mainActivity, map, null), continuation);
    }

    private static final String extractEpgUrlFromJsonPayload$normalizeCandidate(String str) {
        Object next;
        String string = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
        if (string == null) {
            string = "";
        }
        String str2 = string;
        if (StringsKt.isBlank(str2)) {
            return null;
        }
        List listSplit$default = StringsKt.split$default((CharSequence) str2, new char[]{AbstractJsonLexerKt.COMMA}, false, 0, 6, (Object) null);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit$default, 10));
        Iterator it = listSplit$default.iterator();
        while (it.hasNext()) {
            arrayList.add(StringsKt.trim((CharSequence) it.next()).toString());
        }
        Iterator it2 = arrayList.iterator();
        do {
            if (!it2.hasNext()) {
                next = null;
                break;
            }
            next = it2.next();
        } while (StringsKt.isBlank((String) next));
        String str3 = (String) next;
        if (str3 == null) {
            return null;
        }
        if (StringsKt.startsWith(str3, "http://", true) || StringsKt.startsWith(str3, "https://", true) || StringsKt.startsWith(str3, "content://", true) || StringsKt.endsWith(str3, ".xml", true) || StringsKt.endsWith(str3, ".xml.gz", true) || StringsKt.endsWith(str3, ".gz", true)) {
            return str3;
        }
        return null;
    }

    private static final String extractEpgUrlFromJsonPayload$readEpgFromObject(JSONObject jSONObject) {
        if (jSONObject == null) {
            return null;
        }
        Iterator it = CollectionsKt.listOf((Object[]) new String[]{"epgUrl", "epg_url", "epg", "xmltv", "xmltv_url", "x-tvg-url", "tvg-url", "url-tvg"}).iterator();
        while (it.hasNext()) {
            String strExtractEpgUrlFromJsonPayload$normalizeCandidate = extractEpgUrlFromJsonPayload$normalizeCandidate(jSONObject.optString((String) it.next(), null));
            if (strExtractEpgUrlFromJsonPayload$normalizeCandidate != null) {
                return strExtractEpgUrlFromJsonPayload$normalizeCandidate;
            }
        }
        return null;
    }

    public static final String extractEpgUrlFromJsonPayload(String json) {
        String strExtractEpgUrlFromJsonPayload$readEpgFromObject;
        List<String> groupValues;
        Intrinsics.checkNotNullParameter(json, "json");
        String strReplace = new Regex(",\\s*\\}").replace(new Regex(",\\s*]").replace(StringsKt.trimStart(StringsKt.trim((CharSequence) json).toString(), 65279), "]"), "}");
        String str = null;
        try {
            if (StringsKt.startsWith$default(strReplace, "{", false, 2, (Object) null)) {
                JSONObject jSONObject = new JSONObject(strReplace);
                strExtractEpgUrlFromJsonPayload$readEpgFromObject = extractEpgUrlFromJsonPayload$readEpgFromObject(jSONObject);
                if (strExtractEpgUrlFromJsonPayload$readEpgFromObject == null && (strExtractEpgUrlFromJsonPayload$readEpgFromObject = extractEpgUrlFromJsonPayload$readEpgFromObject(jSONObject.optJSONObject("meta"))) == null && (strExtractEpgUrlFromJsonPayload$readEpgFromObject = extractEpgUrlFromJsonPayload$readEpgFromObject(jSONObject.optJSONObject("settings"))) == null) {
                    Iterator<String> itKeys = jSONObject.keys();
                    String strExtractEpgUrlFromJsonPayload$readEpgFromObject2 = null;
                    while (itKeys.hasNext() && strExtractEpgUrlFromJsonPayload$readEpgFromObject2 == null) {
                        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray(itKeys.next());
                        if (jSONArrayOptJSONArray != null) {
                            strExtractEpgUrlFromJsonPayload$readEpgFromObject2 = extractEpgUrlFromJsonPayload$readEpgFromObject(jSONArrayOptJSONArray.optJSONObject(0));
                        }
                    }
                    strExtractEpgUrlFromJsonPayload$readEpgFromObject = strExtractEpgUrlFromJsonPayload$readEpgFromObject2;
                }
            } else if (StringsKt.startsWith$default(strReplace, "[", false, 2, (Object) null)) {
                JSONArray jSONArray = new JSONArray(strReplace);
                int iMin = Math.min(jSONArray.length(), 5);
                String strExtractEpgUrlFromJsonPayload$readEpgFromObject3 = null;
                for (int i = 0; i < iMin; i++) {
                    JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject != null && (strExtractEpgUrlFromJsonPayload$readEpgFromObject3 = extractEpgUrlFromJsonPayload$readEpgFromObject(jSONObjectOptJSONObject)) != null) {
                        break;
                    }
                }
                strExtractEpgUrlFromJsonPayload$readEpgFromObject = strExtractEpgUrlFromJsonPayload$readEpgFromObject3;
            } else {
                strExtractEpgUrlFromJsonPayload$readEpgFromObject = null;
            }
        } catch (Exception unused) {
        }
        if (strExtractEpgUrlFromJsonPayload$readEpgFromObject != null) {
            return strExtractEpgUrlFromJsonPayload$readEpgFromObject;
        }
        MatchResult matchResultFind$default = Regex.find$default(new Regex("\"(?:epgUrl|epg_url|epg|xmltv|xmltv_url|x-tvg-url|tvg-url|url-tvg)\"\\s*:\\s*\"([^\"]+)\"", RegexOption.IGNORE_CASE), strReplace, 0, 2, null);
        if (matchResultFind$default != null && (groupValues = matchResultFind$default.getGroupValues()) != null) {
            str = (String) CollectionsKt.getOrNull(groupValues, 1);
        }
        return extractEpgUrlFromJsonPayload$normalizeCandidate(str);
    }

    private static final String repairCommonJsonSyntaxErrors(String str) {
        return JSON_MISSING_COMMA_BETWEEN_OBJECTS_REGEX.replace(JSON_MISSING_COMMA_BEFORE_QUOTE_REGEX.replace(JSON_TRAILING_COMMA_OBJECT_REGEX.replace(JSON_TRAILING_COMMA_ARRAY_REGEX.replace(str, "]"), "}"), "$1,\n$2"), "$1,\n$2");
    }

    private static final JSONArray extractChannelArrayLenient(String str) {
        String str2 = str;
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str2, "\"channels\"", 0, true, 2, (Object) null);
        int iIndexOf$default2 = StringsKt.indexOf$default((CharSequence) str2, AbstractJsonLexerKt.BEGIN_LIST, iIndexOf$default >= 0 ? iIndexOf$default : 0, false, 4, (Object) null);
        if (iIndexOf$default2 < 0) {
            return null;
        }
        JSONArray jSONArray = new JSONArray();
        int length = str.length();
        int i = -1;
        boolean z = false;
        boolean z2 = false;
        int i2 = 0;
        while (iIndexOf$default2 < length) {
            char cCharAt = str.charAt(iIndexOf$default2);
            if (z) {
                if (z2) {
                    z2 = false;
                } else if (cCharAt == '\\') {
                    z2 = true;
                } else if (cCharAt == '\"') {
                    z = false;
                }
            } else if (cCharAt == '\"') {
                z = true;
            } else if (cCharAt == '{') {
                if (i2 == 0) {
                    i = iIndexOf$default2;
                }
                i2++;
            } else if (cCharAt == '}' && i2 > 0 && (i2 = i2 - 1) == 0 && i >= 0) {
                String strSubstring = str.substring(i, iIndexOf$default2 + 1);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                try {
                    try {
                        jSONArray.put(new JSONObject(strSubstring));
                    } catch (Exception unused) {
                        jSONArray.put(new JSONObject(repairCommonJsonSyntaxErrors(strSubstring)));
                    }
                } catch (Exception unused2) {
                    Unit unit = Unit.INSTANCE;
                }
                i = -1;
            }
            iIndexOf$default2++;
        }
        if (jSONArray.length() > 0) {
            return jSONArray;
        }
        return null;
    }

    public static /* synthetic */ List parseChannels$default(String str, String str2, Map map, int i, Object obj) {
        if ((i & 4) != 0) {
            map = null;
        }
        return parseChannels(str, str2, map);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0276  */
    /* JADX WARN: Code duplicated, block: B:102:0x0277  */
    /* JADX WARN: Code duplicated, block: B:104:0x027a A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:106:0x028d  */
    /* JADX WARN: Code duplicated, block: B:107:0x028e  */
    /* JADX WARN: Code duplicated, block: B:108:0x0291 A[PHI: r0
      0x0291: PHI (r0v27 java.lang.String) = (r0v26 java.lang.String), (r0v84 java.lang.String), (r0v88 java.lang.String), (r0v90 java.lang.String) binds: [B:93:0x024e, B:98:0x0262, B:103:0x0278, B:106:0x028d] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:111:0x02a6  */
    /* JADX WARN: Code duplicated, block: B:112:0x02a7  */
    /* JADX WARN: Code duplicated, block: B:114:0x02aa A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:116:0x02bc  */
    /* JADX WARN: Code duplicated, block: B:117:0x02bd  */
    /* JADX WARN: Code duplicated, block: B:119:0x02c0 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:121:0x02c8 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:123:0x02d9  */
    /* JADX WARN: Code duplicated, block: B:124:0x02dc  */
    /* JADX WARN: Code duplicated, block: B:128:0x02f9  */
    /* JADX WARN: Code duplicated, block: B:129:0x02fa  */
    /* JADX WARN: Code duplicated, block: B:131:0x02fd A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:135:0x0325  */
    /* JADX WARN: Code duplicated, block: B:138:0x032a A[Catch: Exception -> 0x0557, TRY_ENTER, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:140:0x033d  */
    /* JADX WARN: Code duplicated, block: B:141:0x033e  */
    /* JADX WARN: Code duplicated, block: B:143:0x0341 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:146:0x0367  */
    /* JADX WARN: Code duplicated, block: B:147:0x0368  */
    /* JADX WARN: Code duplicated, block: B:149:0x036b A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:150:0x0371  */
    /* JADX WARN: Code duplicated, block: B:153:0x0382 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:159:0x0391  */
    /* JADX WARN: Code duplicated, block: B:162:0x03ad A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:163:0x03af A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:164:0x03b8  */
    /* JADX WARN: Code duplicated, block: B:167:0x03d1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:168:0x03d3 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:169:0x03da  */
    /* JADX WARN: Code duplicated, block: B:172:0x03e9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:173:0x03eb A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:174:0x03f2  */
    /* JADX WARN: Code duplicated, block: B:177:0x0405 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:178:0x0407 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:179:0x040e  */
    /* JADX WARN: Code duplicated, block: B:182:0x041b A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:183:0x0420  */
    /* JADX WARN: Code duplicated, block: B:185:0x0424  */
    /* JADX WARN: Code duplicated, block: B:186:0x0427  */
    /* JADX WARN: Code duplicated, block: B:189:0x0432 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:190:0x0439 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:193:0x0441 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:198:0x044b A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:200:0x0451  */
    /* JADX WARN: Code duplicated, block: B:202:0x0455 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:207:0x045f A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:211:0x0469  */
    /* JADX WARN: Code duplicated, block: B:213:0x046d A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:216:0x0473 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:218:0x049d A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:220:0x04b3 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:222:0x04c9 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:224:0x04df A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:227:0x04ee A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:228:0x04ef A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:231:0x04f9  */
    /* JADX WARN: Code duplicated, block: B:91:0x024c  */
    /* JADX WARN: Code duplicated, block: B:92:0x024d  */
    /* JADX WARN: Code duplicated, block: B:94:0x0250 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:96:0x0260  */
    /* JADX WARN: Code duplicated, block: B:97:0x0261  */
    /* JADX WARN: Code duplicated, block: B:99:0x0264 A[Catch: Exception -> 0x0557, TryCatch #3 {Exception -> 0x0557, blocks: (B:3:0x001b, B:5:0x003c, B:6:0x004d, B:8:0x0053, B:9:0x0063, B:11:0x006e, B:13:0x009f, B:47:0x0145, B:49:0x014b, B:51:0x016a, B:53:0x0174, B:55:0x017b, B:233:0x0533, B:59:0x0190, B:65:0x01b5, B:70:0x01ca, B:75:0x01df, B:76:0x01f2, B:81:0x0208, B:86:0x0222, B:89:0x023b, B:94:0x0250, B:99:0x0264, B:104:0x027a, B:109:0x0293, B:114:0x02aa, B:119:0x02c0, B:121:0x02c8, B:126:0x02e6, B:131:0x02fd, B:132:0x0312, B:138:0x032a, B:143:0x0341, B:144:0x0352, B:149:0x036b, B:151:0x0372, B:153:0x0382, B:155:0x0388, B:160:0x0392, B:163:0x03af, B:165:0x03b9, B:168:0x03d3, B:170:0x03db, B:173:0x03eb, B:175:0x03f3, B:178:0x0407, B:180:0x040f, B:182:0x041b, B:187:0x0429, B:189:0x0432, B:193:0x0441, B:198:0x044b, B:202:0x0455, B:207:0x045f, B:225:0x04e4, B:229:0x04f1, B:232:0x04fa, B:216:0x0473, B:218:0x049d, B:220:0x04b3, B:222:0x04c9, B:224:0x04df, B:190:0x0439, B:234:0x0545, B:38:0x0101, B:39:0x011a, B:44:0x012a, B:41:0x0123), top: B:245:0x001b, inners: #2 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:216:0x0473, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:218:0x049d, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:220:0x04b3, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:222:0x04c9, please report this as an issue */
    public static final List<Channel> parseChannels(String json, String sourceUrl, Map<String, String> map) {
        JSONArray jSONArrayPut;
        int i;
        JSONArray jSONArray;
        int i2;
        String strOptString;
        String strOptString2;
        String str;
        String strOptString3;
        String str2;
        String str3;
        String str4;
        boolean z;
        String str5;
        String strOptString4;
        String strOptString5;
        String strOptString6;
        String str6;
        String strOptString7;
        boolean z2;
        String strOptHeaderValue;
        String strOptHeaderValue2;
        String strOptHeaderValue3;
        String str7;
        String strOptHeaderValue4;
        List<ChannelStreamSource> listExtractChannelStreamSourcesFromJson;
        ChannelStreamSource channelStreamSource;
        String url;
        String str8;
        String str9;
        List listEmptyList;
        List list;
        String referrer;
        String str10;
        String str11;
        String cookie;
        String origin;
        String userAgent;
        String str12;
        String str13 = HttpHeaders.ORIGIN;
        Intrinsics.checkNotNullParameter(json, "json");
        Intrinsics.checkNotNullParameter(sourceUrl, "sourceUrl");
        try {
            String strRepairCommonJsonSyntaxErrors = repairCommonJsonSyntaxErrors(StringsKt.trimStart(StringsKt.trim((CharSequence) json).toString(), 65279));
            if (IptvnatorParserKt.isIptvnatorBackup(strRepairCommonJsonSyntaxErrors)) {
                List<IptvnatorPlaylistEntry> iptvnatorBackup = IptvnatorParserKt.parseIptvnatorBackup(strRepairCommonJsonSyntaxErrors);
                ArrayList arrayList = new ArrayList();
                Iterator<T> it = iptvnatorBackup.iterator();
                while (it.hasNext()) {
                    CollectionsKt.addAll(arrayList, ((IptvnatorPlaylistEntry) it.next()).getFallbackChannels());
                }
                ArrayList arrayList2 = arrayList;
                if (!arrayList2.isEmpty()) {
                    Log.d("MainActivityChannelParsers", "IPTVnator yedeğinden " + arrayList2.size() + " adet kanal çıkarıldı.");
                    return CollectionsKt.sortedWith(mergeDuplicateChannelsWithBackups(arrayList2), new Comparator() { // from class: com.gunes.tv.MainActivityChannelParsersKt$parseChannels$$inlined$sortedBy$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            String lowerCase = ((Channel) t).getName().toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                            String lowerCase2 = ((Channel) t2).getName().toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                            return ComparisonsKt.compareValues(lowerCase, lowerCase2);
                        }
                    });
                }
            }
            ArrayList arrayList3 = new ArrayList();
            String str14 = null;
            String str15 = "name";
            String str16 = "channel_name";
            if (StringsKt.startsWith$default(strRepairCommonJsonSyntaxErrors, "{", false, 2, (Object) null)) {
                try {
                    JSONObject jSONObject = new JSONObject(strRepairCommonJsonSyntaxErrors);
                    Iterator<String> itKeys = jSONObject.keys();
                    while (true) {
                        if (!itKeys.hasNext()) {
                            jSONArrayPut = null;
                            break;
                        }
                        Object objOpt = jSONObject.opt(itKeys.next());
                        if (objOpt instanceof JSONArray) {
                            jSONArrayPut = (JSONArray) objOpt;
                            break;
                        }
                        Log.e("MainActivity", "JSON Object parse hatası: " + e.getMessage());
                    }
                    if (jSONArrayPut == null) {
                        try {
                            if (jSONObject.has("channel_name") || jSONObject.has("name") || jSONObject.has(ImagesContract.URL)) {
                                jSONArrayPut = new JSONArray().put(jSONObject);
                            }
                        } catch (Exception e) {
                            e = e;
                            Log.e("MainActivity", "JSON Object parse hatası: " + e.getMessage());
                        }
                    }
                } catch (Exception e2) {
                    e = e2;
                    jSONArrayPut = null;
                }
            } else if (StringsKt.startsWith$default(strRepairCommonJsonSyntaxErrors, "[", false, 2, (Object) null)) {
                try {
                    jSONArrayPut = new JSONArray(strRepairCommonJsonSyntaxErrors);
                } catch (Exception e3) {
                    Log.e("MainActivity", "JSON Array parse hatası: " + e3.getMessage());
                    jSONArrayPut = null;
                }
            } else {
                jSONArrayPut = null;
            }
            if (jSONArrayPut == null && (jSONArrayPut = extractChannelArrayLenient(strRepairCommonJsonSyntaxErrors)) != null) {
                Log.w("MainActivity", "Lenient parser devreye girdi, eksik/hatalı JSON içinden " + jSONArrayPut.length() + " kanal çıkarıldı.");
            }
            if (jSONArrayPut == null) {
                Log.e("MainActivity", "Geçerli bir kanal listesi (Array) bulunamadı.");
                return CollectionsKt.emptyList();
            }
            int length = jSONArrayPut.length();
            int i3 = 0;
            while (i3 < length) {
                JSONObject jSONObjectOptJSONObject = jSONArrayPut.optJSONObject(i3);
                if (jSONObjectOptJSONObject == null) {
                    i = length;
                    str7 = str13;
                    jSONArray = jSONArrayPut;
                    i2 = i3;
                    str3 = str15;
                    str4 = str16;
                } else {
                    String strOptString8 = jSONObjectOptJSONObject.optString("channel_id");
                    Intrinsics.checkNotNull(strOptString8);
                    if (StringsKt.isBlank(strOptString8)) {
                        strOptString8 = str14;
                    }
                    i = length;
                    jSONArray = jSONArrayPut;
                    if (strOptString8 == null) {
                        strOptString8 = jSONObjectOptJSONObject.optString("tvg-id");
                        Intrinsics.checkNotNull(strOptString8);
                        if (StringsKt.isBlank(strOptString8)) {
                            strOptString8 = null;
                        }
                        if (strOptString8 == null) {
                            strOptString8 = jSONObjectOptJSONObject.optString("tvg_id");
                            Intrinsics.checkNotNull(strOptString8);
                            if (StringsKt.isBlank(strOptString8)) {
                                strOptString8 = null;
                            }
                            if (strOptString8 == null) {
                                String strOptString9 = jSONObjectOptJSONObject.optString("id", "");
                                Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
                                strOptString8 = StringsKt.trim((CharSequence) strOptString9).toString();
                            }
                        }
                    }
                    String strOptString10 = jSONObjectOptJSONObject.optString(str16);
                    Intrinsics.checkNotNull(strOptString10);
                    if (StringsKt.isBlank(strOptString10)) {
                        strOptString10 = null;
                    }
                    if (strOptString10 == null) {
                        i2 = i3;
                        strOptString = jSONObjectOptJSONObject.optString("tvg-name");
                        Intrinsics.checkNotNull(strOptString);
                        if (StringsKt.isBlank(strOptString)) {
                            strOptString = null;
                        }
                        if (strOptString == null) {
                            String strOptString11 = jSONObjectOptJSONObject.optString(str15, "İsimsiz Json Kanalı");
                            Intrinsics.checkNotNullExpressionValue(strOptString11, "optString(...)");
                            strOptString10 = StringsKt.trim((CharSequence) strOptString11).toString();
                        } else {
                            strOptString2 = jSONObjectOptJSONObject.optString("tvg-id");
                            Intrinsics.checkNotNull(strOptString2);
                            if (!StringsKt.isBlank(strOptString2)) {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                strOptString2 = jSONObjectOptJSONObject.optString("tvg_id");
                                Intrinsics.checkNotNull(strOptString2);
                                if (!StringsKt.isBlank(strOptString2)) {
                                    strOptString2 = null;
                                }
                                if (strOptString2 == null) {
                                    strOptString2 = jSONObjectOptJSONObject.optString("epg_id");
                                    Intrinsics.checkNotNull(strOptString2);
                                    if (!StringsKt.isBlank(strOptString2)) {
                                        strOptString2 = null;
                                    }
                                    if (strOptString2 == null) {
                                        strOptString2 = jSONObjectOptJSONObject.optString("xmltv_id");
                                        Intrinsics.checkNotNull(strOptString2);
                                        if (StringsKt.isBlank(strOptString2)) {
                                            str = null;
                                        } else {
                                            str = strOptString2;
                                        }
                                    } else {
                                        str = strOptString2;
                                    }
                                } else {
                                    str = strOptString2;
                                }
                            } else {
                                str = strOptString2;
                            }
                            strOptString3 = jSONObjectOptJSONObject.optString("tvg-logo");
                            Intrinsics.checkNotNull(strOptString3);
                            if (!StringsKt.isBlank(strOptString3)) {
                                strOptString3 = null;
                            }
                            if (strOptString3 == null) {
                                strOptString3 = jSONObjectOptJSONObject.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
                                Intrinsics.checkNotNull(strOptString3);
                                if (!StringsKt.isBlank(strOptString3)) {
                                    strOptString3 = null;
                                }
                                if (strOptString3 == null) {
                                    strOptString3 = jSONObjectOptJSONObject.optString("channel_logo");
                                }
                            }
                            if (strOptString3 != null) {
                                str2 = "";
                                str3 = str15;
                                str4 = str16;
                                z = false;
                                str5 = StringsKt.startsWith$default(strOptString3, ProxyConfig.MATCH_HTTP, false, 2, (Object) null) ? strOptString3 : null;
                                strOptString4 = jSONObjectOptJSONObject.optString("tvg-country");
                                Intrinsics.checkNotNull(strOptString4);
                                if (!StringsKt.isBlank(strOptString4)) {
                                    strOptString4 = null;
                                }
                                if (strOptString4 == null) {
                                    String strOptString12 = jSONObjectOptJSONObject.optString("country", "Diğer");
                                    Intrinsics.checkNotNullExpressionValue(strOptString12, "optString(...)");
                                    strOptString4 = StringsKt.trim((CharSequence) strOptString12).toString();
                                }
                                strOptString5 = jSONObjectOptJSONObject.optString("group-title");
                                Intrinsics.checkNotNull(strOptString5);
                                if (StringsKt.isBlank(strOptString5)) {
                                    strOptString5 = null;
                                }
                                if (strOptString5 == null) {
                                    strOptString5 = jSONObjectOptJSONObject.optString("category");
                                    Intrinsics.checkNotNull(strOptString5);
                                    if (!StringsKt.isBlank(strOptString5)) {
                                        strOptString5 = null;
                                    }
                                    if (strOptString5 == null) {
                                        String strOptString13 = jSONObjectOptJSONObject.optString("channel_type", strOptString4);
                                        Intrinsics.checkNotNullExpressionValue(strOptString13, "optString(...)");
                                        strOptString5 = StringsKt.trim((CharSequence) strOptString13).toString();
                                    }
                                }
                                String str17 = strOptString5;
                                strOptString6 = jSONObjectOptJSONObject.optString("stream_type");
                                Intrinsics.checkNotNull(strOptString6);
                                if (!StringsKt.isBlank(strOptString6)) {
                                    strOptString6 = null;
                                }
                                if (strOptString6 == null) {
                                    str6 = null;
                                    strOptString6 = jSONObjectOptJSONObject.optString("channel_type", null);
                                } else {
                                    str6 = null;
                                }
                                strOptString7 = jSONObjectOptJSONObject.optString("youtube_channel_id", str6);
                                if (Intrinsics.areEqual(strOptString6, "youtube") || (str12 = strOptString7) == null || str12.length() == 0) {
                                    z2 = z;
                                } else {
                                    z2 = true;
                                }
                                strOptHeaderValue = optHeaderValue(jSONObjectOptJSONObject, "userAgent", "user_agent", "user-agent", "User-Agent", "useragent", "ua");
                                if (strOptHeaderValue == null) {
                                    if (map != 0) {
                                        strOptHeaderValue = map.get("User-Agent");
                                    } else {
                                        strOptHeaderValue = null;
                                    }
                                }
                                String str18 = strOptString6;
                                boolean z3 = z2;
                                strOptHeaderValue2 = optHeaderValue(jSONObjectOptJSONObject, "referer", "referrer", "channel_referer", "channel_referrer", HttpHeaders.REFERER);
                                if (strOptHeaderValue2 == null) {
                                    if (map != 0) {
                                        strOptHeaderValue2 = map.get(HttpHeaders.REFERER);
                                    } else {
                                        strOptHeaderValue2 = null;
                                    }
                                }
                                strOptHeaderValue3 = optHeaderValue(jSONObjectOptJSONObject, "origin", "channel_origin", str13);
                                if (strOptHeaderValue3 == null) {
                                    if (map != 0) {
                                        strOptHeaderValue3 = map.get(str13);
                                    } else {
                                        strOptHeaderValue3 = null;
                                    }
                                }
                                str7 = str13;
                                strOptHeaderValue4 = optHeaderValue(jSONObjectOptJSONObject, "cookie", "cookies", "channel_cookie", HttpHeaders.COOKIE);
                                if (strOptHeaderValue4 == null) {
                                    if (map != 0) {
                                        strOptHeaderValue4 = map.get(HttpHeaders.COOKIE);
                                    } else {
                                        strOptHeaderValue4 = null;
                                    }
                                }
                                listExtractChannelStreamSourcesFromJson = extractChannelStreamSourcesFromJson(jSONObjectOptJSONObject, strOptHeaderValue, strOptHeaderValue2, strOptHeaderValue3, strOptHeaderValue4);
                                channelStreamSource = (ChannelStreamSource) CollectionsKt.firstOrNull((List) listExtractChannelStreamSourcesFromJson);
                                if (channelStreamSource != null) {
                                    url = channelStreamSource.getUrl();
                                } else {
                                    url = null;
                                }
                                if (url == null) {
                                    str8 = str2;
                                } else {
                                    str8 = url;
                                }
                                str9 = strOptHeaderValue2;
                                if (listExtractChannelStreamSourcesFromJson.size() > 1) {
                                    listEmptyList = CollectionsKt.drop(listExtractChannelStreamSourcesFromJson, 1);
                                } else {
                                    listEmptyList = CollectionsKt.emptyList();
                                }
                                list = listEmptyList;
                                if (channelStreamSource != null && (userAgent = channelStreamSource.getUserAgent()) != null) {
                                    strOptHeaderValue = userAgent;
                                }
                                if (channelStreamSource != null || (referrer = channelStreamSource.getReferrer()) == null) {
                                    referrer = str9;
                                }
                                if (channelStreamSource != null && (origin = channelStreamSource.getOrigin()) != null) {
                                    strOptHeaderValue3 = origin;
                                }
                                if (channelStreamSource != null || (cookie = channelStreamSource.getCookie()) == null) {
                                    str10 = strOptHeaderValue4;
                                } else {
                                    str10 = cookie;
                                }
                                if (strOptHeaderValue == null || referrer != null || strOptHeaderValue3 != null || str10 != null) {
                                    Log.d("JSON_HEADERS", "Kanal: " + strOptString + " | ID: " + strOptString8 + " | Yedek Sayısı: " + list.size());
                                    if (strOptHeaderValue != null) {
                                        Log.d("JSON_HEADERS", "   - User-Agent: " + strOptHeaderValue);
                                    }
                                    if (referrer != null) {
                                        Log.d("JSON_HEADERS", "   - Referer: " + referrer);
                                    }
                                    if (strOptHeaderValue3 != null) {
                                        Log.d("JSON_HEADERS", "   - Origin: " + strOptHeaderValue3);
                                    }
                                    if (str10 != null) {
                                        Log.d("JSON_HEADERS", "   - Cookie: [present]");
                                    }
                                }
                                if (str8.length() <= 0 || z3) {
                                    str11 = strOptString8;
                                    if (str11.length() == 0) {
                                        str11 = strOptString;
                                    }
                                    arrayList3.add(new Channel(str11, strOptString, str8, strOptString4, jSONObjectOptJSONObject.optInt("p", arrayList3.size() + 1), str5, str17, strOptHeaderValue, referrer, strOptHeaderValue3, str18, strOptString7, str, null, str10, null, null, null, false, null, null, null, list, 4169728, null));
                                }
                            } else {
                                str2 = "";
                                str3 = str15;
                                str4 = str16;
                                z = false;
                            }
                            strOptString4 = jSONObjectOptJSONObject.optString("tvg-country");
                            Intrinsics.checkNotNull(strOptString4);
                            if (!StringsKt.isBlank(strOptString4)) {
                                strOptString4 = null;
                            }
                            if (strOptString4 == null) {
                                String strOptString14 = jSONObjectOptJSONObject.optString("country", "Diğer");
                                Intrinsics.checkNotNullExpressionValue(strOptString14, "optString(...)");
                                strOptString4 = StringsKt.trim((CharSequence) strOptString14).toString();
                            }
                            strOptString5 = jSONObjectOptJSONObject.optString("group-title");
                            Intrinsics.checkNotNull(strOptString5);
                            if (StringsKt.isBlank(strOptString5)) {
                                strOptString5 = null;
                            }
                            if (strOptString5 == null) {
                                strOptString5 = jSONObjectOptJSONObject.optString("category");
                                Intrinsics.checkNotNull(strOptString5);
                                if (!StringsKt.isBlank(strOptString5)) {
                                    strOptString5 = null;
                                }
                                if (strOptString5 == null) {
                                    String strOptString15 = jSONObjectOptJSONObject.optString("channel_type", strOptString4);
                                    Intrinsics.checkNotNullExpressionValue(strOptString15, "optString(...)");
                                    strOptString5 = StringsKt.trim((CharSequence) strOptString15).toString();
                                }
                            }
                            String str19 = strOptString5;
                            strOptString6 = jSONObjectOptJSONObject.optString("stream_type");
                            Intrinsics.checkNotNull(strOptString6);
                            if (!StringsKt.isBlank(strOptString6)) {
                                strOptString6 = null;
                            }
                            if (strOptString6 == null) {
                                str6 = null;
                                strOptString6 = jSONObjectOptJSONObject.optString("channel_type", null);
                            } else {
                                str6 = null;
                            }
                            strOptString7 = jSONObjectOptJSONObject.optString("youtube_channel_id", str6);
                            if (Intrinsics.areEqual(strOptString6, "youtube")) {
                                z2 = z;
                            } else {
                                z2 = z;
                            }
                            strOptHeaderValue = optHeaderValue(jSONObjectOptJSONObject, "userAgent", "user_agent", "user-agent", "User-Agent", "useragent", "ua");
                            if (strOptHeaderValue == null) {
                                if (map != 0) {
                                    strOptHeaderValue = map.get("User-Agent");
                                } else {
                                    strOptHeaderValue = null;
                                }
                            }
                            String str110 = strOptString6;
                            boolean z4 = z2;
                            strOptHeaderValue2 = optHeaderValue(jSONObjectOptJSONObject, "referer", "referrer", "channel_referer", "channel_referrer", HttpHeaders.REFERER);
                            if (strOptHeaderValue2 == null) {
                                if (map != 0) {
                                    strOptHeaderValue2 = map.get(HttpHeaders.REFERER);
                                } else {
                                    strOptHeaderValue2 = null;
                                }
                            }
                            strOptHeaderValue3 = optHeaderValue(jSONObjectOptJSONObject, "origin", "channel_origin", str13);
                            if (strOptHeaderValue3 == null) {
                                if (map != 0) {
                                    strOptHeaderValue3 = map.get(str13);
                                } else {
                                    strOptHeaderValue3 = null;
                                }
                            }
                            str7 = str13;
                            strOptHeaderValue4 = optHeaderValue(jSONObjectOptJSONObject, "cookie", "cookies", "channel_cookie", HttpHeaders.COOKIE);
                            if (strOptHeaderValue4 == null) {
                                if (map != 0) {
                                    strOptHeaderValue4 = map.get(HttpHeaders.COOKIE);
                                } else {
                                    strOptHeaderValue4 = null;
                                }
                            }
                            listExtractChannelStreamSourcesFromJson = extractChannelStreamSourcesFromJson(jSONObjectOptJSONObject, strOptHeaderValue, strOptHeaderValue2, strOptHeaderValue3, strOptHeaderValue4);
                            channelStreamSource = (ChannelStreamSource) CollectionsKt.firstOrNull((List) listExtractChannelStreamSourcesFromJson);
                            if (channelStreamSource != null) {
                                url = channelStreamSource.getUrl();
                            } else {
                                url = null;
                            }
                            if (url == null) {
                                str8 = str2;
                            } else {
                                str8 = url;
                            }
                            str9 = strOptHeaderValue2;
                            if (listExtractChannelStreamSourcesFromJson.size() > 1) {
                                listEmptyList = CollectionsKt.drop(listExtractChannelStreamSourcesFromJson, 1);
                            } else {
                                listEmptyList = CollectionsKt.emptyList();
                            }
                            list = listEmptyList;
                            if (channelStreamSource != null) {
                                strOptHeaderValue = userAgent;
                            }
                            if (channelStreamSource != null) {
                                referrer = str9;
                            } else {
                                referrer = str9;
                            }
                            if (channelStreamSource != null) {
                                strOptHeaderValue3 = origin;
                            }
                            if (channelStreamSource != null) {
                                str10 = strOptHeaderValue4;
                            } else {
                                str10 = strOptHeaderValue4;
                            }
                            if (strOptHeaderValue == null) {
                                Log.d("JSON_HEADERS", "Kanal: " + strOptString + " | ID: " + strOptString8 + " | Yedek Sayısı: " + list.size());
                                if (strOptHeaderValue != null) {
                                    Log.d("JSON_HEADERS", "   - User-Agent: " + strOptHeaderValue);
                                }
                                if (referrer != null) {
                                    Log.d("JSON_HEADERS", "   - Referer: " + referrer);
                                }
                                if (strOptHeaderValue3 != null) {
                                    Log.d("JSON_HEADERS", "   - Origin: " + strOptHeaderValue3);
                                }
                                if (str10 != null) {
                                    Log.d("JSON_HEADERS", "   - Cookie: [present]");
                                }
                            } else {
                                Log.d("JSON_HEADERS", "Kanal: " + strOptString + " | ID: " + strOptString8 + " | Yedek Sayısı: " + list.size());
                                if (strOptHeaderValue != null) {
                                    Log.d("JSON_HEADERS", "   - User-Agent: " + strOptHeaderValue);
                                }
                                if (referrer != null) {
                                    Log.d("JSON_HEADERS", "   - Referer: " + referrer);
                                }
                                if (strOptHeaderValue3 != null) {
                                    Log.d("JSON_HEADERS", "   - Origin: " + strOptHeaderValue3);
                                }
                                if (str10 != null) {
                                    Log.d("JSON_HEADERS", "   - Cookie: [present]");
                                }
                            }
                            if (str8.length() <= 0) {
                            }
                            str11 = strOptString8;
                            if (str11.length() == 0) {
                                str11 = strOptString;
                            }
                            arrayList3.add(new Channel(str11, strOptString, str8, strOptString4, jSONObjectOptJSONObject.optInt("p", arrayList3.size() + 1), str5, str19, strOptHeaderValue, referrer, strOptHeaderValue3, str110, strOptString7, str, null, str10, null, null, null, false, null, null, null, list, 4169728, null));
                        }
                        i3 = i2 + 1;
                        str15 = str3;
                        str16 = str4;
                        length = i;
                        jSONArrayPut = jSONArray;
                        str13 = str7;
                        str14 = null;
                    } else {
                        i2 = i3;
                    }
                    strOptString = strOptString10;
                    strOptString2 = jSONObjectOptJSONObject.optString("tvg-id");
                    Intrinsics.checkNotNull(strOptString2);
                    if (!StringsKt.isBlank(strOptString2)) {
                        strOptString2 = null;
                    }
                    if (strOptString2 == null) {
                        strOptString2 = jSONObjectOptJSONObject.optString("tvg_id");
                        Intrinsics.checkNotNull(strOptString2);
                        if (!StringsKt.isBlank(strOptString2)) {
                            strOptString2 = null;
                        }
                        if (strOptString2 == null) {
                            strOptString2 = jSONObjectOptJSONObject.optString("epg_id");
                            Intrinsics.checkNotNull(strOptString2);
                            if (!StringsKt.isBlank(strOptString2)) {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                strOptString2 = jSONObjectOptJSONObject.optString("xmltv_id");
                                Intrinsics.checkNotNull(strOptString2);
                                if (StringsKt.isBlank(strOptString2)) {
                                    str = strOptString2;
                                } else {
                                    str = null;
                                }
                            } else {
                                str = strOptString2;
                            }
                        } else {
                            str = strOptString2;
                        }
                    } else {
                        str = strOptString2;
                    }
                    strOptString3 = jSONObjectOptJSONObject.optString("tvg-logo");
                    Intrinsics.checkNotNull(strOptString3);
                    if (!StringsKt.isBlank(strOptString3)) {
                        strOptString3 = null;
                    }
                    if (strOptString3 == null) {
                        strOptString3 = jSONObjectOptJSONObject.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
                        Intrinsics.checkNotNull(strOptString3);
                        if (!StringsKt.isBlank(strOptString3)) {
                            strOptString3 = null;
                        }
                        if (strOptString3 == null) {
                            strOptString3 = jSONObjectOptJSONObject.optString("channel_logo");
                        }
                    }
                    if (strOptString3 != null) {
                        str2 = "";
                        str3 = str15;
                        str4 = str16;
                        z = false;
                        if (StringsKt.startsWith$default(strOptString3, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                        }
                        strOptString4 = jSONObjectOptJSONObject.optString("tvg-country");
                        Intrinsics.checkNotNull(strOptString4);
                        if (!StringsKt.isBlank(strOptString4)) {
                            strOptString4 = null;
                        }
                        if (strOptString4 == null) {
                            String strOptString16 = jSONObjectOptJSONObject.optString("country", "Diğer");
                            Intrinsics.checkNotNullExpressionValue(strOptString16, "optString(...)");
                            strOptString4 = StringsKt.trim((CharSequence) strOptString16).toString();
                        }
                        strOptString5 = jSONObjectOptJSONObject.optString("group-title");
                        Intrinsics.checkNotNull(strOptString5);
                        if (StringsKt.isBlank(strOptString5)) {
                            strOptString5 = null;
                        }
                        if (strOptString5 == null) {
                            strOptString5 = jSONObjectOptJSONObject.optString("category");
                            Intrinsics.checkNotNull(strOptString5);
                            if (!StringsKt.isBlank(strOptString5)) {
                                strOptString5 = null;
                            }
                            if (strOptString5 == null) {
                                String strOptString17 = jSONObjectOptJSONObject.optString("channel_type", strOptString4);
                                Intrinsics.checkNotNullExpressionValue(strOptString17, "optString(...)");
                                strOptString5 = StringsKt.trim((CharSequence) strOptString17).toString();
                            }
                        }
                        String str111 = strOptString5;
                        strOptString6 = jSONObjectOptJSONObject.optString("stream_type");
                        Intrinsics.checkNotNull(strOptString6);
                        if (!StringsKt.isBlank(strOptString6)) {
                            strOptString6 = null;
                        }
                        if (strOptString6 == null) {
                            str6 = null;
                            strOptString6 = jSONObjectOptJSONObject.optString("channel_type", null);
                        } else {
                            str6 = null;
                        }
                        strOptString7 = jSONObjectOptJSONObject.optString("youtube_channel_id", str6);
                        if (Intrinsics.areEqual(strOptString6, "youtube")) {
                            z2 = z;
                        } else {
                            z2 = z;
                        }
                        strOptHeaderValue = optHeaderValue(jSONObjectOptJSONObject, "userAgent", "user_agent", "user-agent", "User-Agent", "useragent", "ua");
                        if (strOptHeaderValue == null) {
                            if (map != 0) {
                                strOptHeaderValue = map.get("User-Agent");
                            } else {
                                strOptHeaderValue = null;
                            }
                        }
                        String str112 = strOptString6;
                        boolean z5 = z2;
                        strOptHeaderValue2 = optHeaderValue(jSONObjectOptJSONObject, "referer", "referrer", "channel_referer", "channel_referrer", HttpHeaders.REFERER);
                        if (strOptHeaderValue2 == null) {
                            if (map != 0) {
                                strOptHeaderValue2 = map.get(HttpHeaders.REFERER);
                            } else {
                                strOptHeaderValue2 = null;
                            }
                        }
                        strOptHeaderValue3 = optHeaderValue(jSONObjectOptJSONObject, "origin", "channel_origin", str13);
                        if (strOptHeaderValue3 == null) {
                            if (map != 0) {
                                strOptHeaderValue3 = map.get(str13);
                            } else {
                                strOptHeaderValue3 = null;
                            }
                        }
                        str7 = str13;
                        strOptHeaderValue4 = optHeaderValue(jSONObjectOptJSONObject, "cookie", "cookies", "channel_cookie", HttpHeaders.COOKIE);
                        if (strOptHeaderValue4 == null) {
                            if (map != 0) {
                                strOptHeaderValue4 = map.get(HttpHeaders.COOKIE);
                            } else {
                                strOptHeaderValue4 = null;
                            }
                        }
                        listExtractChannelStreamSourcesFromJson = extractChannelStreamSourcesFromJson(jSONObjectOptJSONObject, strOptHeaderValue, strOptHeaderValue2, strOptHeaderValue3, strOptHeaderValue4);
                        channelStreamSource = (ChannelStreamSource) CollectionsKt.firstOrNull((List) listExtractChannelStreamSourcesFromJson);
                        if (channelStreamSource != null) {
                            url = channelStreamSource.getUrl();
                        } else {
                            url = null;
                        }
                        if (url == null) {
                            str8 = str2;
                        } else {
                            str8 = url;
                        }
                        str9 = strOptHeaderValue2;
                        if (listExtractChannelStreamSourcesFromJson.size() > 1) {
                            listEmptyList = CollectionsKt.drop(listExtractChannelStreamSourcesFromJson, 1);
                        } else {
                            listEmptyList = CollectionsKt.emptyList();
                        }
                        list = listEmptyList;
                        if (channelStreamSource != null) {
                            strOptHeaderValue = userAgent;
                        }
                        if (channelStreamSource != null) {
                            referrer = str9;
                        } else {
                            referrer = str9;
                        }
                        if (channelStreamSource != null) {
                            strOptHeaderValue3 = origin;
                        }
                        if (channelStreamSource != null) {
                            str10 = strOptHeaderValue4;
                        } else {
                            str10 = strOptHeaderValue4;
                        }
                        if (strOptHeaderValue == null) {
                            Log.d("JSON_HEADERS", "Kanal: " + strOptString + " | ID: " + strOptString8 + " | Yedek Sayısı: " + list.size());
                            if (strOptHeaderValue != null) {
                                Log.d("JSON_HEADERS", "   - User-Agent: " + strOptHeaderValue);
                            }
                            if (referrer != null) {
                                Log.d("JSON_HEADERS", "   - Referer: " + referrer);
                            }
                            if (strOptHeaderValue3 != null) {
                                Log.d("JSON_HEADERS", "   - Origin: " + strOptHeaderValue3);
                            }
                            if (str10 != null) {
                                Log.d("JSON_HEADERS", "   - Cookie: [present]");
                            }
                        } else {
                            Log.d("JSON_HEADERS", "Kanal: " + strOptString + " | ID: " + strOptString8 + " | Yedek Sayısı: " + list.size());
                            if (strOptHeaderValue != null) {
                                Log.d("JSON_HEADERS", "   - User-Agent: " + strOptHeaderValue);
                            }
                            if (referrer != null) {
                                Log.d("JSON_HEADERS", "   - Referer: " + referrer);
                            }
                            if (strOptHeaderValue3 != null) {
                                Log.d("JSON_HEADERS", "   - Origin: " + strOptHeaderValue3);
                            }
                            if (str10 != null) {
                                Log.d("JSON_HEADERS", "   - Cookie: [present]");
                            }
                        }
                        if (str8.length() <= 0) {
                        }
                        str11 = strOptString8;
                        if (str11.length() == 0) {
                            str11 = strOptString;
                        }
                        arrayList3.add(new Channel(str11, strOptString, str8, strOptString4, jSONObjectOptJSONObject.optInt("p", arrayList3.size() + 1), str5, str111, strOptHeaderValue, referrer, strOptHeaderValue3, str112, strOptString7, str, null, str10, null, null, null, false, null, null, null, list, 4169728, null));
                        i3 = i2 + 1;
                        str15 = str3;
                        str16 = str4;
                        length = i;
                        jSONArrayPut = jSONArray;
                        str13 = str7;
                        str14 = null;
                    } else {
                        str2 = "";
                        str3 = str15;
                        str4 = str16;
                        z = false;
                    }
                    strOptString4 = jSONObjectOptJSONObject.optString("tvg-country");
                    Intrinsics.checkNotNull(strOptString4);
                    if (!StringsKt.isBlank(strOptString4)) {
                        strOptString4 = null;
                    }
                    if (strOptString4 == null) {
                        String strOptString18 = jSONObjectOptJSONObject.optString("country", "Diğer");
                        Intrinsics.checkNotNullExpressionValue(strOptString18, "optString(...)");
                        strOptString4 = StringsKt.trim((CharSequence) strOptString18).toString();
                    }
                    strOptString5 = jSONObjectOptJSONObject.optString("group-title");
                    Intrinsics.checkNotNull(strOptString5);
                    if (StringsKt.isBlank(strOptString5)) {
                        strOptString5 = null;
                    }
                    if (strOptString5 == null) {
                        strOptString5 = jSONObjectOptJSONObject.optString("category");
                        Intrinsics.checkNotNull(strOptString5);
                        if (!StringsKt.isBlank(strOptString5)) {
                            strOptString5 = null;
                        }
                        if (strOptString5 == null) {
                            String strOptString19 = jSONObjectOptJSONObject.optString("channel_type", strOptString4);
                            Intrinsics.checkNotNullExpressionValue(strOptString19, "optString(...)");
                            strOptString5 = StringsKt.trim((CharSequence) strOptString19).toString();
                        }
                    }
                    String str113 = strOptString5;
                    strOptString6 = jSONObjectOptJSONObject.optString("stream_type");
                    Intrinsics.checkNotNull(strOptString6);
                    if (!StringsKt.isBlank(strOptString6)) {
                        strOptString6 = null;
                    }
                    if (strOptString6 == null) {
                        str6 = null;
                        strOptString6 = jSONObjectOptJSONObject.optString("channel_type", null);
                    } else {
                        str6 = null;
                    }
                    strOptString7 = jSONObjectOptJSONObject.optString("youtube_channel_id", str6);
                    if (Intrinsics.areEqual(strOptString6, "youtube")) {
                        z2 = z;
                    } else {
                        z2 = z;
                    }
                    strOptHeaderValue = optHeaderValue(jSONObjectOptJSONObject, "userAgent", "user_agent", "user-agent", "User-Agent", "useragent", "ua");
                    if (strOptHeaderValue == null) {
                        if (map != 0) {
                            strOptHeaderValue = map.get("User-Agent");
                        } else {
                            strOptHeaderValue = null;
                        }
                    }
                    String str114 = strOptString6;
                    boolean z6 = z2;
                    strOptHeaderValue2 = optHeaderValue(jSONObjectOptJSONObject, "referer", "referrer", "channel_referer", "channel_referrer", HttpHeaders.REFERER);
                    if (strOptHeaderValue2 == null) {
                        if (map != 0) {
                            strOptHeaderValue2 = map.get(HttpHeaders.REFERER);
                        } else {
                            strOptHeaderValue2 = null;
                        }
                    }
                    strOptHeaderValue3 = optHeaderValue(jSONObjectOptJSONObject, "origin", "channel_origin", str13);
                    if (strOptHeaderValue3 == null) {
                        if (map != 0) {
                            strOptHeaderValue3 = map.get(str13);
                        } else {
                            strOptHeaderValue3 = null;
                        }
                    }
                    str7 = str13;
                    strOptHeaderValue4 = optHeaderValue(jSONObjectOptJSONObject, "cookie", "cookies", "channel_cookie", HttpHeaders.COOKIE);
                    if (strOptHeaderValue4 == null) {
                        if (map != 0) {
                            strOptHeaderValue4 = map.get(HttpHeaders.COOKIE);
                        } else {
                            strOptHeaderValue4 = null;
                        }
                    }
                    listExtractChannelStreamSourcesFromJson = extractChannelStreamSourcesFromJson(jSONObjectOptJSONObject, strOptHeaderValue, strOptHeaderValue2, strOptHeaderValue3, strOptHeaderValue4);
                    channelStreamSource = (ChannelStreamSource) CollectionsKt.firstOrNull((List) listExtractChannelStreamSourcesFromJson);
                    if (channelStreamSource != null) {
                        url = channelStreamSource.getUrl();
                    } else {
                        url = null;
                    }
                    if (url == null) {
                        str8 = str2;
                    } else {
                        str8 = url;
                    }
                    str9 = strOptHeaderValue2;
                    if (listExtractChannelStreamSourcesFromJson.size() > 1) {
                        listEmptyList = CollectionsKt.drop(listExtractChannelStreamSourcesFromJson, 1);
                    } else {
                        listEmptyList = CollectionsKt.emptyList();
                    }
                    list = listEmptyList;
                    if (channelStreamSource != null) {
                        strOptHeaderValue = userAgent;
                    }
                    if (channelStreamSource != null) {
                        referrer = str9;
                    } else {
                        referrer = str9;
                    }
                    if (channelStreamSource != null) {
                        strOptHeaderValue3 = origin;
                    }
                    if (channelStreamSource != null) {
                        str10 = strOptHeaderValue4;
                    } else {
                        str10 = strOptHeaderValue4;
                    }
                    if (strOptHeaderValue == null) {
                        Log.d("JSON_HEADERS", "Kanal: " + strOptString + " | ID: " + strOptString8 + " | Yedek Sayısı: " + list.size());
                        if (strOptHeaderValue != null) {
                            Log.d("JSON_HEADERS", "   - User-Agent: " + strOptHeaderValue);
                        }
                        if (referrer != null) {
                            Log.d("JSON_HEADERS", "   - Referer: " + referrer);
                        }
                        if (strOptHeaderValue3 != null) {
                            Log.d("JSON_HEADERS", "   - Origin: " + strOptHeaderValue3);
                        }
                        if (str10 != null) {
                            Log.d("JSON_HEADERS", "   - Cookie: [present]");
                        }
                    } else {
                        Log.d("JSON_HEADERS", "Kanal: " + strOptString + " | ID: " + strOptString8 + " | Yedek Sayısı: " + list.size());
                        if (strOptHeaderValue != null) {
                            Log.d("JSON_HEADERS", "   - User-Agent: " + strOptHeaderValue);
                        }
                        if (referrer != null) {
                            Log.d("JSON_HEADERS", "   - Referer: " + referrer);
                        }
                        if (strOptHeaderValue3 != null) {
                            Log.d("JSON_HEADERS", "   - Origin: " + strOptHeaderValue3);
                        }
                        if (str10 != null) {
                            Log.d("JSON_HEADERS", "   - Cookie: [present]");
                        }
                    }
                    if (str8.length() <= 0) {
                    }
                    str11 = strOptString8;
                    if (str11.length() == 0) {
                        str11 = strOptString;
                    }
                    arrayList3.add(new Channel(str11, strOptString, str8, strOptString4, jSONObjectOptJSONObject.optInt("p", arrayList3.size() + 1), str5, str113, strOptHeaderValue, referrer, strOptHeaderValue3, str114, strOptString7, str, null, str10, null, null, null, false, null, null, null, list, 4169728, null));
                    i3 = i2 + 1;
                    str15 = str3;
                    str16 = str4;
                    length = i;
                    jSONArrayPut = jSONArray;
                    str13 = str7;
                    str14 = null;
                }
                i3 = i2 + 1;
                str15 = str3;
                str16 = str4;
                length = i;
                jSONArrayPut = jSONArray;
                str13 = str7;
                str14 = null;
            }
            return CollectionsKt.sortedWith(mergeDuplicateChannelsWithBackups(arrayList3), new Comparator() { // from class: com.gunes.tv.MainActivityChannelParsersKt$parseChannels$$inlined$sortedBy$2
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    String lowerCase = ((Channel) t).getName().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    String lowerCase2 = ((Channel) t2).getName().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                    return ComparisonsKt.compareValues(lowerCase, lowerCase2);
                }
            });
        } catch (Exception e4) {
            Log.e("MainActivity", "JSON genel ayrıştırma hatası: " + e4.getMessage(), e4);
            return CollectionsKt.emptyList();
        }
    }

    private static final List<ChannelStreamSource> extractChannelStreamSourcesFromJson(JSONObject jSONObject, String str, String str2, String str3, String str4) throws UnsupportedEncodingException {
        ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        Iterator it = CollectionsKt.listOf((Object[]) new String[]{"channel_url", ImagesContract.URL}).iterator();
        while (it.hasNext()) {
            Object objOpt = jSONObject.opt((String) it.next());
            if (objOpt != null && !Intrinsics.areEqual(objOpt, JSONObject.NULL)) {
                extractChannelStreamSourcesFromJson$parseSourceElement(hashSet, arrayList, str, str2, str3, str4, objOpt);
            }
        }
        Iterator it2 = CollectionsKt.listOf((Object[]) new String[]{"urls", "channel_urls", "sources", "backups", "backup_urls", "backupUrls", "streams"}).iterator();
        while (it2.hasNext()) {
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray((String) it2.next());
            if (jSONArrayOptJSONArray != null) {
                extractChannelStreamSourcesFromJson$parseSourceElement(hashSet, arrayList, str, str2, str3, str4, jSONArrayOptJSONArray);
            }
        }
        for (String str5 : CollectionsKt.listOf((Object[]) new String[]{"url2", "url3", "url4", "url5", "url6", "backup1", "backup2", "backup3", "backup4", "backup5", "backup_url", "backup_url_1", "backup_url_2", "backup_url_3"})) {
            if (jSONObject.has(str5)) {
                extractChannelStreamSourcesFromJson$parseSourceElement(hashSet, arrayList, str, str2, str3, str4, jSONObject.opt(str5));
            }
        }
        return arrayList;
    }

    static /* synthetic */ void extractChannelStreamSourcesFromJson$addRawUrlCandidate$default(HashSet hashSet, ArrayList arrayList, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, int i, Object obj) throws UnsupportedEncodingException {
        if ((i & 128) != 0) {
            str6 = null;
        }
        if ((i & 256) != 0) {
            str7 = null;
        }
        if ((i & 512) != 0) {
            str8 = null;
        }
        if ((i & 1024) != 0) {
            str9 = null;
        }
        if ((i & 2048) != 0) {
            str10 = null;
        }
        extractChannelStreamSourcesFromJson$addRawUrlCandidate(hashSet, arrayList, str, str2, str3, str4, str5, str6, str7, str8, str9, str10);
    }

    private static final void extractChannelStreamSourcesFromJson$addRawUrlCandidate(HashSet<String> hashSet, ArrayList<ChannelStreamSource> arrayList, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10) throws UnsupportedEncodingException {
        String string;
        String str11 = null;
        String string2 = str5 != null ? StringsKt.trim((CharSequence) str5).toString() : null;
        if (string2 == null) {
            string2 = "";
        }
        if (string2.length() == 0 || StringsKt.equals(string2, AbstractJsonLexerKt.NULL, true) || StringsKt.startsWith$default(string2, "[", false, 2, (Object) null)) {
            return;
        }
        InlineUrlHeaders inlineUrlHeaders = parseInlineUrlHeaders(string2);
        String string3 = StringsKt.trim((CharSequence) inlineUrlHeaders.getUrl()).toString();
        if (string3.length() != 0 && hashSet.add(string3)) {
            if (str6 != null && (string = StringsKt.trim((CharSequence) str6).toString()) != null && string.length() > 0) {
                str11 = string;
            }
            String str12 = inlineUrlHeaders.getHeaders().get("User-Agent");
            if (str12 == null) {
                str12 = str7 == null ? str : str7;
            }
            String str13 = inlineUrlHeaders.getHeaders().get(HttpHeaders.REFERER);
            if (str13 == null) {
                str13 = str8 == null ? str2 : str8;
            }
            String str14 = inlineUrlHeaders.getHeaders().get(HttpHeaders.ORIGIN);
            if (str14 == null) {
                str14 = str9 == null ? str3 : str9;
            }
            String str15 = inlineUrlHeaders.getHeaders().get(HttpHeaders.COOKIE);
            if (str15 == null) {
                str15 = str10 == null ? str4 : str10;
            }
            arrayList.add(new ChannelStreamSource(string3, str11, str12, str13, str14, str15));
        }
    }

    private static final void extractChannelStreamSourcesFromJson$parseSourceElement(HashSet<String> hashSet, ArrayList<ChannelStreamSource> arrayList, String str, String str2, String str3, String str4, Object obj) throws UnsupportedEncodingException {
        if (obj instanceof String) {
            extractChannelStreamSourcesFromJson$addRawUrlCandidate$default(hashSet, arrayList, str, str2, str3, str4, (String) obj, null, null, null, null, null, Utf8.MASK_2BYTES, null);
            return;
        }
        if (obj instanceof JSONObject) {
            JSONObject jSONObject = (JSONObject) obj;
            extractChannelStreamSourcesFromJson$addRawUrlCandidate(hashSet, arrayList, str, str2, str3, str4, optFirstNonBlank(jSONObject, ImagesContract.URL, "channel_url", "stream_url", "src", "link"), optFirstNonBlank(jSONObject, Constants.ScionAnalytics.PARAM_LABEL, "name", TvContractCompat.ProgramColumns.COLUMN_TITLE, "quality", "server"), optHeaderValue(jSONObject, "userAgent", "user_agent", "user-agent", "User-Agent", "useragent", "ua"), optHeaderValue(jSONObject, "referer", "referrer", "channel_referer", "channel_referrer", HttpHeaders.REFERER), optHeaderValue(jSONObject, "origin", "channel_origin", HttpHeaders.ORIGIN), optHeaderValue(jSONObject, "cookie", "cookies", "channel_cookie", HttpHeaders.COOKIE));
        } else if (obj instanceof JSONArray) {
            JSONArray jSONArray = (JSONArray) obj;
            int length = jSONArray.length();
            for (int i = 0; i < length; i++) {
                extractChannelStreamSourcesFromJson$parseSourceElement(hashSet, arrayList, str, str2, str3, str4, jSONArray.opt(i));
            }
        }
    }

    private static final List<Channel> mergeDuplicateChannelsWithBackups(List<Channel> list) {
        String url;
        String youtube_channel_id;
        if (list.size() <= 1) {
            return list;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Channel channel : list) {
            if ((Intrinsics.areEqual(channel.getStream_type(), "youtube") && (youtube_channel_id = channel.getYoutube_channel_id()) != null && youtube_channel_id.length() != 0) || StringsKt.isBlank(channel.getId())) {
                linkedHashMap.put("single_" + linkedHashMap.size() + "_" + channel.hashCode(), channel);
            } else {
                String lowerCase = StringsKt.trim((CharSequence) channel.getId()).toString().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                String lowerCase2 = StringsKt.trim((CharSequence) channel.getCategory()).toString().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                String str = lowerCase + "|" + lowerCase2;
                Channel channel2 = (Channel) linkedHashMap.get(str);
                if (channel2 == null) {
                    linkedHashMap.put(str, channel);
                } else {
                    ArrayList arrayList = new ArrayList();
                    HashSet hashSet = new HashSet();
                    for (ChannelStreamSource channelStreamSource : CollectionsKt.plus((Collection) MainActivityKt.allStreamSources(channel2), (Iterable) MainActivityKt.allStreamSources(channel))) {
                        String string = StringsKt.trim((CharSequence) channelStreamSource.getUrl()).toString();
                        if (string.length() > 0 && hashSet.add(string)) {
                            arrayList.add(channelStreamSource);
                        }
                    }
                    ChannelStreamSource channelStreamSource2 = (ChannelStreamSource) CollectionsKt.firstOrNull((List) arrayList);
                    List listDrop = arrayList.size() > 1 ? CollectionsKt.drop(arrayList, 1) : CollectionsKt.emptyList();
                    LinkedHashMap linkedHashMap2 = linkedHashMap;
                    if (channelStreamSource2 == null || (url = channelStreamSource2.getUrl()) == null) {
                        url = channel2.getUrl();
                    }
                    String str2 = url;
                    String logo = channel2.getLogo();
                    if (logo == null) {
                        logo = channel.getLogo();
                    }
                    String str3 = logo;
                    String tvgId = channel2.getTvgId();
                    if (tvgId == null) {
                        tvgId = channel.getTvgId();
                    }
                    linkedHashMap2.put(str, Channel.copy$default(channel2, null, null, str2, null, 0, str3, null, null, null, null, null, null, tvgId, null, null, null, null, null, false, null, null, null, listDrop, 4190171, null));
                }
            }
        }
        Collection collectionValues = linkedHashMap.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        return CollectionsKt.toList(collectionValues);
    }

    public static /* synthetic */ List parseHtmlChannels$default(String str, String str2, Map map, int i, Object obj) {
        if ((i & 4) != 0) {
            map = null;
        }
        return parseHtmlChannels(str, str2, map);
    }

    /* JADX WARN: Code duplicated, block: B:117:0x0265 A[PHI: r8
      0x0265: PHI (r8v27 java.lang.String) = (r8v26 java.lang.String), (r8v41 java.lang.String) binds: [B:110:0x024a, B:115:0x0260] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:78:0x01cd A[PHI: r8
      0x01cd: PHI (r8v18 java.lang.String) = (r8v17 java.lang.String), (r8v62 java.lang.String) binds: [B:71:0x01b2, B:76:0x01c8] A[DONT_GENERATE, DONT_INLINE]] */
    public static final List<Channel> parseHtmlChannels(String html, String providerName, Map<String, String> map) {
        String str;
        String str2;
        String str3;
        String str4;
        String strText;
        String strText2;
        String strText3;
        Intrinsics.checkNotNullParameter(html, "html");
        Intrinsics.checkNotNullParameter(providerName, "providerName");
        try {
            Document document = Jsoup.parse(html);
            Intrinsics.checkNotNullExpressionValue(document, "parse(...)");
            ArrayList arrayList = new ArrayList();
            Elements elementsSelect = document.select("a[href*='m3u8'], a[href*='.ts'], li[data-url], div[data-url], item[url]");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            Iterator it = elementsSelect.iterator();
            Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
            while (it.hasNext()) {
                Object next = it.next();
                Intrinsics.checkNotNullExpressionValue(next, "next(...)");
                Element element = (Element) next;
                String strAttr = element.attr("href");
                Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                String string = StringsKt.trim((CharSequence) strAttr).toString();
                if (StringsKt.isBlank(string) || (!StringsKt.contains$default((CharSequence) string, (CharSequence) "m3u8", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) string, (CharSequence) ".ts", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) string, (CharSequence) ProxyConfig.MATCH_HTTP, false, 2, (Object) null))) {
                    string = null;
                }
                if (string == null) {
                    String strAttr2 = element.attr("data-url");
                    Intrinsics.checkNotNullExpressionValue(strAttr2, "attr(...)");
                    string = StringsKt.trim((CharSequence) strAttr2).toString();
                    if (StringsKt.isBlank(string)) {
                        string = null;
                    }
                    if (string == null) {
                        String strAttr3 = element.attr(ImagesContract.URL);
                        Intrinsics.checkNotNullExpressionValue(strAttr3, "attr(...)");
                        string = StringsKt.trim((CharSequence) strAttr3).toString();
                        if (StringsKt.isBlank(string)) {
                            string = null;
                        }
                    }
                }
                String str5 = string;
                if (str5 != null && str5.length() != 0 && (StringsKt.contains$default((CharSequence) string, (CharSequence) "m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) string, (CharSequence) ".ts", false, 2, (Object) null) || StringsKt.startsWith$default(string, ProxyConfig.MATCH_HTTP, false, 2, (Object) null))) {
                    String strAttr4 = element.attr("data-tvg-name");
                    Intrinsics.checkNotNull(strAttr4);
                    if (StringsKt.isBlank(strAttr4)) {
                        strAttr4 = null;
                    }
                    if (strAttr4 == null) {
                        strAttr4 = element.attr("data-name");
                        Intrinsics.checkNotNull(strAttr4);
                        if (StringsKt.isBlank(strAttr4)) {
                            strAttr4 = null;
                        }
                        if (strAttr4 == null) {
                            Element elementSelectFirst = element.selectFirst(TvContractCompat.ProgramColumns.COLUMN_TITLE);
                            strAttr4 = (elementSelectFirst == null || (strText3 = elementSelectFirst.text()) == null) ? null : StringsKt.trim((CharSequence) strText3).toString();
                            if (strAttr4 == null) {
                                Element elementSelectFirst2 = element.selectFirst("name");
                                strAttr4 = (elementSelectFirst2 == null || (strText2 = elementSelectFirst2.text()) == null) ? null : StringsKt.trim((CharSequence) strText2).toString();
                                if (strAttr4 == null) {
                                    String strText4 = element.text();
                                    Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                                    String string2 = StringsKt.trim((CharSequence) strText4).toString();
                                    if (string2.length() == 0) {
                                        string2 = "İsimsiz " + providerName + " Kanalı";
                                    }
                                    strAttr4 = string2;
                                }
                            }
                        }
                    }
                    String str6 = strAttr4;
                    String strAttr5 = element.attr("data-tvg-id");
                    Intrinsics.checkNotNull(strAttr5);
                    if (StringsKt.isBlank(strAttr5)) {
                        strAttr5 = null;
                    }
                    if (strAttr5 == null) {
                        strAttr5 = element.attr("data-id");
                        Intrinsics.checkNotNull(strAttr5);
                        if (StringsKt.isBlank(strAttr5)) {
                            strAttr5 = null;
                        }
                        if (strAttr5 == null) {
                            str = str6;
                        } else {
                            str = strAttr5;
                        }
                    } else {
                        str = strAttr5;
                    }
                    String strAttr6 = element.attr("data-tvg-logo");
                    Intrinsics.checkNotNull(strAttr6);
                    if (StringsKt.isBlank(strAttr6)) {
                        strAttr6 = null;
                    }
                    if (strAttr6 == null) {
                        strAttr6 = element.attr("data-logo");
                        Intrinsics.checkNotNull(strAttr6);
                        if (StringsKt.isBlank(strAttr6)) {
                            strAttr6 = null;
                        }
                        if (strAttr6 == null) {
                            Element elementSelectFirst3 = element.selectFirst("img");
                            strAttr6 = elementSelectFirst3 != null ? elementSelectFirst3.attr("abs:src") : null;
                            if (strAttr6 == null) {
                                Element elementSelectFirst4 = element.selectFirst(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
                                strAttr6 = (elementSelectFirst4 == null || (strText = elementSelectFirst4.text()) == null) ? null : StringsKt.trim((CharSequence) strText).toString();
                            }
                        }
                    }
                    String str7 = (strAttr6 == null || !StringsKt.startsWith$default(strAttr6, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) ? null : strAttr6;
                    String strAttr7 = element.attr("data-tvg-country");
                    Intrinsics.checkNotNull(strAttr7);
                    if (StringsKt.isBlank(strAttr7)) {
                        strAttr7 = null;
                    }
                    if (strAttr7 == null) {
                        strAttr7 = element.attr("data-country");
                        Intrinsics.checkNotNull(strAttr7);
                        if (StringsKt.isBlank(strAttr7)) {
                            strAttr7 = null;
                        }
                        if (strAttr7 == null) {
                            str2 = "Diğer";
                        } else {
                            str2 = strAttr7;
                        }
                    } else {
                        str2 = strAttr7;
                    }
                    String strAttr8 = element.attr("data-group-title");
                    Intrinsics.checkNotNull(strAttr8);
                    if (StringsKt.isBlank(strAttr8)) {
                        strAttr8 = null;
                    }
                    if (strAttr8 == null) {
                        String strAttr9 = element.attr("data-category");
                        Intrinsics.checkNotNull(strAttr9);
                        if (StringsKt.isBlank(strAttr9)) {
                            strAttr9 = null;
                        }
                        str3 = strAttr9 == null ? "Diğer" : strAttr9;
                    } else {
                        str3 = strAttr8;
                    }
                    String lowerCase = string.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (!StringsKt.endsWith$default(lowerCase, ".mp4", false, 2, (Object) null)) {
                        String lowerCase2 = string.toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                        str4 = StringsKt.endsWith$default(lowerCase2, ".mkv", false, 2, (Object) null) ? "movie" : "live";
                    }
                    arrayList.add(new Channel(str, str6, string, str2, arrayList.size() + 1, str7, str3, map != null ? map.get("User-Agent") : null, map != null ? map.get(HttpHeaders.REFERER) : null, map != null ? map.get(HttpHeaders.ORIGIN) : null, str4, null, null, null, null, null, null, null, false, null, null, null, null, 8386560, null));
                }
            }
            return CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.MainActivityChannelParsersKt$parseHtmlChannels$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    String lowerCase3 = ((Channel) t).getName().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                    String lowerCase4 = ((Channel) t2).getName().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                    return ComparisonsKt.compareValues(lowerCase3, lowerCase4);
                }
            });
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    private static final String optFirstNonBlank(JSONObject jSONObject, String... strArr) {
        for (String str : strArr) {
            String strOptString = jSONObject.optString(str);
            Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
            String string = StringsKt.trim((CharSequence) strOptString).toString();
            if (string.length() > 0 && !StringsKt.equals(string, AbstractJsonLexerKt.NULL, true)) {
                return string;
            }
        }
        return null;
    }
}
