package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import com.google.android.gms.common.internal.ImagesContract;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: DomainSequenceManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\f\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u0005H\u0002J\u001a\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0005J\u001a\u0010\u0013\u001a\u00020\u00052\b\u0010\u0010\u001a\u0004\u0018\u00010\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0005J\u0018\u0010\u0014\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u00052\u0006\u0010\u0016\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/DomainSequenceManager;", "", "<init>", "()V", "TAG", "", "PREFS_NAME", "DOMAIN_PATTERN", "Lkotlin/text/Regex;", "SEED_LATEST_NUMBERS", "", "", "getSeedLatestNumber", "familyKey", "registerObservedUrl", "", "context", "Landroid/content/Context;", ImagesContract.URL, "migrateUrl", "extractFamilyKey", "prefix", "suffix", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DomainSequenceManager {
    private static final String PREFS_NAME = "domain_sequence_prefs";
    private static final String TAG = "DomainSeqManager";
    public static final DomainSequenceManager INSTANCE = new DomainSequenceManager();
    private static final Regex DOMAIN_PATTERN = new Regex("^(https?://[a-zA-Z\\-_]+?)(\\d+)(\\.[a-zA-Z0-9\\.\\-]+)(.*)$", RegexOption.IGNORE_CASE);
    private static final Map<String, Integer> SEED_LATEST_NUMBERS = MapsKt.mapOf(TuplesKt.to("dizipal.com", 1595));
    public static final int $stable = 8;

    private DomainSequenceManager() {
    }

    private final int getSeedLatestNumber(String familyKey) {
        int domainSeed;
        Integer num = RemoteResolverManager.INSTANCE.getDomainSeeds().get(familyKey);
        if (num != null && num.intValue() > 0) {
            return num.intValue();
        }
        if (Intrinsics.areEqual(familyKey, "dizipal.com") && (domainSeed = RemoteResolverManager.INSTANCE.getDizipalConfig().getDomainSeed()) > 0) {
            return domainSeed;
        }
        Integer num2 = SEED_LATEST_NUMBERS.get(familyKey);
        if (num2 != null) {
            return num2.intValue();
        }
        return 0;
    }

    public final void registerObservedUrl(Context context, String url) {
        String str;
        MatchResult matchResultFind$default;
        if (context == null || (str = url) == null || StringsKt.isBlank(str) || (matchResultFind$default = Regex.find$default(DOMAIN_PATTERN, str, 0, 2, null)) == null) {
            return;
        }
        String str2 = matchResultFind$default.getGroupValues().get(1);
        Integer intOrNull = StringsKt.toIntOrNull(matchResultFind$default.getGroupValues().get(2));
        if (intOrNull != null) {
            int iIntValue = intOrNull.intValue();
            String strExtractFamilyKey = extractFamilyKey(str2, matchResultFind$default.getGroupValues().get(3));
            int seedLatestNumber = getSeedLatestNumber(strExtractFamilyKey);
            SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
            if (iIntValue > Math.max(sharedPreferences.getInt(strExtractFamilyKey, seedLatestNumber), seedLatestNumber)) {
                sharedPreferences.edit().putInt(strExtractFamilyKey, iIntValue).apply();
                Log.d(TAG, "Domain familyası güncellendi: " + strExtractFamilyKey + " -> " + iIntValue);
            }
        }
    }

    public final String migrateUrl(Context context, String url) {
        String str = url;
        if (str != null && !StringsKt.isBlank(str)) {
            MatchResult matchResultFind$default = Regex.find$default(DOMAIN_PATTERN, str, 0, 2, null);
            if (matchResultFind$default != null) {
                String str2 = matchResultFind$default.getGroupValues().get(1);
                Integer intOrNull = StringsKt.toIntOrNull(matchResultFind$default.getGroupValues().get(2));
                if (intOrNull != null) {
                    int iIntValue = intOrNull.intValue();
                    String str3 = matchResultFind$default.getGroupValues().get(3);
                    String str4 = matchResultFind$default.getGroupValues().get(4);
                    String strExtractFamilyKey = extractFamilyKey(str2, str3);
                    int seedLatestNumber = getSeedLatestNumber(strExtractFamilyKey);
                    SharedPreferences sharedPreferences = context != null ? context.getSharedPreferences(PREFS_NAME, 0) : null;
                    int iMax = Math.max(sharedPreferences != null ? sharedPreferences.getInt(strExtractFamilyKey, seedLatestNumber) : seedLatestNumber, seedLatestNumber);
                    if (iMax > iIntValue) {
                        return str2 + iMax + str3 + str4;
                    }
                }
            }
        } else if (url == null) {
            return "";
        }
        return url;
    }

    private final String extractFamilyKey(String prefix, String suffix) {
        String lowerCase = (StringsKt.trimEnd(StringsKt.substringAfter$default(prefix, "://", (String) null, 2, (Object) null), '-', '_') + "." + StringsKt.trimStart(suffix, '.')).toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return lowerCase;
    }
}
