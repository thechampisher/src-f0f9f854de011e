.class public Lorg/mozilla/geckoview/ContentBlocking$Settings;
.super Lorg/mozilla/geckoview/RuntimeSettings;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Settings"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/ContentBlocking$Settings;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;


# instance fields
.field final mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mCbhGlobalRulesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCbhGlobalRulesSubFramesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCbhMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCbhModePrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mChbDetectOnlyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mSafeBrowsingProviders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
            ">;"
        }
    .end annotation
.end field

.field final mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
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
    .locals 3

    const/4 v0, 0x2

    .line 84
    new-array v0, v0, [Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    const/4 v1, 0x0

    sget-object v2, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_LEGACY_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    aput-object v2, v0, v1

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 956
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 445
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V
    .locals 1

    const/4 v0, 0x0

    .line 454
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V
    .locals 5

    .line 465
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 82
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 342
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/16 v0, 0x2e

    .line 344
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->catToAtPref(I)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "urlclassifier.trackingTable"

    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 345
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v0, 0x0

    .line 346
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "privacy.trackingprotection.cryptomining.enabled"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 347
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string/jumbo v2, "urlclassifier.features.cryptomining.blacklistTables"

    .line 350
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmListPref(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 351
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.trackingprotection.fingerprinting.enabled"

    .line 352
    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 353
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string/jumbo v2, "urlclassifier.features.fingerprinting.blacklistTables"

    .line 356
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpListPref(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 357
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.socialtracking.block_cookies.enabled"

    .line 358
    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 359
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.trackingprotection.socialtracking.enabled"

    .line 360
    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 361
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/16 v2, 0x100

    const-string v3, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    .line 364
    invoke-static {v0, v2, v3}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "urlclassifier.features.socialtracking.annotate.blacklistTables"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 366
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v2, 0x1

    .line 367
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "browser.safebrowsing.malware.enabled"

    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 368
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v4, "browser.safebrowsing.phishing.enabled"

    .line 369
    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 370
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v3, 0x5

    .line 372
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "network.cookie.cookieBehavior"

    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 373
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v4, "network.cookie.cookieBehavior.pbmode"

    .line 376
    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 377
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v3, "privacy.purge_trackers.enabled"

    .line 378
    invoke-direct {p1, p0, v3, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 380
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v3, "privacy.trackingprotection.annotate_channels"

    .line 381
    invoke-direct {p1, p0, v3, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 382
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v3, "privacy.annotate_channels.strict_list.enabled"

    .line 383
    invoke-direct {p1, p0, v3, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 385
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v3, "cookiebanners.service.mode"

    .line 387
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {p1, p0, v3, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 388
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v3, "cookiebanners.service.mode.privateBrowsing"

    .line 391
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhModePrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 393
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "cookiebanners.service.detectOnly"

    .line 394
    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mChbDetectOnlyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 396
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "cookiebanners.service.enableGlobalRules"

    .line 397
    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 399
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "cookiebanners.service.enableGlobalRules.subFrames"

    .line 400
    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesSubFramesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 402
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.query_stripping.enabled"

    .line 403
    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 405
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.query_stripping.enabled.pbmode"

    .line 406
    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 408
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.query_stripping.allow_list"

    const-string v3, ""

    invoke-direct {p1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 411
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.query_stripping.strip_list"

    invoke-direct {p1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 414
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.trackingprotection.emailtracking.enabled"

    .line 415
    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 417
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.trackingprotection.emailtracking.pbmode.enabled"

    .line 418
    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 420
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/16 v1, 0x200

    const-string v2, "base-email-track-digest256"

    .line 423
    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "urlclassifier.features.emailtracking.blocklistTables"

    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 425
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v0, "moztest-malware-simple"

    const-string v1, "moztest-unwanted-simple"

    const-string v2, "goog-malware-proto"

    const-string v3, "goog-unwanted-proto"

    const-string v4, "moztest-harmful-simple"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 428
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "urlclassifier.malwareTable"

    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 434
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v0, "goog-phish-proto"

    const-string v1, "moztest-phish-simple"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 437
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "urlclassifier.phishTable"

    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    if-eqz p2, :cond_0

    .line 468
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    return-void

    .line 471
    :cond_0
    sget-object p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;->DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-void
.end method


# virtual methods
.method public getAntiTrackingCategories()I
    .locals 2

    .line 680
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->atListToAtCat(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 681
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->cmListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 682
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->fpListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 683
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->stListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 684
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->etbListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method public getCookieBannerDetectOnlyMode()Z
    .locals 1

    .line 920
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mChbDetectOnlyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCookieBannerGlobalRulesEnabled()Z
    .locals 1

    .line 829
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCookieBannerGlobalRulesSubFramesEnabled()Z
    .locals 1

    .line 911
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesSubFramesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCookieBannerMode()I
    .locals 1

    .line 930
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCookieBannerModePrivateBrowsing()I
    .locals 1

    .line 953
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhModePrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCookieBehavior()I
    .locals 1

    .line 727
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCookieBehaviorPrivateMode()I
    .locals 1

    .line 749
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCookiePurging()Z
    .locals 1

    .line 770
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getEmailTrackerBlockingPrivateBrowsingEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 850
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getEnhancedTrackingProtectionLevel()I
    .locals 1

    .line 693
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    return v0

    .line 695
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public getQueryParameterStrippingAllowList()[Ljava/lang/String;
    .locals 1

    .line 570
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getQueryParameterStrippingEnabled()Z
    .locals 1

    .line 881
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getQueryParameterStrippingPrivateBrowsingEnabled()Z
    .locals 1

    .line 902
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getQueryParameterStrippingStripList()[Ljava/lang/String;
    .locals 1

    .line 592
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingCategories()I
    .locals 2

    .line 716
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->sbMalwareToSbCat(Z)I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 717
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->sbPhishingToSbCat(Z)I

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method public getSafeBrowsingMalwareTable()[Ljava/lang/String;
    .locals 1

    .line 548
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingPhishingTable()[Ljava/lang/String;
    .locals 1

    .line 525
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingProviders()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
            ">;"
        }
    .end annotation

    .line 492
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getStrictSocialTrackingProtection()Z
    .locals 1

    .line 707
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setAntiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 3

    .line 615
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToAtPref(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 617
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 618
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmListPref(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 620
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 621
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpListPref(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 623
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToStPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 624
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/16 v1, 0x100

    const-string v2, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    invoke-static {p1, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 626
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToEtbPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 627
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/16 v1, 0x200

    const-string v2, "base-email-track-digest256"

    invoke-static {p1, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setCookieBannerDetectOnlyMode(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 807
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mChbDetectOnlyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setCookieBannerGlobalRulesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 819
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setCookieBannerGlobalRulesSubFramesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 840
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesSubFramesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setCookieBannerMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 794
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setCookieBannerModePrivateBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 942
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhModePrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setCookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 738
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setCookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 760
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setCookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 783
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setEmailTrackerBlockingPrivateBrowsing(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 860
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setEnhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 5

    .line 641
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq p1, v3, :cond_1

    if-ne p1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v4, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v3

    .line 642
    :goto_1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 641
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 643
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    if-ne p1, v2, :cond_2

    move v1, v3

    :cond_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public varargs setQueryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 559
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setQueryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 871
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setQueryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 892
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public varargs setQueryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 581
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSafeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 2

    .line 669
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbMalware(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 670
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbPhishing(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public varargs setSafeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 603
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public varargs setSafeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 536
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method public varargs setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 6

    .line 508
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 510
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 511
    iget-object v3, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v5, p0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public setStrictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 657
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    return-object p0
.end method

.method protected updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 4

    .line 477
    invoke-super {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 479
    check-cast p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 480
    iget-object p1, p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 481
    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v3, p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method
