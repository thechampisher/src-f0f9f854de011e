package org.mozilla.thirdparty.com.google.android.exoplayer2.util;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import androidx.activity.BackEventCompat$$ExternalSyntheticApiModelOutline0;
import androidx.media3.common.C$$ExternalSyntheticApiModelOutline0;
import java.lang.annotation.Documented;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* JADX INFO: loaded from: classes8.dex */
public final class NotificationUtil {
    public static final int IMPORTANCE_DEFAULT = 3;
    public static final int IMPORTANCE_HIGH = 4;
    public static final int IMPORTANCE_LOW = 2;
    public static final int IMPORTANCE_MIN = 1;
    public static final int IMPORTANCE_NONE = 0;
    public static final int IMPORTANCE_UNSPECIFIED = -1000;

    @Documented
    @Retention(RetentionPolicy.SOURCE)
    public @interface Importance {
    }

    @Deprecated
    public static void createNotificationChannel(Context context, String str, int i, int i2) {
        createNotificationChannel(context, str, i, 0, i2);
    }

    public static void createNotificationChannel(Context context, String str, int i, int i2, int i3) {
        if (Util.SDK_INT >= 26) {
            NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
            C$$ExternalSyntheticApiModelOutline0.m9426m();
            NotificationChannel notificationChannelM = BackEventCompat$$ExternalSyntheticApiModelOutline0.m(str, context.getString(i), i3);
            if (i2 != 0) {
                notificationChannelM.setDescription(context.getString(i2));
            }
            notificationManager.createNotificationChannel(notificationChannelM);
        }
    }

    public static void setNotification(Context context, int i, Notification notification) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notification != null) {
            notificationManager.notify(i, notification);
        } else {
            notificationManager.cancel(i);
        }
    }

    private NotificationUtil() {
    }
}
