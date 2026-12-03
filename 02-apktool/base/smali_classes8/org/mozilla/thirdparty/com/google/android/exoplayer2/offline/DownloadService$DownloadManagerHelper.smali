.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;
.super Ljava/lang/Object;
.source "DownloadService.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DownloadManagerHelper"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

.field private downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

.field private final foregroundAllowed:Z

.field private final scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

.field private final serviceClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;",
            "Z",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;)V"
        }
    .end annotation

    .line 918
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 919
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    .line 920
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    .line 921
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->foregroundAllowed:Z

    .line 922
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    .line 923
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->serviceClass:Ljava/lang/Class;

    .line 924
    invoke-virtual {p2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;)V

    .line 925
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->updateScheduler()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$1;)V
    .locals 0

    .line 904
    invoke-direct/range {p0 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;Ljava/lang/Class;)V

    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .locals 0

    .line 904
    iget-object p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    return-object p0
.end method

.method private restartService()V
    .locals 3

    .line 1016
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->foregroundAllowed:Z

    if-eqz v0, :cond_0

    .line 1017
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->serviceClass:Ljava/lang/Class;

    const-string v2, "com.google.android.exoplayer.downloadService.action.RESTART"

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$900(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 1018
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void

    .line 1023
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->serviceClass:Ljava/lang/Class;

    const-string v2, "com.google.android.exoplayer.downloadService.action.INIT"

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$900(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 1024
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1028
    :catch_0
    const-string v0, "DownloadService"

    const-string v1, "Failed to restart DownloadService (process is idle)."

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private serviceMayNeedRestart()Z
    .locals 1

    .line 1012
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private updateScheduler()V
    .locals 4

    .line 1034
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1037
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->isWaitingForRequirements()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1038
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1039
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->getRequirements()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    move-result-object v1

    .line 1040
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    const-string v3, "com.google.android.exoplayer.downloadService.action.RESTART"

    invoke-interface {v2, v1, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;->schedule(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1042
    const-string v0, "DownloadService"

    const-string v1, "Scheduling downloads failed."

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void

    .line 1045
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;->cancel()Z

    return-void
.end method


# virtual methods
.method public attachService(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V
    .locals 2

    .line 929
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 930
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    .line 931
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 937
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V

    .line 938
    invoke-virtual {v0, v1}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public detachService(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V
    .locals 1

    .line 944
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    const/4 p1, 0x0

    .line 945
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    .line 946
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->isWaitingForRequirements()Z

    move-result p1

    if-nez p1, :cond_1

    .line 947
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;->cancel()Z

    :cond_1
    return-void
.end method

.method synthetic lambda$attachService$0$org-mozilla-thirdparty-com-google-android-exoplayer2-offline-DownloadService$DownloadManagerHelper(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V
    .locals 1

    .line 939
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->getCurrentDownloads()Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Ljava/util/List;)V

    return-void
.end method

.method public onDownloadChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 0

    .line 962
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-eqz p1, :cond_0

    .line 963
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    .line 965
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->serviceMayNeedRestart()Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$500(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 970
    const-string p1, "DownloadService"

    const-string p2, "DownloadService wasn\'t running. Restarting."

    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 971
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->restartService()V

    :cond_1
    return-void
.end method

.method public onDownloadRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 0

    .line 977
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-eqz p1, :cond_0

    .line 978
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    :cond_0
    return-void
.end method

.method public final onIdle(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;)V
    .locals 0

    .line 984
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-eqz p1, :cond_0

    .line 985
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V

    :cond_0
    return-void
.end method

.method public onInitialized(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;)V
    .locals 1

    .line 955
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-eqz v0, :cond_0

    .line 956
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->getCurrentDownloads()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public onWaitingForRequirementsChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Z)V
    .locals 1

    if-nez p2, :cond_1

    .line 993
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->getDownloadsPaused()Z

    move-result p2

    if-nez p2, :cond_1

    .line 994
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->serviceMayNeedRestart()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 998
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->getCurrentDownloads()Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    .line 999
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 1000
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    if-nez v0, :cond_0

    .line 1001
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->restartService()V

    goto :goto_1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 1006
    :cond_1
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->updateScheduler()V

    return-void
.end method
