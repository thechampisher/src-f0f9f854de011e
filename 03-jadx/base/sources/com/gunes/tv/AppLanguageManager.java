package com.gunes.tv;

import android.content.Context;
import androidx.appcompat.app.AppCompatDelegate;
import androidx.core.os.LocaleListCompat;
import java.util.Set;
import kotlin.Metadata;
import kotlin.collections.SetsKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppLanguageManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0013\n\u0002\u0010\"\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0003\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u001a\u001a\u00020\u00052\u0006\u0010\u001b\u001a\u00020\u001cJ\u000e\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001b\u001a\u00020\u001cJ \u0010\u001f\u001a\u00020\u001e2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010 \u001a\u00020\u00052\b\b\u0002\u0010!\u001a\u00020\"J\u0010\u0010#\u001a\u00020\u00052\u0006\u0010$\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u0014\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u00050\u0019X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006%"}, d2 = {"Lcom/gunes/tv/AppLanguageManager;", "", "<init>", "()V", "PREFS_NAME", "", "LANGUAGE_KEY", "LANGUAGE_SYSTEM", "LANGUAGE_TURKISH", "LANGUAGE_ENGLISH", "LANGUAGE_FRENCH", "LANGUAGE_GERMAN", "LANGUAGE_SPANISH", "LANGUAGE_ITALIAN", "LANGUAGE_PORTUGUESE", "LANGUAGE_SWEDISH", "LANGUAGE_BULGARIAN", "LANGUAGE_ROMANIAN", "LANGUAGE_DUTCH", "LANGUAGE_GREEK", "LANGUAGE_JAPANESE", "LANGUAGE_RUSSIAN", "LANGUAGE_AZERBAIJANI", "LANGUAGE_GEORGIAN", "supportedLanguageTags", "", "getSavedLanguageTag", "context", "Landroid/content/Context;", "applyFromPrefs", "", "applyLanguage", "languageTag", "persist", "", "normalizeLanguageTag", "tag", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AppLanguageManager {
    public static final String LANGUAGE_BULGARIAN = "bg";
    public static final String LANGUAGE_DUTCH = "nl";
    public static final String LANGUAGE_ENGLISH = "en";
    public static final String LANGUAGE_FRENCH = "fr";
    public static final String LANGUAGE_GEORGIAN = "ka";
    public static final String LANGUAGE_GERMAN = "de";
    public static final String LANGUAGE_GREEK = "el";
    public static final String LANGUAGE_ITALIAN = "it";
    public static final String LANGUAGE_JAPANESE = "ja";
    private static final String LANGUAGE_KEY = "app_language_tag";
    public static final String LANGUAGE_PORTUGUESE = "pt";
    public static final String LANGUAGE_ROMANIAN = "ro";
    public static final String LANGUAGE_RUSSIAN = "ru";
    public static final String LANGUAGE_SPANISH = "es";
    public static final String LANGUAGE_SWEDISH = "sv";
    public static final String LANGUAGE_SYSTEM = "system";
    public static final String LANGUAGE_TURKISH = "tr";
    private static final String PREFS_NAME = "AppSettings";
    public static final AppLanguageManager INSTANCE = new AppLanguageManager();
    public static final String LANGUAGE_AZERBAIJANI = "az";
    private static final Set<String> supportedLanguageTags = SetsKt.setOf((Object[]) new String[]{"system", "tr", "en", "fr", "de", "es", "it", "pt", "sv", "bg", "ro", "nl", "el", "ja", "ru", LANGUAGE_AZERBAIJANI, "ka"});
    public static final int $stable = 8;

    private AppLanguageManager() {
    }

    public final String getSavedLanguageTag(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        String string = context.getSharedPreferences(PREFS_NAME, 0).getString(LANGUAGE_KEY, "system");
        return normalizeLanguageTag(string != null ? string : "system");
    }

    public final void applyFromPrefs(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        applyLanguage(context, getSavedLanguageTag(context), false);
    }

    public static /* synthetic */ void applyLanguage$default(AppLanguageManager appLanguageManager, Context context, String str, boolean z, int i, Object obj) {
        if ((i & 4) != 0) {
            z = true;
        }
        appLanguageManager.applyLanguage(context, str, z);
    }

    public final void applyLanguage(Context context, String languageTag, boolean persist) {
        LocaleListCompat localeListCompatForLanguageTags;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(languageTag, "languageTag");
        String strNormalizeLanguageTag = normalizeLanguageTag(languageTag);
        if (persist) {
            context.getSharedPreferences(PREFS_NAME, 0).edit().putString(LANGUAGE_KEY, strNormalizeLanguageTag).apply();
        }
        if (Intrinsics.areEqual(strNormalizeLanguageTag, "system")) {
            localeListCompatForLanguageTags = LocaleListCompat.getEmptyLocaleList();
        } else {
            localeListCompatForLanguageTags = LocaleListCompat.forLanguageTags(strNormalizeLanguageTag);
        }
        Intrinsics.checkNotNull(localeListCompatForLanguageTags);
        AppCompatDelegate.setApplicationLocales(localeListCompatForLanguageTags);
    }

    private final String normalizeLanguageTag(String tag) {
        return supportedLanguageTags.contains(tag) ? tag : "system";
    }
}
