.class public Lorg/mozilla/gecko/GeckoThread;
.super Ljava/lang/Thread;
.source "GeckoThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoThread$InitInfo;,
        Lorg/mozilla/gecko/GeckoThread$State;,
        Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;
    }
.end annotation


# static fields
.field static final EXTRA_ARGS:Ljava/lang/String; = "args"

.field public static final FLAG_DEBUGGING:I = 0x1

.field public static final FLAG_ENABLE_NATIVE_CRASHREPORTER:I = 0x4

.field public static final FLAG_PRELOAD_CHILD:I = 0x2

.field private static final INSTANCE:Lorg/mozilla/gecko/GeckoThread;

.field private static final INVALID_FD:I = -0x1

.field private static final LOGTAG:Ljava/lang/String; = "GeckoThread"

.field public static final MAX_STATE:Lorg/mozilla/gecko/GeckoThread$State;

.field public static final MIN_STATE:Lorg/mozilla/gecko/GeckoThread$State;

.field private static final UI_THREAD_CALLBACK:Ljava/lang/Runnable;

.field private static final clsLoader:Ljava/lang/ClassLoader;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static msgQueue:Landroid/os/MessageQueue;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static sInitTimer:Lorg/mozilla/gecko/TelemetryUtils$Timer;

.field private static final sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private static sStateListeners:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;",
            ">;"
        }
    .end annotation
.end field

.field private static uiThreadId:I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# instance fields
.field private mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

