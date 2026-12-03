package com.gunes.tv;

import android.util.Log;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: IframeVideoExtractorPlayerScenarios.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\u001a\f\u0010\u0002\u001a\u00020\u0001*\u00020\u0003H\u0000\u001a\u0014\u0010\u0004\u001a\u00020\u0005*\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0001H\u0000\u001a\u001c\u0010\u0007\u001a\u00020\u0005*\u00020\u00032\u0006\u0010\b\u001a\u00020\u00012\u0006\u0010\t\u001a\u00020\u0001H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\n"}, d2 = {"TAG", "", "buildKnownPlayerPlayButtonSelectorsJs", "Lcom/gunes/tv/IframeVideoExtractor;", "handleKnownPlayerJsEntry", "", "entry", "handleKnownPlayerVideoCandidate", "sourceTag", "urlPart", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class IframeVideoExtractorPlayerScenariosKt {
    private static final String TAG = "IframeExtractor";

    public static final String buildKnownPlayerPlayButtonSelectorsJs(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        return "'.vjs-big-play-button',\n'.jw-icon-display', '.jw-display-icon-container',\n'.plyr__control--overlaid',\n'[data-plyr=\"play\"]',\n'.ytp-large-play-button',";
    }

    public static final boolean handleKnownPlayerJsEntry(IframeVideoExtractor iframeVideoExtractor, String entry) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(entry, "entry");
        if (StringsKt.startsWith$default(entry, "sub_jw:", false, 2, (Object) null)) {
            List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(entry, (CharSequence) "sub_jw:"), new String[]{"|"}, false, 0, 6, (Object) null);
            if (listSplit$default.isEmpty()) {
                return true;
            }
            String strNormalizeCandidateUrl = IframeVideoExtractorNavigationKt.normalizeCandidateUrl(iframeVideoExtractor, (String) listSplit$default.get(0));
            String str = (String) CollectionsKt.getOrNull(listSplit$default, 1);
            String string = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
            Pair pairGuessSubtitleLanguage$default = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(strNormalizeCandidateUrl, string, null, 4, null);
            String str2 = (String) pairGuessSubtitleLanguage$default.component1();
            String str3 = (String) pairGuessSubtitleLanguage$default.component2();
            String str4 = string;
            if (str4 == null || StringsKt.isBlank(str4) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(string)) {
                string = str3;
            }
            if (IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, strNormalizeCandidateUrl, string, str2, "JWPlayer altyazı yakalandı")) {
                Log.d(TAG, "📝 JWPlayer altyazı yakalandı: " + strNormalizeCandidateUrl + " (" + string + " / " + str2 + ")");
            }
            return true;
        }
        if (!StringsKt.startsWith$default(entry, "sub_jw_cap:", false, 2, (Object) null)) {
            return false;
        }
        List listSplit$default2 = StringsKt.split$default((CharSequence) StringsKt.removePrefix(entry, (CharSequence) "sub_jw_cap:"), new String[]{"|"}, false, 2, 2, (Object) null);
        String str5 = (String) listSplit$default2.get(0);
        String str6 = (String) CollectionsKt.getOrNull(listSplit$default2, 1);
        if (str6 == null) {
            str6 = "Unknown";
        }
        Log.d(TAG, "📝 JWPlayer caption listesi: id=" + str5 + " label=" + str6);
        return true;
    }

    public static final boolean handleKnownPlayerVideoCandidate(IframeVideoExtractor iframeVideoExtractor, String sourceTag, String urlPart) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(sourceTag, "sourceTag");
        Intrinsics.checkNotNullParameter(urlPart, "urlPart");
        String lowerCase = urlPart.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (!StringsKt.startsWith$default(sourceTag, "jwplayer_", false, 2, (Object) null) || !IframeVideoExtractorResultKt.isApiStyleVideoEndpoint(iframeVideoExtractor, lowerCase)) {
            return false;
        }
        Log.d(TAG, "🔗 JWPlayer API endpoint tespit edildi, resolve ediliyor: " + StringsKt.take(urlPart, 200));
        IframeVideoExtractorResultKt.resolvePhpVideoUrl(iframeVideoExtractor, urlPart);
        return true;
    }
}
