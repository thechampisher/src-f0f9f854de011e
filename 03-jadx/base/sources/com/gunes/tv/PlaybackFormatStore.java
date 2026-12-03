package com.gunes.tv;

import android.content.Context;
import android.net.Uri;
import android.util.Log;
import com.google.android.gms.common.internal.ImagesContract;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: PlaybackFormatStore.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0006\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J6\u0010\b\u001a\u0004\u0018\u00010\t2\u0006\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u00052\b\u0010\r\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000e\u001a\u00020\u00052\b\b\u0002\u0010\u000f\u001a\u00020\u0010J<\u0010\u0011\u001a\u00020\u00122\u0006\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u00052\b\u0010\r\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\t2\b\b\u0002\u0010\u000f\u001a\u00020\u0010J,\u0010\u0014\u001a\u00020\u00052\b\u0010\f\u001a\u0004\u0018\u00010\u00052\b\u0010\r\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u0012\u0010\u0015\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000e\u001a\u00020\u0005H\u0002J\u0010\u0010\u0016\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/PlaybackFormatStore;", "", "<init>", "()V", "PREFS_NAME", "", "KEY_PREFIX", "TAG", "getLastKnownFormat", "Lcom/gunes/tv/MediaSourceType;", "context", "Landroid/content/Context;", "providerId", "channelId", ImagesContract.URL, "useHostCache", "", "rememberFormat", "", "format", "buildStorageKey", "extractNormalizedHost", "sha256", "value", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PlaybackFormatStore {
    public static final int $stable = 0;
    public static final PlaybackFormatStore INSTANCE = new PlaybackFormatStore();
    private static final String KEY_PREFIX = "format_";
    private static final String PREFS_NAME = "playback_format_cache";
    private static final String TAG = "PlaybackFormatStore";

    private PlaybackFormatStore() {
    }

    public static /* synthetic */ MediaSourceType getLastKnownFormat$default(PlaybackFormatStore playbackFormatStore, Context context, String str, String str2, String str3, boolean z, int i, Object obj) {
        if ((i & 16) != 0) {
            z = false;
        }
        return playbackFormatStore.getLastKnownFormat(context, str, str2, str3, z);
    }

    public final MediaSourceType getLastKnownFormat(Context context, String providerId, String channelId, String url, boolean useHostCache) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(url, "url");
        String strBuildStorageKey = buildStorageKey(providerId, channelId, url, useHostCache);
        String string = context.getSharedPreferences(PREFS_NAME, 0).getString(strBuildStorageKey, null);
        if (string == null) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            PlaybackFormatStore playbackFormatStore = this;
            objM11376constructorimpl = Result.m11376constructorimpl(MediaSourceType.valueOf(string));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) != null) {
            Log.w(TAG, "Kayitli format okunamadi, temizleniyor: " + string);
            context.getSharedPreferences(PREFS_NAME, 0).edit().remove(strBuildStorageKey).apply();
        }
        return (MediaSourceType) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    public static /* synthetic */ void rememberFormat$default(PlaybackFormatStore playbackFormatStore, Context context, String str, String str2, String str3, MediaSourceType mediaSourceType, boolean z, int i, Object obj) {
        if ((i & 32) != 0) {
            z = false;
        }
        playbackFormatStore.rememberFormat(context, str, str2, str3, mediaSourceType, z);
    }

    public final void rememberFormat(Context context, String providerId, String channelId, String url, MediaSourceType format, boolean useHostCache) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(format, "format");
        if (format == MediaSourceType.UNKNOWN) {
            return;
        }
        context.getSharedPreferences(PREFS_NAME, 0).edit().putString(buildStorageKey(providerId, channelId, url, useHostCache), format.name()).apply();
    }

    private final String buildStorageKey(String providerId, String channelId, String url, boolean useHostCache) throws NoSuchAlgorithmException {
        String str;
        String str2;
        if (useHostCache) {
            String strExtractNormalizedHost = extractNormalizedHost(url);
            String str3 = strExtractNormalizedHost;
            if (str3 != null && !StringsKt.isBlank(str3)) {
                return KEY_PREFIX + sha256("host=" + strExtractNormalizedHost);
            }
            Log.w(TAG, "Host bazli cache icin host cozumlenemedi, exact key fallback kullaniliyor: " + url);
        }
        String str4 = providerId;
        if (str4 != null && !StringsKt.isBlank(str4) && (str2 = channelId) != null && !StringsKt.isBlank(str2)) {
            str = "provider=" + providerId + "|channel=" + channelId;
        } else {
            String str5 = channelId;
            if (str5 != null && !StringsKt.isBlank(str5)) {
                str = "channel=" + channelId + "|url=" + StringsKt.trim((CharSequence) url).toString();
            } else {
                str = "url=" + StringsKt.trim((CharSequence) url).toString();
            }
        }
        return KEY_PREFIX + sha256(str);
    }

    private final String extractNormalizedHost(String url) {
        Object objM11376constructorimpl;
        String string;
        String strRemovePrefix;
        try {
            Result.Companion companion = Result.INSTANCE;
            PlaybackFormatStore playbackFormatStore = this;
            objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(url).getHost());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        String str = (String) objM11376constructorimpl;
        if (str == null || (string = StringsKt.trim((CharSequence) str).toString()) == null) {
            return null;
        }
        String lowerCase = string.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (lowerCase == null || (strRemovePrefix = StringsKt.removePrefix(lowerCase, (CharSequence) "www.")) == null || StringsKt.isBlank(strRemovePrefix)) {
            return null;
        }
        return strRemovePrefix;
    }

    private final String sha256(String value) throws NoSuchAlgorithmException {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        byte[] bytes = value.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        byte[] bArrDigest = messageDigest.digest(bytes);
        StringBuilder sb = new StringBuilder(bArrDigest.length * 2);
        Intrinsics.checkNotNull(bArrDigest);
        for (byte b : bArrDigest) {
            String str = String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b)}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            sb.append(str);
        }
        return sb.toString();
    }
}
