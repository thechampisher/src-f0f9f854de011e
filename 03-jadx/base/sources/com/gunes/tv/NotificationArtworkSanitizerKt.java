package com.gunes.tv;

import android.net.Uri;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.ads.AdError;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: NotificationArtworkSanitizer.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\u001a\u0014\u0010\u0000\u001a\u0004\u0018\u00010\u00012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0001H\u0000¨\u0006\u0003"}, d2 = {"sanitizeNotificationArtworkUrl", "", "raw", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class NotificationArtworkSanitizerKt {
    /* JADX WARN: Code duplicated, block: B:35:0x0071 A[Catch: all -> 0x009b, TryCatch #0 {all -> 0x009b, blocks: (B:18:0x0032, B:20:0x003e, B:23:0x004e, B:24:0x0052, B:26:0x0056, B:49:0x0096, B:29:0x005f, B:35:0x0071, B:37:0x0079, B:32:0x0068, B:43:0x0084, B:46:0x008d), top: B:59:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:42:0x0083  */
    /* JADX WARN: Code duplicated, block: B:48:0x0095  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static final String sanitizeNotificationArtworkUrl(String str) {
        Object objM11376constructorimpl;
        String lowerCase;
        String host;
        String string = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
        String str2 = string;
        if (str2 == null || str2.length() == 0) {
            string = null;
        }
        if (string == null) {
            return null;
        }
        boolean z = true;
        if (StringsKt.equals(string, AbstractJsonLexerKt.NULL, true) || StringsKt.equals(string, AdError.UNDEFINED_DOMAIN, true)) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            Uri uri = Uri.parse(string);
            String scheme = uri.getScheme();
            if (scheme != null) {
                lowerCase = scheme.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            if (lowerCase != null) {
                switch (lowerCase.hashCode()) {
                    case -368816979:
                        if (!lowerCase.equals("android.resource")) {
                            string = null;
                        }
                        break;
                    case 3143036:
                        if (!lowerCase.equals("file")) {
                            string = null;
                        }
                        break;
                    case 3213448:
                        if (lowerCase.equals(ProxyConfig.MATCH_HTTP)) {
                            host = uri.getHost();
                            if (host != null && !StringsKt.isBlank(host)) {
                                z = false;
                            }
                            if (!z) {
                            }
                            break;
                        }
                        string = null;
                        break;
                    case 99617003:
                        if (lowerCase.equals(ProxyConfig.MATCH_HTTPS)) {
                            host = uri.getHost();
                            if (host != null) {
                                z = false;
                            }
                            if (!z) {
                            }
                            break;
                        }
                        string = null;
                        break;
                    case 951530617:
                        if (!lowerCase.equals(FirebaseAnalytics.Param.CONTENT)) {
                            string = null;
                        }
                        break;
                    default:
                        string = null;
                        break;
                }
            } else {
                string = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(string);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }
}
