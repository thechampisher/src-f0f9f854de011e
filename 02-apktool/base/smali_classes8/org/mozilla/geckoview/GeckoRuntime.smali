.class public final Lorg/mozilla/geckoview/GeckoRuntime;
.super Ljava/lang/Object;
.source "GeckoRuntime.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;,
        Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;,
        Lorg/mozilla/geckoview/GeckoRuntime$Delegate;,
        Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;,
        Lorg/mozilla/geckoview/GeckoRuntime$CrashedProcessType;
    }
.end annotation


# static fields
.field public static final ACTION_CRASHED:Ljava/lang/String; = "org.mozilla.gecko.ACTION_CRASHED"

.field private static final CONFIG_FILE_PATH_TEMPLATE:Ljava/lang/String; = "/data/local/tmp/%s-geckoview-config.yaml"

.field public static final CRASHED_PROCESS_TYPE_BACKGROUND_CHILD:Ljava/lang/String; = "BACKGROUND_CHILD"

.field public static final CRASHED_PROCESS_TYPE_FOREGROUND_CHILD:Ljava/lang/String; = "FOREGROUND_CHILD"

.field public static final CRASHED_PROCESS_TYPE_MAIN:Ljava/lang/String; = "MAIN"

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoRuntime;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEBUG:Z = false

.field public static final EXTRA_CRASH_PROCESS_TYPE:Ljava/lang/String; = "processType"

.field public static final EXTRA_CRASH_REMOTE_TYPE:Ljava/lang/String; = "remoteType"

.field public static final EXTRA_EXTRAS_PATH:Ljava/lang/String; = "extrasPath"

.field public static final EXTRA_MINIDUMP_PATH:Ljava/lang/String; = "minidumpPath"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRuntime"

.field private static sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

.field private static sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;


# instance fields
.field private mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

.field private final mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

.field private final mContentBlockingController:Lorg/mozilla/geckoview/ContentBlockingController;

.field private mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

.field private final mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

.field private final mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

.field private mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

.field private mOrientationController:Lorg/mozilla/geckoview/OrientationController;

.field private final mProfilerController:Lorg/mozilla/geckoview/ProfilerController;

.field private mPushController:Lorg/mozilla/geckoview/WebPushController;

.field private final mScreenChangeListener:Lorg/mozilla/gecko/GeckoScreenChangeListener;

.field private mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

.field private mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

.field private mStorageController:Lorg/mozilla/geckoview/StorageController;

.field private final mWebExtensionController:Lorg/mozilla/geckoview/WebExtensionController;


