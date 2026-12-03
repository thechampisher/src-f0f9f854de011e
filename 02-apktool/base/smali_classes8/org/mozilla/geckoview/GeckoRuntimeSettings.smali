.class public final Lorg/mozilla/geckoview/GeckoRuntimeSettings;
.super Lorg/mozilla/geckoview/RuntimeSettings;
.source "GeckoRuntimeSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$TrustedRecursiveResolverMode;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$HttpsOnlyMode;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$WebContentIsolationStrategy;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$ColorScheme;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    }
.end annotation


# static fields
.field public static final ALLOW_ALL:I = 0x0

.field public static final COLOR_SCHEME_DARK:I = 0x1

.field public static final COLOR_SCHEME_LIGHT:I = 0x0

.field public static final COLOR_SCHEME_SYSTEM:I = -0x1

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoRuntimeSettings;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_FONT_SIZE_FACTOR:F = 1.0f

.field private static final DEFAULT_LARGE_KEEPALIVE_FACTOR:I = 0x1

.field private static final FONT_INFLATION_BASE_VALUE:I = 0x78

.field public static final HTTPS_ONLY:I = 0x2

.field public static final HTTPS_ONLY_PRIVATE:I = 0x1

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRuntimeSettings"

.field public static final STRATEGY_ISOLATE_EVERYTHING:I = 0x1

.field public static final STRATEGY_ISOLATE_HIGH_VALUE:I = 0x2

.field public static final STRATEGY_ISOLATE_NOTHING:I = 0x0

.field public static final TRR_MODE_DISABLED:I = 0x5

.field public static final TRR_MODE_FIRST:I = 0x2

.field public static final TRR_MODE_OFF:I = 0x0

.field public static final TRR_MODE_ONLY:I = 0x3


