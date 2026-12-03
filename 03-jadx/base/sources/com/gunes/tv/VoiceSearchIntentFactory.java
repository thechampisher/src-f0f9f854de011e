package com.gunes.tv;

import android.content.Context;
import android.content.Intent;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: VoiceSearchIntentFactory.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tJ\u000e\u0010\n\u001a\u00020\t2\u0006\u0010\u0006\u001a\u00020\u0007J\u0010\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0006\u001a\u00020\u0007H\u0002J\f\u0010\r\u001a\u00020\t*\u00020\fH\u0002¨\u0006\u000e"}, d2 = {"Lcom/gunes/tv/VoiceSearchIntentFactory;", "", "<init>", "()V", "create", "Landroid/content/Intent;", "context", "Landroid/content/Context;", "prompt", "", "voiceLanguageTag", "currentSystemLocale", "Ljava/util/Locale;", "toSpeechLanguageTag", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VoiceSearchIntentFactory {
    public static final int $stable = 0;
    public static final VoiceSearchIntentFactory INSTANCE = new VoiceSearchIntentFactory();

    private VoiceSearchIntentFactory() {
    }

    public final Intent create(Context context, String prompt) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(prompt, "prompt");
        String strVoiceLanguageTag = voiceLanguageTag(context);
        Intent intent = new Intent("android.speech.action.RECOGNIZE_SPEECH");
        intent.putExtra("android.speech.extra.LANGUAGE_MODEL", "web_search");
        intent.putExtra("android.speech.extra.LANGUAGE", strVoiceLanguageTag);
        intent.putExtra("android.speech.extra.LANGUAGE_PREFERENCE", strVoiceLanguageTag);
        intent.putExtra("android.speech.extra.MAX_RESULTS", 3);
        intent.putExtra("android.speech.extra.PARTIAL_RESULTS", true);
        intent.putExtra("android.speech.extras.SPEECH_INPUT_MINIMUM_LENGTH_MILLIS", 700L);
        intent.putExtra("android.speech.extras.SPEECH_INPUT_POSSIBLY_COMPLETE_SILENCE_LENGTH_MILLIS", 700L);
        intent.putExtra("android.speech.extras.SPEECH_INPUT_COMPLETE_SILENCE_LENGTH_MILLIS", 1200L);
        intent.putExtra("android.speech.extra.PROMPT", prompt);
        return intent;
    }

    public final String voiceLanguageTag(Context context) {
        Locale localeForLanguageTag;
        Intrinsics.checkNotNullParameter(context, "context");
        String savedLanguageTag = AppLanguageManager.INSTANCE.getSavedLanguageTag(context);
        if (Intrinsics.areEqual(savedLanguageTag, "system")) {
            localeForLanguageTag = currentSystemLocale(context);
        } else {
            localeForLanguageTag = Locale.forLanguageTag(savedLanguageTag);
        }
        Intrinsics.checkNotNull(localeForLanguageTag);
        return toSpeechLanguageTag(localeForLanguageTag);
    }

    private final Locale currentSystemLocale(Context context) {
        Locale locale = context.getResources().getConfiguration().getLocales().get(0);
        if (locale == null) {
            locale = Locale.getDefault();
        }
        Intrinsics.checkNotNull(locale);
        return locale;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private final String toSpeechLanguageTag(Locale locale) {
        String language = locale.getLanguage();
        Intrinsics.checkNotNullExpressionValue(language, "getLanguage(...)");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = language.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String country = locale.getCountry();
        Intrinsics.checkNotNull(country);
        String str = null;
        if (StringsKt.isBlank(country)) {
            country = null;
        }
        if (country != null) {
            String languageTag = locale.toLanguageTag();
            Intrinsics.checkNotNullExpressionValue(languageTag, "toLanguageTag(...)");
            return languageTag;
        }
        switch (lowerCase.hashCode()) {
            case 3129:
                if (lowerCase.equals(AppLanguageManager.LANGUAGE_AZERBAIJANI)) {
                    str = "AZ";
                }
                break;
            case 3141:
                if (lowerCase.equals("bg")) {
                    str = "BG";
                }
                break;
            case 3201:
                if (lowerCase.equals("de")) {
                    str = "DE";
                }
                break;
            case 3239:
                if (lowerCase.equals("el")) {
                    str = "GR";
                }
                break;
            case 3241:
                if (lowerCase.equals("en")) {
                    str = "US";
                }
                break;
            case 3246:
                if (lowerCase.equals("es")) {
                    str = "ES";
                }
                break;
            case 3276:
                if (lowerCase.equals("fr")) {
                    str = "FR";
                }
                break;
            case 3371:
                if (lowerCase.equals("it")) {
                    str = "IT";
                }
                break;
            case 3383:
                if (lowerCase.equals("ja")) {
                    str = "JP";
                }
                break;
            case 3414:
                if (lowerCase.equals("ka")) {
                    str = "GE";
                }
                break;
            case 3518:
                if (lowerCase.equals("nl")) {
                    str = "NL";
                }
                break;
            case 3588:
                if (lowerCase.equals("pt")) {
                    str = "PT";
                }
                break;
            case 3645:
                if (lowerCase.equals("ro")) {
                    str = "RO";
                }
                break;
            case 3651:
                if (lowerCase.equals("ru")) {
                    str = "RU";
                }
                break;
            case 3683:
                if (lowerCase.equals("sv")) {
                    str = "SE";
                }
                break;
            case 3710:
                if (lowerCase.equals("tr")) {
                    str = "TR";
                }
                break;
        }
        if (str == null) {
            String languageTag2 = locale.toLanguageTag();
            Intrinsics.checkNotNullExpressionValue(languageTag2, "toLanguageTag(...)");
            return languageTag2;
        }
        String languageTag3 = new Locale(lowerCase, str).toLanguageTag();
        Intrinsics.checkNotNullExpressionValue(languageTag3, "toLanguageTag(...)");
        return languageTag3;
    }
}
