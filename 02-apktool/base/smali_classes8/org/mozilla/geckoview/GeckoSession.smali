.class public Lorg/mozilla/geckoview/GeckoSession;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;,
        Lorg/mozilla/geckoview/GeckoSession$Compositor;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$State;,
        Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Listener;,
        Lorg/mozilla/geckoview/GeckoSession$SessionState;,
        Lorg/mozilla/geckoview/GeckoSession$Window;,
        Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;,
        Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;,
        Lorg/mozilla/geckoview/GeckoSession$Loader;,
        Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Owner;,
        Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;,
        Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Recommendation;,
        Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;,
        Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;,
        Lorg/mozilla/geckoview/GeckoSession$VisitFlags;,
        Lorg/mozilla/geckoview/GeckoSession$RestartReason;,
        Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Permission;,
        Lorg/mozilla/geckoview/GeckoSession$TargetWindow;,
        Lorg/mozilla/geckoview/GeckoSession$ClipboardPermissionType;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateHideReason;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateFlag;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateAction;,
        Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;,
        Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;,
        Lorg/mozilla/geckoview/GeckoSession$FinderResult;,
        Lorg/mozilla/geckoview/GeckoSession$FinderDisplayFlags;,
        Lorg/mozilla/geckoview/GeckoSession$FinderFindFlags;,
        Lorg/mozilla/geckoview/GeckoSession$HeaderFilter;,
        Lorg/mozilla/geckoview/GeckoSession$LoadFlags;,
        Lorg/mozilla/geckoview/GeckoSession$Priority;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;
    }
.end annotation


# static fields
.field static final COMPOSITOR_CONTROLLER_OPEN:I = 0x2

.field private static final DATA_URI_MAX_LENGTH:I = 0x200000

.field private static final DEBUG:Z = false

.field public static final FINDER_DISPLAY_DIM_PAGE:I = 0x2

.field public static final FINDER_DISPLAY_DRAW_LINK_OUTLINE:I = 0x4

.field public static final FINDER_DISPLAY_HIGHLIGHT_ALL:I = 0x1

.field public static final FINDER_FIND_BACKWARDS:I = 0x1

.field public static final FINDER_FIND_FORWARD:I = 0x0

.field public static final FINDER_FIND_LINKS_ONLY:I = 0x8

.field public static final FINDER_FIND_MATCH_CASE:I = 0x2

.field public static final FINDER_FIND_WHOLE_WORD:I = 0x4

.field static final FIRST_PAINT:I = 0x0

.field public static final HEADER_FILTER_CORS_SAFELISTED:I = 0x1

.field public static final HEADER_FILTER_UNRESTRICTED_UNSAFE:I = 0x2

.field static final IS_COMPOSITOR_CONTROLLER_OPEN:I = 0x3

.field static final LAYERS_UPDATED:I = 0x1

.field public static final LOAD_FLAGS_ALLOW_POPUPS:I = 0x8

.field public static final LOAD_FLAGS_BYPASS_CACHE:I = 0x1

.field public static final LOAD_FLAGS_BYPASS_CLASSIFIER:I = 0x10

.field public static final LOAD_FLAGS_BYPASS_LOAD_URI_DELEGATE:I = 0x80

.field public static final LOAD_FLAGS_BYPASS_PROXY:I = 0x2

.field public static final LOAD_FLAGS_EXTERNAL:I = 0x4

.field public static final LOAD_FLAGS_FORCE_ALLOW_DATA_URI:I = 0x20

.field public static final LOAD_FLAGS_NONE:I = 0x0

.field public static final LOAD_FLAGS_REPLACE_HISTORY:I = 0x40

.field private static final LOGTAG:Ljava/lang/String; = "GeckoSession"

.field private static final NOTIFY_MEMORY_PRESSURE_DELAY_MS:I = 0x2710

.field private static final NO_OWNER:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession$Owner;",
            ">;"
        }
    .end annotation
.end field

.field public static final PRIORITY_DEFAULT:I = 0x0

.field public static final PRIORITY_HIGH:I = 0x1

.field private static final WINDOW_CLOSE:I = 0x0

.field private static final WINDOW_OPEN:I = 0x1

.field private static final WINDOW_TRANSFER_IN:I = 0x3

.field private static final WINDOW_TRANSFER_OUT:I = 0x2


# instance fields
.field handlersCount:I

.field private mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

.field private mAttachedCompositor:Z

.field private mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

.field private mClientHeight:I

.field private mClientTop:I

.field final mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

.field private mCompositorReady:Z

.field private mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

.field private final mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/ContentBlocking$Delegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mController:Lorg/mozilla/geckoview/CompositorController;

.field private mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

.field private mDynamicToolbarMaxHeight:I

.field private final mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private final mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/ExperimentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mFinder:Lorg/mozilla/geckoview/SessionFinder;

.field private mFixedBottomOffset:I

.field private mHeight:I

.field private final mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mId:Ljava/lang/String;

.field private mKeyboardHeight:I

.field private mLeft:I

.field private final mListener:Lorg/mozilla/geckoview/GeckoSession$Listener;

.field private mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

.field private final mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

.field private final mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private final mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

.field private final mNotifyMemoryPressure:Ljava/lang/Runnable;

.field private mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

.field private mOwner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession$Owner;",
            ">;"
        }
    .end annotation
.end field

.field private mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

.field private mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

.field private final mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPromptController:Lorg/mozilla/geckoview/PromptController;

.field private mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

.field private final mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "*>;"
        }
    .end annotation
.end field

.field private mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

.field private mShouldPinOnScreen:Z

.field private mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

.field private mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

.field private final mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

.field private mTop:I

.field private mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

.field private final mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

.field private mViewportLeft:F

.field private mViewportTop:F

.field private mViewportZoom:F

.field private final mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

.field private mWidth:I

.field protected mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;


