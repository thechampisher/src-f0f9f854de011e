.class public final Lcom/gunes/tv/HlsDownloadService;
.super Landroid/app/Service;
.source "HlsDownloadService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/HlsDownloadService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHlsDownloadService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HlsDownloadService.kt\ncom/gunes/tv/HlsDownloadService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,186:1\n1#2:187\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0008\u0007\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\t\u001a\u0004\u0018\u00010\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0016J\u0008\u0010\r\u001a\u00020\u000eH\u0016J\"\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u0010H\u0016J\u0008\u0010\u0013\u001a\u00020\u000eH\u0016R\u0014\u0010\u0004\u001a\u0008\u0018\u00010\u0005R\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/gunes/tv/HlsDownloadService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "wakeLock",
        "Landroid/os/PowerManager$WakeLock;",
        "Landroid/os/PowerManager;",
        "currentDownloadTitle",
        "",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onCreate",
        "",
        "onStartCommand",
        "",
        "flags",
        "startId",
        "onDestroy",
        "Companion",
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

.field private static final ACTION_CANCEL:Ljava/lang/String; = "com.gunes.tv.action.CANCEL_DOWNLOAD"

.field public static final Companion:Lcom/gunes/tv/HlsDownloadService$Companion;

.field private static final EXTRA_FILE_NAME:Ljava/lang/String; = "extra_file_name"

.field private static final EXTRA_HEADERS:Ljava/lang/String; = "extra_headers"

.field private static final EXTRA_M3U8_URL:Ljava/lang/String; = "extra_m3u8_url"

.field private static final EXTRA_POSTER_URL:Ljava/lang/String; = "extra_poster_url"

.field private static final EXTRA_SELECTED_BANDWIDTH:Ljava/lang/String; = "extra_selected_bandwidth"

.field private static final EXTRA_SELECTED_QUALITY_LABEL:Ljava/lang/String; = "extra_selected_quality_label"

.field private static final EXTRA_SELECTED_VIDEO_CODEC:Ljava/lang/String; = "extra_selected_video_codec"

.field private static final EXTRA_SELECTED_VIDEO_URL:Ljava/lang/String; = "extra_selected_video_url"

.field private static final EXTRA_SUBTITLES:Ljava/lang/String; = "extra_subtitles"

.field private static final EXTRA_TITLE:Ljava/lang/String; = "extra_title"

.field private static final SERVICE_NOTIFICATION_ID:I = 0x270f


