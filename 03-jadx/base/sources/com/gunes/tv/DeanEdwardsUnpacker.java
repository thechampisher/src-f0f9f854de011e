package com.gunes.tv;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: CloseLoadResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\b\u0004\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000bJ\u0010\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\tH\u0002J\u0014\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\t0\u00102\u0006\u0010\u0011\u001a\u00020\tJ\u001e\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\t0\u00102\u0006\u0010\u0011\u001a\u00020\t2\b\b\u0002\u0010\u0013\u001a\u00020\u000bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/DeanEdwardsUnpacker;", "", "<init>", "()V", "PACKED_SCRIPT_PATTERN", "Ljava/util/regex/Pattern;", "WORD_TOKEN_REGEX", "Lkotlin/text/Regex;", "encodeBase", "", "num", "", "radix", "unescapeJsLiteral", "raw", "unpackSingleLayer", "", "html", "unpackAll", "maxDepth", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DeanEdwardsUnpacker {
    public static final int $stable;
    public static final DeanEdwardsUnpacker INSTANCE = new DeanEdwardsUnpacker();
    private static final Pattern PACKED_SCRIPT_PATTERN;
    private static final Regex WORD_TOKEN_REGEX;

    private DeanEdwardsUnpacker() {
    }

    static {
        Pattern patternCompile = Pattern.compile("eval\\s*\\(\\s*function\\s*\\(\\s*p\\s*,\\s*a\\s*,\\s*c\\s*,\\s*k\\s*,\\s*e\\s*,\\s*[rd]\\s*\\)\\s*\\{(?:(?!eval\\s*\\().)*?return\\s+p\\s*;?\\s*\\}\\s*\\(\\s*(?:'((?:[^'\\\\]|\\\\.)*)'|\"((?:[^\"\\\\]|\\\\.)*)\")\\s*,\\s*(\\d+)\\s*,\\s*(\\d+)\\s*,\\s*(?:'((?:[^'\\\\]|\\\\.)*)'|\"((?:[^\"\\\\]|\\\\.)*)\")\\s*\\.split\\s*\\(\\s*['\"]\\|['\"]\\s*\\)", 32);
        Intrinsics.checkNotNullExpressionValue(patternCompile, "compile(...)");
        PACKED_SCRIPT_PATTERN = patternCompile;
        WORD_TOKEN_REGEX = new Regex("\\b\\w+\\b");
        $stable = 8;
    }

    public final String encodeBase(int num, int radix) {
        if (radix < 2 || radix > 62) {
            return String.valueOf(num);
        }
        if (num < 0) {
            return "-" + encodeBase(-num, radix);
        }
        String strEncodeBase = num < radix ? "" : encodeBase(num / radix, radix);
        int i = num % radix;
        return strEncodeBase + (i > 35 ? (char) (i + 29) : Character.forDigit(i, 36));
    }

    private final String unescapeJsLiteral(String raw) {
        int i;
        int i2 = 0;
        if (!StringsKt.contains$default((CharSequence) raw, AbstractJsonLexerKt.STRING_ESC, false, 2, (Object) null)) {
            return raw;
        }
        StringBuilder sb = new StringBuilder(raw.length());
        while (i2 < raw.length()) {
            char cCharAt = raw.charAt(i2);
            if (cCharAt == '\\' && (i = i2 + 1) < raw.length()) {
                char cCharAt2 = raw.charAt(i);
                if (cCharAt2 == '\"') {
                    sb.append('\"');
                } else if (cCharAt2 == '\'') {
                    sb.append('\'');
                } else if (cCharAt2 == '/') {
                    sb.append('/');
                } else if (cCharAt2 == '\\') {
                    sb.append(AbstractJsonLexerKt.STRING_ESC);
                } else if (cCharAt2 == 'n') {
                    sb.append('\n');
                } else if (cCharAt2 == 'r') {
                    sb.append('\r');
                } else if (cCharAt2 == 't') {
                    sb.append('\t');
                } else {
                    sb.append(cCharAt);
                    sb.append(cCharAt2);
                }
                i2 += 2;
            } else {
                sb.append(cCharAt);
                i2++;
            }
        }
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    public final List<String> unpackSingleLayer(String html) {
        Integer intOrNull;
        Integer intOrNull2;
        Intrinsics.checkNotNullParameter(html, "html");
        String str = html;
        if (StringsKt.isBlank(str) || !StringsKt.contains$default((CharSequence) str, (CharSequence) "function(p,a,c,k,e,", false, 2, (Object) null)) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        Matcher matcher = PACKED_SCRIPT_PATTERN.matcher(str);
        while (matcher.find()) {
            String strGroup = matcher.group(1);
            if (strGroup != null || (strGroup = matcher.group(2)) != null) {
                String strGroup2 = matcher.group(3);
                if (strGroup2 != null && (intOrNull = StringsKt.toIntOrNull(strGroup2)) != null) {
                    int iCoerceIn = RangesKt.coerceIn(intOrNull.intValue(), 2, 62);
                    String strGroup3 = matcher.group(4);
                    if (strGroup3 != null && (intOrNull2 = StringsKt.toIntOrNull(strGroup3)) != null) {
                        int iIntValue = intOrNull2.intValue();
                        String strGroup4 = matcher.group(5);
                        if (strGroup4 != null || (strGroup4 = matcher.group(6)) != null) {
                            String strUnescapeJsLiteral = unescapeJsLiteral(strGroup);
                            List listSplit$default = StringsKt.split$default((CharSequence) unescapeJsLiteral(strGroup4), new char[]{'|'}, false, 0, 6, (Object) null);
                            if (iIntValue > 0 && !listSplit$default.isEmpty()) {
                                final HashMap map = new HashMap(iIntValue);
                                for (int i = 0; i < iIntValue; i++) {
                                    String str2 = (String) CollectionsKt.getOrNull(listSplit$default, i);
                                    String str3 = str2;
                                    if (str3 != null && str3.length() != 0) {
                                        map.put(encodeBase(i, iCoerceIn), str2);
                                    }
                                }
                                String strReplace = WORD_TOKEN_REGEX.replace(strUnescapeJsLiteral, new Function1() { // from class: com.gunes.tv.DeanEdwardsUnpacker$$ExternalSyntheticLambda0
                                    @Override // kotlin.jvm.functions.Function1
                                    public final Object invoke(Object obj) {
                                        return DeanEdwardsUnpacker.unpackSingleLayer$lambda$0(map, (MatchResult) obj);
                                    }
                                });
                                if (!StringsKt.isBlank(strReplace)) {
                                    arrayList.add(strReplace);
                                }
                            }
                        }
                    }
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence unpackSingleLayer$lambda$0(HashMap map, MatchResult m) {
        Intrinsics.checkNotNullParameter(m, "m");
        String str = (String) map.get(m.getValue());
        return str != null ? str : m.getValue();
    }

    public static /* synthetic */ List unpackAll$default(DeanEdwardsUnpacker deanEdwardsUnpacker, String str, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 2;
        }
        return deanEdwardsUnpacker.unpackAll(str, i);
    }

    public final List<String> unpackAll(String html, int maxDepth) {
        Intrinsics.checkNotNullParameter(html, "html");
        if (StringsKt.isBlank(html)) {
            return CollectionsKt.emptyList();
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        List<String> listUnpackSingleLayer = unpackSingleLayer(html);
        Iterator<T> it = listUnpackSingleLayer.iterator();
        while (it.hasNext()) {
            linkedHashSet.add((String) it.next());
        }
        int i = 1;
        while (i < maxDepth && !listUnpackSingleLayer.isEmpty()) {
            ArrayList arrayList = new ArrayList();
            Iterator<String> it2 = listUnpackSingleLayer.iterator();
            while (it2.hasNext()) {
                for (String str : unpackSingleLayer(it2.next())) {
                    if (linkedHashSet.add(str)) {
                        arrayList.add(str);
                    }
                }
            }
            i++;
            listUnpackSingleLayer = arrayList;
        }
        return CollectionsKt.toList(linkedHashSet);
    }
}
