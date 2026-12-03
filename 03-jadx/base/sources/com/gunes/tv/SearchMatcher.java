package com.gunes.tv;

import androidx.compose.material3.ProgressIndicatorKt;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import com.google.android.gms.actions.SearchIntents;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: SearchMatcher.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\b\u0004\n\u0002\u0010\u001c\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u000f\bÇ\u0002\u0018\u00002\u00020\u0001:\u00044567B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rJ\u000e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\rJ\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\rJ\u001d\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u0012\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\r¢\u0006\u0002\u0010\u0016J\u001d\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0015\u001a\u00020\r¢\u0006\u0002\u0010\u0017J\u001e\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\r0\u00192\u0006\u0010\u0012\u001a\u00020\r2\b\b\u0002\u0010\u001a\u001a\u00020\u0014JF\u0010\u001b\u001a\b\u0012\u0004\u0012\u0002H\u001c0\u0019\"\u0004\b\u0000\u0010\u001c2\u0006\u0010\u0012\u001a\u00020\r2\f\u0010\u001d\u001a\b\u0012\u0004\u0012\u0002H\u001c0\u001e2\u0012\u0010\u001f\u001a\u000e\u0012\u0004\u0012\u0002H\u001c\u0012\u0004\u0012\u00020\r0 2\b\b\u0002\u0010!\u001a\u00020\u0014J\u0010\u0010\"\u001a\u00020\r2\u0006\u0010#\u001a\u00020\rH\u0002J(\u0010$\u001a\u0004\u0018\u00010%2\u0006\u0010&\u001a\u00020\r2\f\u0010'\u001a\b\u0012\u0004\u0012\u00020\r0\u00192\u0006\u0010(\u001a\u00020)H\u0002J'\u0010*\u001a\u0004\u0018\u00010\u00142\u0006\u0010&\u001a\u00020\r2\u0006\u0010+\u001a\u00020\r2\u0006\u0010,\u001a\u00020\u0014H\u0002¢\u0006\u0002\u0010-J\u0018\u0010.\u001a\u00020)2\u0006\u0010&\u001a\u00020\r2\u0006\u0010+\u001a\u00020\rH\u0002J\u0018\u0010/\u001a\u00020\u00142\u0006\u00100\u001a\u00020\r2\u0006\u0010(\u001a\u00020)H\u0002J \u00101\u001a\u00020\u00142\u0006\u00102\u001a\u00020\r2\u0006\u00103\u001a\u00020\r2\u0006\u0010,\u001a\u00020\u0014H\u0002R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u00068"}, d2 = {"Lcom/gunes/tv/SearchMatcher;", "", "<init>", "()V", "turkishLocale", "Ljava/util/Locale;", "kotlin.jvm.PlatformType", "whitespaceRegex", "Lkotlin/text/Regex;", "tokenSeparatorRegex", "generateVariants", "Lcom/gunes/tv/SearchMatcher$SearchVariants;", FirebaseAnalytics.Param.TERM, "", "normalize", "text", "prepareQuery", "Lcom/gunes/tv/SearchMatcher$PreparedQuery;", SearchIntents.EXTRA_QUERY, FirebaseAnalytics.Param.SCORE, "", TypedValues.AttributesType.S_TARGET, "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;", "(Lcom/gunes/tv/SearchMatcher$PreparedQuery;Ljava/lang/String;)Ljava/lang/Integer;", "generateFuzzySubterms", "", "maxCount", "rank", "T", FirebaseAnalytics.Param.ITEMS, "", "textSelector", "Lkotlin/Function1;", "limit", "compactNormalized", "normalized", "bestTokenScore", "Lcom/gunes/tv/SearchMatcher$TokenScore;", "queryToken", "targetTokens", "allowLooseFuzzy", "", "fuzzyTokenDistance", "targetToken", "maxDistance", "(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/Integer;", "isLooseFuzzyAcceptable", "maxDistanceFor", "token", "boundedLevenshtein", "left", "right", "PreparedQuery", "SearchVariants", "TokenScore", "RankedItem", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SearchMatcher {
    public static final SearchMatcher INSTANCE = new SearchMatcher();
    private static final Locale turkishLocale = Locale.forLanguageTag("tr-TR");
    private static final Regex whitespaceRegex = new Regex("\\s+");
    private static final Regex tokenSeparatorRegex = new Regex("[^\\p{L}\\p{Nd}]+");
    public static final int $stable = 8;

    private SearchMatcher() {
    }

    /* JADX INFO: compiled from: SearchMatcher.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006HÆ\u0003J-\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/SearchMatcher$PreparedQuery;", "", "normalized", "", "compact", "tokens", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V", "getNormalized", "()Ljava/lang/String;", "getCompact", "getTokens", "()Ljava/util/List;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class PreparedQuery {
        public static final int $stable = 8;
        private final String compact;
        private final String normalized;
        private final List<String> tokens;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ PreparedQuery copy$default(PreparedQuery preparedQuery, String str, String str2, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                str = preparedQuery.normalized;
            }
            if ((i & 2) != 0) {
                str2 = preparedQuery.compact;
            }
            if ((i & 4) != 0) {
                list = preparedQuery.tokens;
            }
            return preparedQuery.copy(str, str2, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getNormalized() {
            return this.normalized;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getCompact() {
            return this.compact;
        }

        public final List<String> component3() {
            return this.tokens;
        }

        public final PreparedQuery copy(String normalized, String compact, List<String> tokens) {
            Intrinsics.checkNotNullParameter(normalized, "normalized");
            Intrinsics.checkNotNullParameter(compact, "compact");
            Intrinsics.checkNotNullParameter(tokens, "tokens");
            return new PreparedQuery(normalized, compact, tokens);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PreparedQuery)) {
                return false;
            }
            PreparedQuery preparedQuery = (PreparedQuery) other;
            return Intrinsics.areEqual(this.normalized, preparedQuery.normalized) && Intrinsics.areEqual(this.compact, preparedQuery.compact) && Intrinsics.areEqual(this.tokens, preparedQuery.tokens);
        }

        public int hashCode() {
            return (((this.normalized.hashCode() * 31) + this.compact.hashCode()) * 31) + this.tokens.hashCode();
        }

        public String toString() {
            return "PreparedQuery(normalized=" + this.normalized + ", compact=" + this.compact + ", tokens=" + this.tokens + ")";
        }

        public PreparedQuery(String normalized, String compact, List<String> tokens) {
            Intrinsics.checkNotNullParameter(normalized, "normalized");
            Intrinsics.checkNotNullParameter(compact, "compact");
            Intrinsics.checkNotNullParameter(tokens, "tokens");
            this.normalized = normalized;
            this.compact = compact;
            this.tokens = tokens;
        }

        public final String getNormalized() {
            return this.normalized;
        }

        public final String getCompact() {
            return this.compact;
        }

        public final List<String> getTokens() {
            return this.tokens;
        }
    }

    /* JADX INFO: compiled from: SearchMatcher.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J1\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/SearchMatcher$SearchVariants;", "", "raw", "", "trLower", "trTitle", "ascii", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getRaw", "()Ljava/lang/String;", "getTrLower", "getTrTitle", "getAscii", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class SearchVariants {
        public static final int $stable = 0;
        private final String ascii;
        private final String raw;
        private final String trLower;
        private final String trTitle;

        public static /* synthetic */ SearchVariants copy$default(SearchVariants searchVariants, String str, String str2, String str3, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = searchVariants.raw;
            }
            if ((i & 2) != 0) {
                str2 = searchVariants.trLower;
            }
            if ((i & 4) != 0) {
                str3 = searchVariants.trTitle;
            }
            if ((i & 8) != 0) {
                str4 = searchVariants.ascii;
            }
            return searchVariants.copy(str, str2, str3, str4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getRaw() {
            return this.raw;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTrLower() {
            return this.trLower;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getTrTitle() {
            return this.trTitle;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getAscii() {
            return this.ascii;
        }

        public final SearchVariants copy(String raw, String trLower, String trTitle, String ascii) {
            Intrinsics.checkNotNullParameter(raw, "raw");
            Intrinsics.checkNotNullParameter(trLower, "trLower");
            Intrinsics.checkNotNullParameter(trTitle, "trTitle");
            Intrinsics.checkNotNullParameter(ascii, "ascii");
            return new SearchVariants(raw, trLower, trTitle, ascii);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SearchVariants)) {
                return false;
            }
            SearchVariants searchVariants = (SearchVariants) other;
            return Intrinsics.areEqual(this.raw, searchVariants.raw) && Intrinsics.areEqual(this.trLower, searchVariants.trLower) && Intrinsics.areEqual(this.trTitle, searchVariants.trTitle) && Intrinsics.areEqual(this.ascii, searchVariants.ascii);
        }

        public int hashCode() {
            return (((((this.raw.hashCode() * 31) + this.trLower.hashCode()) * 31) + this.trTitle.hashCode()) * 31) + this.ascii.hashCode();
        }

        public String toString() {
            return "SearchVariants(raw=" + this.raw + ", trLower=" + this.trLower + ", trTitle=" + this.trTitle + ", ascii=" + this.ascii + ")";
        }

        public SearchVariants(String raw, String trLower, String trTitle, String ascii) {
            Intrinsics.checkNotNullParameter(raw, "raw");
            Intrinsics.checkNotNullParameter(trLower, "trLower");
            Intrinsics.checkNotNullParameter(trTitle, "trTitle");
            Intrinsics.checkNotNullParameter(ascii, "ascii");
            this.raw = raw;
            this.trLower = trLower;
            this.trTitle = trTitle;
            this.ascii = ascii;
        }

        public final String getRaw() {
            return this.raw;
        }

        public final String getTrLower() {
            return this.trLower;
        }

        public final String getTrTitle() {
            return this.trTitle;
        }

        public final String getAscii() {
            return this.ascii;
        }
    }

    public final SearchVariants generateVariants(String term) {
        String str;
        Intrinsics.checkNotNullParameter(term, "term");
        String string = StringsKt.trim((CharSequence) term).toString();
        Locale turkishLocale2 = turkishLocale;
        Intrinsics.checkNotNullExpressionValue(turkishLocale2, "turkishLocale");
        String lowerCase = string.toLowerCase(turkishLocale2);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (string.length() > 0) {
            String strSubstring = string.substring(0, 1);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            Intrinsics.checkNotNullExpressionValue(turkishLocale2, "turkishLocale");
            String upperCase = strSubstring.toUpperCase(turkishLocale2);
            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
            String strSubstring2 = string.substring(1);
            Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
            Intrinsics.checkNotNullExpressionValue(turkishLocale2, "turkishLocale");
            String lowerCase2 = strSubstring2.toLowerCase(turkishLocale2);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            str = upperCase + lowerCase2;
        } else {
            str = "";
        }
        return new SearchVariants(string, lowerCase, str, normalize(string));
    }

    public final String normalize(String text) {
        Intrinsics.checkNotNullParameter(text, "text");
        if (StringsKt.isBlank(text)) {
            return "";
        }
        Locale turkishLocale2 = turkishLocale;
        Intrinsics.checkNotNullExpressionValue(turkishLocale2, "turkishLocale");
        String lowerCase = text.toLowerCase(turkishLocale2);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String strNormalize = Normalizer.normalize(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(lowerCase, (char) 305, 'i', false, 4, (Object) null), (char) 287, 'g', false, 4, (Object) null), (char) 252, AbstractJsonLexerKt.UNICODE_ESC, false, 4, (Object) null), (char) 351, 's', false, 4, (Object) null), (char) 246, 'o', false, 4, (Object) null), (char) 231, 'c', false, 4, (Object) null), Normalizer.Form.NFD);
        StringBuilder sb = new StringBuilder(strNormalize.length());
        Intrinsics.checkNotNull(strNormalize);
        int length = strNormalize.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = strNormalize.charAt(i);
            if (Character.getType(cCharAt) == 6) {
                Unit unit = Unit.INSTANCE;
            } else if (Character.isLetterOrDigit(cCharAt)) {
                sb.append(cCharAt);
            } else {
                sb.append(' ');
            }
        }
        return StringsKt.trim((CharSequence) whitespaceRegex.replace(sb.toString(), " ")).toString();
    }

    public final PreparedQuery prepareQuery(String query) {
        Intrinsics.checkNotNullParameter(query, "query");
        String strNormalize = normalize(query);
        String str = strNormalize;
        if (StringsKt.isBlank(str)) {
            return null;
        }
        List<String> listSplit = tokenSeparatorRegex.split(str, 0);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listSplit) {
            if (!StringsKt.isBlank((String) obj)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        String strCompactNormalized = compactNormalized(strNormalize);
        if (StringsKt.isBlank(strCompactNormalized) || arrayList2.isEmpty()) {
            return null;
        }
        return new PreparedQuery(strNormalize, strCompactNormalized, arrayList2);
    }

    public final Integer score(String query, String target) {
        Intrinsics.checkNotNullParameter(query, "query");
        Intrinsics.checkNotNullParameter(target, "target");
        PreparedQuery preparedQueryPrepareQuery = prepareQuery(query);
        if (preparedQueryPrepareQuery == null) {
            return null;
        }
        return score(preparedQueryPrepareQuery, target);
    }

    public final Integer score(PreparedQuery query, String target) {
        Intrinsics.checkNotNullParameter(query, "query");
        Intrinsics.checkNotNullParameter(target, "target");
        String strNormalize = normalize(target);
        String str = strNormalize;
        if (StringsKt.isBlank(str)) {
            return null;
        }
        String strCompactNormalized = compactNormalized(strNormalize);
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str, query.getNormalized(), 0, false, 6, (Object) null);
        if (iIndexOf$default >= 0) {
            return Integer.valueOf((10000 - RangesKt.coerceAtMost(iIndexOf$default, 500)) - RangesKt.coerceAtMost(strNormalize.length(), 200));
        }
        int iIndexOf$default2 = StringsKt.indexOf$default((CharSequence) strCompactNormalized, query.getCompact(), 0, false, 6, (Object) null);
        if (iIndexOf$default2 >= 0) {
            return Integer.valueOf((9500 - RangesKt.coerceAtMost(iIndexOf$default2, 500)) - RangesKt.coerceAtMost(strNormalize.length(), 200));
        }
        int i = 0;
        List<String> listSplit = tokenSeparatorRegex.split(str, 0);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listSplit) {
            if (!StringsKt.isBlank((String) obj)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.isEmpty()) {
            return null;
        }
        boolean z = query.getTokens().size() > 1 || query.getCompact().length() >= 6;
        Iterator<String> it = query.getTokens().iterator();
        int i2 = 0;
        int score = 7000;
        int i3 = 0;
        while (it.hasNext()) {
            TokenScore tokenScoreBestTokenScore = bestTokenScore(it.next(), arrayList2, z);
            if (tokenScoreBestTokenScore != null) {
                score += tokenScoreBestTokenScore.getScore();
                i++;
                if (tokenScoreBestTokenScore.isFuzzy()) {
                    i2++;
                } else {
                    i3++;
                }
            }
        }
        if (i < (query.getTokens().size() <= 2 ? query.getTokens().size() : query.getTokens().size() - 1)) {
            return null;
        }
        if (query.getTokens().size() > 1 && i3 > 0) {
            score += 250;
        }
        if (i2 != query.getTokens().size() || query.getCompact().length() >= 4) {
            return Integer.valueOf(score - RangesKt.coerceAtMost(strNormalize.length(), 200));
        }
        return null;
    }

    public static /* synthetic */ List generateFuzzySubterms$default(SearchMatcher searchMatcher, String str, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 8;
        }
        return searchMatcher.generateFuzzySubterms(str, i);
    }

    public final List<String> generateFuzzySubterms(String query, int maxCount) {
        Intrinsics.checkNotNullParameter(query, "query");
        String strNormalize = normalize(query);
        if (StringsKt.isBlank(strNormalize)) {
            return CollectionsKt.emptyList();
        }
        List<String> listSplit = tokenSeparatorRegex.split(strNormalize, 0);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listSplit) {
            if (((String) obj).length() >= 3) {
                arrayList.add(obj);
            }
        }
        ArrayList<String> arrayList2 = arrayList;
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (String str : arrayList2) {
            if (str.length() >= 4) {
                String strSubstring = str.substring(0, 4);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                linkedHashSet.add(strSubstring);
                String strSubstring2 = str.substring(1, Math.min(5, str.length()));
                Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                linkedHashSet.add(strSubstring2);
                if (str.length() >= 5) {
                    String strSubstring3 = str.substring(str.length() - 4);
                    Intrinsics.checkNotNullExpressionValue(strSubstring3, "substring(...)");
                    linkedHashSet.add(strSubstring3);
                }
                if (str.length() >= 6) {
                    int length = str.length() / 2;
                    String strSubstring4 = str.substring(length - 1, Math.min(length + 3, str.length()));
                    Intrinsics.checkNotNullExpressionValue(strSubstring4, "substring(...)");
                    linkedHashSet.add(strSubstring4);
                }
            }
            if (linkedHashSet.size() >= maxCount) {
                break;
            }
        }
        if (linkedHashSet.size() < maxCount) {
            for (String str2 : arrayList2) {
                String strSubstring5 = str2.substring(0, 3);
                Intrinsics.checkNotNullExpressionValue(strSubstring5, "substring(...)");
                linkedHashSet.add(strSubstring5);
                if (str2.length() >= 4) {
                    String strSubstring6 = str2.substring(str2.length() - 3);
                    Intrinsics.checkNotNullExpressionValue(strSubstring6, "substring(...)");
                    linkedHashSet.add(strSubstring6);
                }
                if (linkedHashSet.size() >= maxCount) {
                    break;
                }
            }
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj2 : linkedHashSet) {
            if (((String) obj2).length() >= 3) {
                arrayList3.add(obj2);
            }
        }
        return CollectionsKt.take(arrayList3, maxCount);
    }

    public static /* synthetic */ List rank$default(SearchMatcher searchMatcher, String str, Iterable iterable, Function1 function1, int i, int i2, Object obj) {
        if ((i2 & 8) != 0) {
            i = 100;
        }
        return searchMatcher.rank(str, iterable, function1, i);
    }

    public final <T> List<T> rank(String query, Iterable<? extends T> items, Function1<? super T, String> textSelector, int limit) {
        Intrinsics.checkNotNullParameter(query, "query");
        Intrinsics.checkNotNullParameter(items, "items");
        Intrinsics.checkNotNullParameter(textSelector, "textSelector");
        PreparedQuery preparedQueryPrepareQuery = prepareQuery(query);
        if (preparedQueryPrepareQuery == null) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        for (T t : items) {
            String strInvoke = textSelector.invoke(t);
            Integer numScore = INSTANCE.score(preparedQueryPrepareQuery, strInvoke);
            RankedItem rankedItem = numScore != null ? new RankedItem(t, numScore.intValue(), strInvoke.length(), strInvoke) : null;
            if (rankedItem != null) {
                arrayList.add(rankedItem);
            }
        }
        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.SearchMatcher$rank$$inlined$compareByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t2, T t3) {
                return ComparisonsKt.compareValues(Integer.valueOf(((SearchMatcher.RankedItem) t3).getScore()), Integer.valueOf(((SearchMatcher.RankedItem) t2).getScore()));
            }
        };
        final Comparator comparator2 = new Comparator() { // from class: com.gunes.tv.SearchMatcher$rank$$inlined$thenBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t2, T t3) {
                int iCompare = comparator.compare(t2, t3);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(Integer.valueOf(((SearchMatcher.RankedItem) t2).getLength()), Integer.valueOf(((SearchMatcher.RankedItem) t3).getLength()));
            }
        };
        List listTake = CollectionsKt.take(CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.SearchMatcher$rank$$inlined$thenBy$2
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t2, T t3) {
                int iCompare = comparator2.compare(t2, t3);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((SearchMatcher.RankedItem) t2).getText(), ((SearchMatcher.RankedItem) t3).getText());
            }
        }), limit);
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listTake, 10));
        Iterator<T> it = listTake.iterator();
        while (it.hasNext()) {
            arrayList2.add(((RankedItem) it.next()).getItem());
        }
        return arrayList2;
    }

    private final String compactNormalized(String normalized) {
        return tokenSeparatorRegex.replace(normalized, "");
    }

    /* JADX WARN: Code duplicated, block: B:26:0x007c  */
    private final TokenScore bestTokenScore(String queryToken, List<String> targetTokens, boolean allowLooseFuzzy) {
        TokenScore tokenScore;
        Integer numFuzzyTokenDistance;
        TokenScore tokenScore2 = null;
        for (String str : targetTokens) {
            if (Intrinsics.areEqual(str, queryToken)) {
                tokenScore = new TokenScore(ProgressIndicatorKt.SecondLineHeadDelay, false);
            } else if (StringsKt.startsWith$default(str, queryToken, false, 2, (Object) null)) {
                tokenScore = new TokenScore(560, false);
            } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) queryToken, false, 2, (Object) null)) {
                tokenScore = new TokenScore(450, false);
            } else if (queryToken.length() < 3 || (numFuzzyTokenDistance = fuzzyTokenDistance(queryToken, str, maxDistanceFor(queryToken, allowLooseFuzzy))) == null) {
                tokenScore = null;
            } else {
                if (numFuzzyTokenDistance.intValue() >= 2 && !INSTANCE.isLooseFuzzyAcceptable(queryToken, str)) {
                    numFuzzyTokenDistance = null;
                }
                if (numFuzzyTokenDistance != null) {
                    tokenScore = new TokenScore(330 - (numFuzzyTokenDistance.intValue() * 70), true);
                } else {
                    tokenScore = null;
                }
            }
            if (tokenScore != null && (tokenScore2 == null || tokenScore.getScore() > tokenScore2.getScore())) {
                tokenScore2 = tokenScore;
            }
        }
        return tokenScore2;
    }

    private final Integer fuzzyTokenDistance(String queryToken, String targetToken, int maxDistance) {
        int length;
        int length2;
        int iBoundedLevenshtein = boundedLevenshtein(queryToken, targetToken, maxDistance);
        if (iBoundedLevenshtein <= maxDistance) {
            return Integer.valueOf(iBoundedLevenshtein);
        }
        Integer numValueOf = null;
        if (targetToken.length() > queryToken.length() && queryToken.length() >= 4 && (length2 = targetToken.length() - (length = queryToken.length())) >= 0) {
            int i = 0;
            while (true) {
                String strSubstring = targetToken.substring(i, i + length);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                int iBoundedLevenshtein2 = boundedLevenshtein(queryToken, strSubstring, maxDistance);
                if (iBoundedLevenshtein2 <= maxDistance && (numValueOf == null || iBoundedLevenshtein2 < numValueOf.intValue())) {
                    numValueOf = Integer.valueOf(iBoundedLevenshtein2);
                    if (iBoundedLevenshtein2 == 0) {
                        return numValueOf;
                    }
                }
                if (i != length2) {
                    i++;
                }
            }
        }
        return numValueOf;
    }

    private final boolean isLooseFuzzyAcceptable(String queryToken, String targetToken) {
        String str = queryToken;
        String str2 = targetToken;
        if (Intrinsics.areEqual(StringsKt.firstOrNull(str), StringsKt.firstOrNull(str2)) || Intrinsics.areEqual(StringsKt.lastOrNull(str), StringsKt.lastOrNull(str2))) {
            return true;
        }
        if (queryToken.length() >= 4 && targetToken.length() >= 4) {
            String strSubstring = queryToken.substring(1, Math.min(5, queryToken.length()));
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) strSubstring, false, 2, (Object) null)) {
                return true;
            }
        }
        return false;
    }

    private final int maxDistanceFor(String token, boolean allowLooseFuzzy) {
        if (token.length() >= 7) {
            return 2;
        }
        return (!allowLooseFuzzy || token.length() < 4) ? 1 : 2;
    }

    private final int boundedLevenshtein(String left, String right, int maxDistance) {
        String str;
        int iMin;
        if (Intrinsics.areEqual(left, right)) {
            return 0;
        }
        if (Math.abs(left.length() - right.length()) > maxDistance) {
            return maxDistance + 1;
        }
        int length = right.length() + 1;
        int[] iArr = new int[length];
        for (int i = 0; i < length; i++) {
            iArr[i] = i;
        }
        int[] iArr2 = new int[right.length() + 1];
        int length2 = left.length();
        if (1 <= length2) {
            iArr = iArr2;
            int[] iArr3 = iArr;
            int i2 = 1;
            while (true) {
                iArr[0] = i2;
                int length3 = right.length();
                if (1 <= length3) {
                    int i3 = 1;
                    iMin = i2;
                    while (true) {
                        int i4 = i3 - 1;
                        str = right;
                        int iMin2 = Math.min(Math.min(iArr[i4] + 1, iArr3[i3] + 1), iArr3[i4] + (left.charAt(i2 + (-1)) == str.charAt(i4) ? 0 : 1));
                        iArr[i3] = iMin2;
                        iMin = Math.min(iMin, iMin2);
                        if (i3 == length3) {
                            break;
                        }
                        i3++;
                    }
                } else {
                    str = right;
                    iMin = i2;
                }
                if (iMin > maxDistance) {
                    return maxDistance + 1;
                }
                if (i2 != length2) {
                    i2++;
                    int[] iArr4 = iArr;
                    iArr = iArr3;
                    iArr3 = iArr4;
                }
            }
        } else {
            str = right;
        }
        return iArr[str.length()];
    }

    /* JADX INFO: compiled from: SearchMatcher.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\f\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\r\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000e\u001a\u00020\u00052\b\u0010\u000f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0004\u0010\n¨\u0006\u0013"}, d2 = {"Lcom/gunes/tv/SearchMatcher$TokenScore;", "", FirebaseAnalytics.Param.SCORE, "", "isFuzzy", "", "<init>", "(IZ)V", "getScore", "()I", "()Z", "component1", "component2", "copy", "equals", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class TokenScore {
        private final boolean isFuzzy;
        private final int score;

        public static /* synthetic */ TokenScore copy$default(TokenScore tokenScore, int i, boolean z, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = tokenScore.score;
            }
            if ((i2 & 2) != 0) {
                z = tokenScore.isFuzzy;
            }
            return tokenScore.copy(i, z);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getScore() {
            return this.score;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final boolean getIsFuzzy() {
            return this.isFuzzy;
        }

        public final TokenScore copy(int score, boolean isFuzzy) {
            return new TokenScore(score, isFuzzy);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof TokenScore)) {
                return false;
            }
            TokenScore tokenScore = (TokenScore) other;
            return this.score == tokenScore.score && this.isFuzzy == tokenScore.isFuzzy;
        }

        public int hashCode() {
            return (Integer.hashCode(this.score) * 31) + Boolean.hashCode(this.isFuzzy);
        }

        public String toString() {
            return "TokenScore(score=" + this.score + ", isFuzzy=" + this.isFuzzy + ")";
        }

        public TokenScore(int i, boolean z) {
            this.score = i;
            this.isFuzzy = z;
        }

        public final int getScore() {
            return this.score;
        }

        public final boolean isFuzzy() {
            return this.isFuzzy;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: SearchMatcher.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u0000*\u0004\b\u0000\u0010\u00012\u00020\u0002B'\u0012\u0006\u0010\u0003\u001a\u00028\u0000\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\u000e\u0010\u0013\u001a\u00028\u0000HÆ\u0003¢\u0006\u0002\u0010\fJ\t\u0010\u0014\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\bHÆ\u0003J<\u0010\u0017\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002\b\b\u0002\u0010\u0003\u001a\u00028\u00002\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001¢\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u001a2\b\u0010\u001b\u001a\u0004\u0018\u00010\u0002HÖ\u0003J\t\u0010\u001c\u001a\u00020\u0005HÖ\u0001J\t\u0010\u001d\u001a\u00020\bHÖ\u0001R\u0013\u0010\u0003\u001a\u00028\u0000¢\u0006\n\n\u0002\u0010\r\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/SearchMatcher$RankedItem;", "T", "", "item", FirebaseAnalytics.Param.SCORE, "", SessionDescription.ATTR_LENGTH, "text", "", "<init>", "(Ljava/lang/Object;IILjava/lang/String;)V", "getItem", "()Ljava/lang/Object;", "Ljava/lang/Object;", "getScore", "()I", "getLength", "getText", "()Ljava/lang/String;", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/Object;IILjava/lang/String;)Lcom/gunes/tv/SearchMatcher$RankedItem;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class RankedItem<T> {
        private final T item;
        private final int length;
        private final int score;
        private final String text;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ RankedItem copy$default(RankedItem rankedItem, Object obj, int i, int i2, String str, int i3, Object obj2) {
            if ((i3 & 1) != 0) {
                obj = rankedItem.item;
            }
            if ((i3 & 2) != 0) {
                i = rankedItem.score;
            }
            if ((i3 & 4) != 0) {
                i2 = rankedItem.length;
            }
            if ((i3 & 8) != 0) {
                str = rankedItem.text;
            }
            return rankedItem.copy(obj, i, i2, str);
        }

        public final T component1() {
            return this.item;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getScore() {
            return this.score;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getLength() {
            return this.length;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getText() {
            return this.text;
        }

        public final RankedItem<T> copy(T item, int score, int length, String text) {
            Intrinsics.checkNotNullParameter(text, "text");
            return new RankedItem<>(item, score, length, text);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof RankedItem)) {
                return false;
            }
            RankedItem rankedItem = (RankedItem) other;
            return Intrinsics.areEqual(this.item, rankedItem.item) && this.score == rankedItem.score && this.length == rankedItem.length && Intrinsics.areEqual(this.text, rankedItem.text);
        }

        public int hashCode() {
            T t = this.item;
            return ((((((t == null ? 0 : t.hashCode()) * 31) + Integer.hashCode(this.score)) * 31) + Integer.hashCode(this.length)) * 31) + this.text.hashCode();
        }

        public String toString() {
            return "RankedItem(item=" + this.item + ", score=" + this.score + ", length=" + this.length + ", text=" + this.text + ")";
        }

        public RankedItem(T t, int i, int i2, String text) {
            Intrinsics.checkNotNullParameter(text, "text");
            this.item = t;
            this.score = i;
            this.length = i2;
            this.text = text;
        }

        public final T getItem() {
            return this.item;
        }

        public final int getScore() {
            return this.score;
        }

        public final int getLength() {
            return this.length;
        }

        public final String getText() {
            return this.text;
        }
    }
}