# instance fields
.field private currentDownloadTitle:Ljava/lang/String;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public static synthetic $r8$lambda$8hO4o5PYK7206OezwRAG94HmvKA(Lcom/gunes/tv/HlsDownloadService;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HlsDownloadService;->onStartCommand$lambda$1(Lcom/gunes/tv/HlsDownloadService;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/HlsDownloadService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/HlsDownloadService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/HlsDownloadService;->Companion:Lcom/gunes/tv/HlsDownloadService$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/HlsDownloadService;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private static final onStartCommand$lambda$1(Lcom/gunes/tv/HlsDownloadService;)Lkotlin/Unit;
    .locals 0

    .line 93
    invoke-virtual {p0}, Lcom/gunes/tv/HlsDownloadService;->stopSelf()V

    .line 94
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 22
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 23
    sget-object v0, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VideoDownloadManager;->initNotificationChannel(Landroid/content/Context;)V

    .line 25
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HlsDownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/os/PowerManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/os/PowerManager;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x1

    .line 26
    const-string v2, "GunesTV::HlsDownloadWakeLock"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    :cond_1
    iput-object v2, p0, Lcom/gunes/tv/HlsDownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v2, :cond_2

    const-wide/32 v0, 0x6ddd00

    .line 27
    invoke-virtual {v2, v0, v1}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    :cond_2
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 101
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 103
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/HlsDownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 104
    iget-object v0, p0, Lcom/gunes/tv/HlsDownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 31
    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    .line 32
    :goto_0
    const-string v4, "com.gunes.tv.action.CANCEL_DOWNLOAD"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "extra_title"

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v3, :cond_4

    .line 33
    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/gunes/tv/HlsDownloadService;->currentDownloadTitle:Ljava/lang/String;

    .line 34
    :cond_1
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_3

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 35
    :cond_2
    sget-object v2, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/HlsVideoDownloader;->cancel(Ljava/lang/String;)V

    .line 36
    sget-object v2, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    sget-object v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;

    check-cast v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    invoke-virtual {v2, v1, v3}, Lcom/gunes/tv/VideoDownloadManager;->updateStatus(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)V

    .line 38
    :cond_3
    :goto_1
    invoke-virtual {v0, v6}, Lcom/gunes/tv/HlsDownloadService;->stopForeground(Z)V

    .line 39
    invoke-virtual {v0}, Lcom/gunes/tv/HlsDownloadService;->stopSelf()V

    return v5

    :cond_4
    if-eqz v1, :cond_5

    .line 43
    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_6

    :cond_5
    const-string v3, "Video"

    :cond_6
    move-object v9, v3

    if-eqz v1, :cond_7

    .line 44
    const-string v3, "extra_m3u8_url"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_8

    :cond_7
    const-string v3, ""

    :cond_8
    move-object v10, v3

    if-eqz v1, :cond_9

    .line 45
    const-string v3, "extra_file_name"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_a

    :cond_9
    const-string/jumbo v3, "video.mp4"

    :cond_a
    move-object v12, v3

    if-eqz v1, :cond_b

    .line 46
    const-string v3, "extra_selected_video_url"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v14, v3

    goto :goto_2

    :cond_b
    move-object v14, v2

    :goto_2
    if-eqz v1, :cond_c

    .line 47
    const-string v3, "extra_selected_video_codec"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v15, v3

    goto :goto_3

    :cond_c
    move-object v15, v2

    :goto_3
    if-eqz v1, :cond_d

    .line 48
    const-string v3, "extra_selected_bandwidth"

    const-wide/16 v7, 0x0

    invoke-virtual {v1, v3, v7, v8}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v16

    cmp-long v4, v16, v7

    if-lez v4, :cond_d

    move-object/from16 v16, v3

    goto :goto_4

    :cond_d
    move-object/from16 v16, v2

    :goto_4
    if-eqz v1, :cond_e

    .line 49
    const-string v3, "extra_poster_url"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v17, v3

    goto :goto_5

    :cond_e
    move-object/from16 v17, v2

    :goto_5
    if-eqz v1, :cond_f

    .line 50
    const-string v3, "extra_selected_quality_label"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v18, v3

    goto :goto_6

    :cond_f
    move-object/from16 v18, v2

    :goto_6
    if-eqz v1, :cond_10

    .line 52
    const-string v3, "extra_headers"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v3

    goto :goto_7

    :cond_10
    move-object v3, v2

    :goto_7
    instance-of v4, v3, Ljava/util/HashMap;

    if-eqz v4, :cond_11

    check-cast v3, Ljava/util/HashMap;

    goto :goto_8

    :cond_11
    move-object v3, v2

    :goto_8
    if-eqz v3, :cond_12

    check-cast v3, Ljava/util/Map;

    goto :goto_9

    :cond_12
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    :goto_9
    move-object v11, v3

    if-eqz v1, :cond_13

    .line 54
    const-string v3, "extra_subtitles"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    goto :goto_a

    :cond_13
    move-object v1, v2

    :goto_a
    instance-of v3, v1, Ljava/util/ArrayList;

    if-eqz v3, :cond_14

    move-object v2, v1

    check-cast v2, Ljava/util/ArrayList;

    :cond_14
    if-eqz v2, :cond_15

    check-cast v2, Ljava/util/List;

    goto :goto_b

    :cond_15
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :goto_b
    move-object v13, v2

    .line 56
    move-object v1, v10

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 57
    invoke-virtual {v0}, Lcom/gunes/tv/HlsDownloadService;->stopSelf()V

    return v5

    .line 61
    :cond_16
    iput-object v9, v0, Lcom/gunes/tv/HlsDownloadService;->currentDownloadTitle:Ljava/lang/String;

    .line 63
    sget-object v1, Lcom/gunes/tv/HlsDownloadService;->Companion:Lcom/gunes/tv/HlsDownloadService$Companion;

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2, v9}, Lcom/gunes/tv/HlsDownloadService$Companion;->createCancelPendingIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v1

    .line 65
    new-instance v3, Landroidx/core/app/NotificationCompat$Builder;

    const-string v4, "gunes_tv_video_downloads"

    invoke-direct {v3, v2, v4}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 66
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u0130ndiriliyor: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v3, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    .line 67
    const-string v3, "Ba\u011flant\u0131 kuruluyor..."

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    .line 68
    sget v3, Lcom/gunes/tv/R$drawable;->ic_file_download:I

    invoke-virtual {v2, v3}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    .line 69
    invoke-virtual {v2, v6}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    .line 70
    invoke-virtual {v2, v6}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    .line 71
    sget v3, Lcom/gunes/tv/R$drawable;->ic_close:I

    const-string/jumbo v4, "\u0130ptal Et"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3, v4, v1}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 72
    invoke-virtual {v1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    const-string v2, "build(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/16 v4, 0x270f

    if-lt v2, v3, :cond_17

    .line 75
    invoke-static {v0, v4, v1, v6}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Lcom/gunes/tv/HlsDownloadService;ILandroid/app/Notification;I)V

    goto :goto_c

    .line 77
    :cond_17
    invoke-virtual {v0, v4, v1}, Lcom/gunes/tv/HlsDownloadService;->startForeground(ILandroid/app/Notification;)V

    .line 80
    :goto_c
    sget-object v7, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    .line 81
    invoke-virtual {v0}, Lcom/gunes/tv/HlsDownloadService;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    const-string v1, "getApplicationContext(...)"

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    new-instance v1, Lcom/gunes/tv/HlsDownloadService$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/gunes/tv/HlsDownloadService$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/HlsDownloadService;)V

    move-object/from16 v19, v1

    invoke-virtual/range {v7 .. v19}, Lcom/gunes/tv/HlsVideoDownloader;->downloadHls(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    return v5
.end method
