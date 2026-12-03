.class public final Lorg/mozilla/gecko/process/GeckoProcessManager;
.super Lorg/mozilla/gecko/process/IProcessManager$Stub;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$IncompleteChildConnectionException;
    }
.end annotation


# static fields
.field private static final INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

.field private static final INVALID_PID:I = 0x0

.field private static final LOGTAG:Ljava/lang/String; = "GeckoProcessManager"

.field private static final MAX_RETRIES:I = 0x3


# instance fields
.field private final mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

.field private final mInstanceId:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$06-DWFJAVrI7dOVTJK4g_Oe-y3g(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$startInternal$8(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$1lgSxLC7wOHkbfcToeEsjmMIlNg(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$start$6(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$P5ncRXdH32rHuuWxK0Tqgo2i6zY(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/IChildProcess;)Ljava/lang/Integer;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$startInternal$7(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/IChildProcess;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fWrsn8ITTUkpUyE-tfTX1sjK2UU(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->-$$Nest$mcleanup(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jpjWbookUHZ-ddEd12NmdDWkLiM(Lorg/mozilla/gecko/process/GeckoProcessManager;[Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$preload$1([Lorg/mozilla/gecko/process/GeckoProcessType;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vNcK6SToetL5bXeK2xW7YR3Q_U0(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$crashChild$3(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmConnections(Lorg/mozilla/gecko/process/GeckoProcessManager;)Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetINSTANCE()Lorg/mozilla/gecko/process/GeckoProcessManager;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 39
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 692
    invoke-direct {p0}, Lorg/mozilla/gecko/process/IProcessManager$Stub;-><init>()V

    .line 693
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 694
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mInstanceId:Ljava/lang/String;

    return-void
.end method

.method private static filterFlagsForChild(I)I
    .locals 0

    and-int/lit8 p0, p0, 0x4

    return p0
.end method

.method private fromRetryLog(Ljava/util/List;)Ljava/lang/RuntimeException;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ljava/lang/RuntimeException;"
        }
    .end annotation

    .line 877
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->serializeLog(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public static getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 110
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/GeckoProcessManager-IA;)V

    .line 111
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v1, v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 112
    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;

    if-nez v0, :cond_0

    return-object v2

    .line 116
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance()Lorg/mozilla/gecko/process/GeckoProcessManager;
    .locals 1

    .line 46
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    return-object v0
.end method

.method private handleBindError(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;",
            "Ljava/lang/Throwable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 923
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->unbind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda14;

    invoke-direct {v0, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda14;-><init>(Ljava/lang/Throwable;)V

    new-instance p2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda1;-><init>()V

    .line 924
    invoke-virtual {p1, v0, p2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$crashChild$2(Lorg/mozilla/gecko/process/IChildProcess;)V
    .locals 0

    .line 721
    :try_start_0
    invoke-interface {p0}, Lorg/mozilla/gecko/process/IChildProcess;->crash()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private synthetic lambda$crashChild$3(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 1

    .line 712
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 717
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda13;-><init>()V

    .line 718
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method static synthetic lambda$getSurfaceAllocator$0(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 3

    .line 83
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/GeckoProcessManager-IA;)V

    .line 84
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v1, v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 85
    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getSurfaceAllocator()Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void

    .line 94
    :cond_0
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleBindError$10(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 926
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleBindError$9(Ljava/lang/Throwable;Ljava/lang/Void;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 925
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$preload$1([Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 4

    .line 701
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 702
    iget-object v3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getConnectionForPreload(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v2

    .line 703
    invoke-virtual {v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$setProcessPriority$4(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V
    .locals 1

    .line 746
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 751
    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    return-void
.end method

.method static synthetic lambda$start$5(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 3

    .line 772
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 773
    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 774
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda6;

    invoke-direct {v2, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 775
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method private synthetic lambda$start$6(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 881
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->retry(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$startInternal$7(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/IChildProcess;)Ljava/lang/Integer;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 901
    iget-object v2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mInstanceId:Ljava/lang/String;

    iget-object v0, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    iget-object v0, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v4, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    iget-object v0, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v5, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    iget-object v0, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v6, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->userSerialNumber:Ljava/lang/String;

    iget-object v7, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->crashHandler:Ljava/lang/String;

    iget-object v8, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->pfds:[Landroid/os/ParcelFileDescriptor;

    move-object v1, p0

    move-object v0, p3

    .line 902
    invoke-interface/range {v0 .. v8}, Lorg/mozilla/gecko/process/IChildProcess;->start(Lorg/mozilla/gecko/process/IProcessManager;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;[Landroid/os/ParcelFileDescriptor;)I

    move-result p1

    if-nez p1, :cond_0

    .line 912
    invoke-virtual {p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 914
    :cond_0
    new-instance p3, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    invoke-virtual {p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result p2

    invoke-direct {p3, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;-><init>(II)V

    throw p3
.end method

.method private synthetic lambda$startInternal$8(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 917
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->handleBindError(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private static native nativeGetEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "GetEditableParent"
    .end annotation
.end method

.method private retry(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;",
            "Ljava/lang/Throwable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 830
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 832
    instance-of v0, p3, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    if-eqz v0, :cond_0

    .line 833
    move-object v0, p3

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    .line 834
    iget v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;->errorCode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 841
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 847
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_2

    instance-of p3, p3, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;

    if-eqz p3, :cond_1

    goto :goto_0

    .line 851
    :cond_1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 848
    :cond_2
    :goto_0
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->fromRetryLog(Ljava/util/List;)Ljava/lang/RuntimeException;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private serializeLog(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 855
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 859
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 861
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Throwable;

    .line 862
    instance-of v2, v1, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;

    if-eqz v2, :cond_1

    .line 863
    const-string v2, "Could not unbind: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 864
    :cond_1
    instance-of v2, v1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    if-eqz v2, :cond_2

    .line 865
    const-string v2, "Cannot restart child: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 867
    :cond_2
    const-string v2, "Error while binding: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 869
    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 870
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 873
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 856
    :cond_4
    :goto_2
    const-string p1, "Empty log."

    return-object p1
.end method

.method private static setEditableChildParent(Lorg/mozilla/gecko/IGeckoEditableChild;Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 53
    :try_start_0
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 55
    const-string p1, "GeckoProcessManager"

    const-string v0, "Cannot set parent"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static setProcessPriority(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 744
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda12;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static shutdownProcess(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 730
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 731
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 736
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->unbind()Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method private start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 825
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 881
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->startInternal(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;-><init>()V

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)V

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private static start(Lorg/mozilla/gecko/process/GeckoProcessType;[Ljava/lang/String;[I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessType;",
            "[",
            "Ljava/lang/String;",
            "[I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 758
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 759
    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    .line 762
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread$InitInfo;->builder()Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v2

    .line 763
    invoke-virtual {v2, p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->args([Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p1

    const-string v2, "MOZ_ANDROID_USER_SERIAL_NUMBER"

    .line 764
    invoke-static {v2}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->userSerialNumber(Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p1

    .line 765
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->getActiveExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->extras(Landroid/os/Bundle;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p1

    .line 766
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->getActiveFlags()I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->filterFlagsForChild(I)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->flags(I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p1

    .line 767
    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->fds([I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p1

    .line 768
    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->build()Lorg/mozilla/gecko/GeckoThread$InitInfo;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {v1, p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/GeckoThread$InitInfo;Lorg/mozilla/gecko/process/GeckoProcessManager-IA;)V

    .line 770
    new-instance p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda2;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-static {p0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    return-object v0
.end method

.method private startInternal(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 894
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 896
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    iget-object v1, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->type:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getConnectionForStart(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v0

    .line 898
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    .line 899
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;-><init>()V

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    .line 917
    invoke-virtual {p1, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public crashChild(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 2

    .line 709
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V

    .line 710
    invoke-interface {v0, v1}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V
    .locals 0

    .line 66
    invoke-static {p1, p2, p3, p4, p5}, Lorg/mozilla/gecko/process/GeckoProcessManager;->nativeGetEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V

    return-void
.end method

.method public getSurfaceAllocator()Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 4

    .line 75
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isGpuProcessEnabled()Z

    move-result v0

    .line 78
    :try_start_0
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    if-eqz v0, :cond_0

    .line 81
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda11;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 99
    invoke-static {v0}, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->getInstance(I)Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    :goto_0
    const-wide/16 v2, 0x64

    .line 101
    invoke-virtual {v1, v2, v3}, Lorg/mozilla/geckoview/GeckoResult;->poll(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 103
    const-string v1, "GeckoProcessManager"

    const-string v2, "Error in getSurfaceAllocator"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public varargs preload([Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 2

    .line 698
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;[Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 699
    invoke-interface {v0, v1}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
