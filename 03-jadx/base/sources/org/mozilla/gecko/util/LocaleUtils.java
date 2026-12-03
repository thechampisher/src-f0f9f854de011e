package org.mozilla.gecko.util;

import android.text.TextUtils;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.Locale;

/* JADX INFO: loaded from: classes8.dex */
public class LocaleUtils {
    public static String getLanguageTagForAcceptLanguage(Locale locale) {
        String language = locale.getLanguage();
        if (language.equals("in")) {
            language = "id";
        } else if (language.equals("iw")) {
            language = TranslateLanguage.HEBREW;
        } else if (language.equals("ji")) {
            language = "yi";
        }
        StringBuilder sb = new StringBuilder(language);
        String country = locale.getCountry();
        if (!TextUtils.isEmpty(country)) {
            sb.append('-');
            sb.append(country);
        }
        return sb.toString();
    }
}
