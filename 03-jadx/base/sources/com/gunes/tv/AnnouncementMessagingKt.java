package com.gunes.tv;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.crashlytics.internal.metadata.UserMetadata;
import com.google.firebase.messaging.Constants;
import com.google.firebase.messaging.FirebaseMessaging;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: AnnouncementMessaging.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000:\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\u001a\f\u0010\r\u001a\u00020\u000e*\u00020\u000fH\u0000\u001a\b\u0010\u0010\u001a\u00020\u000eH\u0000\u001a(\u0010\u0011\u001a\u00020\u0012*\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00012\u0006\u0010\u0014\u001a\u00020\u00012\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u0000\u001a\u001e\u0010\u0016\u001a\u00020\u0012*\u00020\u00122\b\u0010\u0017\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0018\u001a\u00020\u0001H\u0000\u001a \u0010\u0019\u001a\u0004\u0018\u00010\u001a*\u00020\u00122\u0006\u0010\u0018\u001a\u00020\u00012\b\b\u0002\u0010\u001b\u001a\u00020\u001cH\u0000\u001a\f\u0010\u001d\u001a\u00020\u000e*\u00020\u0012H\u0002\u001a\u001c\u0010\u001e\u001a\u0004\u0018\u00010\u0001*\u00020\u00122\f\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u00010\nH\u0002\u001a\u0018\u0010 \u001a\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u00012\u0006\u0010\u0014\u001a\u00020\u0001H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0080T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0080T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0080T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0080T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0001X\u0080T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000\"\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00010\nX\u0082\u0004¢\u0006\u0002\n\u0000\"\u0014\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00010\nX\u0082\u0004¢\u0006\u0002\n\u0000\"\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u00010\nX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"ANNOUNCEMENT_TOPIC", "", "ANNOUNCEMENT_CHANNEL_ID", "EXTRA_ANNOUNCEMENT_TITLE", "EXTRA_ANNOUNCEMENT_BODY", "EXTRA_ANNOUNCEMENT_ID", "ANNOUNCEMENT_LOG_TAG", "ANNOUNCEMENT_NOTIFICATION_ID_BASE", "", "ANNOUNCEMENT_TITLE_KEYS", "", "ANNOUNCEMENT_BODY_KEYS", "ANNOUNCEMENT_ID_KEYS", "createAnnouncementNotificationChannel", "", "Landroid/content/Context;", "subscribeToGeneralAnnouncements", "putAnnouncementPayload", "Landroid/content/Intent;", TvContractCompat.ProgramColumns.COLUMN_TITLE, "body", "id", "copyAnnouncementPayloadFrom", "source", "defaultTitle", "extractAnnouncementPayload", "Lcom/gunes/tv/AnnouncementPayload;", "remove", "", "logMissingAnnouncementPayload", "findStringExtra", UserMetadata.KEYDATA_FILENAME, "createAnnouncementPayloadId", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class AnnouncementMessagingKt {
    public static final String ANNOUNCEMENT_CHANNEL_ID = "announcement_channel";
    private static final String ANNOUNCEMENT_LOG_TAG = "AnnouncementMessaging";
    private static final int ANNOUNCEMENT_NOTIFICATION_ID_BASE = 8000;
    public static final String ANNOUNCEMENT_TOPIC = "genel";
    public static final String EXTRA_ANNOUNCEMENT_TITLE = "com.gunes.tv.extra.ANNOUNCEMENT_TITLE";
    private static final List<String> ANNOUNCEMENT_TITLE_KEYS = CollectionsKt.listOf((Object[]) new String[]{EXTRA_ANNOUNCEMENT_TITLE, "announcement_title", "popup_title", "notification_title", "duyuru_title", "duyuru_baslik", TvContractCompat.ProgramColumns.COLUMN_TITLE, "gcm.notification.title", Constants.MessageNotificationKeys.TITLE});
    public static final String EXTRA_ANNOUNCEMENT_BODY = "com.gunes.tv.extra.ANNOUNCEMENT_BODY";
    private static final List<String> ANNOUNCEMENT_BODY_KEYS = CollectionsKt.listOf((Object[]) new String[]{EXTRA_ANNOUNCEMENT_BODY, "announcement_body", "popup_body", "popup_message", "notification_body", "notification_message", "duyuru_body", "duyuru_message", "duyuru_mesaj", "duyuru", FirebaseAnalytics.Param.CONTENT, "text", "body", "message", "gcm.notification.body", Constants.MessageNotificationKeys.BODY});
    public static final String EXTRA_ANNOUNCEMENT_ID = "com.gunes.tv.extra.ANNOUNCEMENT_ID";
    private static final List<String> ANNOUNCEMENT_ID_KEYS = CollectionsKt.listOf((Object[]) new String[]{EXTRA_ANNOUNCEMENT_ID, "announcement_id", Constants.MessagePayloadKeys.MSGID, Constants.AnalyticsKeys.COMPOSER_ID, "gcm.message_id"});

    public static final void createAnnouncementNotificationChannel(Context context) {
        Intrinsics.checkNotNullParameter(context, "<this>");
        if (Build.VERSION.SDK_INT >= 26) {
            GunesTvApp$$ExternalSyntheticApiModelOutline0.m10843m();
            NotificationChannel notificationChannelM = GunesTvApp$$ExternalSyntheticApiModelOutline0.m(ANNOUNCEMENT_CHANNEL_ID, "Duyurular", 3);
            notificationChannelM.setDescription("Genel Gunes TV duyurulari");
            notificationChannelM.setLockscreenVisibility(1);
            ((NotificationManager) context.getSystemService(NotificationManager.class)).createNotificationChannel(notificationChannelM);
        }
    }

    public static final void subscribeToGeneralAnnouncements() {
        FirebaseMessaging.getInstance().subscribeToTopic(ANNOUNCEMENT_TOPIC).addOnCompleteListener(new OnCompleteListener() { // from class: com.gunes.tv.AnnouncementMessagingKt$$ExternalSyntheticLambda5
            @Override // com.google.android.gms.tasks.OnCompleteListener
            public final void onComplete(Task task) {
                AnnouncementMessagingKt.subscribeToGeneralAnnouncements$lambda$0(task);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void subscribeToGeneralAnnouncements$lambda$0(Task task) {
        Intrinsics.checkNotNullParameter(task, "task");
        if (task.isSuccessful()) {
            Log.d(ANNOUNCEMENT_LOG_TAG, "FCM topic aboneligi tamamlandi: genel");
        } else {
            Log.w(ANNOUNCEMENT_LOG_TAG, "FCM topic aboneligi basarisiz: genel", task.getException());
        }
    }

    public static /* synthetic */ Intent putAnnouncementPayload$default(Intent intent, String str, String str2, String str3, int i, Object obj) {
        if ((i & 4) != 0) {
            str3 = null;
        }
        return putAnnouncementPayload(intent, str, str2, str3);
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0029  */
    public static final Intent putAnnouncementPayload(Intent intent, String title, String body, String str) {
        Intrinsics.checkNotNullParameter(intent, "<this>");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(body, "body");
        intent.putExtra(EXTRA_ANNOUNCEMENT_TITLE, title);
        intent.putExtra(EXTRA_ANNOUNCEMENT_BODY, body);
        if (str == null) {
            str = createAnnouncementPayloadId(title, body);
        } else {
            if (StringsKt.isBlank(str)) {
                str = null;
            }
            if (str == null) {
                str = createAnnouncementPayloadId(title, body);
            }
        }
        intent.putExtra(EXTRA_ANNOUNCEMENT_ID, str);
        return intent;
    }

    public static final Intent copyAnnouncementPayloadFrom(Intent intent, Intent intent2, String defaultTitle) {
        AnnouncementPayload announcementPayloadExtractAnnouncementPayload;
        Intrinsics.checkNotNullParameter(intent, "<this>");
        Intrinsics.checkNotNullParameter(defaultTitle, "defaultTitle");
        return (intent2 == null || (announcementPayloadExtractAnnouncementPayload = extractAnnouncementPayload(intent2, defaultTitle, false)) == null) ? intent : putAnnouncementPayload(intent, announcementPayloadExtractAnnouncementPayload.getTitle(), announcementPayloadExtractAnnouncementPayload.getBody(), announcementPayloadExtractAnnouncementPayload.getId());
    }

    public static /* synthetic */ AnnouncementPayload extractAnnouncementPayload$default(Intent intent, String str, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        return extractAnnouncementPayload(intent, str, z);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x004c  */
    public static final AnnouncementPayload extractAnnouncementPayload(Intent intent, String defaultTitle, boolean z) {
        String strCreateAnnouncementPayloadId;
        Intrinsics.checkNotNullParameter(intent, "<this>");
        Intrinsics.checkNotNullParameter(defaultTitle, "defaultTitle");
        List<String> list = ANNOUNCEMENT_TITLE_KEYS;
        String strFindStringExtra = findStringExtra(intent, list);
        if (strFindStringExtra != null) {
            if (StringsKt.isBlank(strFindStringExtra)) {
                strFindStringExtra = null;
            }
            if (strFindStringExtra != null) {
                defaultTitle = strFindStringExtra;
            }
        }
        List<String> list2 = ANNOUNCEMENT_BODY_KEYS;
        String strFindStringExtra2 = findStringExtra(intent, list2);
        if (strFindStringExtra2 != null) {
            if (StringsKt.isBlank(strFindStringExtra2)) {
                strFindStringExtra2 = null;
            }
            if (strFindStringExtra2 != null) {
                List<String> list3 = ANNOUNCEMENT_ID_KEYS;
                String strFindStringExtra3 = findStringExtra(intent, list3);
                if (strFindStringExtra3 == null) {
                    strCreateAnnouncementPayloadId = createAnnouncementPayloadId(defaultTitle, strFindStringExtra2);
                } else {
                    strCreateAnnouncementPayloadId = StringsKt.isBlank(strFindStringExtra3) ? null : strFindStringExtra3;
                    if (strCreateAnnouncementPayloadId == null) {
                        strCreateAnnouncementPayloadId = createAnnouncementPayloadId(defaultTitle, strFindStringExtra2);
                    }
                }
                if (z) {
                    Iterator it = CollectionsKt.plus((Collection) CollectionsKt.plus((Collection) list, (Iterable) list2), (Iterable) list3).iterator();
                    while (it.hasNext()) {
                        intent.removeExtra((String) it.next());
                    }
                }
                return new AnnouncementPayload(defaultTitle, strFindStringExtra2, strCreateAnnouncementPayloadId);
            }
        }
        logMissingAnnouncementPayload(intent);
        return null;
    }

    private static final void logMissingAnnouncementPayload(Intent intent) {
        Set<String> setKeySet;
        Bundle extras = intent.getExtras();
        List listSorted = (extras == null || (setKeySet = extras.keySet()) == null) ? null : CollectionsKt.sorted(setKeySet);
        if (listSorted == null) {
            listSorted = CollectionsKt.emptyList();
        }
        if (listSorted.isEmpty()) {
            return;
        }
        Log.d(ANNOUNCEMENT_LOG_TAG, "Duyuru popup metni bulunamadi. Intent extras: " + listSorted);
    }

    private static final String findStringExtra(Intent intent, List<String> list) {
        Object obj;
        for (String str : list) {
            Bundle extras = intent.getExtras();
            if (extras != null && (obj = extras.get(str)) != null) {
                String string = StringsKt.trim((CharSequence) obj.toString()).toString();
                if (!StringsKt.isBlank(string)) {
                    return string;
                }
            }
        }
        return null;
    }

    private static final String createAnnouncementPayloadId(String str, String str2) {
        return String.valueOf((str + "|" + str2).hashCode());
    }
}