# direct methods
.method public static synthetic $r8$lambda$5SyltMLLqNZAI90v96jT1b-egMI(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$lockScreenOrientation$6(Lorg/mozilla/geckoview/GeckoResult;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$I35UOvXFdZhrXwU1qBw3vQFwodM(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$unlockScreenOrientation$7()V

    return-void
.end method

.method public static synthetic $r8$lambda$ZP-5oXlDpQDZ_S0HTEuiQFAs2cU(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$notifyOnShow$0(Lorg/mozilla/geckoview/WebNotification;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bU6XnAcs4bjCRLrSifrX6uiqJYQ(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$notifyOnClose$1(Lorg/mozilla/geckoview/WebNotification;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iAF211NVfrrph1pDyz59mDbjjFA(Lorg/mozilla/geckoview/GeckoRuntime;Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$startActivityForResult$4(Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoRuntime$Delegate;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEventListener(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/gecko/util/BundleEventListener;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetsRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smserviceWorkerOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->serviceWorkerOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 1070
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$2;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntime$2;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 251
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    new-instance v0, Lorg/mozilla/gecko/process/MemoryController;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/MemoryController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

    .line 307
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime$1;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    .line 252
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtensionController;

    .line 253
    new-instance v0, Lorg/mozilla/geckoview/ContentBlockingController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/ContentBlockingController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mContentBlockingController:Lorg/mozilla/geckoview/ContentBlockingController;

    .line 254
    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    invoke-direct {v0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    .line 255
    new-instance v0, Lorg/mozilla/geckoview/ProfilerController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/ProfilerController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mProfilerController:Lorg/mozilla/geckoview/ProfilerController;

    .line 256
    new-instance v0, Lorg/mozilla/gecko/GeckoScreenChangeListener;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoScreenChangeListener;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lorg/mozilla/gecko/GeckoScreenChangeListener;

    .line 258
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-nez v0, :cond_0

    .line 261
    sput-object p0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    return-void

    .line 259
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Only one GeckoRuntime instance is allowed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntime;-><init>()V

    return-void
.end method

.method public static create(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 552
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 553
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>()V

    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object p0

    return-object p0
.end method

.method public static create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 599
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 604
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntime;-><init>()V

    .line 605
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime;->attachTo(Landroid/content/Context;)V

    .line 607
    invoke-virtual {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->init(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 611
    iget-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntime;->mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

    invoke-virtual {p0, p1}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    return-object v0

    .line 608
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Failed to initialize GeckoRuntime"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static declared-synchronized getDefault(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 3

    const-class v0, Lorg/mozilla/geckoview/GeckoRuntime;

    monitor-enter v0

    .line 223
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 227
    sget-object v1, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-nez v1, :cond_0

    .line 228
    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoRuntime;-><init>()V

    sput-object v1, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 229
    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/GeckoRuntime;->attachTo(Landroid/content/Context;)V

    .line 230
    sget-object v1, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    new-instance v2, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>()V

    invoke-virtual {v1, p0, v2}, Lorg/mozilla/geckoview/GeckoRuntime;->init(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Z

    .line 233
    :cond_0
    sget-object p0, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static getInstance()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 268
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    return-object v0
.end method

.method private static getProcessName(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 384
    const-string v0, "activity"

    .line 385
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 386
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 390
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 391
    iget v2, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 392
    iget-object p0, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    return-object p0

    :cond_2
    return-object v0
.end method

.method private isApplicationCurrentDebugApp(Landroid/content/Context;)Z
    .locals 2

    .line 530
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 533
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "debug_app"

    invoke-static {p1, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 534
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private isApplicationDebuggable(Landroid/content/Context;)Z
    .locals 0

    .line 525
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 526
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic lambda$lockScreenOrientation$5(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 978
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$lockScreenOrientation$6(Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 2

    .line 965
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getOrientationController()Lorg/mozilla/geckoview/OrientationController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/OrientationController;->getDelegate()Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;

    move-result-object v0

    .line 966
    const-string v1, "Not supported"

    if-nez v0, :cond_0

    .line 968
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 972
    :cond_0
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/GeckoRuntime;->toAndroidOrientation(I)I

    move-result p2

    invoke-interface {v0, p2}, Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;->onOrientationLock(I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    if-nez p2, :cond_1

    .line 975
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 978
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method private synthetic lambda$notifyOnClose$1(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 1

    .line 787
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    if-eqz v0, :cond_0

    .line 788
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebNotificationDelegate;->onCloseNotification(Lorg/mozilla/geckoview/WebNotification;)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$notifyOnShow$0(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 1

    .line 776
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    if-eqz v0, :cond_0

    .line 777
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebNotificationDelegate;->onShowNotification(Lorg/mozilla/geckoview/WebNotification;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$startActivityForResult$2(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 0

    .line 853
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$startActivityForResult$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 853
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$startActivityForResult$4(Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 2

    .line 850
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 852
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda2;

    invoke-direct {v0, p2}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda3;

    invoke-direct {v1, p2}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void

    .line 855
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No result"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$unlockScreenOrientation$7()V
    .locals 1

    .line 989
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getOrientationController()Lorg/mozilla/geckoview/OrientationController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/OrientationController;->getDelegate()Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 991
    invoke-interface {v0}, Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;->onOrientationUnlock()V

    :cond_0
    return-void
.end method

.method private lockScreenOrientation(I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 961
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 962
    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-object v0
.end method

.method private notifyOnClose(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 785
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private notifyOnShow(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 774
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static serviceWorkerOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation

    .line 282
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    if-eqz v0, :cond_0

    .line 283
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 284
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;->onOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 286
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "No available Service Worker delegate."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private toAndroidOrientation(I)I
    .locals 2

    .line 934
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    return v1

    .line 936
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_1

    const/16 p1, 0x9

    return p1

    .line 938
    :cond_1
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_2

    const/4 p1, 0x0

    return p1

    .line 940
    :cond_2
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_3

    const/16 p1, 0x8

    return p1

    .line 942
    :cond_3
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->DEFAULT:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_4

    const/4 p1, -0x1

    return p1

    .line 944
    :cond_4
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_5

    const/4 p1, 0x7

    return p1

    .line 946
    :cond_5
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_6

    const/4 p1, 0x6

    return p1

    .line 948
    :cond_6
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->ANY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_7

    const/16 p1, 0xa

    return p1

    :cond_7
    return v1
.end method

.method private unlockScreenOrientation()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 986
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public appendAppNotesToCrashReport(Ljava/lang/String;)V
    .locals 4

    .line 1036
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1037
    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1038
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoAppShell;->nativeAppendAppNotesToCrashReport(Ljava/lang/String;)V

    goto :goto_0

    .line 1040
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v2, Lorg/mozilla/gecko/GeckoAppShell;

    const-class v3, Ljava/lang/String;

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "nativeAppendAppNotesToCrashReport"

    invoke-static {v1, v2, v3, v0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1048
    :goto_0
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->appendAppNotesToCrashReport(Ljava/lang/String;)V

    return-void
.end method

.method public attachTo(Landroid/content/Context;)V
    .locals 1

    .line 297
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 301
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 302
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 303
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->setApplicationContext(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public configurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 895
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 896
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v0

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/GeckoSystemStateListener;->updateNightMode(I)V

    return-void
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getActivityDelegate()Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;
    .locals 1

    .line 838
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 839
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

    return-object v0
.end method

.method public getAutocompleteStorageDelegate()Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    .locals 1

    .line 683
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 684
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->getDelegate()Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    move-result-object v0

    return-object v0
.end method

.method public getContentBlockingController()Lorg/mozilla/geckoview/ContentBlockingController;
    .locals 1

    .line 573
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mContentBlockingController:Lorg/mozilla/geckoview/ContentBlockingController;

    return-object v0
.end method

.method public getDelegate()Lorg/mozilla/geckoview/GeckoRuntime$Delegate;
    .locals 1

    .line 659
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    return-object v0
.end method

.method public getOrientationController()Lorg/mozilla/geckoview/OrientationController;
    .locals 1

    .line 919
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 921
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mOrientationController:Lorg/mozilla/geckoview/OrientationController;

    if-nez v0, :cond_0

    .line 922
    new-instance v0, Lorg/mozilla/geckoview/OrientationController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/OrientationController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mOrientationController:Lorg/mozilla/geckoview/OrientationController;

    .line 924
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mOrientationController:Lorg/mozilla/geckoview/OrientationController;

    return-object v0
.end method

.method public getProfilerController()Lorg/mozilla/geckoview/ProfilerController;
    .locals 1

    .line 583
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mProfilerController:Lorg/mozilla/geckoview/ProfilerController;

    return-object v0
.end method

.method public getServiceWorkerDelegate()Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;
    .locals 1

    .line 727
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    return-object v0
.end method

.method public getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 878
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    return-object v0
.end method

.method public getStorageController()Lorg/mozilla/geckoview/StorageController;
    .locals 1

    .line 1004
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1006
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mStorageController:Lorg/mozilla/geckoview/StorageController;

    if-nez v0, :cond_0

    .line 1007
    new-instance v0, Lorg/mozilla/geckoview/StorageController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/StorageController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mStorageController:Lorg/mozilla/geckoview/StorageController;

    .line 1009
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mStorageController:Lorg/mozilla/geckoview/StorageController;

    return-object v0
.end method

.method public getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;
    .locals 1

    .line 563
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtensionController;

    return-object v0
.end method

.method public getWebNotificationDelegate()Lorg/mozilla/geckoview/WebNotificationDelegate;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 768
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    return-object v0
.end method

.method public getWebPushController()Lorg/mozilla/geckoview/WebPushController;
    .locals 1

    .line 1020
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1022
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPushController:Lorg/mozilla/geckoview/WebPushController;

    if-nez v0, :cond_0

    .line 1023
    new-instance v0, Lorg/mozilla/geckoview/WebPushController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebPushController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPushController:Lorg/mozilla/geckoview/WebPushController;

    .line 1026
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPushController:Lorg/mozilla/geckoview/WebPushController;

    return-object v0
.end method

.method init(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Z
    .locals 10

    const-string v0, "Adding debug configuration from: "

    .line 406
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getPauseForDebuggerEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    .line 410
    :goto_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getCrashHandler()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 414
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    new-instance v5, Landroid/content/ComponentName;

    invoke-direct {v5, p1, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v5, v3}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    move-result-object v2

    .line 415
    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->processName:Ljava/lang/String;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoRuntime;->getProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 420
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v2

    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    const-string v5, "GeckoView:ChildCrashReport"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    .line 421
    invoke-virtual {v2, v4, v5}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    or-int/lit8 v1, v1, 0x4

    goto :goto_1

    .line 416
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Crash handler service must run in a separate process"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 425
    :catch_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Crash handler must be registered as a service"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 429
    :cond_2
    :goto_1
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getUseMaxScreenDepth()Z

    move-result v2

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoAppShell;->useMaxScreenDepth(Z)V

    .line 430
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getDisplayDensityOverride()Ljava/lang/Float;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoAppShell;->setDisplayDensityOverride(Ljava/lang/Float;)V

    .line 431
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getDisplayDpiOverride()Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoAppShell;->setDisplayDpiOverride(Ljava/lang/Integer;)V

    .line 432
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getScreenSizeOverride()Landroid/graphics/Rect;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoAppShell;->setScreenSizeOverride(Landroid/graphics/Rect;)V

    .line 433
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getCrashHandler()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoAppShell;->setCrashHandlerService(Ljava/lang/Class;)V

    .line 434
    invoke-static {}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->attachToContext(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    .line 436
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    .line 437
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getArguments()[Ljava/lang/String;

    move-result-object v4

    .line 438
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getPrefsMap()Ljava/util/Map;

    move-result-object v5

    .line 441
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getConfigFilePath()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_4

    .line 446
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->isApplicationDebuggable(Landroid/content/Context;)Z

    move-result v7

    if-nez v7, :cond_3

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->isApplicationCurrentDebugApp(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 448
    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "/data/local/tmp/%s-geckoview-config.yaml"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 452
    :cond_4
    const-string v7, "GeckoRuntime"

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5

    .line 454
    :try_start_1
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Lorg/mozilla/gecko/util/DebugConfig;->fromFile(Ljava/io/File;)Lorg/mozilla/gecko/util/DebugConfig;

    move-result-object v8

    .line 455
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    invoke-virtual {v8, v5}, Lorg/mozilla/gecko/util/DebugConfig;->mergeIntoPrefs(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    .line 457
    invoke-virtual {v8, v4}, Lorg/mozilla/gecko/util/DebugConfig;->mergeIntoArgs([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 458
    invoke-virtual {v8, v2}, Lorg/mozilla/gecko/util/DebugConfig;->mergeIntoExtras(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v2
    :try_end_1
    .catch Lorg/mozilla/gecko/util/DebugConfig$ConfigException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_2

    :catch_1
    move-exception v0

    .line 460
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Failed to add debug configuration from: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 466
    :catch_2
    :cond_5
    :goto_2
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread$InitInfo;->builder()Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    .line 467
    invoke-virtual {v0, v4}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->args([Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    .line 468
    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->extras(Landroid/os/Bundle;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    .line 469
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->flags(I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    .line 470
    invoke-virtual {v0, v5}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->prefs(Ljava/util/Map;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    if-eqz v2, :cond_6

    .line 471
    const-string v1, "out_file"

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_6
    const/4 v1, 0x0

    :goto_3
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->outFilePath(Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    .line 472
    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->build()Lorg/mozilla/gecko/GeckoThread$InitInfo;

    move-result-object v0

    .line 474
    iget-boolean v1, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    if-eqz v1, :cond_8

    .line 476
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "org.mozilla.geckoview.test_runner"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_4

    .line 477
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Only the test app can run -xpcshell."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 480
    :cond_8
    :goto_4
    iget-boolean p1, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    if-eqz p1, :cond_9

    const/16 p1, 0x28

    .line 482
    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setProcessCount(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 485
    :cond_9
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->init(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 486
    const-string p1, "init failed (could not initiate GeckoThread)"

    invoke-static {v7, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 490
    :cond_a
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->launch()Z

    move-result p1

    if-nez p1, :cond_b

    .line 491
    const-string p1, "init failed (GeckoThread already launched)"

    invoke-static {v7, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 495
    :cond_b
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 498
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    const-string v0, "GeckoView:Test:NewTab"

    const-string v1, "GeckoView:ServiceWorkerOpenWindow"

    const-string v2, "Gecko:Exited"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 499
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 506
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->attachTo(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 509
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "clipboard"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 512
    invoke-static {}, Landroidx/lifecycle/ProcessLifecycleOwner;->get()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p1

    invoke-interface {p1}, Landroidx/lifecycle/LifecycleOwner;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    invoke-virtual {p1, p2}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 515
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lorg/mozilla/gecko/GeckoScreenChangeListener;

    if-eqz p1, :cond_c

    .line 516
    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoScreenChangeListener;->enable()V

    .line 519
    :cond_c
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mProfilerController:Lorg/mozilla/geckoview/ProfilerController;

    const-string p2, "GeckoView Initialization START"

    .line 520
    invoke-virtual {p1}, Lorg/mozilla/geckoview/ProfilerController;->getProfilerTime()Ljava/lang/Double;

    move-result-object v0

    .line 519
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/ProfilerController;->addMarker(Ljava/lang/String;Ljava/lang/Double;)V

    const/4 p1, 0x1

    return p1
.end method

.method public isInteractiveWidgetDefaultResizesVisual()Z
    .locals 1

    .line 1094
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1097
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isInteractiveWidgetDefaultResizesVisual()Z

    move-result v0

    return v0
.end method

.method public orientationChanged()V
    .locals 1

    .line 884
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 885
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update()Z

    return-void
.end method

.method public orientationChanged(I)V
    .locals 1

    .line 907
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 908
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update(I)Z

    return-void
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 1067
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    return-void
.end method

.method public setActivityDelegate(Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;)V
    .locals 0

    .line 827
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 828
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

    return-void
.end method

.method public setAutocompleteStorageDelegate(Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;)V
    .locals 1

    .line 672
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 673
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->setDelegate(Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;)V

    return-void
.end method

.method setDefaultPrefs(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 538
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:SetDefaultPrefs"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/GeckoRuntime$Delegate;)V
    .locals 0

    .line 648
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 649
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    return-void
.end method

.method public setServiceWorkerDelegate(Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;)V
    .locals 0

    .line 716
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    return-void
.end method

.method public setWebNotificationDelegate(Lorg/mozilla/geckoview/WebNotificationDelegate;)V
    .locals 0

    .line 739
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 623
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoSystemStateListener;->shutdown()V

    .line 625
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lorg/mozilla/gecko/GeckoScreenChangeListener;

    if-eqz v0, :cond_0

    .line 626
    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenChangeListener;->disable()V

    .line 629
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->forceQuit()V

    return-void
.end method

.method startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/PendingIntent;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation

    .line 844
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnUiThread()Z

    move-result v0

    if-nez v0, :cond_0

    .line 846
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 848
    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, v0}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-object v0

    .line 862
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

    if-nez v0, :cond_1

    .line 863
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No delegate attached"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 867
    :cond_1
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;->onStartActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    if-nez p1, :cond_2

    .line 869
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No result"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    :cond_2
    return-object p1
.end method

.method textScaleFactor()F
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 744
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontSizeFactor()F

    move-result v0

    return v0
.end method

.method usesDarkTheme()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 749
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getPreferredColorScheme()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    return v1

    .line 751
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoSystemStateListener;->isNightMode()Z

    move-result v0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 1060
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
