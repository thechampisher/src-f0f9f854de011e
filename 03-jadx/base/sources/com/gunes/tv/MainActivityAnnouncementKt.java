package com.gunes.tv;

import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.text.method.LinkMovementMethod;
import android.text.util.Linkify;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import com.google.firebase.analytics.FirebaseAnalytics;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: MainActivityAnnouncement.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u0016\u0010\u0004\u001a\u00020\u0005*\u00020\u00062\b\u0010\u0007\u001a\u0004\u0018\u00010\bH\u0001\u001a\u0014\u0010\t\u001a\u00020\u0005*\u00020\u00062\u0006\u0010\n\u001a\u00020\u000bH\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"EVENT_ANNOUNCEMENT_NOTIFICATION_OPEN", "", "PARAM_ANNOUNCEMENT_ID", "PARAM_ANNOUNCEMENT_TITLE", "handleAnnouncementIntent", "", "Lcom/gunes/tv/MainActivity;", "intent", "Landroid/content/Intent;", "logAnnouncementNotificationOpen", "payload", "Lcom/gunes/tv/AnnouncementPayload;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityAnnouncementKt {
    private static final String EVENT_ANNOUNCEMENT_NOTIFICATION_OPEN = "announcement_notification_open";
    private static final String PARAM_ANNOUNCEMENT_ID = "announcement_id";
    private static final String PARAM_ANNOUNCEMENT_TITLE = "announcement_title";

    public static final void handleAnnouncementIntent(MainActivity mainActivity, Intent intent) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (intent != null) {
            String string = mainActivity.getString(R.string.app_name);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            AnnouncementPayload announcementPayloadExtractAnnouncementPayload$default = AnnouncementMessagingKt.extractAnnouncementPayload$default(intent, string, false, 2, null);
            if (announcementPayloadExtractAnnouncementPayload$default == null || mainActivity.isFinishing() || mainActivity.isDestroyed()) {
                return;
            }
            logAnnouncementNotificationOpen(mainActivity, announcementPayloadExtractAnnouncementPayload$default);
            final AlertDialog alertDialogCreate = new AlertDialog.Builder(mainActivity).setTitle(announcementPayloadExtractAnnouncementPayload$default.getTitle()).setMessage(announcementPayloadExtractAnnouncementPayload$default.getBody()).setPositiveButton(R.string.common_close, (DialogInterface.OnClickListener) null).create();
            Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
            alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.MainActivityAnnouncementKt$$ExternalSyntheticLambda0
                @Override // android.content.DialogInterface.OnShowListener
                public final void onShow(DialogInterface dialogInterface) {
                    MainActivityAnnouncementKt.handleAnnouncementIntent$lambda$0(alertDialogCreate, dialogInterface);
                }
            });
            alertDialogCreate.show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleAnnouncementIntent$lambda$0(AlertDialog alertDialog, DialogInterface dialogInterface) {
        TextView textView = (TextView) alertDialog.findViewById(android.R.id.message);
        if (textView != null) {
            Linkify.addLinks(textView, 1);
            textView.setMovementMethod(LinkMovementMethod.getInstance());
        }
    }

    private static final void logAnnouncementNotificationOpen(MainActivity mainActivity, AnnouncementPayload announcementPayload) {
        FirebaseAnalytics firebaseAnalytics = FirebaseAnalytics.getInstance(mainActivity);
        Bundle bundle = new Bundle();
        bundle.putString(PARAM_ANNOUNCEMENT_ID, StringsKt.take(announcementPayload.getId(), 100));
        bundle.putString(PARAM_ANNOUNCEMENT_TITLE, StringsKt.take(announcementPayload.getTitle(), 100));
        Unit unit = Unit.INSTANCE;
        firebaseAnalytics.logEvent(EVENT_ANNOUNCEMENT_NOTIFICATION_OPEN, bundle);
    }
}
