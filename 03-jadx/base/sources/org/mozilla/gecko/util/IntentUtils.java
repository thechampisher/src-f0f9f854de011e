package org.mozilla.gecko.util;

import android.content.Intent;
import android.net.Uri;
import androidx.webkit.ProxyConfig;
import java.net.URISyntaxException;
import java.util.Locale;

/* JADX INFO: loaded from: classes8.dex */
public class IntentUtils {
    private IntentUtils() {
    }

    private static Uri normalizeUriScheme(Uri uri) {
        String scheme = uri.getScheme();
        if (scheme != null) {
            String lowerCase = scheme.toLowerCase(Locale.ROOT);
            if (!lowerCase.equals(scheme)) {
                return uri.buildUpon().scheme(lowerCase).build();
            }
        }
        return uri;
    }

    public static Uri normalizeUri(String str) {
        return normalizeUriScheme(str.indexOf(58) >= 0 ? Uri.parse(str) : new Uri.Builder().scheme(str).build());
    }

    public static boolean isUriSafeForScheme(String str) {
        return isUriSafeForScheme(normalizeUri(str));
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0030  */
    /* JADX WARN: Code duplicated, block: B:24:0x0052 A[RETURN] */
    public static boolean isUriSafeForScheme(Uri uri) {
        String scheme = uri.getScheme();
        if ("tel".equals(scheme) || "sms".equals(scheme)) {
            String schemeSpecificPart = uri.getSchemeSpecificPart();
            if (!schemeSpecificPart.contains("#") && !schemeSpecificPart.contains(ProxyConfig.MATCH_ALL_SCHEMES) && uri.getFragment() == null) {
                if ("intent".equals(scheme) && !"android-app".equals(scheme)) {
                    return !"fido".equals(scheme);
                }
                if (getSafeIntent(uri) != null) {
                    return true;
                }
            }
        } else {
            if ("intent".equals(scheme)) {
            }
            if (getSafeIntent(uri) != null) {
                return true;
            }
        }
        return false;
    }

    public static Intent getSafeIntent(Uri uri) {
        try {
            Intent uri2 = Intent.parseUri(uri.toString(), 0);
            Uri data = uri2.getData();
            if (data != null && "file".equals(normalizeUriScheme(data).getScheme())) {
                return null;
            }
            uri2.addCategory("android.intent.category.BROWSABLE");
            uri2.setComponent(null);
            nullIntentSelector(uri2);
            return uri2;
        } catch (URISyntaxException unused) {
            return null;
        }
    }

    private static void nullIntentSelector(Intent intent) {
        intent.setSelector(null);
    }
}
