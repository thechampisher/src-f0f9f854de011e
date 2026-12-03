package com.gunes.tv;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Build;
import android.os.PowerManager;
import android.util.Log;
import android.view.KeyEvent;
import androidx.core.app.NotificationCompat;
import androidx.media3.common.ForwardingSimpleBasePlayer;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.Player;
import androidx.media3.common.SimpleBasePlayer;
import androidx.media3.session.MediaSession;
import androidx.media3.session.MediaSessionService;
import androidx.media3.session.MediaStyleNotificationHelper;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.io.IOException;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.Locale;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;

/* JADX INFO: compiled from: PlayerService.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000¢\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\b\u0003\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u0012\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\f*\u0002\u0016\u0019\b\u0007\u0018\u0000 V2\u00020\u0001:\u0002VWB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u001c\u001a\u00020\u001dH\u0016J\u0012\u0010\u001e\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001f\u001a\u00020 H\u0016J\u0018\u0010!\u001a\u00020\u001d2\u0006\u0010\"\u001a\u00020\u00052\u0006\u0010#\u001a\u00020$H\u0016J\b\u0010%\u001a\u00020\u001dH\u0002J\u0012\u0010&\u001a\u00020\u001d2\b\u0010'\u001a\u0004\u0018\u00010\u0007H\u0002J\u0010\u0010(\u001a\u00020\u001d2\u0006\u0010)\u001a\u00020\u0007H\u0002J\b\u0010*\u001a\u00020\u001dH\u0002J\f\u0010+\u001a\u00020,*\u00020,H\u0002J\u000e\u0010-\u001a\u0004\u0018\u00010.*\u00020/H\u0002J\f\u00100\u001a\u00020$*\u000201H\u0002J\u0010\u00102\u001a\u00020\u001d2\u0006\u00103\u001a\u000201H\u0002J\u0010\u00104\u001a\u00020\u001d2\u0006\u00105\u001a\u000206H\u0002J\"\u00107\u001a\u0002082\u0006\u00109\u001a\u0002062\u0006\u0010:\u001a\u0002062\b\u0010;\u001a\u0004\u0018\u00010\u0010H\u0003J\u0010\u0010<\u001a\u0002082\u0006\u00109\u001a\u000206H\u0002J\u0012\u0010=\u001a\u00020\u001d2\b\b\u0002\u0010#\u001a\u00020$H\u0002J\u0012\u0010>\u001a\u00020\u001d2\b\u0010?\u001a\u0004\u0018\u000106H\u0002J\u0012\u0010@\u001a\u0004\u0018\u00010\u00102\u0006\u0010?\u001a\u000206H\u0002J&\u0010A\u001a\u0004\u0018\u00010\u00102\u0006\u0010B\u001a\u00020C2\b\b\u0002\u0010D\u001a\u0002012\b\b\u0002\u0010E\u001a\u000201H\u0002J \u0010F\u001a\u0002012\u0006\u0010G\u001a\u00020H2\u0006\u0010D\u001a\u0002012\u0006\u0010E\u001a\u000201H\u0002J\u0012\u0010I\u001a\u0004\u0018\u00010\u00102\u0006\u0010?\u001a\u000206H\u0002J\u0012\u0010J\u001a\u0004\u0018\u00010\u00102\u0006\u0010K\u001a\u00020LH\u0002J\u0016\u0010M\u001a\u00020\u0010*\u00020\u00102\b\b\u0002\u0010N\u001a\u000201H\u0002J\"\u0010O\u001a\u0002012\b\u0010P\u001a\u0004\u0018\u00010/2\u0006\u0010Q\u001a\u0002012\u0006\u0010R\u001a\u000201H\u0016J\u0010\u0010S\u001a\u00020\u001d2\u0006\u0010T\u001a\u000208H\u0002J\b\u0010U\u001a\u00020\u001dH\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\b\u0018\u00010\tR\u00020\u0000X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010\n\u001a\u00060\u000bR\u00020\fX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u00020\u0016X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0017R\u0018\u0010\u0018\u001a\u00020\u00198\u0002X\u0083\u0004¢\u0006\n\n\u0002\u0010\u001b\u0012\u0004\b\u001a\u0010\u0003¨\u0006X"}, d2 = {"Lcom/gunes/tv/PlayerService;", "Landroidx/media3/session/MediaSessionService;", "<init>", "()V", "mediaSession", "Landroidx/media3/session/MediaSession;", "attachedPlayer", "Landroidx/media3/common/Player;", "sessionPlayer", "Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;", "wakeLock", "Landroid/os/PowerManager$WakeLock;", "Landroid/os/PowerManager;", "notificationManager", "Landroid/app/NotificationManager;", "currentLargeIcon", "Landroid/graphics/Bitmap;", "serviceScope", "Lkotlinx/coroutines/CoroutineScope;", "logoLoadJob", "Lkotlinx/coroutines/Job;", "playerListener", "com/gunes/tv/PlayerService$playerListener$1", "Lcom/gunes/tv/PlayerService$playerListener$1;", "mediaSessionCallback", "com/gunes/tv/PlayerService$mediaSessionCallback$1", "getMediaSessionCallback$annotations", "Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;", "onCreate", "", "onGetSession", "controllerInfo", "Landroidx/media3/session/MediaSession$ControllerInfo;", "onUpdateNotification", "session", "startInForegroundRequired", "", "createNotificationChannel", "attachPlayerToService", "newPlayer", "ensureMediaSession", "activePlayer", "releaseMediaSession", "withChannelNavigationCommands", "Landroidx/media3/common/Player$Commands;", "getKeyEventExtra", "Landroid/view/KeyEvent;", "Landroid/content/Intent;", "isChannelNavigationKey", "", "dispatchChannelNavigationForKey", "keyCode", "sendChannelNavigationBroadcast", "action", "", "createNotification", "Landroid/app/Notification;", "channelName", "contentText", "largeIcon", "createBootstrapNotification", "updateNotificationState", "loadLogo", ImagesContract.URL, "loadNotificationBitmap", "decodeSampledBitmap", "bytes", "", "reqWidth", "reqHeight", "calculateInSampleSize", "options", "Landroid/graphics/BitmapFactory$Options;", "loadRemoteBitmap", "loadLocalBitmap", "uri", "Landroid/net/Uri;", "scaleDownForNotification", "maxSize", "onStartCommand", "intent", "flags", "startId", "startForegroundCompat", "notification", "onDestroy", "Companion", "ChannelNavigationPlayer", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PlayerService extends MediaSessionService {
    public static final String ACTION_NEXT = "com.gunes.tv.ACTION_NEXT";
    public static final String ACTION_PAUSE = "com.gunes.tv.ACTION_PAUSE";
    public static final String ACTION_PLAY = "com.gunes.tv.ACTION_PLAY";
    public static final String ACTION_PREV = "com.gunes.tv.ACTION_PREV";
    public static final String ACTION_STOP = "com.gunes.tv.ACTION_STOP";
    public static final String ACTION_UPDATE_CHANNEL_INFO = "com.gunes.tv.ACTION_UPDATE_CHANNEL_INFO";
    public static final String BROADCAST_NEXT = "com.gunes.tv.BROADCAST_NEXT";
    public static final String BROADCAST_PREV = "com.gunes.tv.BROADCAST_PREV";
    private static final String CHANNEL_ID = "playback_channel";
    private static final String LOG_TAG = "PlayerService";
    private static final int NOTIFICATION_ID = 1;
    private static String currentChannelName;
    private static String currentLogoUrl;
    private static String currentPlayUrl;
    private static volatile boolean isServiceRunning;
    private static volatile Player player;
    private static volatile WeakReference<PlayerService> serviceRef;
    private Player attachedPlayer;
    private Bitmap currentLargeIcon;
    private Job logoLoadJob;
    private MediaSession mediaSession;
    private NotificationManager notificationManager;
    private ChannelNavigationPlayer sessionPlayer;
    private PowerManager.WakeLock wakeLock;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private final CoroutineScope serviceScope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getMain().getImmediate()));
    private final PlayerService$playerListener$1 playerListener = new Player.Listener() { // from class: com.gunes.tv.PlayerService$playerListener$1
        @Override // androidx.media3.common.Player.Listener
        public void onPlaybackStateChanged(int playbackState) {
            PlayerService.updateNotificationState$default(this.this$0, false, 1, null);
        }

        @Override // androidx.media3.common.Player.Listener
        public void onIsPlayingChanged(boolean isPlaying) {
            PlayerService.updateNotificationState$default(this.this$0, false, 1, null);
        }

        @Override // androidx.media3.common.Player.Listener
        public void onPlayerError(PlaybackException error) {
            Intrinsics.checkNotNullParameter(error, "error");
            PlayerService.updateNotificationState$default(this.this$0, false, 1, null);
        }
    };
    private final PlayerService$mediaSessionCallback$1 mediaSessionCallback = new MediaSession.Callback() { // from class: com.gunes.tv.PlayerService$mediaSessionCallback$1
        @Override // androidx.media3.session.MediaSession.Callback
        public boolean onMediaButtonEvent(MediaSession session, MediaSession.ControllerInfo controllerInfo, Intent intent) {
            KeyEvent keyEventExtra;
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(controllerInfo, "controllerInfo");
            Intrinsics.checkNotNullParameter(intent, "intent");
            if (!Intrinsics.areEqual(intent.getAction(), "android.intent.action.MEDIA_BUTTON") || (keyEventExtra = this.this$0.getKeyEventExtra(intent)) == null || !this.this$0.isChannelNavigationKey(keyEventExtra.getKeyCode())) {
                return false;
            }
            if (keyEventExtra.getAction() != 0 || keyEventExtra.getRepeatCount() != 0) {
                return true;
            }
            this.this$0.dispatchChannelNavigationForKey(keyEventExtra.getKeyCode());
            return true;
        }
    };

    private static /* synthetic */ void getMediaSessionCallback$annotations() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isChannelNavigationKey(int i) {
        return i == 87 || i == 272 || i == 88 || i == 273;
    }

    /* JADX INFO: compiled from: PlayerService.kt */
    @Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\fJ<\u0010\u001e\u001a\u00020\u001c2\b\u0010\u001f\u001a\u0004\u0018\u00010 2\u0006\u0010!\u001a\u00020\u00052\n\b\u0002\u0010\"\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010#\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010$\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u000f\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006%"}, d2 = {"Lcom/gunes/tv/PlayerService$Companion;", "", "<init>", "()V", "CHANNEL_ID", "", "NOTIFICATION_ID", "", "LOG_TAG", "isServiceRunning", "", "player", "Landroidx/media3/common/Player;", "serviceRef", "Ljava/lang/ref/WeakReference;", "Lcom/gunes/tv/PlayerService;", "currentChannelName", "currentPlayUrl", "currentLogoUrl", "ACTION_PLAY", "ACTION_PAUSE", "ACTION_STOP", "ACTION_NEXT", "ACTION_PREV", "ACTION_UPDATE_CHANNEL_INFO", "BROADCAST_NEXT", "BROADCAST_PREV", "setPlayer", "", "p", "controlPlayer", "context", "Landroid/content/Context;", "action", "channelName", "playUrl", "logoUrl", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final void setPlayer(Player p) {
            PlayerService playerService;
            PlayerService.player = p;
            WeakReference weakReference = PlayerService.serviceRef;
            if (weakReference == null || (playerService = (PlayerService) weakReference.get()) == null) {
                return;
            }
            playerService.attachPlayerToService(p);
        }

        public static /* synthetic */ void controlPlayer$default(Companion companion, Context context, String str, String str2, String str3, String str4, int i, Object obj) {
            if ((i & 4) != 0) {
                str2 = null;
            }
            if ((i & 8) != 0) {
                str3 = null;
            }
            if ((i & 16) != 0) {
                str4 = null;
            }
            companion.controlPlayer(context, str, str2, str3, str4);
        }

        public final void controlPlayer(Context context, String action, String channelName, String playUrl, String logoUrl) {
            ComponentName componentNameStartService;
            Intrinsics.checkNotNullParameter(action, "action");
            if (context == null) {
                return;
            }
            if (Intrinsics.areEqual(action, PlayerService.ACTION_STOP) && !PlayerService.isServiceRunning) {
                Player player = PlayerService.player;
                if (player != null) {
                    player.stop();
                }
                PlayerService.player = null;
                return;
            }
            Intent intent = new Intent(context, (Class<?>) PlayerService.class);
            intent.setAction(action);
            if (channelName != null) {
                intent.putExtra("CHANNEL_NAME", channelName);
            }
            if (playUrl != null) {
                intent.putExtra("PLAY_URL", playUrl);
            }
            if (logoUrl != null) {
                intent.putExtra("LOGO_URL", logoUrl);
            }
            try {
                if (Build.VERSION.SDK_INT >= 26 && !PlayerService.isServiceRunning && !Intrinsics.areEqual(action, PlayerService.ACTION_STOP)) {
                    componentNameStartService = context.startForegroundService(intent);
                } else {
                    componentNameStartService = context.startService(intent);
                }
                ComponentName componentName = componentNameStartService;
            } catch (Exception e) {
                Log.w(PlayerService.LOG_TAG, "PlayerService baslatilamadi: " + e.getMessage(), e);
            }
        }
    }

    @Override // androidx.media3.session.MediaSessionService, androidx.lifecycle.LifecycleService, android.app.Service
    public void onCreate() {
        super.onCreate();
        isServiceRunning = true;
        serviceRef = new WeakReference<>(this);
        Object systemService = getSystemService(NotificationManager.class);
        Intrinsics.checkNotNullExpressionValue(systemService, "getSystemService(...)");
        this.notificationManager = (NotificationManager) systemService;
        createNotificationChannel();
        String str = currentChannelName;
        if (str == null) {
            str = "Gunes TV";
        }
        startForegroundCompat(createBootstrapNotification(str));
        attachPlayerToService(player);
        Object systemService2 = getSystemService("power");
        Intrinsics.checkNotNull(systemService2, "null cannot be cast to non-null type android.os.PowerManager");
        PowerManager.WakeLock wakeLockNewWakeLock = ((PowerManager) systemService2).newWakeLock(1, "PlayerService::WakeLock");
        Intrinsics.checkNotNullExpressionValue(wakeLockNewWakeLock, "newWakeLock(...)");
        this.wakeLock = wakeLockNewWakeLock;
        if (wakeLockNewWakeLock == null) {
            Intrinsics.throwUninitializedPropertyAccessException("wakeLock");
            wakeLockNewWakeLock = null;
        }
        wakeLockNewWakeLock.acquire();
    }

    @Override // androidx.media3.session.MediaSessionService
    public MediaSession onGetSession(MediaSession.ControllerInfo controllerInfo) {
        Intrinsics.checkNotNullParameter(controllerInfo, "controllerInfo");
        Player player2 = player;
        if (this.mediaSession == null && player2 != null) {
            attachPlayerToService(player2);
        }
        return this.mediaSession;
    }

    @Override // androidx.media3.session.MediaSessionService
    public void onUpdateNotification(MediaSession session, boolean startInForegroundRequired) {
        Intrinsics.checkNotNullParameter(session, "session");
        updateNotificationState(startInForegroundRequired);
    }

    private final void createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= 26) {
            GunesTvApp$$ExternalSyntheticApiModelOutline0.m10843m();
            NotificationChannel notificationChannelM = GunesTvApp$$ExternalSyntheticApiModelOutline0.m(CHANNEL_ID, "Oynatma Kontrolleri", 2);
            notificationChannelM.setDescription("Medya oynatma bildirimleri");
            NotificationManager notificationManager = null;
            notificationChannelM.setSound(null, null);
            notificationChannelM.enableVibration(false);
            notificationChannelM.setLockscreenVisibility(1);
            NotificationManager notificationManager2 = this.notificationManager;
            if (notificationManager2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("notificationManager");
            } else {
                notificationManager = notificationManager2;
            }
            notificationManager.createNotificationChannel(notificationChannelM);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void attachPlayerToService(Player newPlayer) {
        Player player2 = this.attachedPlayer;
        if (player2 != null) {
            player2.removeListener(this.playerListener);
        }
        this.attachedPlayer = newPlayer;
        if (newPlayer == null) {
            releaseMediaSession();
            updateNotificationState$default(this, false, 1, null);
            return;
        }
        ensureMediaSession(newPlayer);
        Player player3 = this.attachedPlayer;
        if (player3 != null) {
            player3.addListener(this.playerListener);
        }
        updateNotificationState$default(this, false, 1, null);
    }

    private final void ensureMediaSession(Player activePlayer) {
        PlayerService playerService = this;
        PendingIntent activity = PendingIntent.getActivity(playerService, 0, new Intent(playerService, (Class<?>) MainActivity.class), 201326592);
        ChannelNavigationPlayer channelNavigationPlayer = this.sessionPlayer;
        if (channelNavigationPlayer != null) {
            channelNavigationPlayer.replacePlayer(activePlayer);
        } else {
            channelNavigationPlayer = new ChannelNavigationPlayer(this, activePlayer);
            this.sessionPlayer = channelNavigationPlayer;
        }
        MediaSession mediaSession = this.mediaSession;
        if (mediaSession == null) {
            MediaSession mediaSessionBuild = new MediaSession.Builder(playerService, channelNavigationPlayer).setSessionActivity(activity).setCallback((MediaSession.Callback) this.mediaSessionCallback).build();
            addSession(mediaSessionBuild);
            this.mediaSession = mediaSessionBuild;
        } else {
            mediaSession.setPlayer(channelNavigationPlayer);
            mediaSession.setSessionActivity(activity);
        }
    }

    private final void releaseMediaSession() {
        MediaSession mediaSession = this.mediaSession;
        if (mediaSession == null) {
            return;
        }
        removeSession(mediaSession);
        mediaSession.release();
        this.mediaSession = null;
    }

    /* JADX INFO: compiled from: PlayerService.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\b\u0083\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u0003J\b\u0010\t\u001a\u00020\nH\u0014J$\u0010\u000b\u001a\u0006\u0012\u0002\b\u00030\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000eH\u0014¨\u0006\u0012"}, d2 = {"Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;", "Landroidx/media3/common/ForwardingSimpleBasePlayer;", "initialPlayer", "Landroidx/media3/common/Player;", "<init>", "(Lcom/gunes/tv/PlayerService;Landroidx/media3/common/Player;)V", "replacePlayer", "", "newPlayer", "getState", "Landroidx/media3/common/SimpleBasePlayer$State;", "handleSeek", "Lcom/google/common/util/concurrent/ListenableFuture;", "mediaItemIndex", "", "positionMs", "", "seekCommand", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private final class ChannelNavigationPlayer extends ForwardingSimpleBasePlayer {
        final /* synthetic */ PlayerService this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ChannelNavigationPlayer(PlayerService playerService, Player initialPlayer) {
            super(initialPlayer);
            Intrinsics.checkNotNullParameter(initialPlayer, "initialPlayer");
            this.this$0 = playerService;
        }

        public final void replacePlayer(Player newPlayer) {
            Intrinsics.checkNotNullParameter(newPlayer, "newPlayer");
            setPlayer(newPlayer);
            invalidateState();
        }

        @Override // androidx.media3.common.ForwardingSimpleBasePlayer, androidx.media3.common.SimpleBasePlayer
        protected SimpleBasePlayer.State getState() {
            SimpleBasePlayer.State state = super.getState();
            Intrinsics.checkNotNullExpressionValue(state, "getState(...)");
            SimpleBasePlayer.State.Builder builderBuildUpon = state.buildUpon();
            PlayerService playerService = this.this$0;
            Player.Commands availableCommands = state.availableCommands;
            Intrinsics.checkNotNullExpressionValue(availableCommands, "availableCommands");
            SimpleBasePlayer.State stateBuild = builderBuildUpon.setAvailableCommands(playerService.withChannelNavigationCommands(availableCommands)).build();
            Intrinsics.checkNotNullExpressionValue(stateBuild, "build(...)");
            return stateBuild;
        }

        @Override // androidx.media3.common.ForwardingSimpleBasePlayer, androidx.media3.common.SimpleBasePlayer
        protected ListenableFuture<?> handleSeek(int mediaItemIndex, long positionMs, int seekCommand) {
            switch (seekCommand) {
                case 6:
                case 7:
                    this.this$0.sendChannelNavigationBroadcast(PlayerService.ACTION_PREV);
                    ListenableFuture<Void> listenableFutureImmediateVoidFuture = Futures.immediateVoidFuture();
                    Intrinsics.checkNotNull(listenableFutureImmediateVoidFuture);
                    return listenableFutureImmediateVoidFuture;
                case 8:
                case 9:
                    this.this$0.sendChannelNavigationBroadcast(PlayerService.ACTION_NEXT);
                    ListenableFuture<Void> listenableFutureImmediateVoidFuture2 = Futures.immediateVoidFuture();
                    Intrinsics.checkNotNull(listenableFutureImmediateVoidFuture2);
                    return listenableFutureImmediateVoidFuture2;
                default:
                    ListenableFuture<?> listenableFutureHandleSeek = super.handleSeek(mediaItemIndex, positionMs, seekCommand);
                    Intrinsics.checkNotNullExpressionValue(listenableFutureHandleSeek, "handleSeek(...)");
                    return listenableFutureHandleSeek;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Player.Commands withChannelNavigationCommands(Player.Commands commands) {
        Player.Commands commandsBuild = new Player.Commands.Builder().addAll(commands).add(9).add(8).add(7).add(6).build();
        Intrinsics.checkNotNullExpressionValue(commandsBuild, "build(...)");
        return commandsBuild;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final KeyEvent getKeyEventExtra(Intent intent) {
        if (Build.VERSION.SDK_INT >= 33) {
            return (KeyEvent) intent.getParcelableExtra("android.intent.extra.KEY_EVENT", KeyEvent.class);
        }
        return (KeyEvent) intent.getParcelableExtra("android.intent.extra.KEY_EVENT");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void dispatchChannelNavigationForKey(int keyCode) {
        if (keyCode != 87) {
            if (keyCode != 88) {
                if (keyCode != 272) {
                    if (keyCode != 273) {
                        return;
                    }
                }
            }
            sendChannelNavigationBroadcast(ACTION_PREV);
            return;
        }
        sendChannelNavigationBroadcast(ACTION_NEXT);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void sendChannelNavigationBroadcast(String action) {
        String str;
        if (Intrinsics.areEqual(action, ACTION_NEXT)) {
            str = BROADCAST_NEXT;
        } else if (!Intrinsics.areEqual(action, ACTION_PREV)) {
            return;
        } else {
            str = BROADCAST_PREV;
        }
        sendBroadcast(new Intent(str).setPackage(getPackageName()));
    }

    private final Notification createNotification(String channelName, String contentText, Bitmap largeIcon) {
        PlayerService playerService = this;
        PendingIntent activity = PendingIntent.getActivity(playerService, 0, new Intent(playerService, (Class<?>) MainActivity.class), 201326592);
        PendingIntent service = PendingIntent.getService(playerService, 0, new Intent(playerService, (Class<?>) PlayerService.class).setAction(ACTION_PLAY), 67108864);
        PendingIntent service2 = PendingIntent.getService(playerService, 1, new Intent(playerService, (Class<?>) PlayerService.class).setAction(ACTION_PAUSE), 67108864);
        PendingIntent service3 = PendingIntent.getService(playerService, 2, new Intent(playerService, (Class<?>) PlayerService.class).setAction(ACTION_STOP), 67108864);
        PendingIntent service4 = PendingIntent.getService(playerService, 3, new Intent(playerService, (Class<?>) PlayerService.class).setAction(ACTION_NEXT), 67108864);
        PendingIntent service5 = PendingIntent.getService(playerService, 4, new Intent(playerService, (Class<?>) PlayerService.class).setAction(ACTION_PREV), 67108864);
        Player player2 = this.attachedPlayer;
        if (player2 == null) {
            player2 = player;
        }
        boolean z = player2 != null && player2.isPlaying();
        NotificationCompat.Builder color = new NotificationCompat.Builder(playerService, CHANNEL_ID).setSmallIcon(R.drawable.ic_notif_small).setContentTitle(channelName).setContentText(contentText).setSubText("Gunes TV").setContentIntent(activity).setVisibility(1).setOngoing(z).setOnlyAlertOnce(true).setColorized(true).setColor(AppColors.INSTANCE.surface(playerService));
        Intrinsics.checkNotNullExpressionValue(color, "setColor(...)");
        MediaSession mediaSession = this.mediaSession;
        if (mediaSession != null) {
            color.setStyle(new MediaStyleNotificationHelper.MediaStyle(mediaSession).setShowActionsInCompactView(0, 1, 2));
        }
        if (largeIcon != null) {
            color.setLargeIcon(largeIcon);
        }
        color.addAction(new NotificationCompat.Action(R.drawable.ic_notif_skip_prev, "Onceki", service5));
        if (z) {
            color.addAction(new NotificationCompat.Action(R.drawable.ic_notif_pause, "Duraklat", service2));
        } else {
            color.addAction(new NotificationCompat.Action(R.drawable.ic_notif_play, "Oynat", service));
        }
        color.addAction(new NotificationCompat.Action(R.drawable.ic_notif_skip_next, "Sonraki", service4));
        color.addAction(new NotificationCompat.Action(R.drawable.ic_notif_close, "Kapat", service3));
        Notification notificationBuild = color.build();
        Intrinsics.checkNotNullExpressionValue(notificationBuild, "build(...)");
        return notificationBuild;
    }

    private final Notification createBootstrapNotification(String channelName) {
        Notification notificationBuild = new NotificationCompat.Builder(this, CHANNEL_ID).setSmallIcon(R.drawable.ic_notif_small).setContentTitle(channelName).setContentText("Yukleniyor...").setSubText("Gunes TV").setVisibility(1).setOnlyAlertOnce(true).setOngoing(true).build();
        Intrinsics.checkNotNullExpressionValue(notificationBuild, "build(...)");
        return notificationBuild;
    }

    static /* synthetic */ void updateNotificationState$default(PlayerService playerService, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        playerService.updateNotificationState(z);
    }

    private final void updateNotificationState(boolean startInForegroundRequired) {
        String str;
        Player player2 = this.attachedPlayer;
        if (player2 == null) {
            player2 = player;
        }
        String str2 = currentChannelName;
        if (str2 == null) {
            str2 = "Gunes TV";
        }
        boolean z = false;
        if (player2 != null && player2.isPlaying()) {
            z = true;
        }
        int playbackState = player2 != null ? player2.getPlaybackState() : 1;
        if (playbackState == 1) {
            str = "Hazir";
        } else if (playbackState == 2) {
            str = "Yukleniyor...";
        } else if (playbackState == 4) {
            str = "Bitti";
        } else {
            str = z ? "Oynatiliyor" : "Duraklatildi";
        }
        try {
            Notification notificationCreateNotification = createNotification(str2, str, this.currentLargeIcon);
            if (!startInForegroundRequired && !z && playbackState != 2) {
                NotificationManager notificationManager = this.notificationManager;
                if (notificationManager == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("notificationManager");
                    notificationManager = null;
                }
                notificationManager.notify(1, notificationCreateNotification);
                return;
            }
            startForegroundCompat(notificationCreateNotification);
        } catch (Exception e) {
            Log.w(LOG_TAG, "Bildirim guncellenemedi: " + e.getMessage(), e);
        }
    }

    private final void loadLogo(String url) {
        Job job = this.logoLoadJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        String strSanitizeNotificationArtworkUrl = NotificationArtworkSanitizerKt.sanitizeNotificationArtworkUrl(url);
        String str = strSanitizeNotificationArtworkUrl;
        if (str != null && str.length() != 0) {
            this.logoLoadJob = BuildersKt__Builders_commonKt.launch$default(this.serviceScope, null, null, new AnonymousClass1(strSanitizeNotificationArtworkUrl, null), 3, null);
        } else {
            this.currentLargeIcon = null;
            updateNotificationState$default(this, false, 1, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerService$loadLogo$1, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerService.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerService$loadLogo$1", f = "PlayerService.kt", i = {}, l = {465}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $safeUrl;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$safeUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PlayerService.this.new AnonymousClass1(this.$safeUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            PlayerService playerService;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    PlayerService playerService2 = PlayerService.this;
                    this.L$0 = playerService2;
                    this.label = 1;
                    Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new C01591(PlayerService.this, this.$safeUrl, null), this);
                    if (objWithContext == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    playerService = playerService2;
                    obj = objWithContext;
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    playerService = (PlayerService) this.L$0;
                    ResultKt.throwOnFailure(obj);
                }
                playerService.currentLargeIcon = (Bitmap) obj;
                PlayerService.updateNotificationState$default(PlayerService.this, false, 1, null);
            } catch (CancellationException unused) {
            } catch (Throwable th) {
                Log.w(PlayerService.LOG_TAG, "Logo yuklenemedi: " + th.getMessage(), th);
                PlayerService.this.currentLargeIcon = null;
                PlayerService.updateNotificationState$default(PlayerService.this, false, 1, null);
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerService$loadLogo$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PlayerService.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Landroid/graphics/Bitmap;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerService$loadLogo$1$1", f = "PlayerService.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01591 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Bitmap>, Object> {
            final /* synthetic */ String $safeUrl;
            int label;
            final /* synthetic */ PlayerService this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01591(PlayerService playerService, String str, Continuation<? super C01591> continuation) {
                super(2, continuation);
                this.this$0 = playerService;
                this.$safeUrl = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01591(this.this$0, this.$safeUrl, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Bitmap> continuation) {
                return ((C01591) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    return this.this$0.loadNotificationBitmap(this.$safeUrl);
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:20:0x0043 A[Catch: all -> 0x0072, TryCatch #0 {all -> 0x0072, blocks: (B:3:0x0001, B:5:0x0010, B:8:0x0020, B:9:0x0024, B:11:0x0028, B:27:0x005a, B:30:0x0065, B:32:0x006d, B:14:0x0031, B:20:0x0043, B:17:0x003a, B:21:0x0048, B:24:0x0051), top: B:42:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:27:0x005a A[Catch: all -> 0x0072, TryCatch #0 {all -> 0x0072, blocks: (B:3:0x0001, B:5:0x0010, B:8:0x0020, B:9:0x0024, B:11:0x0028, B:27:0x005a, B:30:0x0065, B:32:0x006d, B:14:0x0031, B:20:0x0043, B:17:0x003a, B:21:0x0048, B:24:0x0051), top: B:42:0x0001 }] */
    /* JADX WARN: Failed to find 'out' block for switch in B:9:0x0024. Please report as an issue. */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final Bitmap loadNotificationBitmap(String url) {
        Object objM11376constructorimpl;
        String lowerCase;
        Bitmap bitmapLoadRemoteBitmap;
        Object obj = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            PlayerService playerService = this;
            Uri uri = Uri.parse(url);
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
                            bitmapLoadRemoteBitmap = null;
                        } else {
                            Intrinsics.checkNotNull(uri);
                            bitmapLoadRemoteBitmap = loadLocalBitmap(uri);
                        }
                        break;
                    case 3143036:
                        if (!lowerCase.equals("file")) {
                            bitmapLoadRemoteBitmap = null;
                        } else {
                            Intrinsics.checkNotNull(uri);
                            bitmapLoadRemoteBitmap = loadLocalBitmap(uri);
                        }
                        break;
                    case 3213448:
                        if (!lowerCase.equals(ProxyConfig.MATCH_HTTP)) {
                            bitmapLoadRemoteBitmap = null;
                        } else {
                            bitmapLoadRemoteBitmap = loadRemoteBitmap(url);
                        }
                        break;
                    case 99617003:
                        if (!lowerCase.equals(ProxyConfig.MATCH_HTTPS)) {
                            bitmapLoadRemoteBitmap = null;
                        } else {
                            bitmapLoadRemoteBitmap = loadRemoteBitmap(url);
                        }
                        break;
                    case 951530617:
                        if (!lowerCase.equals(FirebaseAnalytics.Param.CONTENT)) {
                            bitmapLoadRemoteBitmap = null;
                        } else {
                            Intrinsics.checkNotNull(uri);
                            bitmapLoadRemoteBitmap = loadLocalBitmap(uri);
                        }
                        break;
                    default:
                        bitmapLoadRemoteBitmap = null;
                        break;
                }
            } else {
                bitmapLoadRemoteBitmap = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(bitmapLoadRemoteBitmap != null ? scaleDownForNotification$default(this, bitmapLoadRemoteBitmap, 0, 1, null) : null);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl == null) {
            obj = objM11376constructorimpl;
        } else {
            Log.w(LOG_TAG, "Logo decode edilemedi: " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
        }
        return (Bitmap) obj;
    }

    static /* synthetic */ Bitmap decodeSampledBitmap$default(PlayerService playerService, byte[] bArr, int i, int i2, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i = 512;
        }
        if ((i3 & 4) != 0) {
            i2 = 512;
        }
        return playerService.decodeSampledBitmap(bArr, i, i2);
    }

    private final Bitmap decodeSampledBitmap(byte[] bytes, int reqWidth, int reqHeight) {
        if (bytes.length == 0) {
            return null;
        }
        try {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(bytes, 0, bytes.length, options);
            options.inSampleSize = calculateInSampleSize(options, reqWidth, reqHeight);
            options.inJustDecodeBounds = false;
            options.inPreferredConfig = Bitmap.Config.RGB_565;
            return BitmapFactory.decodeByteArray(bytes, 0, bytes.length, options);
        } catch (Throwable unused) {
            return null;
        }
    }

    private final int calculateInSampleSize(BitmapFactory.Options options, int reqWidth, int reqHeight) {
        int i = options.outHeight;
        int i2 = options.outWidth;
        int i3 = 1;
        if (i <= reqHeight && i2 <= reqWidth) {
            return 1;
        }
        int i4 = i / 2;
        int i5 = i2 / 2;
        while (i4 / i3 >= reqHeight && i5 / i3 >= reqWidth) {
            i3 *= 2;
        }
        return i3;
    }

    private final Bitmap loadRemoteBitmap(String url) throws IOException {
        URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
        HttpURLConnection httpURLConnection = uRLConnectionOpenConnection instanceof HttpURLConnection ? (HttpURLConnection) uRLConnectionOpenConnection : null;
        if (httpURLConnection == null) {
            return null;
        }
        try {
            httpURLConnection.setConnectTimeout(5000);
            httpURLConnection.setReadTimeout(5000);
            httpURLConnection.setInstanceFollowRedirects(true);
            httpURLConnection.setDoInput(true);
            httpURLConnection.connect();
            InputStream inputStream = httpURLConnection.getInputStream();
            try {
                InputStream inputStream2 = inputStream;
                Intrinsics.checkNotNull(inputStream2);
                byte[] bytes = ByteStreamsKt.readBytes(inputStream2);
                CloseableKt.closeFinally(inputStream, null);
                Bitmap bitmapDecodeSampledBitmap = decodeSampledBitmap(bytes, 512, 512);
                Bitmap bitmapScaleDownForNotification = bitmapDecodeSampledBitmap != null ? scaleDownForNotification(bitmapDecodeSampledBitmap, 512) : null;
                httpURLConnection.disconnect();
                return bitmapScaleDownForNotification;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(inputStream, th);
                    throw th2;
                }
            }
        } catch (Throwable unused) {
            httpURLConnection.disconnect();
            return null;
        }
    }

    private final Bitmap loadLocalBitmap(Uri uri) {
        Object objM11376constructorimpl;
        Bitmap bitmapScaleDownForNotification;
        try {
            Result.Companion companion = Result.INSTANCE;
            PlayerService playerService = this;
            InputStream inputStreamOpenInputStream = getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream != null) {
                InputStream inputStream = inputStreamOpenInputStream;
                try {
                    Bitmap bitmapDecodeSampledBitmap = decodeSampledBitmap(ByteStreamsKt.readBytes(inputStream), 512, 512);
                    bitmapScaleDownForNotification = bitmapDecodeSampledBitmap != null ? scaleDownForNotification(bitmapDecodeSampledBitmap, 512) : null;
                    CloseableKt.closeFinally(inputStream, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(inputStream, th);
                        throw th2;
                    }
                }
            } else {
                bitmapScaleDownForNotification = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(bitmapScaleDownForNotification);
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        return (Bitmap) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    static /* synthetic */ Bitmap scaleDownForNotification$default(PlayerService playerService, Bitmap bitmap, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 512;
        }
        return playerService.scaleDownForNotification(bitmap, i);
    }

    private final Bitmap scaleDownForNotification(Bitmap bitmap, int i) {
        if (bitmap.getWidth() <= 0 || bitmap.getHeight() <= 0) {
            return bitmap;
        }
        if (bitmap.getWidth() <= i && bitmap.getHeight() <= i) {
            return bitmap;
        }
        float f = i;
        float fMin = Math.min(f / bitmap.getWidth(), f / bitmap.getHeight());
        Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmap, RangesKt.coerceAtLeast(MathKt.roundToInt(bitmap.getWidth() * fMin), 1), RangesKt.coerceAtLeast(MathKt.roundToInt(bitmap.getHeight() * fMin), 1), true);
        Intrinsics.checkNotNullExpressionValue(bitmapCreateScaledBitmap, "createScaledBitmap(...)");
        return bitmapCreateScaledBitmap;
    }

    @Override // androidx.media3.session.MediaSessionService, androidx.lifecycle.LifecycleService, android.app.Service
    public int onStartCommand(Intent intent, int flags, int startId) {
        Player player2;
        Player player3;
        if (Intrinsics.areEqual(intent != null ? intent.getAction() : null, ACTION_STOP)) {
            Player player4 = player;
            if (player4 != null) {
                player4.stop();
            }
            stopForeground(1);
            stopSelf();
            return 2;
        }
        attachPlayerToService(player);
        String stringExtra = intent != null ? intent.getStringExtra("CHANNEL_NAME") : null;
        String stringExtra2 = intent != null ? intent.getStringExtra("PLAY_URL") : null;
        String strSanitizeNotificationArtworkUrl = NotificationArtworkSanitizerKt.sanitizeNotificationArtworkUrl(intent != null ? intent.getStringExtra("LOGO_URL") : null);
        if (stringExtra != null) {
            currentChannelName = stringExtra;
        }
        if (stringExtra2 != null) {
            currentPlayUrl = stringExtra2;
        }
        if (!Intrinsics.areEqual(strSanitizeNotificationArtworkUrl, currentLogoUrl)) {
            currentLogoUrl = strSanitizeNotificationArtworkUrl;
            loadLogo(strSanitizeNotificationArtworkUrl);
        }
        String action = intent != null ? intent.getAction() : null;
        if (action != null) {
            switch (action.hashCode()) {
                case -1537911348:
                    if (action.equals(ACTION_PAUSE) && (player2 = player) != null) {
                        player2.pause();
                    }
                    break;
                case -1435139011:
                    if (action.equals(ACTION_NEXT)) {
                        sendChannelNavigationBroadcast(ACTION_NEXT);
                    }
                    break;
                case -1435073410:
                    if (action.equals(ACTION_PLAY) && (player3 = player) != null) {
                        player3.play();
                    }
                    break;
                case -1435067523:
                    if (action.equals(ACTION_PREV)) {
                        sendChannelNavigationBroadcast(ACTION_PREV);
                    }
                    break;
                case -531288138:
                    action.equals(ACTION_UPDATE_CHANNEL_INFO);
                    break;
            }
        }
        String str = currentChannelName;
        if (str == null) {
            str = "Gunes TV";
        }
        Player player5 = player;
        startForegroundCompat(createNotification(str, (player5 == null || !player5.isPlaying()) ? "Yukleniyor..." : "Oynatiliyor", this.currentLargeIcon));
        updateNotificationState$default(this, false, 1, null);
        return 1;
    }

    private final void startForegroundCompat(Notification notification) {
        if (Build.VERSION.SDK_INT >= 34) {
            startForeground(1, notification, 2);
        } else {
            startForeground(1, notification);
        }
    }

    @Override // androidx.media3.session.MediaSessionService, androidx.lifecycle.LifecycleService, android.app.Service
    public void onDestroy() {
        super.onDestroy();
        isServiceRunning = false;
        NotificationManager notificationManager = null;
        serviceRef = null;
        Job job = this.logoLoadJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        CoroutineScopeKt.cancel$default(this.serviceScope, null, 1, null);
        Player player2 = this.attachedPlayer;
        if (player2 != null) {
            player2.removeListener(this.playerListener);
        }
        this.attachedPlayer = null;
        releaseMediaSession();
        this.sessionPlayer = null;
        player = null;
        PowerManager.WakeLock wakeLock = this.wakeLock;
        if (wakeLock != null) {
            if (wakeLock == null) {
                Intrinsics.throwUninitializedPropertyAccessException("wakeLock");
                wakeLock = null;
            }
            if (wakeLock.isHeld()) {
                PowerManager.WakeLock wakeLock2 = this.wakeLock;
                if (wakeLock2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("wakeLock");
                    wakeLock2 = null;
                }
                wakeLock2.release();
            }
        }
        NotificationManager notificationManager2 = this.notificationManager;
        if (notificationManager2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("notificationManager");
        } else {
            notificationManager = notificationManager2;
        }
        notificationManager.cancel(1);
    }
}
