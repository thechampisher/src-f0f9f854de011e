.class final Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;
.super Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SocketProcessConnection"
.end annotation


# static fields
.field private static final sPriorityStates:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;


# instance fields
.field private mIsForeground:Z

.field private mIsNetworkUp:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 393
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->initPriorityStates()[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->sPriorityStates:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator;)V
    .locals 1

    .line 372
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    const/4 p1, 0x1

    .line 368
    iput-boolean p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsForeground:Z

    .line 369
    iput-boolean p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsNetworkUp:Z

    .line 373
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->-$$Nest$sfgetINSTANCE()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->-$$Nest$fgetmConnections(Lorg/mozilla/gecko/process/GeckoProcessManager;)Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->-$$Nest$menableNetworkNotifications(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    return-void
.end method

.method private static initPriorityStates()[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;
    .locals 5

    const/4 v0, 0x2

    .line 396
    new-array v1, v0, [I

    const/4 v2, 0x1

    aput v0, v1, v2

    const/4 v3, 0x0

    aput v0, v1, v3

    const-class v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 398
    aget-object v1, v0, v3

    sget-object v4, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->IDLE:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    aput-object v4, v1, v3

    .line 400
    aget-object v1, v0, v3

    sget-object v4, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->BACKGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    aput-object v4, v1, v2

    .line 402
    aget-object v1, v0, v2

    sget-object v4, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->IDLE:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    aput-object v4, v1, v3

    .line 404
    aget-object v1, v0, v2

    sget-object v3, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    aput-object v3, v1, v2

    return-object v0
.end method

.method private prioritize()V
    .locals 2

    .line 409
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->sPriorityStates:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 410
    iget-boolean v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsForeground:Z

    aget-object v0, v0, v1

    iget-boolean v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsNetworkUp:Z

    aget-object v0, v0, v1

    .line 411
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z

    return-void
.end method


# virtual methods
.method protected onAppBackground()V
    .locals 1

    const/4 v0, 0x0

    .line 389
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsForeground:Z

    .line 390
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->prioritize()V

    return-void
.end method

.method protected onAppForeground()V
    .locals 1

    const/4 v0, 0x1

    .line 383
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsForeground:Z

    .line 384
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->prioritize()V

    return-void
.end method

.method public onNetworkStateChange(Z)V
    .locals 0

    .line 377
    iput-boolean p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsNetworkUp:Z

    .line 378
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->prioritize()V

    return-void
.end method
