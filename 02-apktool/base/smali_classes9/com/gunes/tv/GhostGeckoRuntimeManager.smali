.class public final Lcom/gunes/tv/GhostGeckoRuntimeManager;
.super Ljava/lang/Object;
.source "GhostGeckoExtractor.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;,
        Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGhostGeckoExtractor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GhostGeckoExtractor.kt\ncom/gunes/tv/GhostGeckoRuntimeManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1211:1\n1#2:1212\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0092\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\t\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0002TUB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\u0010J\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\rH\u0002J\u001a\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\rH\u0002J\u0018\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\rH\u0002J\u0016\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\rJ\u0010\u0010/\u001a\u00020\u00172\u0006\u00100\u001a\u00020$H\u0002J\u0006\u00105\u001a\u00020\u0017J\u0006\u00106\u001a\u00020\u0017J\u000e\u00107\u001a\u00020\u00172\u0006\u00108\u001a\u00020\u0005J\u0006\u00109\u001a\u00020\u0017J\u000e\u0010:\u001a\u00020\u00172\u0006\u0010;\u001a\u00020<J\u001a\u0010=\u001a\u00020\u00172\u0008\u0008\u0002\u0010>\u001a\u00020\u00052\u0008\u0008\u0002\u0010?\u001a\u00020\rJ\u0006\u0010@\u001a\u00020\u0017J\u001a\u0010A\u001a\u00020\u00172\u0012\u0010B\u001a\u000e\u0012\u0004\u0012\u00020$\u0012\u0004\u0012\u00020\u00170\"J\u001a\u0010C\u001a\u00020\u00172\u0012\u0010B\u001a\u000e\u0012\u0004\u0012\u00020$\u0012\u0004\u0012\u00020\u00170\"J\u0012\u0010D\u001a\u00020\u00172\u0008\u0010E\u001a\u0004\u0018\u00010\u0001H\u0002J\u000e\u0010F\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u0010J\u000e\u0010G\u001a\u00020\u00172\u0006\u0010\u000f\u001a\u00020\u0010J\u0008\u0010H\u001a\u0004\u0018\u00010\u001fJ\u0006\u0010I\u001a\u00020\u0017J\u0010\u0010J\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u000f\u001a\u00020\u0010J*\u0010K\u001a\u00020<2\u0006\u0010\u000f\u001a\u00020\u00102\u001a\u0010L\u001a\u0016\u0012\u0004\u0012\u00020\u001b\u0012\u0006\u0012\u0004\u0018\u00010\u001d\u0012\u0004\u0012\u00020\u00170MJ\u0010\u0010N\u001a\u00020\u00172\u0008\u0010O\u001a\u0004\u0018\u00010\u001dJ\u0010\u0010P\u001a\u00020\u00172\u0006\u0010Q\u001a\u00020\u001bH\u0002J\u0006\u0010R\u001a\u00020<J\u0006\u0010S\u001a\u00020<R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010 \u001a\u0016\u0012\u0012\u0012\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u001d\u0012\u0004\u0012\u00020\u00170\"0!X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010#\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020$\u0012\u0004\u0012\u00020\u00170\"0!X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020(X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020*X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020.X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u00101\u001a\u000202\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00083\u00104\u00a8\u0006V"
    }
    d2 = {
        "Lcom/gunes/tv/GhostGeckoRuntimeManager;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "EXTENSION_LOCATION",
        "EXTENSION_ID",
        "NATIVE_BRIDGE_NAME",
        "PREFS_BROWSER_ZOOM",
        "KEY_WEB_ZOOM_PERCENT",
        "GECKO_SCALE_CONFIG_FILENAME",
        "currentZoomPercent",
        "",
        "getSavedZoomPercent",
        "context",
        "Landroid/content/Context;",
        "computeEffectiveScaleParams",
        "Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;",
        "zoomPercent",
        "writeGeckoScaleConfigFile",
        "Ljava/io/File;",
        "applyNativeGeckoZoomLive",
        "",
        "setSavedZoomPercent",
        "percent",
        "runtime",
        "Lorg/mozilla/geckoview/GeckoRuntime;",
        "installedExtension",
        "Lorg/mozilla/geckoview/WebExtension;",
        "prewarmedHomeSession",
        "Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;",
        "pendingExtensionCallbacks",
        "Ljava/util/concurrent/CopyOnWriteArrayList;",
        "Lkotlin/Function1;",
        "activeListeners",
        "Lorg/json/JSONObject;",
        "activePort",
        "Lorg/mozilla/geckoview/WebExtension$Port;",
        "mainHandler",
        "Landroid/os/Handler;",
        "extensionEventScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "activeExtractorCount",
        "Ljava/util/concurrent/atomic/AtomicInteger;",
        "lastMediaSessionNotifyMs",
        "",
        "postToExtension",
        "payload",
        "sharedMessageDelegate",
        "Lorg/mozilla/geckoview/WebExtension$MessageDelegate;",
        "getSharedMessageDelegate",
        "()Lorg/mozilla/geckoview/WebExtension$MessageDelegate;",
        "pushRemoteConfigToExtension",
        "resetExtensionSession",
        "updateAdBlockLevel",
        "level",
        "pauseAllWebMedia",
        "setAggressiveExtractorMode",
        "enabled",
        "",
        "notifyMediaSessionActive",
        "pageUrl",
        "durationSec",
        "triggerMediaScan",
        "registerListener",
        "listener",
        "unregisterListener",
        "dispatchExtensionMessage",
        "message",
        "resolveLocalizedBrowserHomeUrl",
        "warmUpHomeSession",
        "consumePrewarmedHomeSession",
        "shutdown",
        "getOrCreateRuntime",
        "withExtensionReady",
        "onReady",
        "Lkotlin/Function2;",
        "attachSessionExtensionDelegate",
        "extension",
        "installBuiltInGhostExtension",
        "geckoRuntime",
        "isReady",
        "isExtensionReady",
        "GeckoScaleParams",
        "PrewarmedHomeSession",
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

.field private static final EXTENSION_ID:Ljava/lang/String; = "ghost-sniffer@gunestv.internal"

.field private static final EXTENSION_LOCATION:Ljava/lang/String; = "resource://android/assets/ghost_sniffer_ext/"

.field private static final GECKO_SCALE_CONFIG_FILENAME:Ljava/lang/String; = "geckoview-scale-config.yaml"

.field public static final INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

.field public static final KEY_WEB_ZOOM_PERCENT:Ljava/lang/String; = "web_zoom_percent"

.field private static final NATIVE_BRIDGE_NAME:Ljava/lang/String; = "gunesGhostBridge"

.field public static final PREFS_BROWSER_ZOOM:Ljava/lang/String; = "browser_zoom_prefs"

.field private static final TAG:Ljava/lang/String; = "GhostGeckoEngine"

.field private static final activeExtractorCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final activeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lkotlin/jvm/functions/Function1<",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile activePort:Lorg/mozilla/geckoview/WebExtension$Port;

.field private static volatile currentZoomPercent:I

.field private static final extensionEventScope:Lkotlinx/coroutines/CoroutineScope;

.field private static volatile installedExtension:Lorg/mozilla/geckoview/WebExtension;

.field private static volatile lastMediaSessionNotifyMs:J

.field private static final mainHandler:Landroid/os/Handler;

.field private static final pendingExtensionCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lkotlin/jvm/functions/Function1<",
            "Lorg/mozilla/geckoview/WebExtension;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile prewarmedHomeSession:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

.field private static volatile runtime:Lorg/mozilla/geckoview/GeckoRuntime;

.field private static final sharedMessageDelegate:Lorg/mozilla/geckoview/WebExtension$MessageDelegate;


# direct methods
.method public static synthetic $r8$lambda$4MKXwKaZeETmbHAdWoP-NzAyoSs(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->installBuiltInGhostExtension$lambda$0(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method public static synthetic $r8$lambda$f2ORGD8INbxs_HFFms5ksHiY_oQ(Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->postToExtension$lambda$0(Lorg/json/JSONObject;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ffXJNi3_nprXUsXdtgRuuQaJ_PQ(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->warmUpHomeSession$lambda$0(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$n-Ht_GKEF1_FwEQTMgq6wrGfmfQ(Lkotlin/jvm/functions/Function2;Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebExtension;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->withExtensionReady$lambda$0(Lkotlin/jvm/functions/Function2;Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebExtension;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sKSessvqfzuYTA-UthDua1ytM1M(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->installBuiltInGhostExtension$lambda$1(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$w5-vnihAidFrUSKwVbjkGXyJm3Y(I)I
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->setAggressiveExtractorMode$lambda$0(I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;

    invoke-direct {v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;-><init>()V

    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    const/16 v0, 0x50

    .line 60
    sput v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->currentZoomPercent:I

    .line 179
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->pendingExtensionCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 180
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 185
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->mainHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 186
    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->extensionEventScope:Lkotlinx/coroutines/CoroutineScope;

    .line 187
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activeExtractorCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 205
    new-instance v0, Lcom/gunes/tv/GhostGeckoRuntimeManager$sharedMessageDelegate$1;

    invoke-direct {v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager$sharedMessageDelegate$1;-><init>()V

    check-cast v0, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->sharedMessageDelegate:Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$dispatchExtensionMessage(Lcom/gunes/tv/GhostGeckoRuntimeManager;Ljava/lang/Object;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->dispatchExtensionMessage(Ljava/lang/Object;)V

    return-void
.end method

.method public static final synthetic access$getActiveExtractorCount$p()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    .line 50
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activeExtractorCount:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method public static final synthetic access$getActiveListeners$p()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1

    .line 50
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public static final synthetic access$getActivePort$p()Lorg/mozilla/geckoview/WebExtension$Port;
    .locals 1

    .line 50
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activePort:Lorg/mozilla/geckoview/WebExtension$Port;

    return-object v0
.end method

.method public static final synthetic access$getPrewarmedHomeSession$p()Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;
    .locals 1

    .line 50
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->prewarmedHomeSession:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    return-object v0
.end method

.method public static final synthetic access$postToExtension(Lcom/gunes/tv/GhostGeckoRuntimeManager;Lorg/json/JSONObject;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->postToExtension(Lorg/json/JSONObject;)V

    return-void
.end method

.method public static final synthetic access$setActivePort$p(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0

    .line 50
    sput-object p0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activePort:Lorg/mozilla/geckoview/WebExtension$Port;

    return-void
.end method

.method public static final synthetic access$setPrewarmedHomeSession$p(Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;)V
    .locals 0

    .line 50
    sput-object p0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->prewarmedHomeSession:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    return-void
.end method

.method private final applyNativeGeckoZoomLive(Landroid/content/Context;I)V
    .locals 7

    const-string/jumbo v0, "\ud83d\udd0d Gecko C++ motor \u00f6l\u00e7e\u011fi g\u00fcncellendi: %"

    .line 116
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->computeEffectiveScaleParams(Landroid/content/Context;I)Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;

    move-result-object v1

    .line 117
    sget-object v2, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;->getEffDensity()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%.2f"

    invoke-static {v2, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "format(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 118
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->writeGeckoScaleConfigFile(Landroid/content/Context;I)Ljava/io/File;

    .line 120
    :try_start_0
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p1, p0

    check-cast p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;

    .line 121
    const-string p1, "org.mozilla.gecko.GeckoAppShell"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v3, 0x0

    .line 122
    :try_start_1
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 123
    const-string/jumbo v5, "sDensity"

    invoke-virtual {p1, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 124
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 125
    invoke-virtual {v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;->getEffDensity()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 126
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 122
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v5

    :try_start_2
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v5}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 127
    :goto_0
    :try_start_3
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 128
    const-string/jumbo v5, "sDensityDpi"

    invoke-virtual {p1, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 129
    invoke-virtual {p1, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 130
    invoke-virtual {v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;->getEffDpi()I

    move-result v4

    invoke-virtual {p1, v3, v4}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 131
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 127
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 131
    :goto_1
    invoke-static {p1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object p1

    .line 120
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    :goto_2
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-eqz p1, :cond_0

    .line 135
    :try_start_5
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p1, p0

    check-cast p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;

    .line 136
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v3, 0x2

    invoke-direct {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 137
    const-string v3, "layout.css.devPixelsPerPx"

    invoke-virtual {p1, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    const-string v3, "browser.viewport.desktopWidth"

    invoke-virtual {v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;->getDesktopWidth()I

    move-result v4

    invoke-virtual {p1, v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 139
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v3

    .line 140
    const-string v4, "GeckoView:SetDefaultPrefs"

    invoke-virtual {v3, v4, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 142
    const-string p1, "GhostGeckoEngine"

    .line 143
    invoke-virtual {v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;->getDesktopWidth()I

    move-result v3

    invoke-virtual {v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;->getEffDpi()I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " (devPixelsPerPx="

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", desktopWidth="

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", dpi="

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 141
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 144
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 135
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    :goto_3
    return-void
.end method

.method private final computeEffectiveScaleParams(Landroid/content/Context;I)Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;
    .locals 6

    .line 78
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 79
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v3

    const/4 v3, 0x0

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_1

    :cond_1
    const/high16 v1, 0x40000000    # 2.0f

    .line 80
    :goto_1
    iget v2, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    const/16 v5, 0x50

    if-le v4, v5, :cond_2

    move-object v3, v2

    :cond_2
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_3
    const/16 v2, 0x140

    :goto_2
    const/16 v3, 0x1e

    const/16 v4, 0x96

    .line 81
    invoke-static {p2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    int-to-float p2, p2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr p2, v3

    mul-float/2addr v1, p2

    const v3, 0x3e99999a    # 0.3f

    const/high16 v4, 0x40900000    # 4.5f

    .line 82
    invoke-static {v1, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    int-to-float v2, v2

    mul-float/2addr v2, p2

    float-to-double v2, v2

    .line 83
    invoke-static {v2, v3}, Ljava/lang/Math;->rint(D)D

    move-result-wide v2

    double-to-float v2, v2

    float-to-int v2, v2

    const/16 v3, 0x30

    const/16 v4, 0x280

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    const/high16 v3, 0x44750000    # 980.0f

    div-float/2addr v3, p2

    float-to-double v3, v3

    .line 89
    invoke-static {v3, v4}, Ljava/lang/Math;->rint(D)D

    move-result-wide v3

    double-to-float p2, v3

    float-to-int p2, p2

    .line 90
    sget-object v3, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {v3, p1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result p1

    const/16 v3, 0x28a

    if-eqz p1, :cond_4

    .line 91
    iget p1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v0, 0x3d4

    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v1

    float-to-double v4, p1

    .line 92
    invoke-static {v4, v5}, Ljava/lang/Math;->rint(D)D

    move-result-wide v4

    double-to-float p1, v4

    float-to-int p1, p1

    .line 93
    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 p2, 0xf00

    invoke-static {p1, v3, p2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    goto :goto_3

    :cond_4
    const/16 p1, 0xd48

    .line 95
    invoke-static {p2, v3, p1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    .line 97
    :goto_3
    new-instance p2, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;

    invoke-direct {p2, v1, v2, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;-><init>(FII)V

    return-object p2
.end method

.method private final dispatchExtensionMessage(Ljava/lang/Object;)V
    .locals 6

    .line 308
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->extensionEventScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/GhostGeckoRuntimeManager$dispatchExtensionMessage$1;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/gunes/tv/GhostGeckoRuntimeManager$dispatchExtensionMessage$1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    move-object v3, v1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final installBuiltInGhostExtension(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 2

    .line 505
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoRuntime;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;

    move-result-object p1

    .line 506
    const-string/jumbo v0, "resource://android/assets/ghost_sniffer_ext/"

    const-string v1, "ghost-sniffer@gunestv.internal"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/WebExtensionController;->ensureBuiltIn(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 508
    new-instance v0, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda4;-><init>()V

    .line 526
    new-instance v1, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda5;-><init>()V

    .line 507
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method private static final installBuiltInGhostExtension$lambda$0(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    if-eqz p0, :cond_0

    .line 510
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->sharedMessageDelegate:Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    const-string v1, "gunesGhostBridge"

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/WebExtension;->setMessageDelegate(Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V

    .line 511
    sput-object p0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->installedExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 512
    const-string v0, "GhostGeckoEngine"

    const-string/jumbo v1, "\ud83d\udd75\ufe0f Dahili Hayalet WebExtension aktif: ghost-sniffer@gunestv.internal"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->pendingExtensionCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 514
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 515
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function1;

    .line 516
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-interface {v1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 519
    :cond_0
    sget-object p0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->pendingExtensionCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;

    move-object v0, p0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 520
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 521
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function1;

    .line 522
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    return-void
.end method

.method private static final installBuiltInGhostExtension$lambda$1(Ljava/lang/Throwable;)V
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 527
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WebExtension kurulum hatas\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GhostGeckoEngine"

    invoke-static {v2, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 528
    sget-object p0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->pendingExtensionCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;

    move-object v1, p0

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 529
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 530
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function1;

    .line 531
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static synthetic notifyMediaSessionActive$default(Lcom/gunes/tv/GhostGeckoRuntimeManager;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    .line 278
    const-string p1, ""

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/4 p2, 0x0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->notifyMediaSessionActive(Ljava/lang/String;I)V

    return-void
.end method

.method private final postToExtension(Lorg/json/JSONObject;)V
    .locals 2

    .line 193
    new-instance v0, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda0;-><init>(Lorg/json/JSONObject;)V

    .line 198
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 199
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 201
    :cond_0
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->mainHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final postToExtension$lambda$0(Lorg/json/JSONObject;)V
    .locals 1

    .line 194
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 195
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activePort:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 194
    :goto_0
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final setAggressiveExtractorMode$lambda$0(I)I
    .locals 1

    add-int/lit8 p0, p0, -0x1

    const/4 v0, 0x0

    .line 270
    invoke-static {p0, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    return p0
.end method

.method private static final warmUpHomeSession$lambda$0(Landroid/content/Context;)V
    .locals 8

    .line 361
    const-string v0, "GhostGeckoEngine"

    .line 0
    const-string/jumbo v1, "\u26a1 Web ba\u015flang\u0131\u00e7 oturumu arka planda \u0131s\u0131t\u0131ld\u0131: "

    .line 361
    sget-object v2, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 362
    sget-object v3, Lcom/gunes/tv/GhostGeckoRuntimeManager;->prewarmedHomeSession:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    if-eqz v3, :cond_0

    .line 363
    invoke-virtual {v3}, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->getSession()Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v3

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v3

    if-nez v3, :cond_2

    .line 364
    :cond_0
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2, p0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->getOrCreateRuntime(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 365
    :cond_1
    invoke-virtual {v2, p0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->resolveLocalizedBrowserHomeUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 366
    new-instance v4, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;-><init>()V

    const/4 v5, 0x0

    .line 367
    invoke-virtual {v4, v5}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->usePrivateMode(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v4

    const/4 v6, 0x1

    .line 368
    invoke-virtual {v4, v6}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->userAgentMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v4

    .line 369
    invoke-virtual {v4, v6}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->viewportMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v4

    .line 370
    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->build()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v4

    const-string v7, "build(...)"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 371
    new-instance v7, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v7, v4}, Lorg/mozilla/geckoview/GeckoSession;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    .line 372
    invoke-virtual {v7}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v4

    invoke-virtual {v4, v6}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUseTrackingProtection(Z)V

    .line 374
    new-instance v4, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    invoke-direct {v4, v7, p0, v5}, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Z)V

    .line 375
    new-instance v5, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1;

    invoke-direct {v5, v4}, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1;-><init>(Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;)V

    check-cast v5, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;

    invoke-virtual {v7, v5}, Lorg/mozilla/geckoview/GeckoSession;->setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V

    .line 385
    new-instance v5, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$2;

    invoke-direct {v5, v4, v2}, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$2;-><init>(Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;Lcom/gunes/tv/GhostGeckoRuntimeManager;)V

    check-cast v5, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    invoke-virtual {v7, v5}, Lorg/mozilla/geckoview/GeckoSession;->setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    .line 393
    invoke-virtual {v7, v3}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 394
    invoke-virtual {v7, v6}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 395
    invoke-virtual {v7, p0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 396
    sput-object v4, Lcom/gunes/tv/GhostGeckoRuntimeManager;->prewarmedHomeSession:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    .line 397
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    :cond_2
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 361
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 398
    :goto_1
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 399
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Web ba\u015flang\u0131\u00e7 oturumu \u0131s\u0131t\u0131lamad\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method private static final withExtensionReady$lambda$0(Lkotlin/jvm/functions/Function2;Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebExtension;)Lkotlin/Unit;
    .locals 0

    .line 489
    invoke-interface {p0, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 490
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final writeGeckoScaleConfigFile(Landroid/content/Context;I)Ljava/io/File;
    .locals 7

    const-string v0, "  browser.viewport.desktopWidth: "

    const-string v1, "  layout.css.devPixelsPerPx: \""

    const-string v2, "prefs:\n"

    .line 101
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/gunes/tv/GhostGeckoRuntimeManager;

    .line 102
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->computeEffectiveScaleParams(Landroid/content/Context;I)Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;

    move-result-object p2

    .line 103
    sget-object v3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%.2f"

    invoke-virtual {p2}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;->getEffDensity()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x1

    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "format(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 104
    new-instance v4, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v5, "geckoview-scale-config.yaml"

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 105
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    invoke-virtual {p2}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;->getDesktopWidth()I

    move-result p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 110
    sget-object p2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v4, p1, p2}, Lkotlin/io/FilesKt;->writeText(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    .line 101
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 112
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    check-cast p1, Ljava/io/File;

    return-object p1
.end method


# virtual methods
.method public final attachSessionExtensionDelegate(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    if-nez p1, :cond_0

    .line 496
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->installedExtension:Lorg/mozilla/geckoview/WebExtension;

    if-nez p1, :cond_0

    goto :goto_1

    .line 497
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;

    .line 498
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->sharedMessageDelegate:Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    const-string v1, "gunesGhostBridge"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/WebExtension;->setMessageDelegate(Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V

    .line 499
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 497
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 499
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 500
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WebExtension delegate ba\u011flanamad\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GhostGeckoEngine"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method

.method public final declared-synchronized consumePrewarmedHomeSession()Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;
    .locals 3

    monitor-enter p0

    .line 411
    :try_start_0
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->prewarmedHomeSession:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return-object v1

    .line 412
    :cond_0
    :try_start_1
    sput-object v1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->prewarmedHomeSession:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    .line 413
    invoke-virtual {v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->getSession()Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v2, :cond_1

    goto :goto_1

    .line 416
    :cond_1
    :try_start_2
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/GhostGeckoRuntimeManager;

    invoke-virtual {v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->getSession()Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_3
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_0
    move-object v0, v1

    .line 413
    :goto_1
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public final declared-synchronized getOrCreateRuntime(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 9

    const-string/jumbo v0, "\ud83e\udd8a GeckoRuntime ba\u015far\u0131yla ba\u015flat\u0131ld\u0131 (Firefox Ghost Engine, isTv="

    const-string v1, "GeckoRuntime ba\u015flat\u0131lamad\u0131: "

    monitor-enter p0

    :try_start_0
    const-string v2, "context"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 437
    sget-object v2, Lcom/gunes/tv/GhostGeckoRuntimeManager;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_0

    monitor-exit p0

    return-object v2

    .line 439
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 440
    sget-object v2, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2, p1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v2

    .line 441
    invoke-virtual {p0, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->getSavedZoomPercent(Landroid/content/Context;)I

    move-result v3

    .line 442
    invoke-direct {p0, p1, v3}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->computeEffectiveScaleParams(Landroid/content/Context;I)Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;

    move-result-object v4

    .line 443
    invoke-direct {p0, p1, v3}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->writeGeckoScaleConfigFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v5

    .line 444
    new-instance v6, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;

    invoke-direct {v6}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;-><init>()V

    const/16 v7, 0x2e

    .line 445
    invoke-virtual {v6, v7}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->antiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;

    move-result-object v6

    const/4 v7, 0x1

    .line 446
    invoke-virtual {v6, v7}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->enhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;

    move-result-object v6

    const/4 v8, 0x4

    .line 447
    invoke-virtual {v6, v8}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->cookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;

    move-result-object v6

    .line 448
    invoke-virtual {v6}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v6

    const-string v8, "build(...)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 449
    new-instance v8, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    invoke-direct {v8}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;-><init>()V

    .line 450
    invoke-virtual {v8, v6}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->contentBlocking(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v6

    .line 451
    invoke-virtual {v6, v7}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v6

    const/4 v8, 0x0

    .line 452
    invoke-virtual {v6, v8}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->consoleOutput(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v6

    .line 453
    invoke-virtual {v6, v7}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->preferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v6

    .line 454
    invoke-virtual {v4}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;->getEffDensity()F

    move-result v7

    invoke-virtual {v6, v7}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->displayDensityOverride(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v6

    .line 455
    invoke-virtual {v4}, Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;->getEffDpi()I

    move-result v4

    invoke-virtual {v6, v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->displayDpiOverride(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 456
    invoke-virtual {v4, v8}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->automaticFontSizeAdjustment(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 457
    invoke-virtual {v4, v8}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->fontInflation(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    const-string v6, "fontInflation(...)"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v5, :cond_1

    .line 459
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 460
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->configFilePath(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    :cond_1
    if-eqz v2, :cond_2

    .line 466
    invoke-virtual {v4, v8}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->useMaxScreenDepth(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    .line 469
    :cond_2
    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v4

    const-string v5, "build(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 470
    invoke-static {p1, v4}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v4

    const-string v5, "create(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 471
    sput-object v4, Lcom/gunes/tv/GhostGeckoRuntimeManager;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 472
    invoke-direct {p0, p1, v3}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->applyNativeGeckoZoomLive(Landroid/content/Context;I)V

    .line 473
    invoke-direct {p0, v4}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->installBuiltInGhostExtension(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 474
    const-string p1, "GhostGeckoEngine"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 477
    :try_start_2
    const-string v0, "GhostGeckoEngine"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 v4, 0x0

    .line 438
    :goto_0
    monitor-exit p0

    return-object v4

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public final getSavedZoomPercent(Landroid/content/Context;)I
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 70
    sget-object v0, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x50

    goto :goto_0

    :cond_0
    const/16 v0, 0x64

    .line 71
    :goto_0
    const-string v1, "browser_zoom_prefs"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 72
    const-string/jumbo v1, "web_zoom_percent"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/16 v0, 0x1e

    const/16 v1, 0x96

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    .line 73
    sput p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->currentZoomPercent:I

    return p1
.end method

.method public final getSharedMessageDelegate()Lorg/mozilla/geckoview/WebExtension$MessageDelegate;
    .locals 1

    .line 205
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->sharedMessageDelegate:Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    return-object v0
.end method

.method public final isExtensionReady()Z
    .locals 1

    .line 538
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->installedExtension:Lorg/mozilla/geckoview/WebExtension;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isReady()Z
    .locals 1

    .line 537
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final notifyMediaSessionActive(Ljava/lang/String;I)V
    .locals 7

    const-string v0, "pageUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 279
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 280
    sget-wide v3, Lcom/gunes/tv/GhostGeckoRuntimeManager;->lastMediaSessionNotifyMs:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x5dc

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    return-void

    .line 281
    :cond_0
    sput-wide v1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->lastMediaSessionNotifyMs:J

    .line 282
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 283
    const-string/jumbo v2, "type"

    const-string v3, "media_session_active"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 284
    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 285
    const-string p1, "durationSec"

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 282
    invoke-direct {p0, v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->postToExtension(Lorg/json/JSONObject;)V

    return-void
.end method

.method public final pauseAllWebMedia()V
    .locals 3

    .line 261
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 262
    const-string/jumbo v1, "type"

    const-string v2, "pause_all_media"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 261
    invoke-direct {p0, v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->postToExtension(Lorg/json/JSONObject;)V

    return-void
.end method

.method public final pushRemoteConfigToExtension()V
    .locals 3

    .line 239
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;

    .line 240
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteResolverManager;->getBrowserRulesJsonObject()Lorg/json/JSONObject;

    move-result-object v0

    .line 241
    const-string v1, "browser_zoom_percent"

    sget v2, Lcom/gunes/tv/GhostGeckoRuntimeManager;->currentZoomPercent:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 242
    invoke-direct {p0, v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->postToExtension(Lorg/json/JSONObject;)V

    .line 243
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 239
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final registerListener(Lkotlin/jvm/functions/Function1;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 296
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 297
    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public final resetExtensionSession()V
    .locals 3

    .line 247
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 248
    const-string/jumbo v1, "type"

    const-string/jumbo v2, "reset_session"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 249
    const-string v1, "action"

    const-string/jumbo v2, "reset"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 247
    invoke-direct {p0, v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->postToExtension(Lorg/json/JSONObject;)V

    return-void
.end method

.method public final resolveLocalizedBrowserHomeUrl(Landroid/content/Context;)Ljava/lang/String;
    .locals 17

    move-object/from16 v0, p1

    const-string v1, "context"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 338
    sget-object v1, Lcom/gunes/tv/AppLanguageManager;->INSTANCE:Lcom/gunes/tv/AppLanguageManager;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppLanguageManager;->getSavedLanguageTag(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 339
    const-string/jumbo v2, "system"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string/jumbo v3, "toLowerCase(...)"

    if-eqz v2, :cond_1

    .line 340
    invoke-static {}, Landroidx/appcompat/app/AppCompatDelegate;->getApplicationLocales()Landroidx/core/os/LocaleListCompat;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/core/os/LocaleListCompat;->get(I)Ljava/util/Locale;

    move-result-object v1

    .line 341
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    if-nez v1, :cond_0

    move-object v1, v0

    .line 342
    :cond_0
    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getLanguage(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 344
    :cond_1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 348
    :goto_0
    const-string v15, "az"

    const-string v16, "ka"

    const-string/jumbo v1, "tr"

    const-string v2, "en"

    const-string v3, "fr"

    const-string v4, "de"

    const-string v5, "es"

    const-string v6, "it"

    const-string/jumbo v7, "pt"

    const-string/jumbo v8, "sv"

    const-string v9, "bg"

    const-string/jumbo v10, "ro"

    const-string v11, "nl"

    const-string v12, "el"

    const-string v13, "ja"

    const-string/jumbo v14, "ru"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v1

    .line 346
    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    .line 350
    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    const-string/jumbo v0, "tr"

    .line 351
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "resource://android/assets/browser_home.html#lang="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final setAggressiveExtractorMode(Z)V
    .locals 3

    if-eqz p1, :cond_0

    .line 268
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activeExtractorCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p1

    goto :goto_0

    .line 270
    :cond_0
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activeExtractorCount:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->updateAndGet(Ljava/util/function/IntUnaryOperator;)I

    move-result p1

    .line 272
    :goto_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 273
    const-string/jumbo v1, "type"

    const-string/jumbo v2, "set_extractor_mode"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-lez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 274
    :goto_1
    const-string v1, "aggressive"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 272
    invoke-direct {p0, v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->postToExtension(Lorg/json/JSONObject;)V

    return-void
.end method

.method public final setSavedZoomPercent(Landroid/content/Context;I)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x1e

    const/16 v1, 0x96

    .line 150
    invoke-static {p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    .line 151
    sput p2, Lcom/gunes/tv/GhostGeckoRuntimeManager;->currentZoomPercent:I

    .line 152
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 153
    const-string v0, "browser_zoom_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 154
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 155
    const-string/jumbo v1, "web_zoom_percent"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 156
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 157
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->applyNativeGeckoZoomLive(Landroid/content/Context;I)V

    .line 158
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 159
    const-string/jumbo v0, "type"

    const-string/jumbo v1, "set_zoom_level"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 160
    const-string/jumbo v0, "zoomPercent"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 158
    invoke-direct {p0, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->postToExtension(Lorg/json/JSONObject;)V

    return-void
.end method

.method public final shutdown()V
    .locals 2

    .line 422
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;

    .line 423
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->prewarmedHomeSession:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    .line 424
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->getSession()Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    :cond_0
    const/4 v0, 0x0

    .line 426
    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->prewarmedHomeSession:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    .line 427
    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activePort:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 428
    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->installedExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 429
    sget-object v1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoRuntime;->shutdown()V

    .line 430
    :cond_1
    sput-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 431
    const-string v0, "GhostGeckoEngine"

    const-string v1, "GeckoRuntime kapat\u0131ld\u0131 ve serbest b\u0131rak\u0131ld\u0131."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 422
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    return-void
.end method

.method public final triggerMediaScan()V
    .locals 3

    .line 290
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 291
    const-string/jumbo v1, "type"

    const-string/jumbo v2, "trigger_media_scan"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 290
    invoke-direct {p0, v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->postToExtension(Lorg/json/JSONObject;)V

    return-void
.end method

.method public final unregisterListener(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 302
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->activeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final updateAdBlockLevel(Ljava/lang/String;)V
    .locals 4

    const-string v0, "level"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 254
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 255
    const-string/jumbo v2, "type"

    const-string/jumbo v3, "set_adblock_level"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 256
    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 254
    invoke-direct {p0, v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->postToExtension(Lorg/json/JSONObject;)V

    return-void
.end method

.method public final warmUpHomeSession(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 359
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 360
    new-instance v0, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;)V

    .line 402
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 403
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 405
    :cond_0
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->mainHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final withExtensionReady(Landroid/content/Context;Lkotlin/jvm/functions/Function2;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lorg/mozilla/geckoview/GeckoRuntime;",
            "-",
            "Lorg/mozilla/geckoview/WebExtension;",
            "Lkotlin/Unit;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onReady"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 483
    invoke-virtual {p0, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->getOrCreateRuntime(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 484
    :cond_0
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->installedExtension:Lorg/mozilla/geckoview/WebExtension;

    if-eqz v0, :cond_1

    .line 486
    invoke-interface {p2, p1, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 488
    :cond_1
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->pendingExtensionCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p2, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda3;-><init>(Lkotlin/jvm/functions/Function2;Lorg/mozilla/geckoview/GeckoRuntime;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    const/4 p1, 0x1

    return p1
.end method
