.class public Lorg/mozilla/geckoview/WebExtensionController;
.super Ljava/lang/Object;
.source "WebExtensionController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;,
        Lorg/mozilla/geckoview/WebExtensionController$Message;,
        Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$Internals;,
        Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;,
        Lorg/mozilla/geckoview/WebExtensionController$EnableSource;,
        Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;,
        Lorg/mozilla/geckoview/WebExtensionController$EnableSources;,
        Lorg/mozilla/geckoview/WebExtensionController$InstallationMethod;,
        Lorg/mozilla/geckoview/WebExtensionController$DelegateController;
    }
.end annotation


# static fields
.field public static final INSTALLATION_METHOD_FROM_FILE:Ljava/lang/String; = "install-from-file"

.field public static final INSTALLATION_METHOD_MANAGER:Ljava/lang/String; = "manager"

.field public static final INSTALLATION_METHOD_ONBOARDING:Ljava/lang/String; = "onboarding"

.field private static final LOGTAG:Ljava/lang/String; = "WebExtension"


# instance fields
.field private mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

.field private mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

.field final mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

.field private final mDownloads:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/geckoview/WebExtension$Download;",
            ">;"
        }
    .end annotation
.end field

.field private mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

.field private mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

.field private mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

.field private final mListener:Lorg/mozilla/geckoview/WebExtension$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/WebExtension$Listener<",
            "Lorg/mozilla/geckoview/WebExtension$TabDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingDownload:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingMessages:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingNewTab:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;


