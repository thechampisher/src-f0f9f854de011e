.class public final Lcom/gunes/tv/WifiTransferManager;
.super Ljava/lang/Object;
.source "WifiTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/WifiTransferManager$Companion;,
        Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWifiTransferManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WifiTransferManager.kt\ncom/gunes/tv/WifiTransferManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1362:1\n1#2:1363\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0017\u0008\u0007\u0018\u0000 H2\u00020\u0001:\u0002HIB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\'\u001a\u00020\u0014J\u0008\u0010(\u001a\u0004\u0018\u00010\u0014J\u0006\u0010)\u001a\u00020\u0014J\u0006\u0010*\u001a\u00020+J\u0010\u0010,\u001a\u00020-2\u0008\u0008\u0002\u0010.\u001a\u00020/J\u0010\u00102\u001a\u0002032\u0006\u00104\u001a\u00020\u0014H\u0002J \u00105\u001a\u0002032\u0006\u00106\u001a\u00020\u00142\u0006\u00107\u001a\u00020\u00142\u0006\u00108\u001a\u00020\u0014H\u0002J\u0010\u00109\u001a\u00020/2\u0006\u0010:\u001a\u00020/H\u0002J\u0010\u0010;\u001a\u0002032\u0006\u0010.\u001a\u00020/H\u0002J\u0006\u0010<\u001a\u000203J6\u0010=\u001a\u0002032\u0006\u0010>\u001a\u00020\u00142\u0006\u0010?\u001a\u00020/2\u0006\u0010@\u001a\u00020+2\n\u0008\u0002\u0010A\u001a\u0004\u0018\u00010\u00142\n\u0008\u0002\u0010B\u001a\u0004\u0018\u00010\u0014J,\u0010C\u001a\u0002032\u0006\u0010D\u001a\u00020\u00142\u0006\u0010@\u001a\u00020+2\n\u0008\u0002\u0010A\u001a\u0004\u0018\u00010\u00142\u0008\u0008\u0002\u0010E\u001a\u00020\u0014J\u0008\u0010F\u001a\u000203H\u0002J\u0006\u0010G\u001a\u000203R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0006\u001a\u00020\u00078BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\n\u0010\u000b\u001a\u0004\u0008\u0008\u0010\tR\u0014\u0010\u000c\u001a\u0008\u0018\u00010\rR\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0014\u0012\u0004\u0012\u00020\u00150\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u001b\"\u0004\u0008\u001c\u0010\u001dR\u001e\u0010\u001f\u001a\u00020\u00142\u0006\u0010\u001e\u001a\u00020\u0014@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010!R\u000e\u0010\"\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010$\u001a\u0008\u0018\u00010%R\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u000101X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006J"
    }
    d2 = {
        "Lcom/gunes/tv/WifiTransferManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "nsdManager",
        "Landroid/net/nsd/NsdManager;",
        "getNsdManager",
        "()Landroid/net/nsd/NsdManager;",
        "nsdManager$delegate",
        "Lkotlin/Lazy;",
        "nanoServer",
        "Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;",
        "registrationListener",
        "Landroid/net/nsd/NsdManager$RegistrationListener;",
        "discoveryListener",
        "Landroid/net/nsd/NsdManager$DiscoveryListener;",
        "discoveredDevicesMap",
        "",
        "",
        "Lcom/gunes/tv/DiscoveredDevice;",
        "httpClient",
        "Lokhttp3/OkHttpClient;",
        "listener",
        "Lcom/gunes/tv/WifiTransferListener;",
        "getListener",
        "()Lcom/gunes/tv/WifiTransferListener;",
        "setListener",
        "(Lcom/gunes/tv/WifiTransferListener;)V",
        "value",
        "pairingCode",
        "getPairingCode",
        "()Ljava/lang/String;",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "multicastLock",
        "Landroid/net/wifi/WifiManager$MulticastLock;",
        "Landroid/net/wifi/WifiManager;",
        "generate6DigitCode",
        "getLocalIpAddress",
        "getDeviceName",
        "getReceivedFilesDirectory",
        "Ljava/io/File;",
        "startReceiverMode",
        "",
        "port",
        "",
        "cloudPollingJob",
        "Lkotlinx/coroutines/Job;",
        "startCloudRelayPolling",
        "",
        "cleanCode",
        "downloadAndImportRemoteFile",
        "fileUrl",
        "fileName",
        "senderName",
        "findOpenPort",
        "startPort",
        "registerNsdService",
        "startSenderDiscovery",
        "sendFileToDevice",
        "targetIp",
        "targetPort",
        "file",
        "customFileName",
        "pairingCodeInput",
        "sendRemoteFileWithCode",
        "rawCode",
        "chosenServer",
        "acquireMulticastLock",
        "stopAll",
        "Companion",
        "TransferHttpServer",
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

.field public static final Companion:Lcom/gunes/tv/WifiTransferManager$Companion;

.field private static final DEFAULT_PORT:I = 0x22b8

.field private static final RECEIVED_FOLDER_NAME:Ljava/lang/String; = "GunesTV_Received"

.field private static final SERVICE_TYPE:Ljava/lang/String; = "_gunestv-share._tcp."

.field private static final TAG:Ljava/lang/String; = "WifiTransferManager"


# instance fields
.field private cloudPollingJob:Lkotlinx/coroutines/Job;

.field private final context:Landroid/content/Context;

.field private final discoveredDevicesMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/DiscoveredDevice;",
            ">;"
        }
    .end annotation