# direct methods
.method public static synthetic $r8$lambda$1JT6vV-p5BWbqJzV3ExDFQhrzWc(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->lambda$setActive$5(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$VIlJAT1yces1m6m2Io2bduFJvGc(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lorg/mozilla/geckoview/GeckoSession;->lambda$load$1(ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pby6lwTwz5XlmmtfjgT_-QT2sqg(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->lambda$load$0(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vdirh44YvOSCDWeHCJ6n1mQYHNg(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession;->lambda$shouldLoadUri$4(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmClientTop(Lorg/mozilla/geckoview/GeckoSession;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCompositorReady(Lorg/mozilla/geckoview/GeckoSession;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLeft(Lorg/mozilla/geckoview/GeckoSession;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNavigationHandler(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNewSurfaceProvider(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPromptController(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/PromptController;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptController:Lorg/mozilla/geckoview/PromptController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msaveAsPdfByBrowsingContext(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smfixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->fixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 3247
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 1669
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V
    .locals 28

    move-object/from16 v1, p0

    .line 1673
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 111
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$1;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$1;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    .line 142
    new-instance v0, Lorg/mozilla/gecko/NativeQueue;

    sget-object v2, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    sget-object v3, Lorg/mozilla/geckoview/GeckoSession$State;->READY:Lorg/mozilla/geckoview/GeckoSession$State;

    invoke-direct {v0, v2, v3}, Lorg/mozilla/gecko/NativeQueue;-><init>(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 144
    new-instance v2, Lorg/mozilla/gecko/EventDispatcher;

    invoke-direct {v2, v0}, Lorg/mozilla/gecko/EventDispatcher;-><init>(Lorg/mozilla/gecko/NativeQueue;)V

    iput-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 146
    new-instance v2, Lorg/mozilla/geckoview/SessionTextInput;

    invoke-direct {v2, v1, v0}, Lorg/mozilla/geckoview/SessionTextInput;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V

    iput-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    .line 150
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 264
    new-instance v0, Lorg/mozilla/geckoview/PanZoomController;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    const/4 v6, 0x0

    .line 281
    iput v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    .line 283
    iput v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 286
    iput v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    .line 287
    iput v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    .line 439
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 447
    new-instance v7, Lorg/mozilla/geckoview/GeckoSession$2;

    const-string v0, "GeckoView:OnVisited"

    const-string v2, "GeckoView:GetVisited"

    const-string v8, "GeckoView:StateUpdated"

    filled-new-array {v0, v2, v8}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "GeckoViewHistory"

    invoke-direct {v7, v1, v2, v1, v0}, Lorg/mozilla/geckoview/GeckoSession$2;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v7, v1, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 528
    new-instance v9, Lorg/mozilla/geckoview/GeckoSession$3;

    const-string v26, "GeckoView:SavePdf"

    const-string v27, "GeckoView:GetNimbusFeature"

    const-string v10, "GeckoView:ContentCrash"

    const-string v11, "GeckoView:ContentKill"

    const-string v12, "GeckoView:ContextMenu"

    const-string v13, "GeckoView:DOMMetaViewportFit"

    const-string v14, "GeckoView:PageTitleChanged"

    const-string v15, "GeckoView:DOMWindowClose"

    const-string v16, "GeckoView:ExternalResponse"

    const-string v17, "GeckoView:FocusRequest"

    const-string v18, "GeckoView:FullScreenEnter"

    const-string v19, "GeckoView:FullScreenExit"

    const-string v20, "GeckoView:WebAppManifest"

    const-string v21, "GeckoView:FirstContentfulPaint"

    const-string v22, "GeckoView:PaintStatusReset"

    const-string v23, "GeckoView:PreviewImage"

    const-string v24, "GeckoView:CookieBannerEvent:Detected"

    const-string v25, "GeckoView:CookieBannerEvent:Handled"

    filled-new-array/range {v10 .. v27}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "GeckoViewContent"

    invoke-direct {v9, v1, v2, v1, v0}, Lorg/mozilla/geckoview/GeckoSession$3;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v9, v1, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 643
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$4;

    const-string v2, "GeckoView:LocationChange"

    const-string v3, "GeckoView:OnNewSession"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v4

    const-string v2, "GeckoView:OnLoadError"

    const-string v3, "GeckoView:OnLoadRequest"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v5

    const-string v2, "GeckoViewNavigation"

    move-object/from16 v3, p0

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoSession$4;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 802
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$5;

    const-string v3, "GeckoView:DotPrintRequest"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "GeckoViewPrint"

    invoke-direct {v2, v1, v4, v1, v3}, Lorg/mozilla/geckoview/GeckoSession$5;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 857
    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$6;

    const-string v4, "GeckoView:RecordExperimentExposure"

    const-string v5, "GeckoView:RecordMalformedConfig"

    const-string v10, "GeckoView:GetExperimentFeature"

    const-string v11, "GeckoView:RecordExposure"

    filled-new-array {v10, v11, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "GeckoViewExperiment"

    invoke-direct {v3, v1, v5, v1, v4}, Lorg/mozilla/geckoview/GeckoSession$6;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v3, v1, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 946
    new-instance v4, Lorg/mozilla/geckoview/GeckoSession$7;

    const-string v5, "GeckoView:HangReport"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    const-string v10, "GeckoViewProcessHangMonitor"

    invoke-direct {v4, v1, v10, v1, v5}, Lorg/mozilla/geckoview/GeckoSession$7;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v4, v1, Lorg/mozilla/geckoview/GeckoSession;->mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 986
    new-instance v5, Lorg/mozilla/geckoview/GeckoSession$8;

    const-string v10, "GeckoView:ProgressChanged"

    const-string v11, "GeckoView:SecurityChanged"

    const-string v12, "GeckoView:PageStart"

    const-string v13, "GeckoView:PageStop"

    filled-new-array {v12, v13, v10, v11, v8}, [Ljava/lang/String;

    move-result-object v8

    const-string v10, "GeckoViewProgress"

    invoke-direct {v5, v1, v10, v1, v8}, Lorg/mozilla/geckoview/GeckoSession$8;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v5, v1, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1032
    new-instance v8, Lorg/mozilla/geckoview/GeckoSession$9;

    const-string v10, "GeckoView:ScrollChanged"

    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v10

    const-string v11, "GeckoViewScroll"

    invoke-direct {v8, v1, v11, v1, v10}, Lorg/mozilla/geckoview/GeckoSession$9;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v8, v1, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    const/4 v10, 0x0

    .line 1049
    iput-object v10, v1, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    .line 1051
    new-instance v11, Lorg/mozilla/geckoview/GeckoSession$10;

    const-string v12, "GeckoView:ContentBlockingEvent"

    filled-new-array {v12}, [Ljava/lang/String;

    move-result-object v12

    const-string v13, "GeckoViewContentBlocking"

    invoke-direct {v11, v1, v13, v1, v12}, Lorg/mozilla/geckoview/GeckoSession$10;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v11, v1, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1072
    new-instance v12, Lorg/mozilla/geckoview/GeckoSession$11;

    const-string v13, "GeckoView:ContentPermission"

    const-string v14, "GeckoView:MediaPermission"

    const-string v15, "GeckoView:AndroidPermission"

    filled-new-array {v15, v13, v14}, [Ljava/lang/String;

    move-result-object v13

    const-string v14, "GeckoViewPermission"

    invoke-direct {v12, v1, v14, v1, v13}, Lorg/mozilla/geckoview/GeckoSession$11;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v12, v1, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1147
    new-instance v13, Lorg/mozilla/geckoview/GeckoSession$12;

    const-string v18, "GeckoView:ClipboardPermissionRequest"

    const-string v19, "GeckoView:DismissClipboardPermissionRequest"

    const-string v14, "GeckoView:HideSelectionAction"

    const-string v15, "GeckoView:ShowSelectionAction"

    const-string v16, "GeckoView:HideMagnifier"

    const-string v17, "GeckoView:ShowMagnifier"

    filled-new-array/range {v14 .. v19}, [Ljava/lang/String;

    move-result-object v14

    const-string v15, "GeckoViewSelectionAction"

    invoke-direct {v13, v1, v15, v1, v14}, Lorg/mozilla/geckoview/GeckoSession$12;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v13, v1, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1225
    new-instance v14, Lorg/mozilla/geckoview/GeckoSession$13;

    const-string v15, "GeckoView:MediaRecordingStatusChanged"

    filled-new-array {v15}, [Ljava/lang/String;

    move-result-object v15

    move/from16 v16, v6

    const-string v6, "GeckoViewMedia"

    invoke-direct {v14, v1, v6, v1, v15}, Lorg/mozilla/geckoview/GeckoSession$13;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v14, v1, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1251
    new-instance v6, Lorg/mozilla/geckoview/MediaSession$Handler;

    invoke-direct {v6, v1}, Lorg/mozilla/geckoview/MediaSession$Handler;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    .line 1252
    iget-object v15, v1, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 1253
    invoke-virtual {v15}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->getHandler()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    move-result-object v15

    iput-object v15, v1, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    const/16 v10, 0xe

    .line 1257
    new-array v10, v10, [Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v9, v10, v16

    const/4 v9, 0x1

    aput-object v7, v10, v9

    const/4 v7, 0x2

    aput-object v14, v10, v7

    const/4 v7, 0x3

    aput-object v0, v10, v7

    const/4 v0, 0x4

    aput-object v12, v10, v0

    const/4 v0, 0x5

    aput-object v2, v10, v0

    const/4 v0, 0x6

    aput-object v4, v10, v0

    const/4 v0, 0x7

    aput-object v5, v10, v0

    const/16 v0, 0x8

    aput-object v8, v10, v0

    const/16 v0, 0x9

    aput-object v13, v10, v0

    const/16 v0, 0xa

    aput-object v15, v10, v0

    const/16 v0, 0xb

    aput-object v11, v10, v0

    const/16 v0, 0xc

    aput-object v6, v10, v0

    const/16 v0, 0xd

    aput-object v3, v10, v0

    iput-object v10, v1, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1377
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Listener;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession-IA;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mListener:Lorg/mozilla/geckoview/GeckoSession$Listener;

    .line 3062
    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    invoke-direct {v3, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession-IA;)V

    iput-object v3, v1, Lorg/mozilla/geckoview/GeckoSession;->mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 3248
    sget-object v2, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    iput-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 1674
    new-instance v2, Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-object/from16 v3, p1

    invoke-direct {v2, v3, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 1675
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Listener;->registerListeners()V

    .line 1677
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$SessionController;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/WebExtension$SessionController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 1678
    new-instance v0, Lorg/mozilla/geckoview/PromptController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/PromptController;-><init>()V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mPromptController:Lorg/mozilla/geckoview/PromptController;

    .line 1680
    new-instance v0, Lorg/mozilla/geckoview/Autofill$Support;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/Autofill$Support;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

    .line 1681
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Support;->registerListeners()V

    return-void
.end method

.method private createInitData()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 7

    .line 1724
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1725
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    const-string v2, "settings"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1727
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    array-length v2, v2

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1728
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 1729
    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoSessionHandler;->isEnabled()Z

    move-result v5

    invoke-virtual {v1, v6, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1731
    :cond_0
    const-string v2, "modules"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0
.end method

.method private static fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 8462
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 8466
    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->rgbaToArgb(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method private static fixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 3

    .line 8473
    :try_start_0
    const-string v0, "theme_color"

    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 8474
    const-string v0, "background_color"

    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 8476
    const-string v1, "GeckoSession"

    const-string v2, "Failed to fixup web app manifest"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p0
.end method

.method private getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;
    .locals 1

    .line 8355
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

    return-object v0
.end method

.method private getCompositorFromNative()Ljava/lang/Object;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        stubName = "GetCompositor"
    .end annotation

    .line 444
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getDefaultUserAgent()Ljava/lang/String;
    .locals 2

    .line 1348
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    .line 1349
    const-string v0, "Mozilla/5.0 (Android 10; Mobile; rv:136.0) Gecko/136.0 Firefox/136.0"

    return-object v0

    .line 1350
    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/BuildConfig;->USER_AGENT_GECKOVIEW_MOBILE:Ljava/lang/String;

    return-object v0
.end method

.method private getRuntimeExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 2

    .line 8561
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 8563
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 8565
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;

    move-result-object v0

    return-object v0

    .line 8568
    :cond_0
    const-string v0, "GeckoSession"

    const-string v1, "Could not retrieve experiment delegate from runtime."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic lambda$didPrintPageContent$10(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 8448
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;->onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getWebCompatInfo$9(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 3236
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 3234
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unable to get web compat info"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$load$0(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 4

    .line 2290
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lorg/mozilla/geckoview/WebRequestError;

    const/4 v1, 0x5

    const/4 v2, 0x0

    const/16 v3, 0x75

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    invoke-interface {p1, p0, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method private synthetic lambda$load$1(ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 1

    .line 2283
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p5, v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 2288
    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 2301
    :cond_1
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 2302
    const-string/jumbo p2, "uri"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1, p2, p5}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2303
    const-string p2, "flags"

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2304
    const-string p2, "headerFilter"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmHeaderFilter(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2306
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 2307
    const-string p2, "referrerUri"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2310
    :cond_2
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerSession(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 2311
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerSession(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p2

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    const-string p4, "referrerSessionId"

    invoke-virtual {p1, p4, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2314
    :cond_3
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmHeaders(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 2315
    const-string p2, "headers"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmHeaders(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2318
    :cond_4
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmOriginalInput(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 2319
    const-string p2, "originalInput"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmOriginalInput(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2322
    :cond_5
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string p3, "GeckoView:LoadUri"

    invoke-virtual {p2, p3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method static synthetic lambda$requestAnalysis$6(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3098
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;

    const-string v1, "analysis"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0
.end method

.method static synthetic lambda$requestAnalysisStatus$7(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3127
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;

    const-string v1, "status"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0
.end method

.method static synthetic lambda$requestRecommendations$8(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3197
    const-string v0, "recommendations"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 3198
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 3200
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    .line 3201
    new-instance v4, Lorg/mozilla/geckoview/GeckoSession$Recommendation;

    invoke-direct {v4, v3}, Lorg/mozilla/geckoview/GeckoSession$Recommendation;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private synthetic lambda$setActive$5(Z)V
    .locals 1

    .line 2671
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->onActiveChanged(Z)V

    return-void
.end method

.method static synthetic lambda$shouldLoadUri$2(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 0

    .line 2360
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$shouldLoadUri$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 2361
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$shouldLoadUri$4(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1

    .line 2354
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2357
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {p3, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void

    .line 2359
    :cond_0
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda10;

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda11;

    invoke-direct {v0, p3}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method private static maybeCheckDataUriLength(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z
    .locals 2

    .line 8483
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmIsDataUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 8487
    :cond_0
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/high16 v0, 0x200000

    if-gt p0, v0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private onWindowChanged(IZ)V
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    :cond_0
    if-nez p2, :cond_1

    .line 1845
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/SessionTextInput;->onWindowChanged(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    :cond_1
    if-eqz p1, :cond_2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    :cond_2
    if-nez p2, :cond_3

    .line 1848
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Support;->clear()V

    :cond_3
    return-void
.end method

.method private static rgbaToArgb(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 8453
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 8457
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 8454
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid color format"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 8411
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 8414
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 8415
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->printToPdf(Lorg/mozilla/geckoview/GeckoResult;)V

    return-object v0

    .line 8417
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v1, v0, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$Window;->-$$Nest$mprintToPdf(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoResult;J)V

    return-object v0
.end method

.method private shouldLoadUri(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 2344
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    if-eqz v0, :cond_1

    and-int/lit16 p2, p2, 0x80

    if-eqz p2, :cond_0

    goto :goto_0

    .line 2350
    :cond_0
    new-instance p2, Lorg/mozilla/geckoview/GeckoResult;

    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-direct {p2, v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>(Landroid/os/Handler;)V

    .line 2352
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-object p2

    .line 2346
    :cond_1
    :goto_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->allow()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method declared-synchronized abandonWindow()V
    .locals 2

    monitor-enter p0

    .line 1697
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 1698
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x2

    .line 1701
    :try_start_1
    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    const/4 v0, 0x0

    .line 1702
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    const/4 v0, 0x0

    .line 1703
    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1704
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public acquireDisplay()Lorg/mozilla/geckoview/GeckoDisplay;
    .locals 2

    .line 3280
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3282
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-nez v0, :cond_0

    .line 3286
    new-instance v0, Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoDisplay;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    return-object v0

    .line 3283
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Display already acquired"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public close()V
    .locals 2

    .line 1822
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1824
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1825
    const-string v0, "GeckoSession"

    const-string v1, "Attempted to close a GeckoSession that was already closed."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1829
    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1832
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceDestroyed()V

    .line 1834
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->close()V

    .line 1835
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->disposeNative()V

    .line 1837
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    const/4 v0, 0x0

    .line 1838
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 1840
    invoke-direct {p0, v1, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    return-void
.end method

.method public containsFormData()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 3083
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:ContainsFormData"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public didPrintPageContent()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 8441
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    move-result-object v0

    .line 8442
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    if-nez v0, :cond_0

    .line 8444
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    const/4 v2, -0x6

    invoke-direct {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;-><init>(I)V

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-object v1

    :cond_0
    const/4 v1, 0x0

    .line 8447
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V

    .line 8448
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public exitFullScreen()V
    .locals 3

    .line 3317
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoViewContent:ExitFullScreen"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;
    .locals 4

    .line 1870
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1871
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz v0, :cond_0

    return-object v0

    .line 1875
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 1876
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v0, :cond_2

    .line 1877
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1878
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v1, v1, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Window;->attachAccessibility(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;)V

    goto :goto_0

    .line 1880
    :cond_1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    const-class v2, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v3, v3, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "attachAccessibility"

    invoke-static {v0, v1, v3, v2}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1888
    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    return-object v0
.end method

.method public getAutofillDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;
    .locals 1

    .line 8373
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Support;->getDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;

    move-result-object v0

    return-object v0
.end method

.method public getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;
    .locals 1

    .line 8386
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    return-object v0
.end method

.method public getClientBounds(Landroid/graphics/RectF;)V
    .locals 3

    .line 7170
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7172
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    div-float/2addr v0, v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public getClientToScreenMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7083
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7085
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 7086
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method getClientToScreenOffsetMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7130
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7132
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method public getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7064
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7066
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 7067
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    if-eq v0, v1, :cond_0

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/4 v1, 0x0

    .line 7068
    invoke-virtual {p1, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :cond_0
    return-void
.end method

.method public getCompositorController()Lorg/mozilla/geckoview/CompositorController;
    .locals 2

    .line 7044
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7046
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-nez v0, :cond_0

    .line 7047
    new-instance v0, Lorg/mozilla/geckoview/CompositorController;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/CompositorController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    .line 7048
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v1, :cond_0

    .line 7049
    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorReady()V

    .line 7052
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    return-object v0
.end method

.method public getCompositorScrollDelegate()Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;
    .locals 1

    .line 3427
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3428
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    return-object v0
.end method

.method public getContentBlockingDelegate()Lorg/mozilla/geckoview/ContentBlocking$Delegate;
    .locals 1

    .line 3467
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Delegate;

    return-object v0
.end method

.method public getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;
    .locals 1

    .line 3339
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3340
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    return-object v0
.end method

.method getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;
    .locals 1

    .line 3267
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    return-object v0
.end method

.method getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;
    .locals 1

    .line 3610
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    return-object v0
.end method

.method public getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 1

    .line 8551
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ExperimentDelegate;

    return-object v0
.end method

.method public getFinder()Lorg/mozilla/geckoview/SessionFinder;
    .locals 2

    .line 2578
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    if-nez v0, :cond_0

    .line 2579
    new-instance v0, Lorg/mozilla/geckoview/SessionFinder;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/SessionFinder;-><init>(Lorg/mozilla/gecko/EventDispatcher;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    .line 2581
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    return-object v0
.end method

.method public getHistoryDelegate()Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;
    .locals 1

    .line 3447
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;

    return-object v0
.end method

.method getId()Ljava/lang/String;
    .locals 1

    .line 258
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    return-object v0
.end method

.method getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;
    .locals 3

    .line 1899
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1900
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    if-nez v0, :cond_1

    .line 1901
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 1902
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/geckoview/GeckoSession-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    goto :goto_0

    .line 1904
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$14;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$14;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 1908
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    return-object v0
.end method

.method public getMediaDelegate()Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;
    .locals 1

    .line 3526
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;

    return-object v0
.end method

.method public getMediaSessionDelegate()Lorg/mozilla/geckoview/MediaSession$Delegate;
    .locals 1

    .line 3546
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession$Handler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/MediaSession$Delegate;

    return-object v0
.end method

.method public getNavigationDelegate()Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;
    .locals 1

    .line 3383
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3384
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    return-object v0
.end method

.method public getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;
    .locals 1

    .line 7029
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7031
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-nez v0, :cond_0

    .line 7032
    new-instance v0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    invoke-direct {v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 7034
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    return-object v0
.end method

.method public getPageToScreenMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7100
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7102
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getPageToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 7103
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method public getPageToSurfaceMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7115
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7117
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 7118
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportLeft:F

    neg-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportTop:F

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method public getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;
    .locals 1

    .line 7017
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7019
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    return-object v0
.end method

.method public getPdfFileSaver()Lorg/mozilla/geckoview/SessionPdfFileSaver;
    .locals 1

    .line 2602
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    if-nez v0, :cond_0

    .line 2603
    new-instance v0, Lorg/mozilla/geckoview/SessionPdfFileSaver;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionPdfFileSaver;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    .line 2605
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    return-object v0
.end method

.method public getPermissionDelegate()Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;
    .locals 1

    .line 1360
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1361
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;

    return-object v0
.end method

.method public getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;
    .locals 1

    .line 8531
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    return-object v0
.end method

.method public getProgressDelegate()Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;
    .locals 1

    .line 3361
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3362
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;

    return-object v0
.end method

.method public getPromptDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
    .locals 1

    .line 3487
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

    return-object v0
.end method

.method getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 1690
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1693
    :cond_0
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$Window;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    return-object v0
.end method

.method getScreenToWindowManagerOffsetMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7144
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7146
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 7149
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 7150
    invoke-static {v0}, Landroidx/core/content/ContextCompat$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-static {v0}, Landroidx/core/content/ContextCompat$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;

    move-result-object v0

    .line 7151
    iget v1, v0, Landroid/graphics/Rect;->left:I

    neg-int v1, v1

    int-to-float v1, v1

    iget v0, v0, Landroid/graphics/Rect;->top:I

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :cond_0
    return-void
.end method

.method public getScrollDelegate()Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;
    .locals 1

    .line 3405
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3406
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;

    return-object v0
.end method

.method public getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;
    .locals 1

    .line 3590
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    return-object v0
.end method

.method public getSessionTranslation()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
    .locals 1

    .line 3557
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    return-object v0
.end method

.method public getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;
    .locals 1

    .line 3311
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    return-object v0
.end method

.method public getSurfaceBounds(Landroid/graphics/Rect;)V
    .locals 4

    .line 7184
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7186
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    sub-int/2addr v0, v1

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public getTextInput()Lorg/mozilla/geckoview/SessionTextInput;
    .locals 1

    .line 1860
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    return-object v0
.end method

.method public getTranslationsSessionDelegate()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;
    .locals 1

    .line 3580
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;

    return-object v0
.end method

.method public getUserAgent()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1331
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GetUserAgent"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public getWebCompatInfo()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 3229
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GetWebCompatInfo"

    .line 3230
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;-><init>()V

    .line 3231
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;
    .locals 1

    .line 2458
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    return-object v0
.end method

.method public goBack()V
    .locals 1

    const/4 v0, 0x1

    .line 2399
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack(Z)V

    return-void
.end method

.method public goBack(Z)V
    .locals 2

    .line 2409
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2410
    const-string/jumbo v1, "userInteraction"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2411
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GoBack"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public goForward()V
    .locals 1

    const/4 v0, 0x1

    .line 2421
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->goForward(Z)V

    return-void
.end method

.method public goForward(Z)V
    .locals 2

    .line 2431
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2432
    const-string/jumbo v1, "userInteraction"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2433
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GoForward"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public gotoHistoryIndex(I)V
    .locals 2

    .line 2445
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2446
    const-string v1, "index"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2447
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GotoHistoryIndex"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method handleCompositorMessage(I)V
    .locals 2

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 7943
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected message: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GeckoSession"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 7911
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->isCompositorReady()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 7917
    :cond_1
    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 7935
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz p1, :cond_5

    .line 7936
    invoke-virtual {p1}, Lorg/mozilla/geckoview/CompositorController;->notifyDrawCallbacks()V

    return-void

    .line 7923
    :cond_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz p1, :cond_4

    .line 7924
    invoke-virtual {p1}, Lorg/mozilla/geckoview/CompositorController;->onFirstPaint()V

    .line 7926
    :cond_4
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    if-eqz p1, :cond_5

    .line 7928
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFirstComposite(Lorg/mozilla/geckoview/GeckoSession;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public hasCookieBannerRuleForBrowsingContextTree()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 2592
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:HasCookieBannerRuleForBrowsingContextTree"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method isCompositorReady()Z
    .locals 1

    .line 7950
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    return v0
.end method

.method public isOpen()Z
    .locals 1

    .line 1715
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1716
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isPdfJs()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 2640
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:IsPdfJs"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method isReady()Z
    .locals 1

    .line 1720
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->isReady()Z

    move-result v0

    return v0
.end method

.method public load(Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 14

    .line 2247
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 2252
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerSession(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2253
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot specify both a referrer session and a referrer URI."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2257
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 2258
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->maybeCheckDataUriLength(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result v0

    xor-int/lit8 v3, v0, 0x1

    if-nez v4, :cond_3

    if-eqz v0, :cond_2

    goto :goto_1

    .line 2260
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "data URI is too long"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2264
    :cond_3
    :goto_1
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmIsDataUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2266
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmLoadFlags(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result v0

    or-int/lit8 v0, v0, 0x20

    goto :goto_2

    .line 2267
    :cond_4
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmLoadFlags(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result v0

    :goto_2
    move v6, v0

    .line 2271
    new-instance v7, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;IIZZ)V

    .line 2280
    invoke-direct {p0, v7, v6}, Lorg/mozilla/geckoview/GeckoSession;->shouldLoadUri(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda4;

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;I)V

    .line 2281
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void

    .line 2248
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "You need to specify at least one between `uri` and `data`."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public loadUri(Ljava/lang/String;)V
    .locals 1

    .line 2339
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Loader;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$Loader;-><init>()V

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->uri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->load(Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    return-void
.end method

.method onCompositorAttached()V
    .locals 2

    const/4 v0, 0x1

    .line 7877
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 7878
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    iget-object v1, v1, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->attachNPZC(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;)V

    .line 7880
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    if-eqz v0, :cond_0

    .line 7883
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 7886
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->sendToolbarAnimatorMessage(I)V

    .line 7887
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setDynamicToolbarMaxHeight(I)V

    return-void
.end method

.method onCompositorDetached()V
    .locals 1

    .line 7895
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz v0, :cond_0

    .line 7896
    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorDetached()V

    :cond_0
    const/4 v0, 0x0

    .line 7899
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 7900
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    return-void
.end method

.method onCompositorReady()V
    .locals 2

    .line 7958
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 7962
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 7964
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz v0, :cond_1

    .line 7965
    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorReady()V

    .line 7968
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    if-eqz v0, :cond_2

    .line 7971
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    const/4 v0, 0x0

    .line 7972
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 7975
    :cond_2
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    if-eqz v0, :cond_3

    .line 7976
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setFixedBottomOffset(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method onKeyboardHeight(I)V
    .locals 1

    .line 8071
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8073
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 8077
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    .line 8079
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v0, :cond_1

    .line 8080
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onKeyboardHeightChanged(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method onMetricsChanged(FFF)V
    .locals 1

    .line 8012
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportLeft:F

    .line 8013
    iput p2, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportTop:F

    .line 8014
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    .line 8016
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    div-float/2addr p1, p3

    .line 8019
    iput p1, v0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->scrollX:F

    div-float/2addr p2, p3

    .line 8020
    iput p2, v0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->scrollY:F

    .line 8021
    iput p3, v0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->zoom:F

    const/4 p1, 0x0

    .line 8023
    iput p1, v0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->source:I

    .line 8024
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    if-eqz p1, :cond_0

    .line 8025
    invoke-interface {p1, p0, v0}, Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;->onScrollChanged(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;)V

    :cond_0
    return-void
.end method

.method onSafeAreaInsetsChanged(IIII)V
    .locals 1

    .line 8063
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8065
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v0, :cond_0

    .line 8066
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onSafeAreaInsetsChanged(IIII)V

    :cond_0
    return-void
.end method

.method onScreenOriginChanged(II)V
    .locals 1

    .line 7826
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7828
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    if-ne v0, p2, :cond_0

    return-void

    .line 7832
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    .line 7833
    iput p2, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 7834
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    return-void
.end method

.method onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V
    .locals 8

    .line 7784
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7786
    iget v0, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mWidth:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    .line 7787
    iget v0, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mHeight:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    .line 7788
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 7790
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v0, :cond_0

    .line 7791
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v2, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mLeft:I

    iget v3, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mTop:I

    iget v4, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mWidth:I

    iget v5, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mHeight:I

    iget-object v6, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurface:Landroid/view/Surface;

    iget-object v7, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->syncResumeResizeCompositor(IIIILjava/lang/Object;Ljava/lang/Object;)V

    .line 7798
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    return-void

    .line 7804
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 7807
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    return-void
.end method

.method onSurfaceDestroyed()V
    .locals 2

    .line 7811
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    const/4 v0, 0x0

    .line 7813
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 7815
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v1, :cond_0

    .line 7816
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->syncPauseCompositor()V

    return-void

    .line 7822
    :cond_0
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    return-void
.end method

.method onWindowBoundsChanged()V
    .locals 5

    .line 8034
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    if-eqz v0, :cond_0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    if-eqz v1, :cond_0

    if-ge v0, v1, :cond_0

    .line 8035
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The maximum height of the dynamic toolbar ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") should be smaller than GeckoView height ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    const-string v1, "GeckoSession"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 8047
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    .line 8050
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    .line 8052
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v1, :cond_1

    .line 8053
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    iget v3, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v4, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onBoundsChanged(IIII)V

    .line 8056
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-eqz v0, :cond_2

    .line 8057
    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setSize(II)V

    :cond_2
    return-void
.end method

.method public open(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 3

    .line 1751
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    return-void
.end method

.method open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1755
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1757
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v2

    if-nez v2, :cond_3

    .line 1762
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getChromeUri()Ljava/lang/String;

    move-result-object v18

    .line 1763
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getUsePrivateMode()Z

    move-result v11

    move-object/from16 v2, p2

    .line 1765
    iput-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    .line 1766
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-direct {v2, v1, v0, v3}, Lorg/mozilla/geckoview/GeckoSession$Window;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V

    iput-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 1767
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->setRuntime(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1768
    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntimeExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    const/4 v1, 0x1

    .line 1770
    invoke-direct {v0, v1, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1772
    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    move-object v2, v3

    .line 1773
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 1778
    iget-object v7, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz v7, :cond_0

    iget-object v2, v7, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    :cond_0
    move-object v7, v2

    .line 1779
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;->createInitData()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v8

    iget-object v9, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    move-object/from16 v10, v18

    .line 1773
    invoke-static/range {v3 .. v11}, Lorg/mozilla/geckoview/GeckoSession$Window;->open(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/gecko/NativeQueue;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_1
    move-object v2, v3

    .line 1784
    sget-object v3, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v4, Lorg/mozilla/geckoview/GeckoSession$Window;

    move-object v5, v3

    const-class v3, Lorg/mozilla/geckoview/GeckoSession$Window;

    move-object v6, v4

    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    move-object v7, v5

    const-class v5, Lorg/mozilla/gecko/NativeQueue;

    move-object v8, v6

    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    move-object v9, v7

    const-class v7, Lorg/mozilla/geckoview/GeckoSession$Compositor;

    move-object v10, v8

    iget-object v8, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    move-object v12, v9

    const-class v9, Lorg/mozilla/gecko/EventDispatcher;

    move-object v13, v10

    iget-object v10, v0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    move v14, v11

    const-class v11, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 1797
    iget-object v15, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz v15, :cond_2

    iget-object v2, v15, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    :cond_2
    move-object v15, v13

    const-class v13, Lorg/mozilla/gecko/util/GeckoBundle;

    move/from16 v16, v14

    .line 1799
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;->createInitData()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v14

    move-object/from16 v17, v15

    const-class v15, Ljava/lang/String;

    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    move-object/from16 v19, v17

    const-class v17, Ljava/lang/String;

    .line 1804
    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    move-object/from16 v20, v16

    move-object/from16 v16, v1

    move-object v1, v12

    move-object v12, v2

    move-object/from16 v2, v19

    move-object/from16 v19, v20

    filled-new-array/range {v3 .. v19}, [Ljava/lang/Object;

    move-result-object v3

    .line 1784
    const-string v4, "open"

    invoke-static {v1, v2, v4, v3}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1807
    invoke-direct {v0, v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    return-void

    .line 1759
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Session is open"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public pollForAnalysisCompleted(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3138
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 3139
    const-string/jumbo v1, "url"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3140
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:PollForAnalysisCompleted"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public printPageContent()V
    .locals 2

    .line 8425
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 8427
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;->onPrint(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void

    .line 8429
    :cond_0
    const-string v0, "GeckoSession"

    const-string v1, "Print delegate required for printing."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public purgeHistory()V
    .locals 3

    .line 2468
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:PurgeHistory"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public releaseDisplay(Lorg/mozilla/geckoview/GeckoDisplay;)V
    .locals 1

    .line 3299
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3301
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 3305
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    return-void

    .line 3302
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Display not attached"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method releaseOwner()V
    .locals 1

    .line 3252
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3253
    sget-object v0, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public reload()V
    .locals 1

    const/4 v0, 0x0

    .line 2371
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->reload(I)V

    return-void
.end method

.method public reload(I)V
    .locals 2

    .line 2381
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 2382
    const-string v1, "flags"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2383
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:Reload"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public reportBackInStock(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3217
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 3218
    const-string/jumbo v1, "url"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3219
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:ReportBackInStock"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public requestAnalysis(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;",
            ">;"
        }
    .end annotation

    .line 3094
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 3095
    const-string/jumbo v1, "url"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3096
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:RequestAnalysis"

    .line 3097
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;-><init>()V

    .line 3098
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public requestAnalysisStatus(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;",
            ">;"
        }
    .end annotation

    .line 3123
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 3124
    const-string/jumbo v1, "url"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3125
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:RequestAnalysisStatus"

    .line 3126
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda2;-><init>()V

    .line 3127
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public requestCreateAnalysis(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3109
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 3110
    const-string/jumbo v1, "url"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3111
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:RequestCreateAnalysis"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public requestRecommendations(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession$Recommendation;",
            ">;>;"
        }
    .end annotation

    .line 3191
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 3192
    const-string/jumbo v1, "url"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3193
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:RequestRecommendations"

    .line 3194
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;-><init>()V

    .line 3195
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public restoreState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 2

    .line 3073
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:RestoreState"

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->-$$Nest$fgetmState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public saveAsPdf()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 8398
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public sendClickAttributionEvent(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 3151
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 3152
    const-string v1, "aid"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3153
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SendClickAttributionEvent"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public sendImpressionAttributionEvent(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 3164
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 3165
    const-string v1, "aid"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3166
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SendImpressionAttributionEvent"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public sendPlacementAttributionEvent(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 3177
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 3178
    const-string v1, "aid"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3179
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SendPlacementAttributionEvent"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public setActive(Z)V
    .locals 3

    .line 2655
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2656
    const-string v1, "active"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2657
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v2, "GeckoView:SetActive"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    if-nez p1, :cond_0

    .line 2660
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:FlushSessionState"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2661
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2710

    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThreadDelayed(Ljava/lang/Runnable;J)V

    goto :goto_0

    .line 2664
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->removeUiThreadCallbacks(Ljava/lang/Runnable;)V

    .line 2666
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v0, :cond_1

    .line 2667
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onKeyboardHeightChanged(I)V

    .line 2671
    :cond_1
    :goto_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoSession;Z)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V
    .locals 1

    .line 8365
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->setDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    return-void
.end method

.method public setCompositorScrollDelegate(Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;)V
    .locals 0

    .line 3416
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3417
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    return-void
.end method

.method public setContentBlockingDelegate(Lorg/mozilla/geckoview/ContentBlocking$Delegate;)V
    .locals 1

    .line 3457
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V
    .locals 1

    .line 3327
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3328
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3329
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method setDynamicToolbarMaxHeight(I)V
    .locals 3

    .line 7838
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 7842
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-ge v0, p1, :cond_1

    .line 7843
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The maximum height of the dynamic toolbar ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") should be smaller than GeckoView height ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    const-string v1, "GeckoSession"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 7853
    :cond_1
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 7855
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v0, :cond_2

    .line 7856
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setDynamicToolbarMaxHeight(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setExperimentDelegate(Lorg/mozilla/geckoview/ExperimentDelegate;)V
    .locals 1

    .line 8580
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method setFixedBottomOffset(I)V
    .locals 1

    .line 7861
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 7865
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    .line 7867
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v0, :cond_1

    .line 7868
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setFixedBottomOffset(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setFocused(Z)V
    .locals 3

    .line 2683
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:DismissClipboardPermissionRequest"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2685
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2686
    const-string v1, "focused"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2687
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SetFocused"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public setHistoryDelegate(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;)V
    .locals 1

    .line 3439
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public setMediaDelegate(Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;)V
    .locals 1

    .line 3516
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public setMediaSessionDelegate(Lorg/mozilla/geckoview/MediaSession$Delegate;)V
    .locals 1

    .line 3536
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/MediaSession$Handler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V
    .locals 1

    .line 3372
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3373
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method setOwner(Lorg/mozilla/geckoview/GeckoSession$Owner;)V
    .locals 1

    .line 3258
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3259
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$Owner;

    if-eqz v0, :cond_0

    if-eq p1, v0, :cond_0

    .line 3261
    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoSession$Owner;->onRelease()V

    .line 3263
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public setPermissionDelegate(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;)V
    .locals 1

    .line 1371
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1372
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method setPointerIcon(ILandroid/graphics/Bitmap;FF)V
    .locals 0

    .line 8086
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    if-eqz p2, :cond_0

    .line 8095
    :try_start_0
    invoke-static {p2, p3, p4}, Landroid/view/PointerIcon;->create(Landroid/graphics/Bitmap;FF)Landroid/view/PointerIcon;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    return-void

    .line 8101
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    .line 8102
    invoke-static {p2, p1}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object p1

    .line 8105
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 8107
    invoke-interface {p2, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onPointerIconChange(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/PointerIcon;)V

    :cond_1
    return-void
.end method

.method public setPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V
    .locals 1

    .line 8541
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public setPriorityHint(I)V
    .locals 2

    .line 2701
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2702
    const-string v1, "priorityHint"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2703
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SetPriorityHint"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V
    .locals 1

    .line 3350
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3351
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public setPromptDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)V
    .locals 0

    .line 3477
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

    return-void
.end method

.method public setScrollDelegate(Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;)V
    .locals 1

    .line 3394
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3395
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public setSelectionActionDelegate(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;)V
    .locals 2

    .line 3497
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3499
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3503
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object v0

    const/4 v1, 0x0

    .line 3504
    invoke-interface {v0, p0, v1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onHideAction(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 3506
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method protected setShouldPinOnScreen(Z)V
    .locals 0

    .line 3599
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mShouldPinOnScreen:Z

    return-void
.end method

.method public setTranslationsSessionDelegate(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;)V
    .locals 1

    .line 3568
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method shouldPinOnScreen()Z
    .locals 1

    .line 3603
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3604
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mShouldPinOnScreen:Z

    return v0
.end method

.method startDragAndDrop(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 8112
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8117
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 8122
    :cond_0
    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoDragAndDrop;->startDragAndDrop(Landroid/view/View;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public stop()V
    .locals 3

    .line 2389
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:Stop"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method updateDragImage(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 8126
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8131
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 8136
    :cond_0
    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoDragAndDrop;->updateDragImage(Landroid/view/View;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method updateOverscrollOffset(FF)V
    .locals 2

    .line 7999
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 8003
    invoke-virtual {v0, p1, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setDistance(FI)V

    .line 8004
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setDistance(FI)V

    return-void
.end method

.method updateOverscrollVelocity(FF)V
    .locals 3

    .line 7985
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr p1, v1

    const/4 v2, 0x0

    .line 7990
    invoke-virtual {v0, p1, v2}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setVelocity(FI)V

    .line 7991
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    mul-float/2addr p2, v1

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setVelocity(FI)V

    return-void
.end method
