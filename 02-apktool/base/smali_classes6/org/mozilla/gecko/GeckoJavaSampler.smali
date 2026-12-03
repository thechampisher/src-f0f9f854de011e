.class public Lorg/mozilla/gecko/GeckoJavaSampler;
.super Ljava/lang/Object;
.source "GeckoJavaSampler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;,
        Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;,
        Lorg/mozilla/gecko/GeckoJavaSampler$Sample;,
        Lorg/mozilla/gecko/GeckoJavaSampler$Marker;,
        Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;,
        Lorg/mozilla/gecko/GeckoJavaSampler$Frame;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoJavaSampler"

.field private static final REPLACEMENT_MAIN_THREAD_ID:J = 0x1L

.field private static final REPLACEMENT_MAIN_THREAD_NAME:Ljava/lang/String; = "AndroidUI"

.field private static final sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

.field private static final sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;>;"
        }
    .end annotation
.end field

.field private static sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

.field private static sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method static bridge synthetic -$$Nest$smgetAdjustedThreadId(J)J
    .locals 0

    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoJavaSampler;->getAdjustedThreadId(J)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$smgetProfilerTime()D
    .locals 2

    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->getProfilerTime()D

    move-result-wide v0

    return-wide v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 71
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    .line 74
    new-instance v0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V
    .locals 1

    .line 321
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    invoke-static {v0, p0, p1, p2, p3}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->-$$Nest$maddMarker(Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V

    return-void
.end method

.method private static doAnyFiltersMatchPid(Ljava/util/List;J)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;J)Z"
        }
    .end annotation

    .line 683
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_0
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 684
    const-string v1, "pid:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    .line 689
    :try_start_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v0, v0, p1

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private static getActiveThreads(Ljava/lang/ThreadGroup;)[Ljava/lang/Thread;
    .locals 3

    .line 712
    :cond_0
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->activeCount()I

    move-result v0

    add-int/lit8 v0, v0, 0xf

    new-array v1, v0, [Ljava/lang/Thread;

    const/4 v2, 0x1

    .line 713
    invoke-virtual {p0, v1, v2}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;Z)I

    move-result v2

    if-ge v2, v0, :cond_0

    const/4 p0, 0x0

    .line 718
    invoke-static {v1, p0, v2}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Thread;

    return-object p0
.end method

.method private static declared-synchronized getAdjustedThreadId(J)J
    .locals 3

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 457
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmMainThreadId(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v1, p0, v1

    if-nez v1, :cond_0

    const-wide/16 p0, 0x1

    :cond_0
    monitor-exit v0

    return-wide p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static getDeviceInformation()Ljava/lang/String;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 802
    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 803
    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 804
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 805
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getFrameName(II)Ljava/lang/String;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 474
    :try_start_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 475
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mFrames:[Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

    array-length v2, v2

    if-ge p1, v2, :cond_1

    .line 476
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mFrames:[Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

    aget-object p0, p0, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    .line 478
    monitor-exit v0

    return-object v1

    .line 480
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;->className:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;->methodName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "()"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    .line 482
    :cond_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static native getProfilerTime()D
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static declared-synchronized getRegisteredThreadCount()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 431
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmThreadsToProfile(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized getRegisteredThreadInfo(I)Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 436
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmThreadsToProfile(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Thread;

    .line 440
    invoke-virtual {p0}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    sget-object v3, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v3}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmMainThreadId(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 441
    const-string v1, "AndroidUI"

    goto :goto_0

    .line 442
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    .line 445
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (JVM)"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 446
    new-instance v2, Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;

    invoke-virtual {p0}, Ljava/lang/Thread;->getId()J

    move-result-wide v3

    invoke-static {v3, v4}, Lorg/mozilla/gecko/GeckoJavaSampler;->getAdjustedThreadId(J)J

    move-result-wide v3

    invoke-direct {v2, v3, v4, v1}, Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;-><init>(JLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static getRootThreadGroup()Ljava/lang/ThreadGroup;
    .locals 3

    .line 724
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ThreadGroup;

    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_0

    .line 729
    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->getParent()Ljava/lang/ThreadGroup;

    move-result-object v1

    move-object v2, v1

    move-object v1, v0

    move-object v0, v2

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static declared-synchronized getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;
    .locals 2

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 421
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v1, p0}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$mgetSample(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0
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

.method public static declared-synchronized getSampleTime(I)D
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 462
    :try_start_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 464
    iget-wide v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mJavaTime:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    .line 465
    iget-wide v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mJavaTime:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    long-to-double v1, v1

    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->getProfilerTime()D

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-double/2addr v1, v3

    monitor-exit v0

    return-wide v1

    .line 467
    :cond_0
    :try_start_1
    iget-wide v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mTime:D
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-wide v1

    .line 469
    :cond_1
    monitor-exit v0

    const-wide/16 v0, 0x0

    return-wide v0

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getThreadId(I)J
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 451
    :try_start_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 452
    iget-wide v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mThreadId:J

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    invoke-static {v1, v2}, Lorg/mozilla/gecko/GeckoJavaSampler;->getAdjustedThreadId(J)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static getThreadsToProfile([Ljava/lang/Object;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation

    .line 610
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 611
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    .line 617
    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 620
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 624
    :cond_0
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 627
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->getRootThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object p0

    .line 628
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getActiveThreads(Ljava/lang/ThreadGroup;)[Ljava/lang/Thread;

    move-result-object p0

    .line 629
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    .line 633
    const-string v3, "*"

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v0, v3, v4}, Lorg/mozilla/gecko/GeckoJavaSampler;->doAnyFiltersMatchPid(Ljava/util/List;J)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_3

    .line 646
    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 647
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 649
    array-length v4, p0

    :goto_2
    if-ge v2, v4, :cond_4

    aget-object v5, p0, v2

    .line 650
    invoke-static {v5, v0, v1}, Lorg/mozilla/gecko/GeckoJavaSampler;->shouldProfileThread(Ljava/lang/Thread;Ljava/util/List;Ljava/lang/Thread;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 651
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    return-object v3

    .line 634
    :cond_5
    :goto_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 635
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 636
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    .line 637
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    return-object v0
.end method

.method public static isProfilerActive()Z
    .locals 1

    .line 87
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static pauseSampling()V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 736
    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 737
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ScheduledFuture;

    const/4 v2, 0x0

    .line 738
    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 739
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static pollNextMarker()Lorg/mozilla/gecko/GeckoJavaSampler$Marker;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 426
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->-$$Nest$mpollNextMarker(Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;)Lorg/mozilla/gecko/GeckoJavaSampler$Marker;

    move-result-object v0

    return-object v0
.end method

.method private static shouldProfileThread(Ljava/lang/Thread;Ljava/util/List;Ljava/lang/Thread;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Thread;",
            ")Z"
        }
    .end annotation

    .line 659
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 660
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 664
    :cond_0
    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v2

    .line 668
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 672
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_3
    return v2
.end method

.method public static start([Ljava/lang/Object;II)V
    .locals 11
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-string v0, "Number of threads to profile: "

    const-string v1, "Profiler starting. Calling thread: "

    .line 577
    const-class v2, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v2

    .line 578
    :try_start_0
    sget-object v3, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    if-eqz v3, :cond_0

    .line 579
    monitor-exit v2

    return-void

    .line 582
    :cond_0
    sget-object v3, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/ScheduledFuture;

    if-eqz v4, :cond_1

    .line 583
    invoke-interface {v4}, Ljava/util/concurrent/ScheduledFuture;->isDone()Z

    move-result v4

    if-nez v4, :cond_1

    .line 584
    monitor-exit v2

    return-void

    .line 587
    :cond_1
    const-string v4, "GeckoJavaSampler"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const v1, 0x1d4c0

    .line 591
    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 593
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getThreadsToProfile([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 594
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v4, 0x1

    if-lt v1, v4, :cond_2

    .line 597
    const-string v1, "GeckoJavaSampler"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    new-instance v0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;-><init>(Ljava/util/List;II)V

    sput-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    .line 600
    sget-object p1, Lorg/mozilla/gecko/GeckoJavaSampler;->sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->start(ILjava/util/List;)V

    .line 601
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v4

    sput-object v4, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    .line 602
    sget-object v5, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    iget p0, v5, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mInterval:I

    int-to-long v8, p0

    sget-object v10, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x0

    .line 603
    invoke-interface/range {v4 .. v10}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p0

    .line 602
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 605
    monitor-exit v2

    return-void

    .line 595
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Expected >= 1 thread to profile (main thread)."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 605
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static startProfiler([Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 790
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoJavaSampler;->startProfilerNative([Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method private static native startProfilerNative([Ljava/lang/String;[Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "StartProfiler"
    .end annotation
.end method

.method public static stop()V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 756
    const-string v0, "Profiler stopping. Sample array position: "

    const-class v1, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v1

    .line 757
    :try_start_0
    sget-object v2, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    if-nez v2, :cond_0

    .line 758
    monitor-exit v1

    return-void

    .line 761
    :cond_0
    const-string v2, "GeckoJavaSampler"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmSamplePos(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ". Overflowed? "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmBufferOverflowed(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)Z

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 769
    :try_start_1
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 771
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x3e8

    invoke-interface {v0, v3, v4, v2}, Ljava/util/concurrent/ScheduledExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 773
    :catch_0
    :try_start_2
    const-string v0, "GeckoJavaSampler"

    const-string v2, "Sampling scheduler isn\'t terminated. Last sampling data might be broken."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 774
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    :goto_0
    const/4 v0, 0x0

    .line 776
    sput-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    .line 777
    sput-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    .line 778
    sget-object v2, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 779
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->stop()V

    .line 780
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public static stopProfiler()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "[B>;"
        }
    .end annotation

    .line 794
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 795
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoJavaSampler;->stopProfilerNative(Lorg/mozilla/geckoview/GeckoResult;)V

    return-object v0
.end method

.method private static native stopProfilerNative(Lorg/mozilla/geckoview/GeckoResult;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "[B>;)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "StopProfiler"
    .end annotation
.end method

.method public static tryToGetProfilerTime()Ljava/lang/Double;
    .locals 2

    .line 97
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->isProfilerActive()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 101
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    .line 107
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->getProfilerTime()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method

.method public static unpauseSampling()V
    .locals 9
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 744
    const-class v1, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v1

    .line 745
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 746
    monitor-exit v1

    return-void

    .line 748
    :cond_0
    sget-object v2, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    sget-object v3, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    iget v4, v3, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mInterval:I

    int-to-long v6, v4

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    .line 749
    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v2

    .line 748
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 751
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
