.class final Lorg/mozilla/gecko/process/ServiceAllocator;
.super Ljava/lang/Object;
.source "ServiceAllocator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;,
        Lorg/mozilla/gecko/process/ServiceAllocator$IsolatedContentPolicy;,
        Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;,
        Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;,
        Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;,
        Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;,
        Lorg/mozilla/gecko/process/ServiceAllocator$BindException;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "ServiceAllocator"

.field private static final MAX_NUM_ISOLATED_CONTENT_SERVICES:I = 0x28


# instance fields
.field private mContentAllocPolicy:Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContentAllocPolicy(Lorg/mozilla/gecko/process/ServiceAllocator;)Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/process/ServiceAllocator;->mContentAllocPolicy:Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mallocate(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/ServiceAllocator;->allocate(Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrelease(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/ServiceAllocator;->release(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smbindServiceDefault(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/ServiceAllocator;->bindServiceDefault(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smbindServiceIsolated(Landroid/content/Context;Landroid/content/Intent;ILjava/lang/String;Landroid/content/ServiceConnection;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/process/ServiceAllocator;->bindServiceIsolated(Landroid/content/Context;Landroid/content/Intent;ILjava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetAndroidFlags(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)I
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/process/ServiceAllocator;->getAndroidFlags(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetSvcClassNameDefault(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/process/ServiceAllocator;->getSvcClassNameDefault(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smhasQApis()Z
    .locals 1

    invoke-static {}, Lorg/mozilla/gecko/process/ServiceAllocator;->hasQApis()Z

    move-result v0

    return v0
.end method

.method constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 514
    iput-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator;->mContentAllocPolicy:Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;

    return-void
.end method

.method private allocate(Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/String;
    .locals 2

    .line 523
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 524
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    return-object v1

    .line 531
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator;->mContentAllocPolicy:Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;

    if-nez p1, :cond_2

    .line 532
    sget-object p1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-static {p1}, Lorg/mozilla/gecko/process/ServiceAllocator;->canBindIsolated(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 533
    new-instance p1, Lorg/mozilla/gecko/process/ServiceAllocator$IsolatedContentPolicy;

    invoke-direct {p1, v1}, Lorg/mozilla/gecko/process/ServiceAllocator$IsolatedContentPolicy;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator-IA;)V

    iput-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator;->mContentAllocPolicy:Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;

    goto :goto_0

    .line 535
    :cond_1
    new-instance p1, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;

    invoke-direct {p1}, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator;->mContentAllocPolicy:Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;

    .line 539
    :cond_2
    :goto_0
    iget-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator;->mContentAllocPolicy:Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;

    invoke-interface {p1}, Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;->allocate()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static bindServiceDefault(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    .locals 1

    .line 594
    invoke-static {}, Lorg/mozilla/gecko/process/ServiceAllocator;->hasQApis()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 596
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    invoke-static {p0, p1, p3, v0, p2}, Lcom/android/billingclient/api/zzr$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;Landroid/content/Intent;ILjava/util/concurrent/Executor;Landroid/content/ServiceConnection;)Z

    move-result p0

    return p0

    .line 599
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0

    return p0
.end method

.method private static bindServiceIsolated(Landroid/content/Context;Landroid/content/Intent;ILjava/lang/String;Landroid/content/ServiceConnection;)Z
    .locals 6

    .line 611
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 610
    invoke-static/range {v0 .. v5}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;Landroid/content/Intent;ILjava/lang/String;Ljava/util/concurrent/Executor;Landroid/content/ServiceConnection;)Z

    move-result p0

    return p0
.end method

.method private static canBindIsolated(Lorg/mozilla/gecko/process/GeckoProcessType;)Z
    .locals 2

    .line 565
    invoke-static {}, Lorg/mozilla/gecko/process/ServiceAllocator;->hasQApis()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 569
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 570
    invoke-static {v0, p0}, Lorg/mozilla/gecko/process/ServiceUtils;->getServiceFlags(Landroid/content/Context;Lorg/mozilla/gecko/process/GeckoProcessType;)I

    move-result p0

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method private static getAndroidFlags(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)I
    .locals 0

    .line 576
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->getAndroidFlag()I

    move-result p0

    or-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static getSvcClassNameDefault(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)Ljava/lang/String;
    .locals 1

    .line 581
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    invoke-static {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->-$$Nest$mgetIdInternal(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/mozilla/gecko/process/ServiceUtils;->buildSvcName(Lorg/mozilla/gecko/process/GeckoProcessType;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hasQApis()Z
    .locals 2

    .line 34
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private release(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)V
    .locals 1

    .line 549
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 550
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->isContent()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 554
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator;->mContentAllocPolicy:Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;->release(Ljava/lang/String;)V

    return-void
.end method
