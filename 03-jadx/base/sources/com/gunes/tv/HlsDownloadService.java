package com.gunes.tv;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.IBinder;
import android.os.PowerManager;
import androidx.core.app.NotificationCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: HlsDownloadService.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\b\u0007\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0014\u0010\t\u001a\u0004\u0018\u00010\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0016J\b\u0010\r\u001a\u00020\u000eH\u0016J\"\u0010\u000f\u001a\u00020\u00102\b\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0006\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u0010H\u0016J\b\u0010\u0013\u001a\u00020\u000eH\u0016R\u0014\u0010\u0004\u001a\b\u0018\u00010\u0005R\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/HlsDownloadService;", "Landroid/app/Service;", "<init>", "()V", "wakeLock", "Landroid/os/PowerManager$WakeLock;", "Landroid/os/PowerManager;", "currentDownloadTitle", "", "onBind", "Landroid/os/IBinder;", "intent", "Landroid/content/Intent;", "onCreate", "", "onStartCommand", "", "flags", "startId", "onDestroy", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class HlsDownloadService extends android.app.Service {
    private static final String ACTION_CANCEL = "com.gunes.tv.action.CANCEL_DOWNLOAD";
    private static final String EXTRA_FILE_NAME = "extra_file_name";
    private static final String EXTRA_HEADERS = "extra_headers";
    private static final String EXTRA_M3U8_URL = "extra_m3u8_url";
    private static final String EXTRA_POSTER_URL = "extra_poster_url";
    private static final String EXTRA_SELECTED_BANDWIDTH = "extra_selected_bandwidth";
    private static final String EXTRA_SELECTED_QUALITY_LABEL = "extra_selected_quality_label";
    private static final String EXTRA_SELECTED_VIDEO_CODEC = "extra_selected_video_codec";
    private static final String EXTRA_SELECTED_VIDEO_URL = "extra_selected_video_url";
    private static final String EXTRA_SUBTITLES = "extra_subtitles";
    private static final String EXTRA_TITLE = "extra_title";
    private static final int SERVICE_NOTIFICATION_ID = 9999;
    private String currentDownloadTitle;
    private PowerManager.WakeLock wakeLock;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        VideoDownloadManager.INSTANCE.initNotificationChannel(this);
        Object systemService = getSystemService("power");
        PowerManager powerManager = systemService instanceof PowerManager ? (PowerManager) systemService : null;
        PowerManager.WakeLock wakeLockNewWakeLock = powerManager != null ? powerManager.newWakeLock(1, "GunesTV::HlsDownloadWakeLock") : null;
        this.wakeLock = wakeLockNewWakeLock;
        if (wakeLockNewWakeLock != null) {
            wakeLockNewWakeLock.acquire(7200000L);
        }
    }

    /* JADX WARN: Code duplicated, block: B:44:0x009a  */
    @Override // android.app.Service
    public int onStartCommand(Intent intent, int flags, int startId) {
        String stringExtra;
        String stringExtra2;
        String stringExtra3;
        Long l;
        if (Intrinsics.areEqual(intent != null ? intent.getAction() : null, ACTION_CANCEL)) {
            String stringExtra4 = intent.getStringExtra(EXTRA_TITLE);
            if (stringExtra4 == null) {
                stringExtra4 = this.currentDownloadTitle;
            }
            String str = stringExtra4;
            if (str != null && !StringsKt.isBlank(str)) {
                HlsVideoDownloader.INSTANCE.cancel(stringExtra4);
                VideoDownloadManager.INSTANCE.updateStatus(stringExtra4, VideoDownloadManager.DownloadStatus.Idle.INSTANCE);
            }
            stopForeground(true);
            stopSelf();
            return 2;
        }
        if (intent == null || (stringExtra = intent.getStringExtra(EXTRA_TITLE)) == null) {
            stringExtra = "Video";
        }
        String str2 = stringExtra;
        if (intent == null || (stringExtra2 = intent.getStringExtra(EXTRA_M3U8_URL)) == null) {
            stringExtra2 = "";
        }
        String str3 = stringExtra2;
        if (intent == null || (stringExtra3 = intent.getStringExtra(EXTRA_FILE_NAME)) == null) {
            stringExtra3 = "video.mp4";
        }
        String str4 = stringExtra3;
        String stringExtra5 = intent != null ? intent.getStringExtra(EXTRA_SELECTED_VIDEO_URL) : null;
        String stringExtra6 = intent != null ? intent.getStringExtra(EXTRA_SELECTED_VIDEO_CODEC) : null;
        if (intent != null) {
            Long lValueOf = Long.valueOf(intent.getLongExtra(EXTRA_SELECTED_BANDWIDTH, 0L));
            if (lValueOf.longValue() > 0) {
                l = lValueOf;
            } else {
                l = null;
            }
        } else {
            l = null;
        }
        String stringExtra7 = intent != null ? intent.getStringExtra(EXTRA_POSTER_URL) : null;
        String stringExtra8 = intent != null ? intent.getStringExtra(EXTRA_SELECTED_QUALITY_LABEL) : null;
        Serializable serializableExtra = intent != null ? intent.getSerializableExtra(EXTRA_HEADERS) : null;
        HashMap map = serializableExtra instanceof HashMap ? (HashMap) serializableExtra : null;
        Map<String, String> mapEmptyMap = map != null ? map : MapsKt.emptyMap();
        Serializable serializableExtra2 = intent != null ? intent.getSerializableExtra(EXTRA_SUBTITLES) : null;
        ArrayList arrayList = serializableExtra2 instanceof ArrayList ? (ArrayList) serializableExtra2 : null;
        List<IframeVideoExtractor.ExtractedSubtitle> listEmptyList = arrayList != null ? arrayList : CollectionsKt.emptyList();
        if (StringsKt.isBlank(str3)) {
            stopSelf();
            return 2;
        }
        this.currentDownloadTitle = str2;
        HlsDownloadService hlsDownloadService = this;
        Notification notificationBuild = new NotificationCompat.Builder(hlsDownloadService, VideoDownloadManager.DOWNLOAD_CHANNEL_ID).setContentTitle("İndiriliyor: " + str2).setContentText("Bağlantı kuruluyor...").setSmallIcon(R.drawable.ic_file_download).setOngoing(true).setOnlyAlertOnce(true).addAction(R.drawable.ic_close, "İptal Et", INSTANCE.createCancelPendingIntent(hlsDownloadService, str2)).build();
        Intrinsics.checkNotNullExpressionValue(notificationBuild, "build(...)");
        if (Build.VERSION.SDK_INT >= 29) {
            startForeground(SERVICE_NOTIFICATION_ID, notificationBuild, 1);
        } else {
            startForeground(SERVICE_NOTIFICATION_ID, notificationBuild);
        }
        HlsVideoDownloader hlsVideoDownloader = HlsVideoDownloader.INSTANCE;
        Context applicationContext = getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        hlsVideoDownloader.downloadHls(applicationContext, str2, str3, mapEmptyMap, str4, listEmptyList, stringExtra5, stringExtra6, l, stringExtra7, stringExtra8, new Function0() { // from class: com.gunes.tv.HlsDownloadService$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return HlsDownloadService.onStartCommand$lambda$1(this.f$0);
            }
        });
        return 2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onStartCommand$lambda$1(HlsDownloadService hlsDownloadService) {
        hlsDownloadService.stopSelf();
        return Unit.INSTANCE;
    }

    @Override // android.app.Service
    public void onDestroy() {
        PowerManager.WakeLock wakeLock;
        super.onDestroy();
        try {
            PowerManager.WakeLock wakeLock2 = this.wakeLock;
            if (wakeLock2 == null || !wakeLock2.isHeld() || (wakeLock = this.wakeLock) == null) {
                return;
            }
            wakeLock.release();
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: compiled from: HlsDownloadService.kt */
    @Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000b\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u008b\u0001\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00072\u0006\u0010\u0017\u001a\u00020\u00072\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u00192\u0006\u0010\u001a\u001a\u00020\u00072\u000e\b\u0002\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u001d0\u001c2\n\b\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u00072\n\b\u0002\u0010\u001f\u001a\u0004\u0018\u00010\u00072\n\b\u0002\u0010 \u001a\u0004\u0018\u00010!2\n\b\u0002\u0010\"\u001a\u0004\u0018\u00010\u00072\n\b\u0002\u0010#\u001a\u0004\u0018\u00010\u0007¢\u0006\u0002\u0010$J\u000e\u0010%\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\u0016\u0010&\u001a\u00020'2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000¨\u0006("}, d2 = {"Lcom/gunes/tv/HlsDownloadService$Companion;", "", "<init>", "()V", "SERVICE_NOTIFICATION_ID", "", "ACTION_CANCEL", "", "EXTRA_TITLE", "EXTRA_M3U8_URL", "EXTRA_FILE_NAME", "EXTRA_HEADERS", "EXTRA_SUBTITLES", "EXTRA_SELECTED_VIDEO_URL", "EXTRA_SELECTED_VIDEO_CODEC", "EXTRA_SELECTED_BANDWIDTH", "EXTRA_POSTER_URL", "EXTRA_SELECTED_QUALITY_LABEL", "start", "", "context", "Landroid/content/Context;", TvContractCompat.ProgramColumns.COLUMN_TITLE, "m3u8Url", "headers", "", "fileName", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "selectedVideoPlaylistUrl", "selectedVideoCodec", "selectedBandwidth", "", "posterUrl", "selectedQualityLabel", "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;)V", "stop", "createCancelPendingIntent", "Landroid/app/PendingIntent;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final void start(Context context, String title, String m3u8Url, Map<String, String> headers, String fileName, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, String selectedVideoPlaylistUrl, String selectedVideoCodec, Long selectedBandwidth, String posterUrl, String selectedQualityLabel) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(m3u8Url, "m3u8Url");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(fileName, "fileName");
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            Intent intent = new Intent(context, (Class<?>) HlsDownloadService.class);
            intent.putExtra(HlsDownloadService.EXTRA_TITLE, title);
            intent.putExtra(HlsDownloadService.EXTRA_M3U8_URL, m3u8Url);
            intent.putExtra(HlsDownloadService.EXTRA_FILE_NAME, fileName);
            intent.putExtra(HlsDownloadService.EXTRA_HEADERS, new HashMap(headers));
            List<IframeVideoExtractor.ExtractedSubtitle> list = subtitles;
            if (!list.isEmpty()) {
                intent.putExtra(HlsDownloadService.EXTRA_SUBTITLES, new ArrayList(list));
            }
            String str = selectedVideoPlaylistUrl;
            if (str != null && !StringsKt.isBlank(str)) {
                intent.putExtra(HlsDownloadService.EXTRA_SELECTED_VIDEO_URL, selectedVideoPlaylistUrl);
            }
            String str2 = selectedVideoCodec;
            if (str2 != null && !StringsKt.isBlank(str2)) {
                intent.putExtra(HlsDownloadService.EXTRA_SELECTED_VIDEO_CODEC, selectedVideoCodec);
            }
            if (selectedBandwidth != null && selectedBandwidth.longValue() > 0) {
                intent.putExtra(HlsDownloadService.EXTRA_SELECTED_BANDWIDTH, selectedBandwidth.longValue());
            }
            String str3 = posterUrl;
            if (str3 != null && !StringsKt.isBlank(str3)) {
                intent.putExtra(HlsDownloadService.EXTRA_POSTER_URL, posterUrl);
            }
            String str4 = selectedQualityLabel;
            if (str4 != null && !StringsKt.isBlank(str4)) {
                intent.putExtra(HlsDownloadService.EXTRA_SELECTED_QUALITY_LABEL, selectedQualityLabel);
            }
            if (Build.VERSION.SDK_INT >= 26) {
                context.startForegroundService(intent);
            } else {
                context.startService(intent);
            }
        }

        public final void stop(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            context.stopService(new Intent(context, (Class<?>) HlsDownloadService.class));
        }

        public final PendingIntent createCancelPendingIntent(Context context, String title) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(title, "title");
            Intent intent = new Intent(context, (Class<?>) HlsDownloadService.class);
            intent.setAction(HlsDownloadService.ACTION_CANCEL);
            intent.putExtra(HlsDownloadService.EXTRA_TITLE, title);
            PendingIntent service = PendingIntent.getService(context, 101, intent, 201326592);
            Intrinsics.checkNotNullExpressionValue(service, "getService(...)");
            return service;
        }
    }
}
