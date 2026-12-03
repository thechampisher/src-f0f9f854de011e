package com.gunes.tv;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.util.Log;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityNotification.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000$\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\u001a\f\u0010\b\u001a\u00020\t*\u00020\nH\u0001\u001a\f\u0010\u000b\u001a\u00020\t*\u00020\nH\u0000\u001a\u0010\u0010\f\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\u000eH\u0002\u001a(\u0010\u000f\u001a\u00020\t*\u00020\n2\u0006\u0010\u0010\u001a\u00020\u00012\u0006\u0010\u0011\u001a\u00020\u00012\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u0001\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0013"}, d2 = {"CHANNEL_ID_VALUE", "", "NOTIFICATION_ID_VALUE", "", "REQUEST_CODE_POST_NOTIFICATIONS_VALUE", "NOTIFICATION_LOG_TAG", "NOTIFICATION_PERMISSION_PREFS", "ANNOUNCEMENT_PERMISSION_REQUESTED_KEY", "initNotificationChannel", "", "Lcom/gunes/tv/MainActivity;", "requestPostNotificationsPermissionIfNeeded", "createPlaybackNotificationChannel", "context", "Landroid/content/Context;", "showPlaybackNotification", "channelName", "playUrl", "logoUrl", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityNotificationKt {
    private static final String ANNOUNCEMENT_PERMISSION_REQUESTED_KEY = "announcement_permission_requested";
    private static final String CHANNEL_ID_VALUE = "playback_channel";
    private static final int NOTIFICATION_ID_VALUE = 1;
    private static final String NOTIFICATION_LOG_TAG = "PlaybackNotification";
    private static final String NOTIFICATION_PERMISSION_PREFS = "NotificationPermissionPrefs";
    private static final int REQUEST_CODE_POST_NOTIFICATIONS_VALUE = 1001;

    public static final void initNotificationChannel(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        createPlaybackNotificationChannel(mainActivity);
    }

    public static final void requestPostNotificationsPermissionIfNeeded(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (Build.VERSION.SDK_INT >= 33 && ContextCompat.checkSelfPermission(mainActivity, "android.permission.POST_NOTIFICATIONS") != 0) {
            SharedPreferences sharedPreferences = mainActivity.getSharedPreferences(NOTIFICATION_PERMISSION_PREFS, 0);
            if (sharedPreferences.getBoolean(ANNOUNCEMENT_PERMISSION_REQUESTED_KEY, false)) {
                return;
            }
            sharedPreferences.edit().putBoolean(ANNOUNCEMENT_PERMISSION_REQUESTED_KEY, true).apply();
            ActivityCompat.requestPermissions(mainActivity, new String[]{"android.permission.POST_NOTIFICATIONS"}, 1001);
        }
    }

    private static final void createPlaybackNotificationChannel(Context context) {
        if (Build.VERSION.SDK_INT >= 26) {
            GunesTvApp$$ExternalSyntheticApiModelOutline0.m10843m();
            NotificationChannel notificationChannelM = GunesTvApp$$ExternalSyntheticApiModelOutline0.m(CHANNEL_ID_VALUE, "Oynatma Kanalı", 2);
            notificationChannelM.setDescription("Medya oynatma bildirimleri için kanal");
            notificationChannelM.setLockscreenVisibility(1);
            notificationChannelM.setSound(null, null);
            notificationChannelM.enableVibration(false);
            ((NotificationManager) context.getSystemService(NotificationManager.class)).createNotificationChannel(notificationChannelM);
        }
    }

    public static /* synthetic */ void showPlaybackNotification$default(MainActivity mainActivity, String str, String str2, String str3, int i, Object obj) {
        if ((i & 4) != 0) {
            str3 = null;
        }
        showPlaybackNotification(mainActivity, str, str2, str3);
    }

    public static final void showPlaybackNotification(MainActivity mainActivity, String channelName, String playUrl, String str) {
        String str2;
        Throwable th;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        Intrinsics.checkNotNullParameter(playUrl, "playUrl");
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                try {
                    if (ContextCompat.checkSelfPermission(mainActivity, "android.permission.POST_NOTIFICATIONS") != 0) {
                        ActivityCompat.requestPermissions(mainActivity, new String[]{"android.permission.POST_NOTIFICATIONS"}, 1001);
                        return;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    str2 = channelName;
                    Log.w(NOTIFICATION_LOG_TAG, "Oynatma bildirimi gosterilemedi: " + str2, th);
                }
            }
            str2 = channelName;
            try {
                PlayerService.INSTANCE.controlPlayer(mainActivity, PlayerService.ACTION_UPDATE_CHANNEL_INFO, str2, playUrl, NotificationArtworkSanitizerKt.sanitizeNotificationArtworkUrl(str));
            } catch (Throwable th3) {
                th = th3;
                th = th;
                Log.w(NOTIFICATION_LOG_TAG, "Oynatma bildirimi gosterilemedi: " + str2, th);
            }
        } catch (Throwable th4) {
            th = th4;
            str2 = channelName;
        }
    }
}
