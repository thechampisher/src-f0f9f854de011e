.class public final Lcom/gunes/tv/MainActivityNotificationKt;
.super Ljava/lang/Object;
.source "MainActivityNotification.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u001a\u000c\u0010\u0008\u001a\u00020\t*\u00020\nH\u0001\u001a\u000c\u0010\u000b\u001a\u00020\t*\u00020\nH\u0000\u001a\u0010\u0010\u000c\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\u000eH\u0002\u001a(\u0010\u000f\u001a\u00020\t*\u00020\n2\u0006\u0010\u0010\u001a\u00020\u00012\u0006\u0010\u0011\u001a\u00020\u00012\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u0001\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0003X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "CHANNEL_ID_VALUE",
        "",
        "NOTIFICATION_ID_VALUE",
        "",
        "REQUEST_CODE_POST_NOTIFICATIONS_VALUE",
        "NOTIFICATION_LOG_TAG",
        "NOTIFICATION_PERMISSION_PREFS",
        "ANNOUNCEMENT_PERMISSION_REQUESTED_KEY",
        "initNotificationChannel",
        "",
        "Lcom/gunes/tv/MainActivity;",
        "requestPostNotificationsPermissionIfNeeded",
        "createPlaybackNotificationChannel",
        "context",
        "Landroid/content/Context;",
        "showPlaybackNotification",
        "channelName",
        "playUrl",
        "logoUrl",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final ANNOUNCEMENT_PERMISSION_REQUESTED_KEY:Ljava/lang/String; = "announcement_permission_requested"

.field private static final CHANNEL_ID_VALUE:Ljava/lang/String; = "playback_channel"

.field private static final NOTIFICATION_ID_VALUE:I = 0x1

.field private static final NOTIFICATION_LOG_TAG:Ljava/lang/String; = "PlaybackNotification"

.field private static final NOTIFICATION_PERMISSION_PREFS:Ljava/lang/String; = "NotificationPermissionPrefs"

.field private static final REQUEST_CODE_POST_NOTIFICATIONS_VALUE:I = 0x3e9


# direct methods
.method private static final createPlaybackNotificationChannel(Landroid/content/Context;)V
    .locals 3

    .line 48
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 49
    invoke-static {}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m()V

    .line 51
    const-string v0, "Oynatma Kanal\u0131"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x2

    .line 49
    const-string v2, "playback_channel"

    invoke-static {v2, v0, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Ljava/lang/CharSequence;I)Landroid/app/NotificationChannel;

    move-result-object v0

    .line 54
    const-string v1, "Medya oynatma bildirimleri i\u00e7in kanal"

    invoke-static {v0, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 55
    invoke-static {v0, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;I)V

    const/4 v1, 0x0

    .line 56
    invoke-static {v0, v1, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    const/4 v1, 0x0

    .line 57
    invoke-static {v0, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Z)V

    .line 59
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 60
    invoke-static {p0, v0}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

.method public static final initNotificationChannel(Lcom/gunes/tv/MainActivity;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Lcom/gunes/tv/MainActivityNotificationKt;->createPlaybackNotificationChannel(Landroid/content/Context;)V

    return-void
.end method

.method public static final requestPostNotificationsPermissionIfNeeded(Lcom/gunes/tv/MainActivity;)V
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 30
    :cond_0
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 34
    :cond_1
    const-string v0, "NotificationPermissionPrefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/gunes/tv/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 35
    const-string v3, "announcement_permission_requested"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    :goto_0
    return-void

    .line 39
    :cond_2
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 41
    check-cast p0, Landroid/app/Activity;

    .line 42
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3e9

    .line 40
    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public static final showPlaybackNotification(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    const-string v1, "<this>"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "channelName"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "playUrl"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    .line 68
    :try_start_1
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-static {v1, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 70
    check-cast p0, Landroid/app/Activity;

    .line 71
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x3e9

    .line 69
    invoke-static {p0, p2, p3}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    move-object v3, p1

    goto :goto_1

    .line 78
    :cond_0
    :try_start_2
    invoke-static {p3}, Lcom/gunes/tv/NotificationArtworkSanitizerKt;->sanitizeNotificationArtworkUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 79
    sget-object v0, Lcom/gunes/tv/PlayerService;->Companion:Lcom/gunes/tv/PlayerService$Companion;

    .line 80
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    .line 81
    const-string v2, "com.gunes.tv.ACTION_UPDATE_CHANNEL_INFO"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v3, p1

    move-object v4, p2

    .line 79
    :try_start_3
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/PlayerService$Companion;->controlPlayer(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    goto :goto_0

    :catchall_2
    move-exception v0

    move-object v3, p1

    :goto_0
    move-object p0, v0

    .line 87
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Oynatma bildirimi gosterilemedi: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PlaybackNotification"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static synthetic showPlaybackNotification$default(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 65
    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/MainActivityNotificationKt;->showPlaybackNotification(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
