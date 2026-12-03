package com.gunes.tv;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.util.Log;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: YouTubeHelper.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0005J\u0012\u0010\r\u001a\u0004\u0018\u00010\u00052\b\u0010\u000e\u001a\u0004\u0018\u00010\u0005J\u000e\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u0005J\u000e\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u0005J\u0018\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u00052\b\b\u0002\u0010\u0013\u001a\u00020\u000bJ\u0016\u0010\u0014\u001a\u00020\u000b2\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0010\u001a\u00020\u0005J\u0018\u0010\u0017\u001a\u00020\u000b2\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00070\tX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/YouTubeHelper;", "", "<init>", "()V", "TAG", "", "VIDEO_ID_REGEX", "Lkotlin/text/Regex;", "URL_PATTERNS", "", "isYouTubeHost", "", "host", "extractVideoId", TvContractCompat.PARAM_INPUT, "getWatchUrl", "videoId", "getMobileWatchUrl", "getEmbedUrl", "autoplay", "openInExternalApp", "context", "Landroid/content/Context;", "isPackageInstalled", "packageManager", "Landroid/content/pm/PackageManager;", RemoteConfigConstants.RequestFieldKey.PACKAGE_NAME, "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class YouTubeHelper {
    private static final String TAG = "YouTubeHelper";
    public static final YouTubeHelper INSTANCE = new YouTubeHelper();
    private static final Regex VIDEO_ID_REGEX = new Regex("^[A-Za-z0-9_-]{11}$");
    private static final List<Regex> URL_PATTERNS = CollectionsKt.listOf((Object[]) new Regex[]{new Regex("[?&]v=([A-Za-z0-9_-]{11})"), new Regex("youtu\\.be/([A-Za-z0-9_-]{11})"), new Regex("(?:youtube\\.com|youtube-nocookie\\.com)/embed/([A-Za-z0-9_-]{11})"), new Regex("youtube\\.com/shorts/([A-Za-z0-9_-]{11})"), new Regex("youtube\\.com/v/([A-Za-z0-9_-]{11})"), new Regex("youtube:([A-Za-z0-9_-]{11})", RegexOption.IGNORE_CASE)});
    public static final int $stable = 8;

    private YouTubeHelper() {
    }

    public final boolean isYouTubeHost(String host) {
        String str = host;
        if (str == null || StringsKt.isBlank(str)) {
            return false;
        }
        String lowerCase = host.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return Intrinsics.areEqual(lowerCase, "youtube.com") || StringsKt.endsWith$default(lowerCase, ".youtube.com", false, 2, (Object) null) || Intrinsics.areEqual(lowerCase, "youtu.be") || StringsKt.endsWith$default(lowerCase, ".youtu.be", false, 2, (Object) null) || Intrinsics.areEqual(lowerCase, "youtube-nocookie.com") || StringsKt.endsWith$default(lowerCase, ".youtube-nocookie.com", false, 2, (Object) null);
    }

    public final String extractVideoId(String input) {
        Object objM11376constructorimpl;
        String str = input;
        if (str != null && !StringsKt.isBlank(str)) {
            String string = StringsKt.trim((CharSequence) str).toString();
            if (StringsKt.startsWith(string, "http://", true) || StringsKt.startsWith(string, "https://", true)) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    YouTubeHelper youTubeHelper = this;
                    objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(string));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = null;
                }
                Uri uri = (Uri) objM11376constructorimpl;
                if (uri == null || !isYouTubeHost(uri.getHost())) {
                    return null;
                }
                Iterator<Regex> it = URL_PATTERNS.iterator();
                while (it.hasNext()) {
                    MatchResult matchResultFind$default = Regex.find$default(it.next(), string, 0, 2, null);
                    if (matchResultFind$default != null) {
                        String str2 = matchResultFind$default.getGroupValues().get(1);
                        if (VIDEO_ID_REGEX.matches(str2)) {
                            return str2;
                        }
                    }
                }
                String queryParameter = uri.getQueryParameter("v");
                String str3 = queryParameter;
                if (str3 != null && !StringsKt.isBlank(str3) && VIDEO_ID_REGEX.matches(str3)) {
                    return queryParameter;
                }
                List<String> pathSegments = uri.getPathSegments();
                List<String> list = pathSegments;
                if (list != null && !list.isEmpty()) {
                    String str4 = (String) CollectionsKt.last((List) pathSegments);
                    Regex regex = VIDEO_ID_REGEX;
                    Intrinsics.checkNotNull(str4);
                    if (regex.matches(str4)) {
                        return str4;
                    }
                }
            } else {
                if (StringsKt.startsWith(string, "youtube:", true)) {
                    String string2 = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string, "youtube:", (String) null, 2, (Object) null)).toString();
                    if (VIDEO_ID_REGEX.matches(string2)) {
                        return string2;
                    }
                }
                if (VIDEO_ID_REGEX.matches(string)) {
                    return string;
                }
                return null;
            }
        }
        return null;
    }

    public final String getWatchUrl(String videoId) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        return "https://www.youtube.com/watch?v=" + videoId;
    }

    public final String getMobileWatchUrl(String videoId) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        return "https://m.youtube.com/watch?v=" + videoId;
    }

    public static /* synthetic */ String getEmbedUrl$default(YouTubeHelper youTubeHelper, String str, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        return youTubeHelper.getEmbedUrl(str, z);
    }

    public final String getEmbedUrl(String videoId, boolean autoplay) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        return "https://www.youtube-nocookie.com/embed/" + videoId + "?autoplay=" + (autoplay ? "1" : SessionDescription.SUPPORTED_SDP_VERSION) + "&playsinline=1&rel=0&controls=1&enablejsapi=1&origin=https://localhost";
    }

    public final boolean openInExternalApp(Context context, String videoId) {
        List<String> listListOf;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        String watchUrl = getWatchUrl(videoId);
        if (MainActivity.INSTANCE.isTvDevice(context)) {
            listListOf = CollectionsKt.listOf((Object[]) new String[]{"com.google.android.youtube.tv", "com.teamsmart.videomanager.tv", "com.liskovsoft.videomanager", "com.liskovsoft.smarttubetv.beta", "com.google.android.youtube"});
        } else {
            listListOf = CollectionsKt.listOf((Object[]) new String[]{"com.google.android.youtube", "org.schabi.newpipe", "com.teamsmart.videomanager.tv", "com.google.android.youtube.tv"});
        }
        PackageManager packageManager = context.getPackageManager();
        for (String str : listListOf) {
            try {
                Intrinsics.checkNotNull(packageManager);
                if (isPackageInstalled(packageManager, str)) {
                    Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(watchUrl));
                    intent.setPackage(str);
                    intent.addFlags(268435456);
                    context.startActivity(intent);
                    Log.d(TAG, "YouTube videosu paket üzerinden başlatıldı: " + str);
                    return true;
                }
                continue;
            } catch (Exception e) {
                Log.w(TAG, "Paket ile başlatılamadı (" + str + "): " + e.getMessage());
            }
        }
        try {
            Intent intent2 = new Intent("android.intent.action.VIEW", Uri.parse(watchUrl));
            intent2.addFlags(268435456);
            context.startActivity(intent2);
            Log.d(TAG, "YouTube videosu varsayılan intent ile başlatıldı: " + watchUrl);
            return true;
        } catch (Exception e2) {
            Log.e(TAG, "YouTube linki açılamadı: " + e2.getMessage());
            return false;
        }
    }

    private final boolean isPackageInstalled(PackageManager packageManager, String packageName) {
        try {
            packageManager.getPackageInfo(packageName, 0);
            return true;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }
}
