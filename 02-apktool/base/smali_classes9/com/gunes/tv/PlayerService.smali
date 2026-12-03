.class public final Lcom/gunes/tv/PlayerService;
.super Landroidx/media3/session/MediaSessionService;
.source "PlayerService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;,
        Lcom/gunes/tv/PlayerService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerService.kt\ncom/gunes/tv/PlayerService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,629:1\n1#2:630\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00a2\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0008\u0003\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0012\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000c*\u0002\u0016\u0019\u0008\u0007\u0018\u0000 V2\u00020\u0001:\u0002VWB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u001c\u001a\u00020\u001dH\u0016J\u0012\u0010\u001e\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001f\u001a\u00020 H\u0016J\u0018\u0010!\u001a\u00020\u001d2\u0006\u0010\"\u001a\u00020\u00052\u0006\u0010#\u001a\u00020$H\u0016J\u0008\u0010%\u001a\u00020\u001dH\u0002J\u0012\u0010&\u001a\u00020\u001d2\u0008\u0010\'\u001a\u0004\u0018\u00010\u0007H\u0002J\u0010\u0010(\u001a\u00020\u001d2\u0006\u0010)\u001a\u00020\u0007H\u0002J\u0008\u0010*\u001a\u00020\u001dH\u0002J\u000c\u0010+\u001a\u00020,*\u00020,H\u0002J\u000e\u0010-\u001a\u0004\u0018\u00010.*\u00020/H\u0002J\u000c\u00100\u001a\u00020$*\u000201H\u0002J\u0010\u00102\u001a\u00020\u001d2\u0006\u00103\u001a\u000201H\u0002J\u0010\u00104\u001a\u00020\u001d2\u0006\u00105\u001a\u000206H\u0002J\"\u00107\u001a\u0002082\u0006\u00109\u001a\u0002062\u0006\u0010:\u001a\u0002062\u0008\u0010;\u001a\u0004\u0018\u00010\u0010H\u0003J\u0010\u0010<\u001a\u0002082\u0006\u00109\u001a\u000206H\u0002J\u0012\u0010=\u001a\u00020\u001d2\u0008\u0008\u0002\u0010#\u001a\u00020$H\u0002J\u0012\u0010>\u001a\u00020\u001d2\u0008\u0010?\u001a\u0004\u0018\u000106H\u0002J\u0012\u0010@\u001a\u0004\u0018\u00010\u00102\u0006\u0010?\u001a\u000206H\u0002J&\u0010A\u001a\u0004\u0018\u00010\u00102\u0006\u0010B\u001a\u00020C2\u0008\u0008\u0002\u0010D\u001a\u0002012\u0008\u0008\u0002\u0010E\u001a\u000201H\u0002J \u0010F\u001a\u0002012\u0006\u0010G\u001a\u00020H2\u0006\u0010D\u001a\u0002012\u0006\u0010E\u001a\u000201H\u0002J\u0012\u0010I\u001a\u0004\u0018\u00010\u00102\u0006\u0010?\u001a\u000206H\u0002J\u0012\u0010J\u001a\u0004\u0018\u00010\u00102\u0006\u0010K\u001a\u00020LH\u0002J\u0016\u0010M\u001a\u00020\u0010*\u00020\u00102\u0008\u0008\u0002\u0010N\u001a\u000201H\u0002J\"\u0010O\u001a\u0002012\u0008\u0010P\u001a\u0004\u0018\u00010/2\u0006\u0010Q\u001a\u0002012\u0006\u0010R\u001a\u000201H\u0016J\u0010\u0010S\u001a\u00020\u001d2\u0006\u0010T\u001a\u000208H\u0002J\u0008\u0010U\u001a\u00020\u001dH\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u0008\u0018\u00010\tR\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\n\u001a\u00060\u000bR\u00020\u000cX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0017R\u0018\u0010\u0018\u001a\u00020\u00198\u0002X\u0083\u0004\u00a2\u0006\n\n\u0002\u0010\u001b\u0012\u0004\u0008\u001a\u0010\u0003\u00a8\u0006X"
    }
    d2 = {
        "Lcom/gunes/tv/PlayerService;",
        "Landroidx/media3/session/MediaSessionService;",
        "<init>",
        "()V",
        "mediaSession",
        "Landroidx/media3/session/MediaSession;",
        "attachedPlayer",
        "Landroidx/media3/common/Player;",
        "sessionPlayer",
        "Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;",
        "wakeLock",
        "Landroid/os/PowerManager$WakeLock;",
        "Landroid/os/PowerManager;",
        "notificationManager",
        "Landroid/app/NotificationManager;",
        "currentLargeIcon",
        "Landroid/graphics/Bitmap;",
        "serviceScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "logoLoadJob",
        "Lkotlinx/coroutines/Job;",
        "playerListener",
        "com/gunes/tv/PlayerService$playerListener$1",
        "Lcom/gunes/tv/PlayerService$playerListener$1;",
        "mediaSessionCallback",
        "com/gunes/tv/PlayerService$mediaSessionCallback$1",
        "getMediaSessionCallback$annotations",
        "Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;",
        "onCreate",
        "",
        "onGetSession",
        "controllerInfo",
        "Landroidx/media3/session/MediaSession$ControllerInfo;",
        "onUpdateNotification",
        "session",
        "startInForegroundRequired",
        "",
        "createNotificationChannel",
        "attachPlayerToService",
        "newPlayer",
        "ensureMediaSession",
        "activePlayer",
        "releaseMediaSession",
        "withChannelNavigationCommands",
        "Landroidx/media3/common/Player$Commands;",
        "getKeyEventExtra",
        "Landroid/view/KeyEvent;",
        "Landroid/content/Intent;",
        "isChannelNavigationKey",
        "",
        "dispatchChannelNavigationForKey",
        "keyCode",
        "sendChannelNavigationBroadcast",
        "action",
        "",
        "createNotification",
        "Landroid/app/Notification;",
        "channelName",
        "contentText",
        "largeIcon",
        "createBootstrapNotification",
        "updateNotificationState",
        "loadLogo",
        "url",
        "loadNotificationBitmap",
        "decodeSampledBitmap",
        "bytes",
        "",
        "reqWidth",
        "reqHeight",
        "calculateInSampleSize",
        "options",
        "Landroid/graphics/BitmapFactory$Options;",
        "loadRemoteBitmap",
        "loadLocalBitmap",
        "uri",
        "Landroid/net/Uri;",
        "scaleDownForNotification",
        "maxSize",
        "onStartCommand",
        "intent",
        "flags",
        "startId",
        "startForegroundCompat",
        "notification",
        "onDestroy",
        "Companion",
        "ChannelNavigationPlayer",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final ACTION_NEXT:Ljava/lang/String; = "com.gunes.tv.ACTION_NEXT"

.field public static final ACTION_PAUSE:Ljava/lang/String; = "com.gunes.tv.ACTION_PAUSE"

.field public static final ACTION_PLAY:Ljava/lang/String; = "com.gunes.tv.ACTION_PLAY"

.field public static final ACTION_PREV:Ljava/lang/String; = "com.gunes.tv.ACTION_PREV"

.field public static final ACTION_STOP:Ljava/lang/String; = "com.gunes.tv.ACTION_STOP"

.field public static final ACTION_UPDATE_CHANNEL_INFO:Ljava/lang/String; = "com.gunes.tv.ACTION_UPDATE_CHANNEL_INFO"

.field public static final BROADCAST_NEXT:Ljava/lang/String; = "com.gunes.tv.BROADCAST_NEXT"

.field public static final BROADCAST_PREV:Ljava/lang/String; = "com.gunes.tv.BROADCAST_PREV"

.field private static final CHANNEL_ID:Ljava/lang/String; = "playback_channel"

.field public static final Companion:Lcom/gunes/tv/PlayerService$Companion;

.field private static final LOG_TAG:Ljava/lang/String; = "PlayerService"

.field private static final NOTIFICATION_ID:I = 0x1

.field private static currentChannelName:Ljava/lang/String;

.field private static currentLogoUrl:Ljava/lang/String;

.field private static currentPlayUrl:Ljava/lang/String;

.field private static volatile isServiceRunning:Z

.field private static volatile player:Landroidx/media3/common/Player;

.field private static volatile serviceRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/gunes/tv/PlayerService;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private attachedPlayer:Landroidx/media3/common/Player;

.field private currentLargeIcon:Landroid/graphics/Bitmap;

.field private logoLoadJob:Lkotlinx/coroutines/Job;

.field private mediaSession:Landroidx/media3/session/MediaSession;

.field private final mediaSessionCallback:Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;

.field private notificationManager:Landroid/app/NotificationManager;

.field private final playerListener:Lcom/gunes/tv/PlayerService$playerListener$1;

.field private final serviceScope:Lkotlinx/coroutines/CoroutineScope;

.field private sessionPlayer:Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/PlayerService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/PlayerService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/PlayerService;->Companion:Lcom/gunes/tv/PlayerService$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/PlayerService;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Landroidx/media3/session/MediaSessionService;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 122
    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    invoke-virtual {v1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/PlayerService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    .line 125
    new-instance v0, Lcom/gunes/tv/PlayerService$playerListener$1;

    invoke-direct {v0, p0}, Lcom/gunes/tv/PlayerService$playerListener$1;-><init>(Lcom/gunes/tv/PlayerService;)V

    iput-object v0, p0, Lcom/gunes/tv/PlayerService;->playerListener:Lcom/gunes/tv/PlayerService$playerListener$1;

    .line 140
    new-instance v0, Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;

    invoke-direct {v0, p0}, Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;-><init>(Lcom/gunes/tv/PlayerService;)V

    iput-object v0, p0, Lcom/gunes/tv/PlayerService;->mediaSessionCallback:Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;

    return-void
.end method

.method public static final synthetic access$attachPlayerToService(Lcom/gunes/tv/PlayerService;Landroidx/media3/common/Player;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->attachPlayerToService(Landroidx/media3/common/Player;)V

    return-void
.end method

.method public static final synthetic access$dispatchChannelNavigationForKey(Lcom/gunes/tv/PlayerService;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->dispatchChannelNavigationForKey(I)V

    return-void
.end method

.method public static final synthetic access$getKeyEventExtra(Lcom/gunes/tv/PlayerService;Landroid/content/Intent;)Landroid/view/KeyEvent;
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->getKeyEventExtra(Landroid/content/Intent;)Landroid/view/KeyEvent;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getPlayer$cp()Landroidx/media3/common/Player;
    .locals 1

    .line 42
    sget-object v0, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    return-object v0
.end method

.method public static final synthetic access$getServiceRef$cp()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 42
    sget-object v0, Lcom/gunes/tv/PlayerService;->serviceRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public static final synthetic access$isChannelNavigationKey(Lcom/gunes/tv/PlayerService;I)Z
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->isChannelNavigationKey(I)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isServiceRunning$cp()Z
    .locals 1

    .line 42
    sget-boolean v0, Lcom/gunes/tv/PlayerService;->isServiceRunning:Z

    return v0
.end method

.method public static final synthetic access$loadNotificationBitmap(Lcom/gunes/tv/PlayerService;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->loadNotificationBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$sendChannelNavigationBroadcast(Lcom/gunes/tv/PlayerService;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->sendChannelNavigationBroadcast(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$setCurrentLargeIcon$p(Lcom/gunes/tv/PlayerService;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/gunes/tv/PlayerService;->currentLargeIcon:Landroid/graphics/Bitmap;

    return-void
.end method

.method public static final synthetic access$setPlayer$cp(Landroidx/media3/common/Player;)V
    .locals 0

    .line 42
    sput-object p0, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    return-void
.end method

.method public static final synthetic access$withChannelNavigationCommands(Lcom/gunes/tv/PlayerService;Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->withChannelNavigationCommands(Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    move-result-object p0

    return-object p0
.end method

.method private final attachPlayerToService(Landroidx/media3/common/Player;)V
    .locals 4

    .line 201
    iget-object v0, p0, Lcom/gunes/tv/PlayerService;->attachedPlayer:Landroidx/media3/common/Player;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/gunes/tv/PlayerService;->playerListener:Lcom/gunes/tv/PlayerService$playerListener$1;

    check-cast v1, Landroidx/media3/common/Player$Listener;

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->removeListener(Landroidx/media3/common/Player$Listener;)V

    .line 202
    :cond_0
    iput-object p1, p0, Lcom/gunes/tv/PlayerService;->attachedPlayer:Landroidx/media3/common/Player;

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_1

    .line 205
    invoke-direct {p0}, Lcom/gunes/tv/PlayerService;->releaseMediaSession()V

    .line 206
    invoke-static {p0, v2, v1, v0}, Lcom/gunes/tv/PlayerService;->updateNotificationState$default(Lcom/gunes/tv/PlayerService;ZILjava/lang/Object;)V

    return-void

    .line 210
    :cond_1
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->ensureMediaSession(Landroidx/media3/common/Player;)V

    .line 211
    iget-object p1, p0, Lcom/gunes/tv/PlayerService;->attachedPlayer:Landroidx/media3/common/Player;

    if-eqz p1, :cond_2

    iget-object v3, p0, Lcom/gunes/tv/PlayerService;->playerListener:Lcom/gunes/tv/PlayerService$playerListener$1;

    check-cast v3, Landroidx/media3/common/Player$Listener;

    invoke-interface {p1, v3}, Landroidx/media3/common/Player;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 212
    :cond_2
    invoke-static {p0, v2, v1, v0}, Lcom/gunes/tv/PlayerService;->updateNotificationState$default(Lcom/gunes/tv/PlayerService;ZILjava/lang/Object;)V

    return-void
.end method

.method private final calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    .locals 3

    .line 509
    iget v0, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 510
    iget p1, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v1, 0x1

    if-gt v0, p3, :cond_1

    if-le p1, p2, :cond_0

    goto :goto_0

    :cond_0
    return v1

    .line 513
    :cond_1
    :goto_0
    div-int/lit8 v0, v0, 0x2

    .line 514
    div-int/lit8 p1, p1, 0x2

    .line 515
    :goto_1
    div-int v2, v0, v1

    if-lt v2, p3, :cond_2

    div-int v2, p1, v1

    if-lt v2, p2, :cond_2

    mul-int/lit8 v1, v1, 0x2

    goto :goto_1

    :cond_2
    return v1
.end method

.method private final createBootstrapNotification(Ljava/lang/String;)Landroid/app/Notification;
    .locals 3

    .line 412
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-string v2, "playback_channel"

    invoke-direct {v0, v1, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 413
    sget v1, Lcom/gunes/tv/R$drawable;->ic_notif_small:I

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 414
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 415
    const-string v0, "Yukleniyor..."

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 416
    const-string v0, "Gunes TV"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setSubText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    const/4 v0, 0x1

    .line 417
    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 418
    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 419
    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 420
    invoke-virtual {p1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    const-string v0, "build(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final createNotification(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/app/Notification;
    .locals 14

    move-object/from16 v0, p3

    .line 334
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    .line 336
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/gunes/tv/MainActivity;

    invoke-direct {v2, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v3, 0xc000000

    const/4 v4, 0x0

    .line 333
    invoke-static {v1, v4, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 343
    new-instance v3, Landroid/content/Intent;

    const-class v5, Lcom/gunes/tv/PlayerService;

    invoke-direct {v3, v1, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v6, "com.gunes.tv.ACTION_PLAY"

    invoke-virtual {v3, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const/high16 v6, 0x4000000

    .line 340
    invoke-static {v1, v4, v3, v6}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 349
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7, v1, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v8, "com.gunes.tv.ACTION_PAUSE"

    invoke-virtual {v7, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v7

    const/4 v8, 0x1

    .line 346
    invoke-static {v1, v8, v7, v6}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v7

    .line 355
    new-instance v9, Landroid/content/Intent;

    invoke-direct {v9, v1, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v10, "com.gunes.tv.ACTION_STOP"

    invoke-virtual {v9, v10}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v9

    const/4 v10, 0x2

    .line 352
    invoke-static {v1, v10, v9, v6}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v9

    .line 361
    new-instance v11, Landroid/content/Intent;

    invoke-direct {v11, v1, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v12, "com.gunes.tv.ACTION_NEXT"

    invoke-virtual {v11, v12}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v11

    const/4 v12, 0x3

    .line 358
    invoke-static {v1, v12, v11, v6}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v11

    .line 367
    new-instance v12, Landroid/content/Intent;

    invoke-direct {v12, v1, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "com.gunes.tv.ACTION_PREV"

    invoke-virtual {v12, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    const/4 v12, 0x4

    .line 364
    invoke-static {v1, v12, v5, v6}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 371
    iget-object v6, p0, Lcom/gunes/tv/PlayerService;->attachedPlayer:Landroidx/media3/common/Player;

    if-nez v6, :cond_0

    sget-object v6, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    :cond_0
    if-eqz v6, :cond_1

    .line 372
    invoke-interface {v6}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v6

    if-ne v6, v8, :cond_1

    move v6, v8

    goto :goto_0

    :cond_1
    move v6, v4

    .line 374
    :goto_0
    new-instance v12, Landroidx/core/app/NotificationCompat$Builder;

    const-string v13, "playback_channel"

    invoke-direct {v12, v1, v13}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 375
    sget v13, Lcom/gunes/tv/R$drawable;->ic_notif_small:I

    invoke-virtual {v12, v13}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v12

    .line 376
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v12, p1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 377
    move-object/from16 v12, p2

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {p1, v12}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 378
    const-string v12, "Gunes TV"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {p1, v12}, Landroidx/core/app/NotificationCompat$Builder;->setSubText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 379
    invoke-virtual {p1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 380
    invoke-virtual {p1, v8}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 381
    invoke-virtual {p1, v6}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 382
    invoke-virtual {p1, v8}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 383
    invoke-virtual {p1, v8}, Landroidx/core/app/NotificationCompat$Builder;->setColorized(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 384
    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroidx/core/app/NotificationCompat$Builder;->setColor(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    const-string/jumbo v1, "setColor(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 386
    iget-object v1, p0, Lcom/gunes/tv/PlayerService;->mediaSession:Landroidx/media3/session/MediaSession;

    if-eqz v1, :cond_2

    .line 388
    new-instance v2, Landroidx/media3/session/MediaStyleNotificationHelper$MediaStyle;

    invoke-direct {v2, v1}, Landroidx/media3/session/MediaStyleNotificationHelper$MediaStyle;-><init>(Landroidx/media3/session/MediaSession;)V

    .line 389
    filled-new-array {v4, v8, v10}, [I

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/media3/session/MediaStyleNotificationHelper$MediaStyle;->setShowActionsInCompactView([I)Landroidx/media3/session/MediaStyleNotificationHelper$MediaStyle;

    move-result-object v1

    check-cast v1, Landroidx/core/app/NotificationCompat$Style;

    .line 387
    invoke-virtual {p1, v1}, Landroidx/core/app/NotificationCompat$Builder;->setStyle(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;

    :cond_2
    if-eqz v0, :cond_3

    .line 394
    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;

    .line 397
    :cond_3
    new-instance v0, Landroidx/core/app/NotificationCompat$Action;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_notif_skip_prev:I

    const-string v2, "Onceki"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-direct {v0, v1, v2, v5}, Landroidx/core/app/NotificationCompat$Action;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$Builder;

    if-eqz v6, :cond_4

    .line 400
    new-instance v0, Landroidx/core/app/NotificationCompat$Action;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_notif_pause:I

    const-string v2, "Duraklat"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-direct {v0, v1, v2, v7}, Landroidx/core/app/NotificationCompat$Action;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$Builder;

    goto :goto_1

    .line 402
    :cond_4
    new-instance v0, Landroidx/core/app/NotificationCompat$Action;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_notif_play:I

    const-string v2, "Oynat"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-direct {v0, v1, v2, v3}, Landroidx/core/app/NotificationCompat$Action;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$Builder;

    .line 405
    :goto_1
    new-instance v0, Landroidx/core/app/NotificationCompat$Action;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_notif_skip_next:I

    const-string v2, "Sonraki"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-direct {v0, v1, v2, v11}, Landroidx/core/app/NotificationCompat$Action;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$Builder;

    .line 406
    new-instance v0, Landroidx/core/app/NotificationCompat$Action;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_notif_close:I

    const-string v2, "Kapat"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-direct {v0, v1, v2, v9}, Landroidx/core/app/NotificationCompat$Action;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$Builder;

    .line 408
    invoke-virtual {p1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    const-string v0, "build(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final createNotificationChannel()V
    .locals 3

    .line 185
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    .line 186
    invoke-static {}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m()V

    .line 188
    const-string v0, "Oynatma Kontrolleri"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x2

    .line 186
    const-string v2, "playback_channel"

    invoke-static {v2, v0, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Ljava/lang/CharSequence;I)Landroid/app/NotificationChannel;

    move-result-object v0

    .line 191
    const-string v1, "Medya oynatma bildirimleri"

    invoke-static {v0, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 192
    invoke-static {v0, v1, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    const/4 v2, 0x0

    .line 193
    invoke-static {v0, v2}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Z)V

    const/4 v2, 0x1

    .line 194
    invoke-static {v0, v2}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;I)V

    .line 196
    iget-object v2, p0, Lcom/gunes/tv/PlayerService;->notificationManager:Landroid/app/NotificationManager;

    if-nez v2, :cond_0

    const-string v2, "notificationManager"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-static {v1, v0}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Landroid/app/NotificationChannel;)V

    :cond_1
    return-void
.end method

.method private final decodeSampledBitmap([BII)Landroid/graphics/Bitmap;
    .locals 4

    .line 495
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 497
    :cond_0
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 498
    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 499
    invoke-direct {p0, v0, p2, p3}, Lcom/gunes/tv/PlayerService;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I

    move-result p2

    iput p2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 500
    iput-boolean v3, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 501
    sget-object p2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object p2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 502
    array-length p2, p1

    invoke-static {p1, v3, p2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    return-object v1
.end method

.method static synthetic decodeSampledBitmap$default(Lcom/gunes/tv/PlayerService;[BIIILjava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 1

    and-int/lit8 p5, p4, 0x2

    const/16 v0, 0x200

    if-eqz p5, :cond_0

    move p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move p3, v0

    .line 494
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/PlayerService;->decodeSampledBitmap([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private final dispatchChannelNavigationForKey(I)V
    .locals 1

    const/16 v0, 0x57

    if-eq p1, v0, :cond_1

    const/16 v0, 0x58

    if-eq p1, v0, :cond_0

    const/16 v0, 0x110

    if-eq p1, v0, :cond_1

    const/16 v0, 0x111

    if-eq p1, v0, :cond_0

    return-void

    .line 314
    :cond_0
    const-string p1, "com.gunes.tv.ACTION_PREV"

    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->sendChannelNavigationBroadcast(Ljava/lang/String;)V

    return-void

    .line 312
    :cond_1
    const-string p1, "com.gunes.tv.ACTION_NEXT"

    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->sendChannelNavigationBroadcast(Ljava/lang/String;)V

    return-void
.end method

.method private final ensureMediaSession(Landroidx/media3/common/Player;)V
    .locals 4

    .line 217
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    .line 219
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/gunes/tv/MainActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0xc000000

    const/4 v3, 0x0

    .line 216
    invoke-static {v0, v3, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 223
    iget-object v2, p0, Lcom/gunes/tv/PlayerService;->sessionPlayer:Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;

    if-eqz v2, :cond_0

    invoke-virtual {v2, p1}, Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;->replacePlayer(Landroidx/media3/common/Player;)V

    goto :goto_0

    .line 224
    :cond_0
    new-instance v2, Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;-><init>(Lcom/gunes/tv/PlayerService;Landroidx/media3/common/Player;)V

    iput-object v2, p0, Lcom/gunes/tv/PlayerService;->sessionPlayer:Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;

    .line 226
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerService;->mediaSession:Landroidx/media3/session/MediaSession;

    if-nez p1, :cond_1

    .line 228
    new-instance p1, Landroidx/media3/session/MediaSession$Builder;

    check-cast v2, Landroidx/media3/common/Player;

    invoke-direct {p1, v0, v2}, Landroidx/media3/session/MediaSession$Builder;-><init>(Landroid/content/Context;Landroidx/media3/common/Player;)V

    .line 229
    invoke-virtual {p1, v1}, Landroidx/media3/session/MediaSession$Builder;->setSessionActivity(Landroid/app/PendingIntent;)Landroidx/media3/session/MediaSession$Builder;

    move-result-object p1

    .line 230
    iget-object v0, p0, Lcom/gunes/tv/PlayerService;->mediaSessionCallback:Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;

    check-cast v0, Landroidx/media3/session/MediaSession$Callback;

    invoke-virtual {p1, v0}, Landroidx/media3/session/MediaSession$Builder;->setCallback(Landroidx/media3/session/MediaSession$Callback;)Landroidx/media3/session/MediaSession$Builder;

    move-result-object p1

    .line 231
    invoke-virtual {p1}, Landroidx/media3/session/MediaSession$Builder;->build()Landroidx/media3/session/MediaSession;

    move-result-object p1

    .line 232
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerService;->addSession(Landroidx/media3/session/MediaSession;)V

    .line 228
    iput-object p1, p0, Lcom/gunes/tv/PlayerService;->mediaSession:Landroidx/media3/session/MediaSession;

    return-void

    .line 234
    :cond_1
    check-cast v2, Landroidx/media3/common/Player;

    invoke-virtual {p1, v2}, Landroidx/media3/session/MediaSession;->setPlayer(Landroidx/media3/common/Player;)V

    .line 235
    invoke-virtual {p1, v1}, Landroidx/media3/session/MediaSession;->setSessionActivity(Landroid/app/PendingIntent;)V

    return-void
.end method

.method private final getKeyEventExtra(Landroid/content/Intent;)Landroid/view/KeyEvent;
    .locals 3

    .line 294
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const-string v2, "android.intent.extra.KEY_EVENT"

    if-lt v0, v1, :cond_0

    .line 295
    const-class v0, Landroid/view/KeyEvent;

    invoke-static {p1, v2, v0}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/KeyEvent;

    return-object p1

    .line 298
    :cond_0
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/view/KeyEvent;

    return-object p1
.end method

.method private static synthetic getMediaSessionCallback$annotations()V
    .locals 0

    return-void
.end method

.method private final isChannelNavigationKey(I)Z
    .locals 1

    const/16 v0, 0x57

    if-eq p1, v0, :cond_1

    const/16 v0, 0x110

    if-eq p1, v0, :cond_1

    const/16 v0, 0x58

    if-eq p1, v0, :cond_1

    const/16 v0, 0x111

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private final loadLocalBitmap(Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .locals 3

    const/4 v0, 0x0

    .line 540
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/PlayerService;

    .line 541
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_1

    check-cast p1, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v1, p1

    check-cast v1, Ljava/io/InputStream;

    .line 542
    invoke-static {v1}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v1

    const/16 v2, 0x200

    .line 543
    invoke-direct {p0, v1, v2, v2}, Lcom/gunes/tv/PlayerService;->decodeSampledBitmap([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v1, v2}, Lcom/gunes/tv/PlayerService;->scaleDownForNotification(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 541
    :goto_0
    :try_start_2
    invoke-static {p1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-static {p1, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    :cond_1
    move-object v1, v0

    .line 540
    :goto_1
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 545
    :goto_2
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_3

    :cond_2
    move-object v0, p1

    :goto_3
    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private final loadLogo(Ljava/lang/String;)V
    .locals 9

    .line 454
    iget-object v0, p0, Lcom/gunes/tv/PlayerService;->logoLoadJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 456
    :cond_0
    invoke-static {p1}, Lcom/gunes/tv/NotificationArtworkSanitizerKt;->sanitizeNotificationArtworkUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 457
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 463
    :cond_1
    iget-object v3, p0, Lcom/gunes/tv/PlayerService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/PlayerService$loadLogo$1;

    invoke-direct {v0, p0, p1, v2}, Lcom/gunes/tv/PlayerService$loadLogo$1;-><init>(Lcom/gunes/tv/PlayerService;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerService;->logoLoadJob:Lkotlinx/coroutines/Job;

    return-void

    .line 458
    :cond_2
    :goto_0
    iput-object v2, p0, Lcom/gunes/tv/PlayerService;->currentLargeIcon:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    .line 459
    invoke-static {p0, p1, v1, v2}, Lcom/gunes/tv/PlayerService;->updateNotificationState$default(Lcom/gunes/tv/PlayerService;ZILjava/lang/Object;)V

    return-void
.end method

.method private final loadNotificationBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    const/4 v0, 0x0

    .line 479
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/PlayerService;

    .line 480
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 481
    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string p1, "content"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    :sswitch_1
    const-string v1, "https"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :sswitch_2
    const-string v1, "http"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 482
    :cond_1
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->loadRemoteBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_2

    .line 481
    :sswitch_3
    const-string p1, "file"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    :sswitch_4
    const-string p1, "android.resource"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    .line 483
    :cond_2
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v1}, Lcom/gunes/tv/PlayerService;->loadLocalBitmap(Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_2

    :cond_3
    :goto_1
    move-object p1, v0

    :goto_2
    if-eqz p1, :cond_4

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 487
    invoke-static {p0, p1, v1, v2, v0}, Lcom/gunes/tv/PlayerService;->scaleDownForNotification$default(Lcom/gunes/tv/PlayerService;Landroid/graphics/Bitmap;IILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_3

    :cond_4
    move-object p1, v0

    .line 479
    :goto_3
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 488
    :goto_4
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_5

    move-object v0, p1

    goto :goto_5

    .line 489
    :cond_5
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Logo decode edilemedi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "PlayerService"

    invoke-static {v2, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 488
    :goto_5
    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x15fbb353 -> :sswitch_4
        0x2ff57c -> :sswitch_3
        0x310888 -> :sswitch_2
        0x5f008eb -> :sswitch_1
        0x38b73479 -> :sswitch_0
    .end sparse-switch
.end method

.method private final loadRemoteBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    .line 523
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    instance-of v0, p1, Ljava/net/HttpURLConnection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Ljava/net/HttpURLConnection;

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    if-nez p1, :cond_1

    return-object v1

    :cond_1
    const/16 v0, 0x1388

    .line 525
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 526
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x1

    .line 527
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 528
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 529
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->connect()V

    .line 530
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    check-cast v0, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v2, v0

    check-cast v2, Ljava/io/InputStream;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v2}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const/16 v0, 0x200

    .line 531
    invoke-direct {p0, v2, v0, v0}, Lcom/gunes/tv/PlayerService;->decodeSampledBitmap([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-direct {p0, v2, v0}, Lcom/gunes/tv/PlayerService;->scaleDownForNotification(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 535
    :cond_2
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v1

    :catchall_0
    move-exception v2

    .line 530
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-static {v0, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 535
    :catchall_2
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v1
.end method

.method private final releaseMediaSession()V
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/gunes/tv/PlayerService;->mediaSession:Landroidx/media3/session/MediaSession;

    if-nez v0, :cond_0

    return-void

    .line 241
    :cond_0
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerService;->removeSession(Landroidx/media3/session/MediaSession;)V

    .line 242
    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->release()V

    const/4 v0, 0x0

    .line 243
    iput-object v0, p0, Lcom/gunes/tv/PlayerService;->mediaSession:Landroidx/media3/session/MediaSession;

    return-void
.end method

.method private final scaleDownForNotification(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 3

    .line 549
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 550
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-gt v0, p2, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-gt v0, p2, :cond_1

    goto :goto_0

    :cond_1
    int-to-float p2, p2

    .line 552
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v0, p2, v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p2, v1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 553
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p2

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 554
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    invoke-static {v2}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p2

    invoke-static {p2, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p2

    .line 555
    invoke-static {p1, v0, p2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    const-string p2, "createScaledBitmap(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-object p1
.end method

.method static synthetic scaleDownForNotification$default(Lcom/gunes/tv/PlayerService;Landroid/graphics/Bitmap;IILjava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const/16 p2, 0x200

    .line 548
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/PlayerService;->scaleDownForNotification(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private final sendChannelNavigationBroadcast(Ljava/lang/String;)V
    .locals 1

    .line 320
    const-string v0, "com.gunes.tv.ACTION_NEXT"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "com.gunes.tv.BROADCAST_NEXT"

    goto :goto_0

    .line 321
    :cond_0
    const-string v0, "com.gunes.tv.ACTION_PREV"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "com.gunes.tv.BROADCAST_PREV"

    .line 324
    :goto_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerService;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerService;->sendBroadcast(Landroid/content/Intent;)V

    :cond_1
    return-void
.end method

.method private final startForegroundCompat(Landroid/app/Notification;)V
    .locals 3

    .line 600
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x2

    .line 601
    invoke-virtual {p0, v2, p1, v0}, Lcom/gunes/tv/PlayerService;->startForeground(ILandroid/app/Notification;I)V

    return-void

    .line 608
    :cond_0
    invoke-virtual {p0, v2, p1}, Lcom/gunes/tv/PlayerService;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method private final updateNotificationState(Z)V
    .locals 7

    .line 424
    iget-object v0, p0, Lcom/gunes/tv/PlayerService;->attachedPlayer:Landroidx/media3/common/Player;

    if-nez v0, :cond_0

    sget-object v0, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    .line 425
    :cond_0
    sget-object v1, Lcom/gunes/tv/PlayerService;->currentChannelName:Ljava/lang/String;

    if-nez v1, :cond_1

    const-string v1, "Gunes TV"

    :cond_1
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 426
    invoke-interface {v0}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v4

    if-ne v4, v3, :cond_2

    move v2, v3

    :cond_2
    if-eqz v0, :cond_3

    .line 427
    invoke-interface {v0}, Landroidx/media3/common/Player;->getPlaybackState()I

    move-result v0

    goto :goto_0

    :cond_3
    move v0, v3

    :goto_0
    const/4 v4, 0x2

    if-eq v0, v3, :cond_7

    if-eq v0, v4, :cond_6

    const/4 v5, 0x4

    if-eq v0, v5, :cond_5

    if-eqz v2, :cond_4

    .line 433
    const-string v5, "Oynatiliyor"

    goto :goto_1

    :cond_4
    const-string v5, "Duraklatildi"

    goto :goto_1

    .line 431
    :cond_5
    const-string v5, "Bitti"

    goto :goto_1

    .line 430
    :cond_6
    const-string v5, "Yukleniyor..."

    goto :goto_1

    .line 432
    :cond_7
    const-string v5, "Hazir"

    .line 437
    :goto_1
    :try_start_0
    iget-object v6, p0, Lcom/gunes/tv/PlayerService;->currentLargeIcon:Landroid/graphics/Bitmap;

    invoke-direct {p0, v1, v5, v6}, Lcom/gunes/tv/PlayerService;->createNotification(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/app/Notification;

    move-result-object v1

    if-nez p1, :cond_a

    if-nez v2, :cond_a

    if-ne v0, v4, :cond_8

    goto :goto_2

    .line 446
    :cond_8
    iget-object p1, p0, Lcom/gunes/tv/PlayerService;->notificationManager:Landroid/app/NotificationManager;

    if-nez p1, :cond_9

    const-string p1, "notificationManager"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_9
    invoke-virtual {p1, v3, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void

    .line 444
    :cond_a
    :goto_2
    invoke-direct {p0, v1}, Lcom/gunes/tv/PlayerService;->startForegroundCompat(Landroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 449
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bildirim guncellenemedi: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "PlayerService"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method static synthetic updateNotificationState$default(Lcom/gunes/tv/PlayerService;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 423
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->updateNotificationState(Z)V

    return-void
.end method

.method private final withChannelNavigationCommands(Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;
    .locals 1

    .line 284
    new-instance v0, Landroidx/media3/common/Player$Commands$Builder;

    invoke-direct {v0}, Landroidx/media3/common/Player$Commands$Builder;-><init>()V

    .line 285
    invoke-virtual {v0, p1}, Landroidx/media3/common/Player$Commands$Builder;->addAll(Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object p1

    const/16 v0, 0x9

    .line 286
    invoke-virtual {p1, v0}, Landroidx/media3/common/Player$Commands$Builder;->add(I)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object p1

    const/16 v0, 0x8

    .line 287
    invoke-virtual {p1, v0}, Landroidx/media3/common/Player$Commands$Builder;->add(I)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object p1

    const/4 v0, 0x7

    .line 288
    invoke-virtual {p1, v0}, Landroidx/media3/common/Player$Commands$Builder;->add(I)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object p1

    const/4 v0, 0x6

    .line 289
    invoke-virtual {p1, v0}, Landroidx/media3/common/Player$Commands$Builder;->add(I)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object p1

    .line 290
    invoke-virtual {p1}, Landroidx/media3/common/Player$Commands$Builder;->build()Landroidx/media3/common/Player$Commands;

    move-result-object p1

    const-string v0, "build(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public onCreate()V
    .locals 3

    .line 159
    invoke-super {p0}, Landroidx/media3/session/MediaSessionService;->onCreate()V

    const/4 v0, 0x1

    .line 160
    sput-boolean v0, Lcom/gunes/tv/PlayerService;->isServiceRunning:Z

    .line 161
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/gunes/tv/PlayerService;->serviceRef:Ljava/lang/ref/WeakReference;

    .line 162
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getSystemService(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/app/NotificationManager;

    iput-object v1, p0, Lcom/gunes/tv/PlayerService;->notificationManager:Landroid/app/NotificationManager;

    .line 163
    invoke-direct {p0}, Lcom/gunes/tv/PlayerService;->createNotificationChannel()V

    .line 164
    sget-object v1, Lcom/gunes/tv/PlayerService;->currentChannelName:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, "Gunes TV"

    :cond_0
    invoke-direct {p0, v1}, Lcom/gunes/tv/PlayerService;->createBootstrapNotification(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/gunes/tv/PlayerService;->startForegroundCompat(Landroid/app/Notification;)V

    .line 165
    sget-object v1, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    invoke-direct {p0, v1}, Lcom/gunes/tv/PlayerService;->attachPlayerToService(Landroidx/media3/common/Player;)V

    .line 167
    const-string v1, "power"

    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.os.PowerManager"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/os/PowerManager;

    .line 168
    const-string v2, "PlayerService::WakeLock"

    invoke-virtual {v1, v0, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    const-string v1, "newWakeLock(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/PlayerService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_1

    .line 169
    const-string/jumbo v0, "wakeLock"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    return-void
.end method

.method public onDestroy()V
    .locals 4

    .line 613
    invoke-super {p0}, Landroidx/media3/session/MediaSessionService;->onDestroy()V

    const/4 v0, 0x0

    .line 614
    sput-boolean v0, Lcom/gunes/tv/PlayerService;->isServiceRunning:Z

    const/4 v0, 0x0

    .line 615
    sput-object v0, Lcom/gunes/tv/PlayerService;->serviceRef:Ljava/lang/ref/WeakReference;

    .line 616
    iget-object v1, p0, Lcom/gunes/tv/PlayerService;->logoLoadJob:Lkotlinx/coroutines/Job;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-static {v1, v0, v2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 617
    :cond_0
    iget-object v1, p0, Lcom/gunes/tv/PlayerService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1, v0, v2, v0}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 618
    iget-object v1, p0, Lcom/gunes/tv/PlayerService;->attachedPlayer:Landroidx/media3/common/Player;

    if-eqz v1, :cond_1

    iget-object v3, p0, Lcom/gunes/tv/PlayerService;->playerListener:Lcom/gunes/tv/PlayerService$playerListener$1;

    check-cast v3, Landroidx/media3/common/Player$Listener;

    invoke-interface {v1, v3}, Landroidx/media3/common/Player;->removeListener(Landroidx/media3/common/Player$Listener;)V

    .line 619
    :cond_1
    iput-object v0, p0, Lcom/gunes/tv/PlayerService;->attachedPlayer:Landroidx/media3/common/Player;

    .line 620
    invoke-direct {p0}, Lcom/gunes/tv/PlayerService;->releaseMediaSession()V

    .line 621
    iput-object v0, p0, Lcom/gunes/tv/PlayerService;->sessionPlayer:Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;

    .line 622
    sput-object v0, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    .line 623
    iget-object v1, p0, Lcom/gunes/tv/PlayerService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v1, :cond_4

    const-string/jumbo v3, "wakeLock"

    if-nez v1, :cond_2

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v0

    :cond_2
    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 624
    iget-object v1, p0, Lcom/gunes/tv/PlayerService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v1, :cond_3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v0

    :cond_3
    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 626
    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/PlayerService;->notificationManager:Landroid/app/NotificationManager;

    if-nez v1, :cond_5

    const-string v1, "notificationManager"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    move-object v0, v1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method

.method public onGetSession(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/session/MediaSession;
    .locals 1

    const-string v0, "controllerInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    sget-object p1, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    .line 174
    iget-object v0, p0, Lcom/gunes/tv/PlayerService;->mediaSession:Landroidx/media3/session/MediaSession;

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 175
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->attachPlayerToService(Landroidx/media3/common/Player;)V

    .line 177
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerService;->mediaSession:Landroidx/media3/session/MediaSession;

    return-object p1
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 559
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    move-object p3, p2

    :goto_0
    const-string v0, "com.gunes.tv.ACTION_STOP"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    const/4 v0, 0x1

    if-eqz p3, :cond_2

    .line 560
    sget-object p1, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Landroidx/media3/common/Player;->stop()V

    .line 561
    :cond_1
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerService;->stopForeground(I)V

    .line 562
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerService;->stopSelf()V

    const/4 p1, 0x2

    return p1

    .line 566
    :cond_2
    sget-object p3, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    invoke-direct {p0, p3}, Lcom/gunes/tv/PlayerService;->attachPlayerToService(Landroidx/media3/common/Player;)V

    if-eqz p1, :cond_3

    .line 568
    const-string p3, "CHANNEL_NAME"

    invoke-virtual {p1, p3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    :cond_3
    move-object p3, p2

    :goto_1
    if-eqz p1, :cond_4

    .line 569
    const-string v1, "PLAY_URL"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    move-object v1, p2

    :goto_2
    if-eqz p1, :cond_5

    .line 570
    const-string v2, "LOGO_URL"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_5
    move-object v2, p2

    :goto_3
    invoke-static {v2}, Lcom/gunes/tv/NotificationArtworkSanitizerKt;->sanitizeNotificationArtworkUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz p3, :cond_6

    .line 572
    sput-object p3, Lcom/gunes/tv/PlayerService;->currentChannelName:Ljava/lang/String;

    :cond_6
    if-eqz v1, :cond_7

    .line 573
    sput-object v1, Lcom/gunes/tv/PlayerService;->currentPlayUrl:Ljava/lang/String;

    .line 575
    :cond_7
    sget-object p3, Lcom/gunes/tv/PlayerService;->currentLogoUrl:Ljava/lang/String;

    invoke-static {v2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_8

    .line 576
    sput-object v2, Lcom/gunes/tv/PlayerService;->currentLogoUrl:Ljava/lang/String;

    .line 577
    invoke-direct {p0, v2}, Lcom/gunes/tv/PlayerService;->loadLogo(Ljava/lang/String;)V

    :cond_8
    if-eqz p1, :cond_9

    .line 580
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_9
    move-object p1, p2

    :goto_4
    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p3

    sparse-switch p3, :sswitch_data_0

    goto :goto_5

    :sswitch_0
    const-string p3, "com.gunes.tv.ACTION_UPDATE_CHANNEL_INFO"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_5

    :sswitch_1
    const-string p3, "com.gunes.tv.ACTION_PREV"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_5

    .line 584
    :cond_a
    invoke-direct {p0, p3}, Lcom/gunes/tv/PlayerService;->sendChannelNavigationBroadcast(Ljava/lang/String;)V

    goto :goto_5

    .line 580
    :sswitch_2
    const-string p3, "com.gunes.tv.ACTION_PLAY"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_5

    .line 581
    :cond_b
    sget-object p1, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    if-eqz p1, :cond_e

    invoke-interface {p1}, Landroidx/media3/common/Player;->play()V

    goto :goto_5

    .line 580
    :sswitch_3
    const-string p3, "com.gunes.tv.ACTION_NEXT"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_5

    .line 583
    :cond_c
    invoke-direct {p0, p3}, Lcom/gunes/tv/PlayerService;->sendChannelNavigationBroadcast(Ljava/lang/String;)V

    goto :goto_5

    .line 580
    :sswitch_4
    const-string p3, "com.gunes.tv.ACTION_PAUSE"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_5

    .line 582
    :cond_d
    sget-object p1, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    if-eqz p1, :cond_e

    invoke-interface {p1}, Landroidx/media3/common/Player;->pause()V

    .line 589
    :cond_e
    :goto_5
    sget-object p1, Lcom/gunes/tv/PlayerService;->currentChannelName:Ljava/lang/String;

    if-nez p1, :cond_f

    const-string p1, "Gunes TV"

    .line 590
    :cond_f
    sget-object p3, Lcom/gunes/tv/PlayerService;->player:Landroidx/media3/common/Player;

    if-eqz p3, :cond_10

    invoke-interface {p3}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result p3

    if-ne p3, v0, :cond_10

    const-string p3, "Oynatiliyor"

    goto :goto_6

    :cond_10
    const-string p3, "Yukleniyor..."

    .line 591
    :goto_6
    iget-object v1, p0, Lcom/gunes/tv/PlayerService;->currentLargeIcon:Landroid/graphics/Bitmap;

    .line 588
    invoke-direct {p0, p1, p3, v1}, Lcom/gunes/tv/PlayerService;->createNotification(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/app/Notification;

    move-result-object p1

    .line 593
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerService;->startForegroundCompat(Landroid/app/Notification;)V

    const/4 p1, 0x0

    .line 594
    invoke-static {p0, p1, v0, p2}, Lcom/gunes/tv/PlayerService;->updateNotificationState$default(Lcom/gunes/tv/PlayerService;ZILjava/lang/Object;)V

    return v0

    :sswitch_data_0
    .sparse-switch
        -0x5baaaa34 -> :sswitch_4
        -0x558a7bc3 -> :sswitch_3
        -0x55897b82 -> :sswitch_2
        -0x55896483 -> :sswitch_1
        -0x1faad04a -> :sswitch_0
    .end sparse-switch
.end method

.method public onUpdateNotification(Landroidx/media3/session/MediaSession;Z)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 181
    invoke-direct {p0, p2}, Lcom/gunes/tv/PlayerService;->updateNotificationState(Z)V

    return-void
.end method
