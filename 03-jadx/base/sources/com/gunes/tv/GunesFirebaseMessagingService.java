package com.gunes.tv;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.util.Log;
import androidx.core.app.NotificationCompat;
import androidx.core.app.NotificationManagerCompat;
import androidx.core.content.ContextCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.messaging.FirebaseMessagingService;
import com.google.firebase.messaging.RemoteMessage;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: AnnouncementMessaging.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\b\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0002J\b\u0010\f\u001a\u00020\rH\u0002¨\u0006\u000e"}, d2 = {"Lcom/gunes/tv/GunesFirebaseMessagingService;", "Lcom/google/firebase/messaging/FirebaseMessagingService;", "<init>", "()V", "onMessageReceived", "", "message", "Lcom/google/firebase/messaging/RemoteMessage;", "onNewToken", "token", "", "showAnnouncementNotification", "createNotificationId", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class GunesFirebaseMessagingService extends FirebaseMessagingService {
    public static final int $stable = 8;

    @Override // com.google.firebase.messaging.FirebaseMessagingService
    public void onMessageReceived(RemoteMessage message) {
        Intrinsics.checkNotNullParameter(message, "message");
        AnnouncementMessagingKt.createAnnouncementNotificationChannel(this);
        showAnnouncementNotification(message);
    }

    @Override // com.google.firebase.messaging.FirebaseMessagingService
    public void onNewToken(String token) {
        Intrinsics.checkNotNullParameter(token, "token");
        AnnouncementMessagingKt.subscribeToGeneralAnnouncements();
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0033  */
    /* JADX WARN: Code duplicated, block: B:22:0x004c  */
    /* JADX WARN: Code duplicated, block: B:24:0x004f  */
    /* JADX WARN: Code duplicated, block: B:34:0x006b  */
    /* JADX WARN: Code duplicated, block: B:39:0x0083  */
    /* JADX WARN: Code duplicated, block: B:41:0x0086  */
    /* JADX WARN: Code duplicated, block: B:46:0x009e  */
    /* JADX WARN: Code duplicated, block: B:48:0x00a1  */
    private final void showAnnouncementNotification(RemoteMessage message) {
        String title;
        String body;
        if (Build.VERSION.SDK_INT >= 33 && ContextCompat.checkSelfPermission(this, "android.permission.POST_NOTIFICATIONS") != 0) {
            Log.d("AnnouncementMessaging", "Bildirim izni olmadigi icin duyuru gosterilmedi.");
            return;
        }
        RemoteMessage.Notification notification = message.getNotification();
        String strValueOf = null;
        if (notification == null || (title = notification.getTitle()) == null) {
            title = message.getData().get(TvContractCompat.ProgramColumns.COLUMN_TITLE);
            if (title != null || StringsKt.isBlank(title)) {
                title = null;
            }
            if (title == null) {
                title = "🌐 Uzaktan Web Transferi";
            }
        } else {
            if (StringsKt.isBlank(title)) {
                title = null;
            }
            if (title == null) {
                title = message.getData().get(TvContractCompat.ProgramColumns.COLUMN_TITLE);
                if (title != null) {
                    title = null;
                } else {
                    title = null;
                }
                if (title == null) {
                    title = "🌐 Uzaktan Web Transferi";
                }
            }
        }
        RemoteMessage.Notification notification2 = message.getNotification();
        if (notification2 == null || (body = notification2.getBody()) == null) {
            body = message.getData().get("body");
            if (body != null || StringsKt.isBlank(body)) {
                body = null;
            }
            if (body == null) {
                body = message.getData().get("message");
                if (body != null || StringsKt.isBlank(body)) {
                    body = null;
                }
                if (body == null) {
                    body = "Yeni bir dosya veya kanal listesi linki gönderildi.";
                }
            }
        } else {
            if (StringsKt.isBlank(body)) {
                body = null;
            }
            if (body == null) {
                body = message.getData().get("body");
                if (body != null) {
                    body = null;
                } else {
                    body = null;
                }
                if (body == null) {
                    body = message.getData().get("message");
                    if (body != null) {
                        body = null;
                    } else {
                        body = null;
                    }
                    if (body == null) {
                        body = "Yeni bir dosya veya kanal listesi linki gönderildi.";
                    }
                }
            }
        }
        String str = message.getData().get(ImagesContract.URL);
        if (str == null || StringsKt.isBlank(str)) {
            str = null;
        }
        String str2 = message.getData().get("fileName");
        if (str2 == null || StringsKt.isBlank(str2)) {
            str2 = null;
        }
        Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage(getPackageName());
        if (launchIntentForPackage == null) {
            launchIntentForPackage = new Intent(this, (Class<?>) SplashActivity.class);
        }
        launchIntentForPackage.setFlags(603979776);
        String messageId = message.getMessageId();
        if (messageId == null) {
            Long lValueOf = Long.valueOf(message.getSentTime());
            if (lValueOf.longValue() <= 0) {
                lValueOf = null;
            }
            if (lValueOf != null) {
                strValueOf = String.valueOf(lValueOf.longValue());
            }
        } else {
            strValueOf = messageId;
        }
        AnnouncementMessagingKt.putAnnouncementPayload(launchIntentForPackage, title, body, strValueOf);
        String str3 = str;
        if (str3 != null && !StringsKt.isBlank(str3)) {
            launchIntentForPackage.putExtra("remote_transfer_url", str);
            if (str2 == null) {
                str2 = "web_transfer_file";
            }
            launchIntentForPackage.putExtra("remote_transfer_filename", str2);
            launchIntentForPackage.setAction("android.intent.action.VIEW");
            launchIntentForPackage.setData(Uri.parse(str));
        }
        GunesFirebaseMessagingService gunesFirebaseMessagingService = this;
        String str4 = body;
        Notification notificationBuild = new NotificationCompat.Builder(gunesFirebaseMessagingService, AnnouncementMessagingKt.ANNOUNCEMENT_CHANNEL_ID).setSmallIcon(R.drawable.ic_notif_small).setContentTitle(title).setContentText(str4).setStyle(new NotificationCompat.BigTextStyle().bigText(str4)).setContentIntent(PendingIntent.getActivity(gunesFirebaseMessagingService, (int) System.currentTimeMillis(), launchIntentForPackage, 201326592)).setAutoCancel(true).setPriority(0).setVisibility(1).build();
        Intrinsics.checkNotNullExpressionValue(notificationBuild, "build(...)");
        NotificationManagerCompat.from(gunesFirebaseMessagingService).notify(createNotificationId(), notificationBuild);
    }

    private final int createNotificationId() {
        return ((int) (System.currentTimeMillis() % ((long) 1000))) + 8000;
    }
}