# direct methods
.method public static synthetic $r8$lambda$2h4uBaIsIQW_H9aMaGXVgLhe6HE(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$installBuiltIn$4(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$EFbL9jJ5422BVWLgbQhY2If8fEc(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->listFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Hb3gRvxesQdMSHuq2p-g2Pm2Jzw(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$handleMessage$10(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KCAgLUNMETRrNWxBwoLOL2vN0iA(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$removeOptionalPermissions$3(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LUeLgvWvSIrnNVxkJXXu7saAvJU(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$disable$8(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Sadz7tvaQ0INLUcOz5V95_gHilg(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$update$9(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$YbUh2fSuaieuhwIikQsvcnHEa7o(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$newTab$16(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ZURVWy1Ful4kk-4ih-kHprI-s2I(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$ensureBuiltIn$5(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$pL6B4RmOHajiLrld9Q0L5HpRYHA(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$enable$7(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qJcQgDrC8GeGUCZKhvoY12dfvgc(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$addOptionalPermissions$2(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qaDkU_QBHn3NADgsuDJVEOHC8K0(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$setAllowedInPrivateBrowsing$1(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rxMhSsn1Z2wyBuQ4lu_2mwNg3kI(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$uninstall$6(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yodSLcHGX_ynqvQAXetgoKELudc(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$install$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmListener(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingBrowsingData(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/gecko/MultiMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingDownload(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/gecko/MultiMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lorg/mozilla/gecko/MultiMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingNewTab(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/gecko/MultiMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lorg/mozilla/gecko/MultiMap;

    return-object p0
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 2

    .line 1006
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;-><init>(Lorg/mozilla/geckoview/WebExtensionController-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    .line 121
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$Internals;

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/WebExtensionController$Internals;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtensionController-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 236
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$1;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 1007
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 1008
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    .line 1009
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lorg/mozilla/gecko/MultiMap;

    .line 1010
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    .line 1011
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lorg/mozilla/gecko/MultiMap;

    .line 1012
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->setObserver(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;)V

    .line 1013
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    return-void
.end method

.method private actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;
    .locals 0

    if-nez p2, :cond_0

    .line 1796
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object p1

    return-object p1

    .line 1799
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object p1

    return-object p1
.end method

.method private actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V
    .locals 4

    if-nez p2, :cond_0

    goto :goto_0

    .line 1810
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, v0}, Lorg/mozilla/geckoview/WebExtensionController;->actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1815
    :cond_1
    new-instance v1, Lorg/mozilla/geckoview/WebExtension$Action;

    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v3, "action"

    .line 1816
    invoke-virtual {v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    invoke-direct {v1, p3, v2, p2}, Lorg/mozilla/geckoview/WebExtension$Action;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/WebExtension;)V

    const/4 v2, 0x1

    if-ne p3, v2, :cond_2

    .line 1818
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, p2, p1, v1}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onBrowserAction(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$Action;)V

    return-void

    :cond_2
    const/4 v2, 0x2

    if-ne p3, v2, :cond_3

    .line 1820
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, p2, p1, v1}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onPageAction(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$Action;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private browsingDataClear(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1423
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1425
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1429
    :cond_0
    iget-object p2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "since"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 1430
    iget-object p2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v3, "dataType"

    invoke-virtual {p2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1433
    const-string v3, "downloads"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1434
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearDownloads(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1435
    :cond_1
    const-string v3, "formData"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1436
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearFormData(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1437
    :cond_2
    const-string v3, "history"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1438
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearHistory(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1439
    :cond_3
    const-string v3, "passwords"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1440
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearPasswords(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1445
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void

    .line 1442
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Illegal clear data type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private connect(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 2

    const-wide/16 v0, -0x1

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    .line 1722
    iget-object p1, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string p2, "Missing portId."

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void

    .line 1726
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-direct {v0, p1, p2, p3, p5}, Lorg/mozilla/geckoview/WebExtension$Port;-><init>(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtension$MessageSender;)V

    .line 1728
    iget-object p2, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    invoke-direct {p0, p1, p5, p2}, Lorg/mozilla/geckoview/WebExtensionController;->getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object p2

    if-nez p2, :cond_1

    .line 1730
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    new-instance p3, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    iget-object v0, p5, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    iget-object p5, p5, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p3, p1, v0, p5}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-virtual {p2, p3, p4}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1735
    :cond_1
    invoke-interface {p2, v0}, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;->onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 1736
    iget-object p1, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method private extensionFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 1768
    const-string v0, "extensionId"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1769
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->get(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private fromBundle(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$MessageSender;
    .locals 11

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1607
    :cond_0
    const-string v1, "envType"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1610
    const-string v2, "content_child"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    const/4 v1, 0x2

    move v9, v1

    goto :goto_0

    .line 1612
    :cond_1
    const-string v2, "addon_child"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v9, v4

    goto :goto_0

    :cond_2
    move v9, v3

    :goto_0
    if-nez v9, :cond_3

    return-object v0

    .line 1627
    :cond_3
    const-string/jumbo v1, "url"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz p3, :cond_9

    if-ne v9, v4, :cond_4

    goto :goto_3

    .line 1638
    :cond_4
    const-string v2, "frameId"

    invoke-virtual {p2, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_5

    invoke-virtual {p2, v2, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-eq v5, v6, :cond_5

    move v5, v4

    goto :goto_1

    :cond_5
    move v5, v3

    .line 1639
    :goto_1
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v5, :cond_8

    if-nez v1, :cond_6

    goto :goto_2

    .line 1651
    :cond_6
    invoke-virtual {p2, v2, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    if-nez p2, :cond_7

    move v3, v4

    :cond_7
    move v10, v3

    goto :goto_4

    :cond_8
    :goto_2
    return-object v0

    :cond_9
    :goto_3
    move v10, v4

    .line 1654
    :goto_4
    new-instance v5, Lorg/mozilla/geckoview/WebExtension$MessageSender;

    move-object v6, p1

    move-object v7, p3

    invoke-direct/range {v5 .. v10}, Lorg/mozilla/geckoview/WebExtension$MessageSender;-><init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;IZ)V

    return-object v5
.end method

.method private getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;
    .locals 4

    .line 1661
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    iget-wide v0, v0, Lorg/mozilla/geckoview/WebExtension;->flags:J

    const-wide/16 v2, 0x1

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget v0, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 1663
    const-string p1, "This NativeApp can\'t receive messages from Content Scripts."

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-object v1

    .line 1669
    :cond_0
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz p3, :cond_1

    .line 1670
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1673
    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object p3

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 1674
    invoke-virtual {p3, p2, p1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object p1

    return-object p1

    .line 1675
    :cond_1
    iget p3, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    const/4 v0, 0x1

    if-ne p3, v0, :cond_2

    .line 1676
    iget-object p3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    invoke-virtual {p3, p2, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object p1

    return-object p1

    :cond_2
    return-object v1
.end method

.method static getMenu(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension$Menu;",
            ">;>;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method private getSettings(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 1

    .line 1407
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1409
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1414
    :cond_0
    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onGetSettings()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    if-nez p2, :cond_1

    .line 1416
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string p2, "browsingData.settings is not supported"

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void

    .line 1419
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda11;-><init>()V

    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method private installPromptRequest(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 1159
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 1160
    const-string v1, "WebExtension"

    if-eqz v0, :cond_3

    const-string/jumbo v2, "webExtensionId"

    .line 1161
    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "locationURI"

    .line 1162
    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 1171
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/WebExtension;

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v2, v3, v0}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1173
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v0, :cond_1

    .line 1174
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Tried to install extension "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, v2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " but no delegate is registered"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1179
    :cond_1
    const-string v1, "permissions"

    .line 1181
    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const-string v3, "origins"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1180
    invoke-interface {v0, v2, v1, p1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onInstallPromptRequest(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    .line 1185
    :cond_2
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;-><init>()V

    .line 1186
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1185
    invoke-interface {p2, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void

    .line 1167
    :cond_3
    :goto_0
    const-string p1, "Missing webExtensionId or locationURI"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$addOptionalPermissions$2(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 754
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$closeTab$18(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1574
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1577
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "tabs.remove is not supported"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$disable$8(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 941
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$download$15(Lorg/mozilla/geckoview/WebExtension$DownloadInitData;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 1475
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->initData:Lorg/mozilla/geckoview/WebExtension$Download$Info;

    .line 1476
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtension$Download;->downloadInfoToBundle(Lorg/mozilla/geckoview/WebExtension$Download$Info;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 1477
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->download:Lorg/mozilla/geckoview/WebExtension$Download;

    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$Download;->id:I

    const-string v1, "id"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    return-object v0

    .line 1471
    :cond_0
    const-string p0, "WebExtension"

    const-string v0, "onDownload returned invalid null value"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1472
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "downloads.download is not supported"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$enable$7(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 918
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$ensureBuiltIn$5(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 845
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$getSettings$14(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1419
    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$handleMessage$10(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 1084
    const-string v0, "GeckoView:WebExtension:NewTab"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1085
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->newTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    return-void

    .line 1087
    :cond_0
    const-string v0, "GeckoView:WebExtension:UpdateTab"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1088
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->updateTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    return-void

    .line 1090
    :cond_1
    const-string v0, "GeckoView:WebExtension:CloseTab"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1091
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->closeTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    return-void

    .line 1093
    :cond_2
    const-string v0, "GeckoView:BrowserAction:Update"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 1094
    invoke-direct {p0, p2, p6, v1}, Lorg/mozilla/geckoview/WebExtensionController;->actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    return-void

    .line 1096
    :cond_3
    const-string v0, "GeckoView:PageAction:Update"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_4

    .line 1097
    invoke-direct {p0, p2, p6, v2}, Lorg/mozilla/geckoview/WebExtensionController;->actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    return-void

    .line 1099
    :cond_4
    const-string v0, "GeckoView:BrowserAction:OpenPopup"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1100
    invoke-direct {p0, p2, p6, v1}, Lorg/mozilla/geckoview/WebExtensionController;->openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    return-void

    .line 1102
    :cond_5
    const-string v0, "GeckoView:PageAction:OpenPopup"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1103
    invoke-direct {p0, p2, p6, v2}, Lorg/mozilla/geckoview/WebExtensionController;->openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    return-void

    .line 1105
    :cond_6
    const-string v0, "GeckoView:WebExtension:OpenOptionsPage"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1106
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->openOptionsPage(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    return-void

    .line 1108
    :cond_7
    const-string v0, "GeckoView:BrowsingData:GetSettings"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1109
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->getSettings(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    return-void

    .line 1111
    :cond_8
    const-string v0, "GeckoView:BrowsingData:Clear"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1112
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->browsingDataClear(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    return-void

    .line 1114
    :cond_9
    const-string v0, "GeckoView:WebExtension:Download"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1115
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->download(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    return-void

    .line 1117
    :cond_a
    const-string v0, "GeckoView:WebExtension:OptionalPrompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1118
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->optionalPrompt(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    return-void

    .line 1124
    :cond_b
    const-string v0, "nativeApp"

    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_c

    .line 1129
    const-string p1, "Missing nativeApp parameter."

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void

    .line 1133
    :cond_c
    const-string v1, "sender"

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    .line 1135
    invoke-direct {p0, p6, v2, p5}, Lorg/mozilla/geckoview/WebExtensionController;->fromBundle(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$MessageSender;

    move-result-object p6

    if-nez p6, :cond_e

    if-eqz p4, :cond_d

    .line 1145
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Could not find recipient for "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void

    :cond_d
    move-object p2, p0

    goto :goto_0

    .line 1150
    :cond_e
    const-string p4, "GeckoView:WebExtension:Connect"

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_f

    .line 1151
    const-string p1, "portId"

    const-wide/16 p4, -0x1

    invoke-virtual {p3, p1, p4, p5}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide p3

    move-object p1, p0

    move-object p5, p2

    move-object p2, v0

    invoke-direct/range {p1 .. p6}, Lorg/mozilla/geckoview/WebExtensionController;->connect(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V

    move-object p2, p1

    return-void

    :cond_f
    move-object p5, p2

    move-object p3, v0

    move-object p2, p0

    .line 1152
    const-string p4, "GeckoView:WebExtension:Message"

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 1153
    invoke-direct {p0, p3, p5, p6}, Lorg/mozilla/geckoview/WebExtensionController;->message(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V

    :cond_10
    :goto_0
    return-void
.end method

.method private synthetic lambda$install$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 649
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$installBuiltIn$4(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 810
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$installPromptRequest$11(Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1188
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1189
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPermissionsGranted:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "allow"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1190
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPrivateModeGranted:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    const-string v1, "privateBrowsingAllowed"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    return-object v0
.end method

.method private synthetic lambda$newTab$16(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p1, 0x0

    .line 1523
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 1526
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1530
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {p2, v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 1531
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 1527
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Must use an unopened GeckoSession instance"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$optionalPrompt$13(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1260
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1261
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/AllowOrDeny;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string v1, "allow"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    return-object v0
.end method

.method private synthetic lambda$removeOptionalPermissions$3(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 779
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$setAllowedInPrivateBrowsing$1(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 729
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$uninstall$6(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 867
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private synthetic lambda$update$9(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1001
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$updatePrompt$12(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1232
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1233
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/AllowOrDeny;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string v1, "allow"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    return-object v0
.end method

.method static synthetic lambda$updateTab$17(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1552
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1555
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "tabs.update is not supported"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private listFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 946
    const-string v0, "extensions"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 947
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 949
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 950
    new-instance v4, Lorg/mozilla/geckoview/WebExtension;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v4, v5, v3}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 951
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/WebExtensionController;->registerWebExtension(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private message(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 3

    .line 1741
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 1745
    :try_start_0
    iget-object v1, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v1}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "data"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1751
    invoke-direct {p0, p1, p3, v0}, Lorg/mozilla/geckoview/WebExtensionController;->getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object v2

    if-nez v2, :cond_0

    .line 1753
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    iget-object v2, p3, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    iget-object v2, v2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    iget-object p3, p3, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v1, p1, v2, p3}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-virtual {v0, v1, p2}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1758
    :cond_0
    invoke-interface {v2, p1, v1, p3}, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;->onMessage(Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$MessageSender;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    .line 1760
    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void

    .line 1764
    :cond_1
    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void

    :catch_0
    move-exception p1

    .line 1747
    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void
.end method

.method private onDisabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1309
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1310
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1314
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1315
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1316
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onDisabled(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private onDisabledProcessSpawning()V
    .locals 2

    .line 1397
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    if-nez v0, :cond_0

    .line 1398
    const-string v0, "WebExtension"

    const-string v1, "no extension process delegate registered"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1402
    :cond_0
    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;->onDisabledProcessSpawning()V

    return-void
.end method

.method private onDisabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1287
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1288
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1292
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1293
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1294
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onDisabling(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private onEnabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1331
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1332
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1336
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1337
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1338
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onEnabled(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private onEnabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1320
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1321
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1325
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1326
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1327
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onEnabling(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private onInstallationFailed(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    .line 1267
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1268
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1272
    :cond_0
    const-string v0, "error"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 1273
    const-string v1, "extension"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 1275
    const-string v2, "addonId"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1276
    const-string v3, "addonName"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1277
    const-string v4, "addonVersion"

    invoke-virtual {p1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz v1, :cond_1

    .line 1280
    new-instance v4, Lorg/mozilla/geckoview/WebExtension;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v4, v5, v1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 1282
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    new-instance v5, Lorg/mozilla/geckoview/WebExtension$InstallException;

    invoke-direct {v5, v0, v2, v3, p1}, Lorg/mozilla/geckoview/WebExtension$InstallException;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v4, v5}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstallationFailed(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$InstallException;)V

    return-void
.end method

.method private onInstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1375
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1376
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1380
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1381
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1382
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstalled(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private onInstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1364
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1365
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1369
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1370
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1371
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstalling(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private onOptionalPermissionsChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1298
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1299
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1303
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1304
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1305
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onOptionalPermissionsChanged(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private onReady(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1386
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1387
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1391
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1392
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1393
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onReady(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private onUninstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1353
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1354
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1358
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1359
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1360
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onUninstalled(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private onUninstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1342
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1343
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1347
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1348
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1349
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onUninstalling(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V
    .locals 3

    if-nez p2, :cond_0

    goto :goto_0

    .line 1780
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Action;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v2, "action"

    .line 1781
    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    invoke-direct {v0, p3, v1, p2}, Lorg/mozilla/geckoview/WebExtension$Action;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1782
    iget-object p3, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "popupUri"

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1784
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/WebExtensionController;->actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object p1

    if-nez p1, :cond_1

    :goto_0
    return-void

    .line 1789
    :cond_1
    invoke-interface {p1, p2, v0}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onOpenPopup(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$Action;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1790
    invoke-virtual {v0, p1, p3}, Lorg/mozilla/geckoview/WebExtension$Action;->openPopup(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;)V

    return-void
.end method

.method private optionalPrompt(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 1239
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v0, :cond_0

    .line 1240
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Tried to request optional permissions for extension "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " but no delegate is registered"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WebExtension"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1248
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1249
    const-string v1, "permissions"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1250
    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    const-string v2, "origins"

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1251
    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 1252
    invoke-interface {v2, p2, v0, v1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onOptionalPrompt(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    if-nez p2, :cond_1

    return-void

    .line 1257
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda7;-><init>()V

    .line 1258
    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1257
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method private updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 6

    .line 1196
    const-string v0, "currentlyInstalled"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 1197
    const-string v1, "updatedExtension"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 1198
    const-string v2, "newPermissions"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1199
    const-string v3, "newOrigins"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1200
    const-string v3, "WebExtension"

    if-eqz v0, :cond_3

    if-nez v1, :cond_0

    goto :goto_0

    .line 1209
    :cond_0
    new-instance v4, Lorg/mozilla/geckoview/WebExtension;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v4, v5, v0}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1212
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v5, v1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1215
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v1, :cond_1

    .line 1216
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Tried to update extension "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, v4, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " but no delegate is registered"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1223
    :cond_1
    invoke-interface {v1, v4, v0, v2, p1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onUpdatePrompt(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    .line 1229
    :cond_2
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda5;-><init>()V

    .line 1230
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1229
    invoke-interface {p2, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void

    .line 1205
    :cond_3
    :goto_0
    const-string p1, "Missing bundle"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public addOptionalPermissions(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 747
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 748
    const-string v1, "extensionId"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 749
    const-string p1, "permissions"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 750
    const-string p1, "origins"

    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 752
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:WebExtension:AddOptionalPermissions"

    .line 753
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda21;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda21;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 754
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 755
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method closeTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    .line 1561
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1562
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1566
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, p2, v1}, Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;->onCloseTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1568
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->deny()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1571
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;-><init>()V

    .line 1572
    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1571
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method public createDownload(I)Lorg/mozilla/geckoview/WebExtension$Download;
    .locals 2

    .line 1833
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-gez v0, :cond_0

    .line 1836
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Download;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Download;-><init>(I)V

    .line 1837
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object v0

    .line 1834
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Download with this id already exists"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public disable(Lorg/mozilla/geckoview/WebExtension;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 935
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 936
    const-string/jumbo v1, "webExtensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 937
    const-string p1, "source"

    invoke-static {p2}, Lorg/mozilla/geckoview/WebExtensionController$EnableSource;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 939
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:WebExtension:Disable"

    .line 940
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda10;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 941
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 942
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public disableExtensionProcessSpawning()V
    .locals 3

    .line 583
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:WebExtension:DisableProcessSpawning"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method download(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 1449
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getDownloadDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1451
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1455
    :cond_0
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v2, "options"

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 1458
    invoke-static {v1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest;

    move-result-object v1

    .line 1461
    invoke-interface {v0, p2, v1}, Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;->onDownload(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$DownloadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    if-nez p2, :cond_1

    .line 1463
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string p2, "downloads.download is not supported"

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void

    .line 1467
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda20;-><init>()V

    .line 1468
    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1467
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method public enable(Lorg/mozilla/geckoview/WebExtension;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 912
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 913
    const-string/jumbo v1, "webExtensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 914
    const-string p1, "source"

    invoke-static {p2}, Lorg/mozilla/geckoview/WebExtensionController$EnableSource;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 916
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:WebExtension:Enable"

    .line 917
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda12;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda12;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 918
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 919
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public enableExtensionProcessSpawning()V
    .locals 3

    .line 568
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:WebExtension:EnableProcessSpawning"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public ensureBuiltIn(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 838
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 839
    const-string v1, "locationUri"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 840
    const-string/jumbo p1, "webExtensionId"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 842
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:WebExtension:EnsureBuiltIn"

    .line 843
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;-><init>()V

    .line 844
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 847
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public getPromptDelegate()Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;
    .locals 1

    .line 441
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    return-object v0
.end method

.method handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 8

    .line 1028
    new-instance v3, Lorg/mozilla/geckoview/WebExtensionController$Message;

    invoke-direct {v3, p1, p2, p3, p4}, Lorg/mozilla/geckoview/WebExtensionController$Message;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1030
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleMessage "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebExtension"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1032
    const-string v0, "GeckoView:WebExtension:InstallPrompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1033
    invoke-direct {p0, p2, p3}, Lorg/mozilla/geckoview/WebExtensionController;->installPromptRequest(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void

    .line 1035
    :cond_0
    const-string v0, "GeckoView:WebExtension:UpdatePrompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1036
    invoke-direct {p0, p2, p3}, Lorg/mozilla/geckoview/WebExtensionController;->updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void

    .line 1038
    :cond_1
    const-string v0, "GeckoView:WebExtension:DebuggerListUpdated"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1039
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    if-eqz p1, :cond_2

    .line 1040
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;->onExtensionListUpdated()V

    :cond_2
    return-void

    .line 1043
    :cond_3
    const-string v0, "GeckoView:WebExtension:OnDisabling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1044
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabling(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1046
    :cond_4
    const-string v0, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1047
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onOptionalPermissionsChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1049
    :cond_5
    const-string v0, "GeckoView:WebExtension:OnDisabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1050
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabled(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1052
    :cond_6
    const-string v0, "GeckoView:WebExtension:OnEnabling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1053
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onEnabling(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1055
    :cond_7
    const-string v0, "GeckoView:WebExtension:OnEnabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1056
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onEnabled(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1058
    :cond_8
    const-string v0, "GeckoView:WebExtension:OnUninstalling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1059
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onUninstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1061
    :cond_9
    const-string v0, "GeckoView:WebExtension:OnUninstalled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1062
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onUninstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1064
    :cond_a
    const-string v0, "GeckoView:WebExtension:OnInstalling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1065
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1067
    :cond_b
    const-string v0, "GeckoView:WebExtension:OnInstalled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1068
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1070
    :cond_c
    const-string v0, "GeckoView:WebExtension:OnDisabledProcessSpawning"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1071
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabledProcessSpawning()V

    return-void

    .line 1073
    :cond_d
    const-string v0, "GeckoView:WebExtension:OnInstallationFailed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1074
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstallationFailed(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1076
    :cond_e
    const-string v0, "GeckoView:WebExtension:OnReady"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1077
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onReady(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1081
    :cond_f
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->extensionFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v7

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda14;

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda14;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1082
    invoke-virtual {v7, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method public install(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 690
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/WebExtensionController;->install(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public install(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 639
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;-><init>()V

    .line 640
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 641
    const-string v2, "locationUri"

    invoke-virtual {v1, v2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 642
    const-string p1, "installId"

    iget-object v2, v0, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;->installId:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 643
    const-string p1, "installMethod"

    invoke-virtual {v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 646
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:WebExtension:Install"

    .line 647
    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda13;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda13;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;-><init>()V

    .line 648
    invoke-virtual {p1, p2, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 651
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 652
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->setCancellationDelegate(Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;)V

    return-object p1
.end method

.method public installBuiltIn(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 804
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 805
    const-string v1, "locationUri"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string v1, "GeckoView:WebExtension:InstallBuiltIn"

    .line 808
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda15;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;-><init>()V

    .line 809
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 812
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public list()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;>;"
        }
    .end annotation

    .line 968
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:WebExtension:List"

    .line 969
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda19;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 970
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method newTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1499
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1501
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v1, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    .line 1502
    new-instance v2, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;

    const-string v3, "createProperties"

    .line 1503
    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-direct {v2, v0}, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    if-eqz v1, :cond_1

    .line 1507
    invoke-interface {v1, p2, v2}, Lorg/mozilla/geckoview/WebExtension$TabDelegate;->onNewTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    if-nez p2, :cond_0

    .line 1514
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void

    .line 1518
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "newSessionId"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1519
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;)V

    .line 1520
    invoke-virtual {p2, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1519
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void

    .line 1509
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method openOptionsPage(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 1

    .line 1484
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1485
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    if-eqz v0, :cond_0

    .line 1488
    invoke-interface {v0, p2}, Lorg/mozilla/geckoview/WebExtension$TabDelegate;->onOpenOptionsPage(Lorg/mozilla/geckoview/WebExtension;)V

    goto :goto_0

    .line 1490
    :cond_0
    iget-object p2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string v0, "runtime.openOptionsPage is not supported"

    invoke-interface {p2, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1493
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method registerWebExtension(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;
    .locals 2

    if-eqz p1, :cond_0

    .line 1018
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->update(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension;)V

    :cond_0
    return-object p1
.end method

.method releasePendingMessages(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "releasePendingMessages: extension="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " nativeApp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebExtension"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-direct {v1, p2, p1, p3}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 150
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/MultiMap;->remove(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 155
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/geckoview/WebExtensionController$Message;

    .line 156
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->event:Ljava/lang/String;

    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v1, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0, p3, v0, v1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public removeOptionalPermissions(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 772
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 773
    const-string v1, "extensionId"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 774
    const-string p1, "permissions"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 775
    const-string p1, "origins"

    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 777
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:WebExtension:RemoveOptionalPermissions"

    .line 778
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda18;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda18;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 779
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 780
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public setAddonManagerDelegate(Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;)V
    .locals 13

    if-nez p1, :cond_0

    .line 500
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-eqz v0, :cond_0

    .line 501
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    const-string v11, "GeckoView:WebExtension:OnInstalled"

    const-string v12, "GeckoView:WebExtension:OnReady"

    const-string v2, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    const-string v3, "GeckoView:WebExtension:OnDisabling"

    const-string v4, "GeckoView:WebExtension:OnDisabled"

    const-string v5, "GeckoView:WebExtension:OnEnabling"

    const-string v6, "GeckoView:WebExtension:OnEnabled"

    const-string v7, "GeckoView:WebExtension:OnUninstalling"

    const-string v8, "GeckoView:WebExtension:OnUninstalled"

    const-string v9, "GeckoView:WebExtension:OnInstalling"

    const-string v10, "GeckoView:WebExtension:OnInstallationFailed"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v2

    .line 502
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 515
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_1

    .line 516
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    const-string v11, "GeckoView:WebExtension:OnInstalled"

    const-string v12, "GeckoView:WebExtension:OnReady"

    const-string v2, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    const-string v3, "GeckoView:WebExtension:OnDisabling"

    const-string v4, "GeckoView:WebExtension:OnDisabled"

    const-string v5, "GeckoView:WebExtension:OnEnabling"

    const-string v6, "GeckoView:WebExtension:OnEnabled"

    const-string v7, "GeckoView:WebExtension:OnUninstalling"

    const-string v8, "GeckoView:WebExtension:OnUninstalled"

    const-string v9, "GeckoView:WebExtension:OnInstalling"

    const-string v10, "GeckoView:WebExtension:OnInstallationFailed"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v2

    .line 517
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 532
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    return-void
.end method

.method public setAllowedInPrivateBrowsing(Lorg/mozilla/geckoview/WebExtension;Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "Z)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 723
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 724
    const-string v1, "extensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 725
    const-string p1, "allowed"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 727
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:WebExtension:SetPBAllowed"

    .line 728
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 729
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 730
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public setDebuggerDelegate(Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;)V
    .locals 3

    .line 480
    const-string v0, "GeckoView:WebExtension:DebuggerListUpdated"

    if-nez p1, :cond_0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    if-eqz v1, :cond_0

    .line 481
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 482
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 483
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    if-nez v1, :cond_1

    .line 484
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 485
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 488
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    return-void
.end method

.method public setExtensionProcessDelegate(Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;)V
    .locals 3

    .line 544
    const-string v0, "GeckoView:WebExtension:OnDisabledProcessSpawning"

    if-nez p1, :cond_0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    if-eqz v1, :cond_0

    .line 545
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 546
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 548
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    if-nez v1, :cond_1

    .line 549
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 550
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 553
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    return-void
.end method

.method public setPromptDelegate(Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;)V
    .locals 5

    .line 453
    const-string v0, "GeckoView:WebExtension:OptionalPrompt"

    const-string v1, "GeckoView:WebExtension:UpdatePrompt"

    const-string v2, "GeckoView:WebExtension:InstallPrompt"

    if-nez p1, :cond_0

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-eqz v3, :cond_0

    .line 454
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v2, v1, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 455
    invoke-virtual {v3, v4, v0}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 460
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v3, :cond_1

    .line 461
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v2, v1, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 462
    invoke-virtual {v3, v4, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 469
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    return-void
.end method

.method public setTabActive(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 2

    .line 1590
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1591
    const-string v1, "active"

    invoke-virtual {v0, v1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1592
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:WebExtension:SetTabActive"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public uninstall(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 862
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 863
    const-string/jumbo v1, "webExtensionId"

    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 865
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v2, "GeckoView:WebExtension:Uninstall"

    .line 866
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;)V

    .line 867
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    .line 1596
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->remove(Ljava/lang/String;)V

    .line 1597
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method public update(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 995
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 996
    const-string/jumbo v1, "webExtensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 998
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string v1, "GeckoView:WebExtension:Update"

    .line 999
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;-><init>()V

    .line 1000
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 1003
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method updateTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 5

    .line 1536
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1537
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;

    move-result-object v0

    .line 1538
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    if-nez v0, :cond_0

    .line 1541
    const-string p1, "tabs.update is not supported"

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void

    .line 1545
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;

    iget-object v3, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v4, "updateProperties"

    .line 1546
    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1547
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1549
    invoke-interface {v0, p2, p1, v2}, Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;->onUpdateTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>()V

    .line 1550
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1547
    invoke-interface {v1, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method