# instance fields
.field final mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mArgs:[Ljava/lang/String;

.field final mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field mConfigFilePath:Ljava/lang/String;

.field final mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mConsoleServiceToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

.field final mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mCrashHandler:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field

.field mDebugPause:Z

.field final mDevToolsConsoleToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mDisableShip:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mDisplayDensityOverride:F

.field mDisplayDpiOverride:I

.field final mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

.field final mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mExtras:Landroid/os/Bundle;

.field final mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field mFontSizeFactor:F

.field mForceEnableAccessibility:Z

.field final mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mGeckoViewLogLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mGlobalPrivacyControlFunctionalityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mPreferredColorScheme:I

.field final mProcessCount:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mRequestedLocales:[Ljava/lang/String;

.field private mRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

.field mScreenHeightOverride:I

.field mScreenWidthOverride:I

.field final mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mUseMaxScreenDepth:Z

.field final mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 2041
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 720
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V
    .locals 8

    const/4 v0, 0x0

    .line 724
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 607
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "dom.manifest.enabled"

    invoke-direct {v1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 608
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v4, "javascript.enabled"

    invoke-direct {v1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 609
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v4, 0x0

    .line 619
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 610
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string v7, "devtools.debugger.remote-enabled"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 611
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v7, "browser.display.use_document_fonts"

    .line 612
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 613
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "geckoview.console.enabled"

    .line 614
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 615
    iput v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    .line 616
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "security.enterprise_roots.enabled"

    .line 617
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 618
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "font.size.inflation.minTwips"

    .line 619
    invoke-direct {v1, p0, v2, v5}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 620
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "formhelper.autozoom"

    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 621
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "apz.allow_double_tap_zooming"

    .line 622
    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 623
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v7, "webgl.msaa-samples"

    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 624
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "geckoview.logging"

    const-string v7, "Warn"

    invoke-direct {v1, p0, v2, v7}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGeckoViewLogLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 626
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "consoleservice.logcat"

    .line 627
    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleServiceToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 628
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "devtools.console.stdout.chrome"

    .line 629
    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDevToolsConsoleToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 630
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "general.aboutConfig.enable"

    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 631
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "fission.autostart"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 633
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "browser.ui.zoom.force-user-scalable"

    .line 634
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 635
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "fission.webContentIsolationStrategy"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 637
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "signon.autofillForms"

    .line 638
    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 639
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "browser.translations.automaticallyPopup"

    .line 640
    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 641
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "dom.security.https_only_mode"

    .line 642
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 643
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "dom.security.https_only_mode_pbm"

    .line 644
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 645
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "network.trr.mode"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 647
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "network.trr.uri"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 649
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "network.trr.excluded-domains"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 651
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "network.http.largeKeepaliveFactor"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 653
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v7, "dom.ipc.processCount"

    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProcessCount:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 654
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "extensions.webapi.enabled"

    .line 655
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 656
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "extensions.webextensions.remote"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 658
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "extensions.webextensions.crash.timeframe"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 660
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "extensions.webextensions.crash.threshold"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 662
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.globalprivacycontrol.enabled"

    .line 663
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 664
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.globalprivacycontrol.pbmode.enabled"

    .line 665
    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 666
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.globalprivacycontrol.functionality.enabled"

    .line 667
    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlFunctionalityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 668
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.fingerprintingProtection"

    .line 669
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 670
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.fingerprintingProtection.pbmode"

    .line 671
    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 672
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "privacy.fingerprintingProtection.overrides"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 674
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "javascript.options.use_fdlibm_for_sin_cos_tan"

    .line 675
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 676
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "toolkit.telemetry.user_characteristics_ping.current_version"

    .line 677
    invoke-direct {v1, p0, v2, v5}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 678
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v2, "fission.disableSessionHistoryInParent"

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisableShip:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 680
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "network.fetchpriority.enabled"

    .line 681
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 682
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "javascript.options.mem.gc_parallel_marking"

    .line 683
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 684
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "network.cookie.cookieBehavior.optInPartitioning"

    .line 685
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 686
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "network.cookie.cookieBehavior.optInPartitioning.pbmode"

    .line 687
    invoke-direct {v1, p0, v2, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 688
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "security.pki.certificate_transparency.mode"

    .line 689
    invoke-direct {v1, p0, v2, v5}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v1, -0x1

    .line 691
    iput v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    const/high16 v1, -0x40800000    # -1.0f

    .line 696
    iput v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    if-nez p1, :cond_0

    .line 727
    new-array p1, v4, [Ljava/lang/String;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 728
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 729
    new-instance p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-direct {p1, p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-void

    .line 733
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->updateSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    return-void
.end method

.method private commitLocales()V
    .locals 3

    .line 1261
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1262
    const-string v1, "requestedLocales"

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1263
    const-string v1, "acceptLanguages"

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->computeAcceptLanguages()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1264
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v2, "GeckoView:SetLocale"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method private computeAcceptLanguages()Ljava/lang/String;
    .locals 7

    .line 1268
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1271
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1272
    array-length v3, v1

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v1, v4

    .line 1273
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1277
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getSystemLocalesForAcceptLanguage()[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    :goto_1
    if-ge v2, v3, :cond_2

    aget-object v4, v1, v2

    .line 1278
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 1279
    invoke-virtual {v0, v5}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 1280
    invoke-virtual {v0, v5, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1284
    :cond_2
    const-string v1, ","

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getSystemLocalesForAcceptLanguage()[Ljava/lang/String;
    .locals 4

    .line 1289
    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    move-result-object v0

    .line 1290
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 1291
    :goto_0
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 1293
    invoke-virtual {v0, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/util/LocaleUtils;->getLanguageTagForAcceptLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private sanitizeFontSizeFactor(F)F
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    .line 1427
    const-string p1, "GeckoRuntimeSettings"

    const-string v0, "fontSizeFactor cannot be < 0"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 p1, 0x3f800000    # 1.0f

    :cond_0
    return p1
.end method

.method private sanitizeLargeKeepaliveFactor(I)I
    .locals 2

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/16 v1, 0xa

    if-le p1, v1, :cond_0

    goto :goto_0

    :cond_0
    return p1

    .line 1883
    :cond_1
    :goto_0
    const-string p1, "GeckoRuntimeSettings"

    const-string v1, "largeKeepaliveFactor must be between 1 to 10 inclusive"

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private updateSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V
    .locals 2

    .line 737
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 739
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getArguments()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 740
    new-instance v0, Landroid/os/Bundle;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 741
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 743
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 744
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 745
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 746
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 747
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 748
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 749
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 750
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 751
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 752
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 753
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    return-void
.end method


# virtual methods
.method attachTo(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    .line 710
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 711
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commit()V

    return-void
.end method

.method commit()V
    .locals 0

    .line 757
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commitLocales()V

    .line 758
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commitResetPrefs()V

    return-void
.end method

.method public getAboutConfigEnabled()Z
    .locals 1

    .line 1604
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getAllowInsecureConnections()I
    .locals 2

    .line 1765
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 1766
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    return v0

    :cond_0
    if-eqz v1, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public getArguments()[Ljava/lang/String;
    .locals 1

    .line 767
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    return-object v0
.end method

.method public getAutomaticFontSizeAdjustment()Z
    .locals 1

    .line 1370
    invoke-static {}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getEnabled()Z

    move-result v0

    return v0
.end method

.method public getCertificateTransparencyMode()I
    .locals 1

    .line 1056
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getConfigFilePath()Ljava/lang/String;
    .locals 1

    .line 790
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public getConsoleOutputEnabled()Z
    .locals 1

    .line 1344
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getContentBlocking()Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 604
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object v0
.end method

.method public getCookieBehaviorOptInPartitioning()Z
    .locals 1

    .line 941
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCookieBehaviorOptInPartitioningPBM()Z
    .locals 1

    .line 950
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCrashHandler()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation

    .line 1187
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    return-object v0
.end method

.method public getDisableShip()Ljava/lang/Boolean;
    .locals 1

    .line 1982
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisableShip:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getDisplayDensityOverride()Ljava/lang/Float;
    .locals 2

    .line 1167
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    .line 1168
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDisplayDpiOverride()Ljava/lang/Integer;
    .locals 1

    .line 1179
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    if-lez v0, :cond_0

    .line 1180
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDoubleTapZoomingEnabled()Z
    .locals 1

    .line 1554
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getEnterpriseRootsEnabled()Z
    .locals 1

    .line 1417
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 1

    .line 1595
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    return-object v0
.end method

.method public getExtensionsProcessCrashThreshold()Ljava/lang/Integer;
    .locals 1

    .line 979
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getExtensionsProcessCrashTimeframe()Ljava/lang/Long;
    .locals 1

    .line 989
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method public getExtensionsProcessEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 959
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getExtensionsWebAPIEnabled()Z
    .locals 1

    .line 1228
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getExtras()Landroid/os/Bundle;
    .locals 1

    .line 776
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    return-object v0
.end method

.method public getFdlibmMathEnabled()Z
    .locals 1

    .line 909
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getFetchPriorityEnabled()Z
    .locals 1

    .line 1034
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getFingerprintingProtection()Z
    .locals 1

    .line 882
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getFingerprintingProtectionOverrides()Ljava/lang/String;
    .locals 1

    .line 900
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getFingerprintingProtectionPrivateBrowsing()Z
    .locals 1

    .line 891
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getFissionEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 1710
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getFontInflationEnabled()Z
    .locals 1

    .line 1488
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getFontSizeFactor()F
    .locals 1

    .line 1456
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    return v0
.end method

.method public getForceEnableAccessibility()Z
    .locals 1

    .line 1135
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    return v0
.end method

.method public getForceUserScalableEnabled()Z
    .locals 1

    .line 1679
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getGlMsaaLevel()I
    .locals 1

    .line 1574
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getGlobalPrivacyControl()Z
    .locals 1

    .line 1237
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getGlobalPrivacyControlPrivateMode()Z
    .locals 1

    .line 1246
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getInputAutoZoomEnabled()Z
    .locals 1

    .line 1534
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getJavaScriptEnabled()Z
    .locals 1

    .line 799
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getLargeKeepaliveFactor()I
    .locals 1

    .line 1850
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getLocales()[Ljava/lang/String;
    .locals 1

    .line 1209
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    return-object v0
.end method

.method public getLoginAutofillEnabled()Z
    .locals 1

    .line 1700
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getParallelMarkingEnabled()Z
    .locals 1

    .line 1077
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getPauseForDebuggerEnabled()Z
    .locals 1

    .line 1126
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    return v0
.end method

.method public getPreferredColorScheme()I
    .locals 1

    .line 1510
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    return v0
.end method

.method public getRemoteDebuggingEnabled()Z
    .locals 1

    .line 1086
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 716
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    return-object v0
.end method

.method public getScreenSizeOverride()Landroid/graphics/Rect;
    .locals 4

    .line 1197
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    if-lez v0, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    if-lez v0, :cond_0

    .line 1198
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTranslationsOfferPopup()Z
    .locals 1

    .line 1731
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getTrustedRecursiveResolverExcludedDomains()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1930
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1931
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1932
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v0

    .line 1934
    :cond_0
    const-string v1, "[\\s,]+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getTrustedRecursiveResolverUri()Ljava/lang/String;
    .locals 1

    .line 1910
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getTrustedRecusiveResolverMode()I
    .locals 2

    .line 1829
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    return v1
.end method

.method public getUseMaxScreenDepth()Z
    .locals 1

    .line 1158
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    return v0
.end method

.method public getUserCharacteristicPingCurrentVersion()I
    .locals 1

    .line 1956
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getWebContentIsolationStrategy()Ljava/lang/Integer;
    .locals 1

    .line 1655
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getWebFontsEnabled()Z
    .locals 1

    .line 1106
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getWebManifestEnabled()Z
    .locals 1

    .line 1320
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 2013
    invoke-super {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->readFromParcel(Landroid/os/Parcel;)V

    .line 2015
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 2016
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    invoke-virtual {v0, p1}, Landroid/os/Bundle;->readFromParcel(Landroid/os/Parcel;)V

    .line 2017
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 2018
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 2019
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 2020
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 2021
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 2022
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 2023
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 2025
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2030
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2032
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2037
    :catch_0
    :cond_0
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 2038
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    return-void
.end method

.method public setAboutConfigEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1616
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setAllowInsecureConnections(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 3

    const/4 v0, 0x0

    .line 1784
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v2, 0x2

    if-ne p1, v2, :cond_0

    .line 1792
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1793
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0

    .line 1796
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid setting for setAllowInsecureConnections"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1788
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1789
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0

    .line 1784
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1785
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setAutomaticFontSizeAdjustment(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1359
    invoke-static {}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->setEnabled(Z)V

    return-object p0
.end method

.method public setCertificateTransparencyMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1046
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setConsoleOutputEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1334
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setCookieBehaviorOptInPartitioning(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 919
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setCookieBehaviorOptInPartitioningPBM(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 931
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setDoubleTapZoomingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1564
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setEnterpriseRootsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1407
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setExtensionsProcessCrashThreshold(Ljava/lang/Integer;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1000
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setExtensionsProcessCrashTimeframe(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1013
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setExtensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 969
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setExtensionsWebAPIEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1256
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setFdlibmMathEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 872
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setFetchPriorityEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1024
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setFingerprintingProtection(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 836
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setFingerprintingProtectionOverrides(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 861
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setFingerprintingProtectionPrivateBrowsing(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 848
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setFontInflationEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    if-eqz p1, :cond_0

    const/high16 p1, 0x42f00000    # 120.0f

    .line 1477
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontSizeFactor()F

    move-result v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1478
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setFontSizeFactor(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1391
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getAutomaticFontSizeAdjustment()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1394
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontSizeFactorInternal(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object p1

    return-object p1

    .line 1392
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Not allowed when automatic font size adjustment is enabled"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method setFontSizeFactorInternal(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1437
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->sanitizeFontSizeFactor(F)F

    move-result p1

    .line 1438
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    return-object p0

    .line 1441
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    .line 1442
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontInflationEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    const/high16 v0, 0x42f00000    # 120.0f

    mul-float/2addr p1, v0

    .line 1443
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 1444
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1446
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    return-object p0
.end method

.method public setForceEnableAccessibility(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 0

    .line 1147
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 1148
    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->setForceEnabled(Z)V

    return-object p0
.end method

.method public setForceUserScalableEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1690
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setGlMsaaLevel(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1584
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setGlobalPrivacyControl(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 822
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 824
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 825
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlFunctionalityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setInputAutoZoomEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1544
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setJavaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 809
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setLargeKeepaliveFactor(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1899
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->sanitizeLargeKeepaliveFactor(I)I

    move-result p1

    .line 1900
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setLocales([Ljava/lang/String;)V
    .locals 0

    .line 1218
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 1219
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commitLocales()V

    return-void
.end method

.method public setLoginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1742
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setParallelMarkingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1067
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPreferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1521
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    if-eq v0, p1, :cond_0

    .line 1522
    iput p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    .line 1523
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    :cond_0
    return-object p0
.end method

.method setProcessCount(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1988
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProcessCount:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRemoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1096
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setTranslationsOfferPopup(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1721
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setTrustedRecursiveResolverExcludedDomains(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoRuntimeSettings;"
        }
    .end annotation

    .line 1946
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v1, ","

    invoke-static {v1, p1}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setTrustedRecursiveResolverMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 1870
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid setting for setTrustedRecursiveResolverMode"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1867
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setTrustedRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1920
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setUserCharacteristicPingCurrentVersion(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1966
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setWebContentIsolationStrategy(Ljava/lang/Integer;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1669
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setWebFontsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1116
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setWebManifestEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1310
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 1994
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/RuntimeSettings;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1996
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 1997
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1998
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1999
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 2000
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 2001
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 2002
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2003
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2004
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2005
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2006
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 2007
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
