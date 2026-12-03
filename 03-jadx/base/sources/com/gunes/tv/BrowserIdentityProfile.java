package com.gunes.tv;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.util.Log;
import android.webkit.WebSettings;
import android.webkit.WebView;
import androidx.webkit.UserAgentMetadata;
import androidx.webkit.WebSettingsCompat;
import androidx.webkit.WebViewCompat;
import androidx.webkit.WebViewFeature;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: BrowserIdentityProfile.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0002\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010J\u0010\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u0005H\u0002J\u0010\u0010\u0013\u001a\u00020\u00052\b\u0010\u0014\u001a\u0004\u0018\u00010\u0005J\u0012\u0010\u0015\u001a\u00020\u00052\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010J\u0006\u0010\u0016\u001a\u00020\u0005J\u0006\u0010\u0017\u001a\u00020\u0005J\u0006\u0010\u0018\u001a\u00020\u0005J\u0010\u0010\u0019\u001a\u00020\u00052\b\u0010\u0012\u001a\u0004\u0018\u00010\u0005J\u0012\u0010\u001a\u001a\u00020\u00052\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0005J\u0012\u0010\u001b\u001a\u00020\u00052\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0005J\u0012\u0010\u001c\u001a\u00020\u00052\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0005J\u0018\u0010\u001d\u001a\u00020\u000e2\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u0005H\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0010\u0010\b\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"Lcom/gunes/tv/BrowserIdentityProfile;", "", "<init>", "()V", "TAG", "", "DEFAULT_CHROME_MAJOR", "DEFAULT_CHROME_FULL", "cachedSystemMobileUa", "cachedChromeMajor", "cachedChromeFullVersion", "chromeVersionRegex", "Lkotlin/text/Regex;", "init", "", "context", "Landroid/content/Context;", "updateParsedVersions", "userAgent", "sanitizeWebViewUserAgent", "rawUa", "mobileUserAgent", "desktopUserAgent", "firefoxDesktopUserAgent", "firefoxMobileUserAgent", "extractChromeMajor", "buildSecChUa", "buildSecChUaMobile", "buildSecChUaPlatform", "applyStealthSettings", "webView", "Landroid/webkit/WebView;", "effectiveUserAgent", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class BrowserIdentityProfile {
    private static final String TAG = "BrowserIdentity";
    private static volatile String cachedSystemMobileUa;
    public static final BrowserIdentityProfile INSTANCE = new BrowserIdentityProfile();
    private static final String DEFAULT_CHROME_MAJOR = "131";
    private static volatile String cachedChromeMajor = DEFAULT_CHROME_MAJOR;
    private static final String DEFAULT_CHROME_FULL = "131.0.6778.200";
    private static volatile String cachedChromeFullVersion = DEFAULT_CHROME_FULL;
    private static final Regex chromeVersionRegex = new Regex("Chrome/(\\d+)\\.(\\d+\\.\\d+\\.\\d+)");
    public static final int $stable = 8;

    private BrowserIdentityProfile() {
    }

    public final void init(Context context) {
        Object objM11376constructorimpl;
        String str;
        MatchResult matchResultFind$default;
        Intrinsics.checkNotNullParameter(context, "context");
        if (cachedSystemMobileUa != null) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            BrowserIdentityProfile browserIdentityProfile = this;
            String strSanitizeWebViewUserAgent = sanitizeWebViewUserAgent(WebSettings.getDefaultUserAgent(context.getApplicationContext()));
            if (!StringsKt.isBlank(strSanitizeWebViewUserAgent)) {
                cachedSystemMobileUa = strSanitizeWebViewUserAgent;
                updateParsedVersions(strSanitizeWebViewUserAgent);
            }
            PackageInfo currentWebViewPackage = WebViewCompat.getCurrentWebViewPackage(context.getApplicationContext());
            if (currentWebViewPackage != null && (str = currentWebViewPackage.versionName) != null && (matchResultFind$default = Regex.find$default(new Regex("^(\\d+)\\.(\\d+\\.\\d+\\.\\d+)"), str, 0, 2, null)) != null) {
                cachedChromeMajor = matchResultFind$default.getGroupValues().get(1);
                cachedChromeFullVersion = matchResultFind$default.getGroupValues().get(0);
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(TAG, "Varsayılan WebView UA okunamadı, yedek profil kullanılacak: " + thM11379exceptionOrNullimpl.getMessage());
        }
    }

    private final void updateParsedVersions(String userAgent) {
        MatchResult matchResultFind$default = Regex.find$default(chromeVersionRegex, userAgent, 0, 2, null);
        if (matchResultFind$default == null) {
            return;
        }
        String str = matchResultFind$default.getGroupValues().get(1);
        String str2 = matchResultFind$default.getGroupValues().get(2);
        if (StringsKt.isBlank(str)) {
            return;
        }
        cachedChromeMajor = str;
        cachedChromeFullVersion = str + "." + str2;
    }

    public final String sanitizeWebViewUserAgent(String rawUa) {
        String str = rawUa;
        if (str == null || StringsKt.isBlank(str)) {
            return "";
        }
        return StringsKt.trim((CharSequence) new Regex("\\s+").replace(new Regex("Version/\\d+\\.\\d+\\s*").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(rawUa, "; wv)", ")", false, 4, (Object) null), "; wv", "", false, 4, (Object) null), " wv)", ")", false, 4, (Object) null), ""), " ")).toString();
    }

    public static /* synthetic */ String mobileUserAgent$default(BrowserIdentityProfile browserIdentityProfile, Context context, int i, Object obj) {
        if ((i & 1) != 0) {
            context = null;
        }
        return browserIdentityProfile.mobileUserAgent(context);
    }

    public final String mobileUserAgent(Context context) {
        String str = cachedSystemMobileUa;
        if (str != null) {
            return str;
        }
        if (context != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                BrowserIdentityProfile browserIdentityProfile = this;
                String strSanitizeWebViewUserAgent = sanitizeWebViewUserAgent(WebSettings.getDefaultUserAgent(context.getApplicationContext()));
                if (StringsKt.isBlank(strSanitizeWebViewUserAgent)) {
                    Result.m11376constructorimpl(Unit.INSTANCE);
                } else {
                    cachedSystemMobileUa = strSanitizeWebViewUserAgent;
                    updateParsedVersions(strSanitizeWebViewUserAgent);
                    return strSanitizeWebViewUserAgent;
                }
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
        return "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/" + cachedChromeMajor + ".0.0.0 Mobile Safari/537.36";
    }

    public final String desktopUserAgent() {
        String str = cachedChromeMajor;
        if (StringsKt.isBlank(str)) {
            str = DEFAULT_CHROME_MAJOR;
        }
        return "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/" + str + ".0.0.0 Safari/537.36";
    }

    public final String firefoxDesktopUserAgent() {
        return "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:128.0) Gecko/20100101 Firefox/128.0";
    }

    public final String firefoxMobileUserAgent() {
        return "Mozilla/5.0 (Android 14; Mobile; rv:128.0) Gecko/128.0 Firefox/128.0";
    }

    public final String extractChromeMajor(String userAgent) {
        MatchResult matchResultFind$default;
        String str = userAgent;
        if (str != null && !StringsKt.isBlank(str) && (matchResultFind$default = Regex.find$default(new Regex("Chrome/(\\d+)"), str, 0, 2, null)) != null) {
            return matchResultFind$default.getGroupValues().get(1);
        }
        String str2 = cachedChromeMajor;
        if (StringsKt.isBlank(str2)) {
            str2 = DEFAULT_CHROME_MAJOR;
        }
        return str2;
    }

    public static /* synthetic */ String buildSecChUa$default(BrowserIdentityProfile browserIdentityProfile, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        return browserIdentityProfile.buildSecChUa(str);
    }

    public final String buildSecChUa(String userAgent) {
        String strExtractChromeMajor = extractChromeMajor(userAgent);
        return "\"Google Chrome\";v=\"" + strExtractChromeMajor + "\", \"Chromium\";v=\"" + strExtractChromeMajor + "\", \"Not_A Brand\";v=\"24\"";
    }

    public static /* synthetic */ String buildSecChUaMobile$default(BrowserIdentityProfile browserIdentityProfile, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        return browserIdentityProfile.buildSecChUaMobile(str);
    }

    public final String buildSecChUaMobile(String userAgent) {
        if (userAgent == null && (userAgent = cachedSystemMobileUa) == null) {
            userAgent = "";
        }
        String str = userAgent;
        return (StringsKt.contains((CharSequence) str, (CharSequence) "Mobile", true) || StringsKt.contains((CharSequence) str, (CharSequence) "Android", true)) ? "?1" : "?0";
    }

    public static /* synthetic */ String buildSecChUaPlatform$default(BrowserIdentityProfile browserIdentityProfile, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        return browserIdentityProfile.buildSecChUaPlatform(str);
    }

    public final String buildSecChUaPlatform(String userAgent) {
        if (userAgent == null && (userAgent = cachedSystemMobileUa) == null) {
            userAgent = "";
        }
        String str = userAgent;
        if (StringsKt.contains((CharSequence) str, (CharSequence) "Windows", true)) {
            return "\"Windows\"";
        }
        if (StringsKt.contains((CharSequence) str, (CharSequence) "Macintosh", true) || StringsKt.contains((CharSequence) str, (CharSequence) "Mac OS X", true)) {
            return "\"macOS\"";
        }
        return (!StringsKt.contains((CharSequence) str, (CharSequence) "Linux", true) || StringsKt.contains((CharSequence) str, (CharSequence) "Android", true)) ? "\"Android\"" : "\"Linux\"";
    }

    public final void applyStealthSettings(WebView webView, String effectiveUserAgent) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        String str;
        String str2;
        String str3;
        String str4 = "Windows";
        Intrinsics.checkNotNullParameter(webView, "webView");
        Intrinsics.checkNotNullParameter(effectiveUserAgent, "effectiveUserAgent");
        WebSettings settings = webView.getSettings();
        Intrinsics.checkNotNullExpressionValue(settings, "getSettings(...)");
        updateParsedVersions(effectiveUserAgent);
        try {
            Result.Companion companion = Result.INSTANCE;
            BrowserIdentityProfile browserIdentityProfile = this;
            if (WebViewFeature.isFeatureSupported("REQUESTED_WITH_HEADER_ALLOW_LIST")) {
                WebSettingsCompat.setRequestedWithHeaderOriginAllowList(settings, SetsKt.emptySet());
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        try {
            Result.Companion companion3 = Result.INSTANCE;
            BrowserIdentityProfile browserIdentityProfile2 = this;
            if (WebViewFeature.isFeatureSupported("USER_AGENT_METADATA")) {
                String strExtractChromeMajor = extractChromeMajor(effectiveUserAgent);
                if (StringsKt.startsWith$default(cachedChromeFullVersion, strExtractChromeMajor + ".", false, 2, (Object) null)) {
                    str = cachedChromeFullVersion;
                } else {
                    str = strExtractChromeMajor + ".0.0.0";
                }
                boolean z = StringsKt.contains((CharSequence) effectiveUserAgent, (CharSequence) "Windows", true) || !(StringsKt.contains((CharSequence) effectiveUserAgent, (CharSequence) "Android", true) || StringsKt.contains((CharSequence) effectiveUserAgent, (CharSequence) "Mobile", true));
                UserAgentMetadata.Builder fullVersion = new UserAgentMetadata.Builder().setBrandVersionList(CollectionsKt.listOf((Object[]) new UserAgentMetadata.BrandVersion[]{new UserAgentMetadata.BrandVersion.Builder().setBrand("Google Chrome").setMajorVersion(strExtractChromeMajor).setFullVersion(str).build(), new UserAgentMetadata.BrandVersion.Builder().setBrand("Chromium").setMajorVersion(strExtractChromeMajor).setFullVersion(str).build(), new UserAgentMetadata.BrandVersion.Builder().setBrand("Not_A Brand").setMajorVersion("24").setFullVersion("24.0.0.0").build()})).setFullVersion(str);
                if (!z) {
                    str4 = "Android";
                }
                UserAgentMetadata.Builder platform = fullVersion.setPlatform(str4);
                if (z) {
                    str2 = "10.0.0";
                } else {
                    str2 = Build.VERSION.RELEASE;
                    if (str2 == null) {
                        str2 = "13.0.0";
                    }
                }
                UserAgentMetadata.Builder mobile = platform.setPlatformVersion(str2).setArchitecture(z ? "x86" : "arm").setBitness(64).setMobile(!z);
                String str5 = "";
                if (!z && (str3 = Build.MODEL) != null) {
                    str5 = str3;
                }
                UserAgentMetadata userAgentMetadataBuild = mobile.setModel(str5).setWow64(false).build();
                Intrinsics.checkNotNullExpressionValue(userAgentMetadataBuild, "build(...)");
                WebSettingsCompat.setUserAgentMetadata(settings, userAgentMetadataBuild);
            }
            objM11376constructorimpl2 = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        Result.m11379exceptionOrNullimpl(objM11376constructorimpl2);
    }
}