.end field

.field private discoveryListener:Landroid/net/nsd/NsdManager$DiscoveryListener;

.field private final httpClient:Lokhttp3/OkHttpClient;

.field private listener:Lcom/gunes/tv/WifiTransferListener;

.field private multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

.field private nanoServer:Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;

.field private final nsdManager$delegate:Lkotlin/Lazy;

.field private pairingCode:Ljava/lang/String;

.field private registrationListener:Landroid/net/nsd/NsdManager$RegistrationListener;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public static synthetic $r8$lambda$67Q2IC69YmmwdSkIVHrI2Y9rheo(Lcom/gunes/tv/WifiTransferManager;)Landroid/net/nsd/NsdManager;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WifiTransferManager;->nsdManager_delegate$lambda$0(Lcom/gunes/tv/WifiTransferManager;)Landroid/net/nsd/NsdManager;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/WifiTransferManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/WifiTransferManager;->Companion:Lcom/gunes/tv/WifiTransferManager$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/WifiTransferManager;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->context:Landroid/content/Context;

    .line 196
    new-instance p1, Lcom/gunes/tv/WifiTransferManager$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/gunes/tv/WifiTransferManager$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/WifiTransferManager;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->nsdManager$delegate:Lkotlin/Lazy;

    .line 203
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->discoveredDevicesMap:Ljava/util/Map;

    .line 205
    new-instance p1, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {p1}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    const-wide/16 v0, 0xf

    .line 206
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, v2}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    .line 207
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3c

    invoke-virtual {p1, v1, v2, v0}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    .line 208
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v1, v2, v0}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    .line 209
    invoke-virtual {p1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->httpClient:Lokhttp3/OkHttpClient;

    .line 212
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferManager;->generate6DigitCode()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->pairingCode:Ljava/lang/String;

    .line 215
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    invoke-virtual {p1, v0}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public static final synthetic access$downloadAndImportRemoteFile(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/WifiTransferManager;->downloadAndImportRemoteFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/gunes/tv/WifiTransferManager;)Landroid/content/Context;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/gunes/tv/WifiTransferManager;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getDiscoveredDevicesMap$p(Lcom/gunes/tv/WifiTransferManager;)Ljava/util/Map;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/gunes/tv/WifiTransferManager;->discoveredDevicesMap:Ljava/util/Map;

    return-object p0
.end method

.method public static final synthetic access$getHttpClient$p(Lcom/gunes/tv/WifiTransferManager;)Lokhttp3/OkHttpClient;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/gunes/tv/WifiTransferManager;->httpClient:Lokhttp3/OkHttpClient;

    return-object p0
.end method

.method public static final synthetic access$getNsdManager(Lcom/gunes/tv/WifiTransferManager;)Landroid/net/nsd/NsdManager;
    .locals 0

    .line 76
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferManager;->getNsdManager()Landroid/net/nsd/NsdManager;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/gunes/tv/WifiTransferManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method private final acquireMulticastLock()V
    .locals 3

    .line 887
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/net/wifi/WifiManager;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/net/wifi/WifiManager;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 889
    const-string v1, "GunesTvMulticastLock"

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object v0

    const/4 v1, 0x1

    .line 890
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    .line 891
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    .line 889
    iput-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    .line 895
    const-string v1, "Error acquiring multicast lock"

    check-cast v0, Ljava/lang/Throwable;

    const-string v2, "WifiTransferManager"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final downloadAndImportRemoteFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 411
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p3

    move-object v1, p3

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance p3, Lcom/gunes/tv/WifiTransferManager$downloadAndImportRemoteFile$1;

    const/4 v2, 0x0

    invoke-direct {p3, p0, p2, p1, v2}, Lcom/gunes/tv/WifiTransferManager$downloadAndImportRemoteFile$1;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v3, p3

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final findOpenPort(I)I
    .locals 4

    move v0, p1

    :goto_0
    add-int/lit8 v1, p1, 0x32

    if-ge v0, v1, :cond_0

    .line 446
    :try_start_0
    new-instance v1, Ljava/net/ServerSocket;

    invoke-direct {v1, v0}, Ljava/net/ServerSocket;-><init>(I)V

    check-cast v1, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v2, v1

    check-cast v2, Ljava/net/ServerSocket;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x0

    :try_start_2
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return v0

    :catchall_0
    move-exception v2

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return p1
.end method

.method private final getNsdManager()Landroid/net/nsd/NsdManager;
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->nsdManager$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/nsd/NsdManager;

    return-object v0
.end method

.method private static final nsdManager_delegate$lambda$0(Lcom/gunes/tv/WifiTransferManager;)Landroid/net/nsd/NsdManager;
    .locals 1

    .line 197
    iget-object p0, p0, Lcom/gunes/tv/WifiTransferManager;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v0, "servicediscovery"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.net.nsd.NsdManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/net/nsd/NsdManager;

    return-object p0
.end method

.method private final registerNsdService(I)V
    .locals 3

    .line 455
    new-instance v0, Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v0}, Landroid/net/nsd/NsdServiceInfo;-><init>()V

    .line 456
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferManager;->getDeviceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/nsd/NsdServiceInfo;->setServiceName(Ljava/lang/String;)V

    .line 457
    const-string v1, "_gunestv-share._tcp."

    invoke-virtual {v0, v1}, Landroid/net/nsd/NsdServiceInfo;->setServiceType(Ljava/lang/String;)V

    .line 458
    invoke-virtual {v0, p1}, Landroid/net/nsd/NsdServiceInfo;->setPort(I)V

    .line 461
    new-instance p1, Lcom/gunes/tv/WifiTransferManager$registerNsdService$1;

    invoke-direct {p1}, Lcom/gunes/tv/WifiTransferManager$registerNsdService$1;-><init>()V

    check-cast p1, Landroid/net/nsd/NsdManager$RegistrationListener;

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->registrationListener:Landroid/net/nsd/NsdManager$RegistrationListener;

    .line 480
    :try_start_0
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferManager;->getNsdManager()Landroid/net/nsd/NsdManager;

    move-result-object p1

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferManager;->registrationListener:Landroid/net/nsd/NsdManager$RegistrationListener;

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v2, v1}, Landroid/net/nsd/NsdManager;->registerService(Landroid/net/nsd/NsdServiceInfo;ILandroid/net/nsd/NsdManager$RegistrationListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 482
    const-string v0, "NSD registerService exception"

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "WifiTransferManager"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static synthetic sendFileToDevice$default(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;ILjava/io/File;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p7, p6, 0x8

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move-object p4, v0

    :cond_0
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_1

    move-object p5, v0

    .line 566
    :cond_1
    invoke-virtual/range {p0 .. p5}, Lcom/gunes/tv/WifiTransferManager;->sendFileToDevice(Ljava/lang/String;ILjava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic sendRemoteFileWithCode$default(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    const/4 p3, 0x0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    .line 669
    const-string p4, "gofile"

    .line 665
    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/WifiTransferManager;->sendRemoteFileWithCode(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final startCloudRelayPolling(Ljava/lang/String;)V
    .locals 9

    .line 328
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->cloudPollingJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 329
    :cond_0
    iget-object v3, p0, Lcom/gunes/tv/WifiTransferManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;

    invoke-direct {v0, p1, p0, v1}, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/WifiTransferManager;Lkotlin/coroutines/Continuation;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->cloudPollingJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic startReceiverMode$default(Lcom/gunes/tv/WifiTransferManager;IILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/16 p1, 0x22b8

    .line 293
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/WifiTransferManager;->startReceiverMode(I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final generate6DigitCode()Ljava/lang/String;
    .locals 4

    .line 219
    new-instance v0, Lkotlin/ranges/IntRange;

    const/16 v1, 0x64

    const/16 v2, 0x3e7

    invoke-direct {v0, v1, v2}, Lkotlin/ranges/IntRange;-><init>(II)V

    sget-object v3, Lkotlin/random/Random;->Default:Lkotlin/random/Random$Default;

    check-cast v3, Lkotlin/random/Random;

    invoke-static {v0, v3}, Lkotlin/ranges/RangesKt;->random(Lkotlin/ranges/IntRange;Lkotlin/random/Random;)I

    move-result v0

    .line 220
    new-instance v3, Lkotlin/ranges/IntRange;

    invoke-direct {v3, v1, v2}, Lkotlin/ranges/IntRange;-><init>(II)V

    sget-object v1, Lkotlin/random/Random;->Default:Lkotlin/random/Random$Default;

    check-cast v1, Lkotlin/random/Random;

    invoke-static {v3, v1}, Lkotlin/ranges/RangesKt;->random(Lkotlin/ranges/IntRange;Lkotlin/random/Random;)I

    move-result v1

    .line 221
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getDeviceName()Ljava/lang/String;
    .locals 8

    .line 259
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    .line 260
    :cond_0
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v2

    .line 261
    :goto_0
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "ROOT"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v4, "toLowerCase(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v2, v5, v7, v4, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    const-string v4, ")"

    const-string v5, "G\u00fcne\u015f TV ("

    const-string/jumbo v6, "toUpperCase(...)"

    if-eqz v2, :cond_2

    .line 262
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 264
    :cond_2
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getListener()Lcom/gunes/tv/WifiTransferListener;
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->listener:Lcom/gunes/tv/WifiTransferListener;

    return-object v0
.end method

.method public final getLocalIpAddress()Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    .line 226
    :try_start_0
    iget-object v1, p0, Lcom/gunes/tv/WifiTransferManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/net/wifi/WifiManager;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/net/wifi/WifiManager;

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_1

    .line 227
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v0

    :goto_1
    if-eqz v1, :cond_2

    .line 228
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_3

    .line 230
    sget-object v2, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    .line 231
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 232
    const-string v3, "%d.%d.%d.%d"

    and-int/lit16 v4, v1, 0xff

    .line 233
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    shr-int/lit8 v5, v1, 0x8

    and-int/lit16 v5, v5, 0xff

    .line 234
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    shr-int/lit8 v6, v1, 0x10

    and-int/lit16 v6, v6, 0xff

    .line 235
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    shr-int/lit8 v1, v1, 0x18

    and-int/lit16 v1, v1, 0xff

    .line 236
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v4, v5, v6, v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x4

    .line 230
    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "format(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1

    .line 240
    :cond_3
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v1

    .line 241
    :cond_4
    :goto_3
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 242
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/NetworkInterface;

    .line 243
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_3

    .line 244
    :cond_5
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v2

    .line 245
    :cond_6
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 246
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/InetAddress;

    .line 247
    invoke-virtual {v3}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v4

    if-nez v4, :cond_6

    instance-of v4, v3, Ljava/net/Inet4Address;

    if-eqz v4, :cond_6

    .line 248
    check-cast v3, Ljava/net/Inet4Address;

    invoke-virtual {v3}, Ljava/net/Inet4Address;->getHostAddress()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 253
    const-string v2, "Error getting IP address"

    check-cast v1, Ljava/lang/Throwable;

    const-string v3, "WifiTransferManager"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_7
    return-object v0
.end method

.method public final getPairingCode()Ljava/lang/String;
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->pairingCode:Ljava/lang/String;

    return-object v0
.end method

.method public final getReceivedFilesDirectory()Ljava/io/File;
    .locals 4

    .line 270
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->context:Landroid/content/Context;

    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    .line 271
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "downloads"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 273
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "GunesTV_Received"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 274
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 275
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 280
    :cond_1
    :try_start_0
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 281
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 282
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    return-object v1

    :cond_3
    :goto_0
    return-object v3

    :catch_0
    move-exception v0

    .line 286
    const-string v2, "Public downloads directory not accessible, falling back to app storage"

    check-cast v0, Ljava/lang/Throwable;

    const-string v3, "WifiTransferManager"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method public final sendFileToDevice(Ljava/lang/String;ILjava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    const-string/jumbo v0, "targetIp"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 573
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;

    const/4 v8, 0x0

    move-object v4, p0

    move-object v6, p1

    move v7, p2

    move-object v3, p3

    move-object v2, p4

    move-object v5, p5

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;-><init>(Ljava/lang/String;Ljava/io/File;Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    move-object v3, v1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v1, v9

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final sendRemoteFileWithCode(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const-string/jumbo v0, "rawCode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "chosenServer"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    .line 671
    const-string v2, "-"

    const-string v3, ""

    const/4 v4, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 672
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x6

    if-eq p1, v0, :cond_1

    .line 673
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->listener:Lcom/gunes/tv/WifiTransferListener;

    if-eqz p1, :cond_0

    const-string p2, "Ge\u00e7ersiz 6 haneli kod! Kod 6 rakamdan olu\u015fmal\u0131d\u0131r."

    invoke-interface {p1, p2}, Lcom/gunes/tv/WifiTransferListener;->onError(Ljava/lang/String;)V

    :cond_0
    return-void

    .line 677
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;

    const/4 v6, 0x0

    move-object v3, p0

    move-object v2, p2

    move-object v1, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;-><init>(Ljava/lang/String;Ljava/io/File;Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    move-object v1, v7

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setListener(Lcom/gunes/tv/WifiTransferListener;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager;->listener:Lcom/gunes/tv/WifiTransferListener;

    return-void
.end method

.method public final startReceiverMode(I)Z
    .locals 10

    .line 294
    const-string v1, "WifiTransferManager"

    .line 0
    const-string/jumbo v0, "remote_transfer_"

    const-string v2, "Server started on port "

    .line 294
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferManager;->stopAll()V

    .line 295
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferManager;->generate6DigitCode()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/gunes/tv/WifiTransferManager;->pairingCode:Ljava/lang/String;

    .line 297
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferManager;->acquireMulticastLock()V

    const/4 v3, 0x0

    .line 301
    :try_start_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferManager;->findOpenPort(I)I

    move-result p1

    .line 302
    new-instance v4, Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;

    invoke-direct {v4, p0, p1}, Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;-><init>(Lcom/gunes/tv/WifiTransferManager;I)V

    iput-object v4, p0, Lcom/gunes/tv/WifiTransferManager;->nanoServer:Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;

    const/16 v5, 0x1388

    .line 303
    invoke-virtual {v4, v5, v3}, Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;->start(IZ)V

    .line 304
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 311
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferManager;->registerNsdService(I)V

    .line 314
    :try_start_1
    iget-object v4, p0, Lcom/gunes/tv/WifiTransferManager;->pairingCode:Ljava/lang/String;

    const-string v5, "-"

    const-string v6, ""

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 315
    invoke-static {}, Lcom/google/firebase/messaging/FirebaseMessaging;->getInstance()Lcom/google/firebase/messaging/FirebaseMessaging;

    move-result-object v2

    .line 316
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/google/firebase/messaging/FirebaseMessaging;->subscribeToTopic(Ljava/lang/String;)Lcom/google/android/gms/tasks/Task;

    .line 317
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferManager;->startCloudRelayPolling(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 319
    const-string v0, "FCM remote topic subscription warning"

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 p1, 0x1

    return p1

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 306
    const-string v0, "Failed to start HTTP server"

    move-object v2, p1

    check-cast v2, Ljava/lang/Throwable;

    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 307
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->listener:Lcom/gunes/tv/WifiTransferListener;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sunucu ba\u015flat\u0131lamad\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/gunes/tv/WifiTransferListener;->onError(Ljava/lang/String;)V

    :cond_0
    return v3
.end method

.method public final startSenderDiscovery()V
    .locals 4

    .line 488
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferManager;->stopAll()V

    .line 489
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->discoveredDevicesMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 490
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferManager;->acquireMulticastLock()V

    .line 492
    new-instance v0, Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1;

    invoke-direct {v0, p0}, Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1;-><init>(Lcom/gunes/tv/WifiTransferManager;)V

    check-cast v0, Landroid/net/nsd/NsdManager$DiscoveryListener;

    iput-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->discoveryListener:Landroid/net/nsd/NsdManager$DiscoveryListener;

    .line 560
    :try_start_0
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferManager;->getNsdManager()Landroid/net/nsd/NsdManager;

    move-result-object v0

    const-string v1, "_gunestv-share._tcp."

    iget-object v2, p0, Lcom/gunes/tv/WifiTransferManager;->discoveryListener:Landroid/net/nsd/NsdManager$DiscoveryListener;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 562
    const-string v1, "NSD discoverServices exception"

    check-cast v0, Ljava/lang/Throwable;

    const-string v2, "WifiTransferManager"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public final stopAll()V
    .locals 11

    .line 900
    const-string v1, "WifiTransferManager"

    .line 0
    const-string/jumbo v0, "remote_transfer_"

    .line 900
    iget-object v2, p0, Lcom/gunes/tv/WifiTransferManager;->cloudPollingJob:Lkotlinx/coroutines/Job;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    invoke-static {v2, v4, v3, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 901
    :cond_0
    iput-object v4, p0, Lcom/gunes/tv/WifiTransferManager;->cloudPollingJob:Lkotlinx/coroutines/Job;

    .line 903
    :try_start_0
    iget-object v5, p0, Lcom/gunes/tv/WifiTransferManager;->pairingCode:Ljava/lang/String;

    const-string v6, "-"

    const-string v7, ""

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 904
    invoke-static {}, Lcom/google/firebase/messaging/FirebaseMessaging;->getInstance()Lcom/google/firebase/messaging/FirebaseMessaging;

    move-result-object v5

    .line 905
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/google/firebase/messaging/FirebaseMessaging;->unsubscribeFromTopic(Ljava/lang/String;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    .line 902
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 909
    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->nanoServer:Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;->stop()V

    .line 910
    :cond_1
    iput-object v4, p0, Lcom/gunes/tv/WifiTransferManager;->nanoServer:Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 912
    const-string v2, "Error stopping NanoHTTPD"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 916
    :goto_0
    :try_start_2
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->registrationListener:Landroid/net/nsd/NsdManager$RegistrationListener;

    if-eqz v0, :cond_2

    .line 917
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferManager;->getNsdManager()Landroid/net/nsd/NsdManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/net/nsd/NsdManager;->unregisterService(Landroid/net/nsd/NsdManager$RegistrationListener;)V

    .line 918
    iput-object v4, p0, Lcom/gunes/tv/WifiTransferManager;->registrationListener:Landroid/net/nsd/NsdManager$RegistrationListener;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-exception v0

    .line 921
    const-string v2, "Error unregistering NSD service"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 925
    :cond_2
    :goto_1
    :try_start_3
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->discoveryListener:Landroid/net/nsd/NsdManager$DiscoveryListener;

    if-eqz v0, :cond_3

    .line 926
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferManager;->getNsdManager()Landroid/net/nsd/NsdManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V

    .line 927
    iput-object v4, p0, Lcom/gunes/tv/WifiTransferManager;->discoveryListener:Landroid/net/nsd/NsdManager$DiscoveryListener;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    :catch_3
    move-exception v0

    .line 930
    const-string v2, "Error stopping NSD discovery"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 934
    :cond_3
    :goto_2
    :try_start_4
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    move-result v0

    if-ne v0, v3, :cond_5

    .line 935
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V

    .line 936
    :cond_4
    iput-object v4, p0, Lcom/gunes/tv/WifiTransferManager;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_3

    :catch_4
    move-exception v0

    .line 939
    const-string v2, "Error releasing multicast lock"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 942
    :cond_5
    :goto_3
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager;->discoveredDevicesMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method