.field private mInitialized:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 112
    new-instance v0, Lorg/mozilla/gecko/NativeQueue;

    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/NativeQueue;-><init>(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 118
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->MIN_STATE:Lorg/mozilla/gecko/GeckoThread$State;

    .line 119
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->EXITED:Lorg/mozilla/gecko/GeckoThread$State;

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->MAX_STATE:Lorg/mozilla/gecko/GeckoThread$State;

    .line 121
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoThread$1;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->UI_THREAD_CALLBACK:Ljava/lang/Runnable;

    .line 133
    new-instance v0, Lorg/mozilla/gecko/GeckoThread;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoThread;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    .line 135
    const-class v0, Lorg/mozilla/gecko/GeckoThread;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->clsLoader:Ljava/lang/ClassLoader;

    .line 140
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    return-void
.end method

.method constructor <init>()V
    .locals 6

    .line 260
    const-string v3, "Gecko"

    const-wide/32 v4, 0x800000

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method private static checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 671
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/NativeQueue;->checkAndSetState(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 673
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "State changed to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GeckoThread"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    sget-object p1, Lorg/mozilla/gecko/GeckoThread;->sInitTimer:Lorg/mozilla/gecko/TelemetryUtils$Timer;

    if-eqz p1, :cond_0

    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 676
    sget-object p1, Lorg/mozilla/gecko/GeckoThread;->sInitTimer:Lorg/mozilla/gecko/TelemetryUtils$Timer;

    invoke-virtual {p1}, Lorg/mozilla/gecko/TelemetryUtils$Timer;->stop()V

    const/4 p1, 0x0

    .line 677
    sput-object p1, Lorg/mozilla/gecko/GeckoThread;->sInitTimer:Lorg/mozilla/gecko/TelemetryUtils$Timer;

    .line 680
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->notifyStateListeners()V

    :cond_1
    return p0
.end method

.method public static native crash()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static createServices(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 752
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 753
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoThread;->nativeCreateServices(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 755
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    filled-new-array {v1, p0, v2, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lorg/mozilla/gecko/GeckoThread;

    const-string v1, "nativeCreateServices"

    invoke-static {v0, p1, v1, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static native forceQuit()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static getActiveExtras()Landroid/os/Bundle;
    .locals 3

    .line 369
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    monitor-enter v0

    .line 370
    :try_start_0
    iget-boolean v1, v0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 371
    monitor-exit v0

    return-object v1

    .line 373
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    iget-object v2, v0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    invoke-direct {v1, v2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 374
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getActiveFlags()I
    .locals 2

    .line 378
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    monitor-enter v0

    .line 379
    :try_start_0
    iget-boolean v1, v0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 380
    monitor-exit v0

    return v1

    .line 383
    :cond_0
    iget-object v1, v0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v1, v1, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 384
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static getEnvFromExtras(Landroid/os/Bundle;)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 389
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 392
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1

    .line 394
    const-string v1, "env0"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    move v3, v2

    :goto_0
    if-eqz v1, :cond_1

    .line 399
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 400
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "env"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    add-int/2addr v3, v2

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getMainProcessArgs()[Ljava/lang/String;
    .locals 6

    .line 335
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 336
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 339
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 341
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-boolean v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    if-nez v2, :cond_0

    .line 342
    const-string v2, "-greomni"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 343
    invoke-virtual {v0}, Landroid/content/Context;->getPackageResourcePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 346
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 347
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 351
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    const-string v2, "args"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 353
    new-instance v2, Ljava/util/StringTokenizer;

    invoke-direct {v2, v0}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 354
    :goto_0
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 355
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    move v2, v0

    .line 360
    :goto_1
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "arg"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 361
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 362
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 365
    :cond_3
    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method static getNativeQueue()Lorg/mozilla/gecko/NativeQueue;
    .locals 1

    .line 115
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    return-object v0
.end method

.method public static init(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z
    .locals 1

    .line 270
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoThread;->initInternal(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z

    move-result p0

    return p0
.end method

.method private static initGeckoEnvironment()V
    .locals 4

    .line 316
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 317
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    .line 318
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 319
    invoke-virtual {v1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "zh_hk"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 320
    sget-object v1, Ljava/util/Locale;->TRADITIONAL_CHINESE:Ljava/util/Locale;

    .line 321
    invoke-static {v1}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 322
    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    .line 323
    iput-object v1, v3, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    const/4 v1, 0x0

    .line 324
    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    .line 327
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isChildProcess()Z

    move-result v1

    if-nez v1, :cond_1

    .line 328
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/GeckoSystemStateListener;->initialize(Landroid/content/Context;)V

    .line 331
    :cond_1
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->loadGeckoLibs(Landroid/content/Context;)V

    return-void
.end method

.method private declared-synchronized initInternal(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z
    .locals 2

    monitor-enter p0

    .line 274
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 275
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    sput v0, Lorg/mozilla/gecko/GeckoThread;->uiThreadId:I

    .line 277
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 278
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 281
    :cond_0
    :try_start_1
    new-instance v0, Lorg/mozilla/gecko/TelemetryUtils$UptimeTimer;

    const-string v1, "GV_STARTUP_RUNTIME_MS"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/TelemetryUtils$UptimeTimer;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->sInitTimer:Lorg/mozilla/gecko/TelemetryUtils$Timer;

    .line 283
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    const/4 p1, 0x1

    .line 284
    iput-boolean p1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z

    .line 285
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 286
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private static isChildProcess()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 265
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->fds:[I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isLaunched()Z
    .locals 1

    .line 300
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isState(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static isRunning()Z
    .locals 1

    .line 305
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isState(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    return v0
.end method

.method public static isState(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 627
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->getState()Lorg/mozilla/gecko/NativeQueue$State;

    move-result-object v0

    invoke-interface {v0, p0}, Lorg/mozilla/gecko/NativeQueue$State;->is(Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    return p0
.end method

.method public static isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 638
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->getState()Lorg/mozilla/gecko/NativeQueue$State;

    move-result-object v0

    invoke-interface {v0, p0}, Lorg/mozilla/gecko/NativeQueue$State;->isAtLeast(Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    return p0
.end method

.method public static isStateAtMost(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 649
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->getState()Lorg/mozilla/gecko/NativeQueue$State;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/GeckoThread$State;->isAtLeast(Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    return p0
.end method

.method public static isStateBetween(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 0

    .line 661
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread;->isStateAtMost(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static launch()Z
    .locals 2

    .line 290
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 292
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->LAUNCHED:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/GeckoThread;->checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 293
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoThread;->start()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static loadGeckoLibs(Landroid/content/Context;)V
    .locals 0

    .line 309
    invoke-static {p0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadSQLiteLibs(Landroid/content/Context;)V

    .line 310
    invoke-static {p0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadNSSLibs(Landroid/content/Context;)V

    .line 311
    invoke-static {p0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadGeckoLibs(Landroid/content/Context;)V

    .line 312
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->LIBS_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    return-void
.end method

.method private static maybeStartGeckoProfiler(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 552
    new-array v1, v0, [Ljava/lang/String;

    .line 555
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x1

    const/high16 v3, 0x1000000

    move v4, v2

    move v5, v3

    :catch_0
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_1

    goto :goto_0

    .line 560
    :cond_1
    const-string v7, "MOZ_PROFILER_STARTUP="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    const/16 v7, 0x15

    .line 562
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 563
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "0"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "n"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "N"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    move v0, v2

    goto :goto_0

    .line 571
    :cond_3
    const-string v7, "MOZ_PROFILER_STARTUP_INTERVAL="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/16 v7, 0x1e

    .line 573
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 576
    :try_start_0
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 577
    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 581
    :cond_4
    const-string v7, "MOZ_PROFILER_STARTUP_ENTRIES="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const/16 v8, 0x1d

    if-eqz v7, :cond_5

    .line 583
    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 586
    :try_start_1
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 588
    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v5
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 592
    :cond_5
    const-string v7, "MOZ_PROFILER_STARTUP_FILTERS="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 593
    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v6, ","

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_6
    :goto_1
    if-eqz v0, :cond_7

    .line 598
    invoke-static {v1, v4, v5}, Lorg/mozilla/gecko/GeckoJavaSampler;->start([Ljava/lang/Object;II)V

    :cond_7
    return-void
.end method

.method private static native nativeCreateServices(Ljava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "CreateServices"
    .end annotation
.end method

.method private static native nativeOnPause()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "OnPause"
    .end annotation
.end method

.method private static native nativeOnResume()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "OnResume"
    .end annotation
.end method

.method private static notifyStateListeners()V
    .locals 5

    .line 711
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    monitor-enter v0

    .line 712
    :try_start_0
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 713
    sget-object v2, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;

    .line 714
    iget-object v4, v3, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;->state:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v4}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 715
    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 719
    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;->complete(Ljava/lang/Object;)V

    goto :goto_0

    .line 722
    :cond_1
    sput-object v1, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    .line 723
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static onPause()V
    .locals 4

    .line 730
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 731
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->nativeOnPause()V

    return-void

    .line 733
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    const-string v3, "nativeOnPause"

    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static onResume()V
    .locals 4

    .line 741
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 742
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->nativeOnResume()V

    return-void

    .line 744
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    const-string v3, "nativeOnResume"

    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static pumpMessageLoop(Landroid/os/Message;)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 604
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoHandler:Landroid/os/Handler;

    .line 606
    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v1, v0, :cond_0

    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v1

    if-ne v1, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 611
    :cond_0
    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v0

    if-nez v0, :cond_1

    .line 612
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->quit()V

    goto :goto_0

    .line 614
    :cond_1
    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static varargs queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 783
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/gecko/NativeQueue;->queueUntilReady(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static varargs queueNativeCall(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 789
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/gecko/NativeQueue;->queueUntilReady(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static varargs queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/GeckoThread$State;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 801
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2, p3}, Lorg/mozilla/gecko/NativeQueue;->queueUntil(Lorg/mozilla/gecko/NativeQueue$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static varargs queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 795
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2, p3}, Lorg/mozilla/gecko/NativeQueue;->queueUntil(Lorg/mozilla/gecko/NativeQueue$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static requestUiThreadCallback(J)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 777
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->UI_THREAD_CALLBACK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static native runUiThreadCallback()J
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private static setState(Lorg/mozilla/gecko/GeckoThread$State;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const/4 v0, 0x0

    .line 666
    invoke-static {v0, p0}, Lorg/mozilla/gecko/GeckoThread;->checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z

    return-void
.end method

.method public static speculativeConnect(Ljava/lang/String;)V
    .locals 3

    .line 693
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-string/jumbo v1, "speculativeConnectNative"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    invoke-static {v0, v2, v1, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static native speculativeConnectNative(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        stubName = "SpeculativeConnect"
    .end annotation
.end method

.method public static waitForState(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/GeckoThread$State;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 698
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;-><init>(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 699
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    .line 700
    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;->complete(Ljava/lang/Object;)V

    return-object v0

    .line 704
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    monitor-enter p0

    .line 705
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 706
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 409
    const-string v0, "GeckoThread"

    const-string v1, "preparing to run Gecko"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 412
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->msgQueue:Landroid/os/MessageQueue;

    .line 413
    sput-object p0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoThread:Ljava/lang/Thread;

    .line 414
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoHandler:Landroid/os/Handler;

    .line 417
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$2;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoThread$2;-><init>(Lorg/mozilla/gecko/GeckoThread;)V

    .line 430
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 433
    monitor-enter p0

    .line 434
    :catch_0
    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 436
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 440
    :cond_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 442
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 443
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoThread;->getEnvFromExtras(Landroid/os/Bundle;)Ljava/util/ArrayList;

    move-result-object v4

    .line 447
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    const/4 v7, 0x0

    if-nez v2, :cond_1

    .line 448
    const-string v2, "MOZ_CRASHREPORTER_DISABLE=1"

    invoke-interface {v4, v7, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 449
    :cond_1
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    .line 454
    :goto_1
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->userSerialNumber:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 455
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MOZ_ANDROID_USER_SERIAL_NUMBER="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->userSerialNumber:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v7, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 460
    :cond_2
    invoke-static {v4}, Lorg/mozilla/gecko/GeckoThread;->maybeStartGeckoProfiler(Ljava/util/List;)V

    .line 462
    invoke-static {v1}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadMozGlue(Landroid/content/Context;)V

    .line 463
    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->MOZGLUE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 465
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isChildProcess()Z

    move-result v2

    .line 470
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v5, v5, Lorg/mozilla/gecko/GeckoThread$InitInfo;->prefs:Ljava/util/Map;

    iget-object v6, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-boolean v6, v6, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    .line 467
    invoke-static/range {v1 .. v6}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->setupGeckoEnvironment(Landroid/content/Context;ZLjava/lang/String;Ljava/util/Collection;Ljava/util/Map;Z)V

    .line 475
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->initGeckoEnvironment()V

    .line 477
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v1, v1, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/lit8 v1, v1, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    .line 479
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->getInstance()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object v1

    new-array v4, v3, [Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v5, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    aput-object v5, v4, v7

    invoke-virtual {v1, v4}, Lorg/mozilla/gecko/process/GeckoProcessManager;->preload([Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 482
    :cond_3
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v1, v1, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/2addr v1, v3

    if-eqz v1, :cond_4

    const-wide/16 v4, 0x1388

    .line 484
    :try_start_3
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1

    .line 489
    :catch_1
    :cond_4
    const-string v1, "GeckoThread"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "zerdatime "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " - runGecko"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_5

    .line 491
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v1, v1, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    goto :goto_2

    :cond_5
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoThread;->getMainProcessArgs()[Ljava/lang/String;

    move-result-object v1

    .line 493
    :goto_2
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v4, v4, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/2addr v4, v3

    if-eqz v4, :cond_6

    .line 494
    const-string v4, "GeckoThread"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "RunGecko - args = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " "

    invoke-static {v6, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    :cond_6
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v4, v4, Lorg/mozilla/gecko/GeckoThread$InitInfo;->fds:[I

    if-nez v2, :cond_7

    iget-object v5, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-boolean v5, v5, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    if-eqz v5, :cond_7

    move v5, v3

    goto :goto_3

    :cond_7
    move v5, v7

    :goto_3
    if-eqz v2, :cond_8

    const/4 v6, 0x0

    goto :goto_4

    .line 502
    :cond_8
    iget-object v6, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v6, v6, Lorg/mozilla/gecko/GeckoThread$InitInfo;->outFilePath:Ljava/lang/String;

    .line 498
    :goto_4
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->nativeRun([Ljava/lang/String;[IZLjava/lang/String;)V

    .line 505
    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->RESTARTING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoThread;->isState(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v1

    .line 506
    sget-object v4, Lorg/mozilla/gecko/GeckoThread$State;->EXITED:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v4}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 508
    new-instance v4, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v4, v3}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 509
    const-string v3, "restart"

    invoke-virtual {v4, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 510
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v3, "Gecko:Exited"

    invoke-virtual {v1, v3, v4}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 513
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/MessageQueue;->removeIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    if-eqz v2, :cond_9

    .line 518
    invoke-static {v7}, Ljava/lang/System;->exit(I)V

    :cond_9
    return-void

    :catchall_0
    move-exception v0

    .line 440
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method
