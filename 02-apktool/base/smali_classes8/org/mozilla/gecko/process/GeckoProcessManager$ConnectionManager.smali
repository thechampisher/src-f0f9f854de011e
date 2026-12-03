.class final Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ConnectionManager"
.end annotation


# instance fields
.field private final mContentConnections:Landroidx/collection/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArraySet<",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mContentPids:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/Integer;",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private mIsObservingNetwork:Z

.field private final mNonContentConnections:Landroidx/collection/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArrayMap<",
            "Lorg/mozilla/gecko/process/GeckoProcessType;",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mNonStartedContentConnections:Landroidx/collection/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArraySet<",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;


# direct methods
.method public static synthetic $r8$lambda$8bm9wWWRT3bpPuVAmVCBqD-pKVg(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onBackground$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$nrshaMPqAsrv4YhWwY2_vcFY9YA(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onNetworkStateChange$3(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$rJxfswzCG246OPR4B4RVssA3jbQ(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onForeground$2()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menableNetworkNotifications(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->enableNetworkNotifications()V

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 457
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    const/4 v0, 0x0

    .line 455
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mIsObservingNetwork:Z

    .line 458
    new-instance v0, Landroidx/collection/ArrayMap;

    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    .line 459
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    .line 460
    new-instance v0, Landroidx/collection/ArraySet;

    invoke-direct {v0}, Landroidx/collection/ArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Landroidx/collection/ArraySet;

    .line 461
    new-instance v0, Landroidx/collection/ArraySet;

    invoke-direct {v0}, Landroidx/collection/ArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Landroidx/collection/ArraySet;

    .line 462
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/ServiceAllocator;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    .line 465
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 466
    invoke-static {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->attachTo(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    return-void

    .line 468
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-string v1, "attachTo"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    const-class v3, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-static {v0, v3, v1, v2}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static native attachTo(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private enableNetworkNotifications()V
    .locals 1

    .line 474
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mIsObservingNetwork:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 478
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mIsObservingNetwork:Z

    .line 482
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 487
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->observeNetworkNotifications()V

    return-void
.end method

.method private getContentConnectionForStart()Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 2

    .line 634
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 636
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Landroidx/collection/ArraySet;

    invoke-virtual {v0}, Landroidx/collection/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 637
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    move-result-object v0

    return-object v0

    .line 640
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Landroidx/collection/ArraySet;

    .line 641
    invoke-virtual {v0}, Landroidx/collection/ArraySet;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/collection/ArraySet;->removeAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    .line 642
    sget-object v1, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z

    return-object v0
.end method

.method private getExistingContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;
    .locals 2

    .line 599
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 600
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne v0, v1, :cond_0

    .line 604
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->getPid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    return-object p1

    .line 601
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Selector is not for content!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;
    .locals 2

    .line 609
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)V

    .line 610
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Landroidx/collection/ArraySet;

    invoke-virtual {p1, v0}, Landroidx/collection/ArraySet;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 2

    .line 648
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 649
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-eq p1, v0, :cond_3

    .line 653
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    if-nez v0, :cond_2

    .line 655
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p1, v0, :cond_0

    .line 656
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;)V

    goto :goto_0

    .line 657
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p1, v0, :cond_1

    .line 658
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;)V

    goto :goto_0

    .line 660
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 663
    :goto_0
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v1, p1, v0}, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object v0

    .line 650
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Content processes not supported by this method"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$enableNetworkNotifications$0()V
    .locals 1

    .line 484
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->enableNotifications()V

    return-void
.end method

.method private synthetic lambda$onBackground$1()V
    .locals 0

    .line 498
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onAppBackgroundInternal()V

    return-void
.end method

.method private synthetic lambda$onForeground$2()V
    .locals 0

    .line 503
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onAppForegroundInternal()V

    return-void
.end method

.method private synthetic lambda$onNetworkStateChange$3(Z)V
    .locals 0

    .line 508
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onNetworkStateChangeInternal(Z)V

    return-void
.end method

.method private native observeNetworkNotifications()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private onAppBackgroundInternal()V
    .locals 2

    .line 515
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 517
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v0}, Landroidx/collection/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    .line 518
    invoke-virtual {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;->onAppBackground()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private onAppForegroundInternal()V
    .locals 2

    .line 523
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 525
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v0}, Landroidx/collection/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    .line 526
    invoke-virtual {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;->onAppForeground()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private onBackground()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 498
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onForeground()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 503
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onNetworkStateChange(Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 508
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;Z)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onNetworkStateChangeInternal(Z)V
    .locals 2

    .line 531
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 533
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 534
    invoke-virtual {v0, v1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;

    if-nez v0, :cond_0

    return-void

    .line 539
    :cond_0
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->onNetworkStateChange(Z)V

    return-void
.end method

.method private removeContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V
    .locals 3

    .line 543
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Landroidx/collection/ArraySet;

    invoke-virtual {v0, p1}, Landroidx/collection/ArraySet;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 546
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Landroidx/collection/ArraySet;

    invoke-virtual {v0, p1}, Landroidx/collection/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 551
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result v0
    :try_end_0
    .catch Lorg/mozilla/gecko/process/GeckoProcessManager$IncompleteChildConnectionException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_0

    goto :goto_0

    .line 562
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/collection/SimpleArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    if-eqz v1, :cond_2

    if-ne v1, p1, :cond_1

    goto :goto_0

    .line 564
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Integrity error - connection mismatch for pid "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 565
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    :cond_2
    :goto_0
    return-void

    .line 544
    :cond_3
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Attempt to remove non-registered connection"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method protected native disposeNative()V
.end method

.method public getConnectionForPreload(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 1

    .line 680
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p1, v0, :cond_0

    .line 681
    sget-object p1, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->BACKGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    move-result-object p1

    .line 682
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Landroidx/collection/ArraySet;

    invoke-virtual {v0, p1}, Landroidx/collection/ArraySet;->add(Ljava/lang/Object;)Z

    return-object p1

    .line 686
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    return-object p1
.end method

.method public getConnectionForStart(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 1

    .line 671
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p1, v0, :cond_0

    .line 672
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getContentConnectionForStart()Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    return-object p1

    .line 675
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    return-object p1
.end method

.method public getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 2

    .line 617
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 619
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    .line 621
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne v0, v1, :cond_0

    .line 622
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    move-result-object p1

    return-object p1

    .line 625
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {p1, v0}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    return-object p1
.end method

.method public onBindComplete(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V
    .locals 2

    .line 586
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne v0, v1, :cond_1

    .line 587
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result v0

    if-eqz v0, :cond_0

    .line 593
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    invoke-virtual {v1, v0, p1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 589
    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "PID is invalid even though our caller just successfully retrieved it after binding"

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_1
    return-void
.end method

.method public removeConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V
    .locals 3

    .line 570
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 572
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne v0, v1, :cond_0

    .line 573
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->removeContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    return-void

    .line 577
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/collection/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    if-ne v0, p1, :cond_1

    return-void

    .line 579
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Integrity error - connection mismatch for process type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 580
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessType;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
