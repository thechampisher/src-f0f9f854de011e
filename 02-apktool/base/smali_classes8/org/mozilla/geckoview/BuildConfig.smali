.class public final Lorg/mozilla/geckoview/BuildConfig;
.super Ljava/lang/Object;
.source "BuildConfig.java"


# static fields
.field public static final BUILD_TYPE:Ljava/lang/String; = "debug"

.field public static final DEBUG:Z = true

.field public static final DEBUG_BUILD:Z = false

.field public static final GRE_MILESTONE:Ljava/lang/String; = "136.0.2"

.field public static final LIBRARY_PACKAGE_NAME:Ljava/lang/String; = "org.mozilla.geckoview"

.field public static final MIN_SDK_VERSION:I = 0x15

.field public static final MOZILLA_OFFICIAL:Z = true

.field public static final MOZILLA_VERSION:Ljava/lang/String; = "136.0.2"

.field public static final MOZ_ANDROID_CONTENT_SERVICE_COUNT:I = 0x28

.field public static final MOZ_ANDROID_CONTENT_SERVICE_ISOLATED_PROCESS:Z = false

.field public static final MOZ_APP_BASENAME:Ljava/lang/String; = "Fennec"

.field public static final MOZ_APP_BUILDID:Ljava/lang/String; = "20250317200840"

.field public static final MOZ_APP_DISPLAYNAME:Ljava/lang/String; = "Firefox Nightly"

.field public static final MOZ_APP_ID:Ljava/lang/String; = "{aa3c5121-dab2-40e2-81ca-7ea25febc110}"

.field public static final MOZ_APP_NAME:Ljava/lang/String; = "fennec"

.field public static final MOZ_APP_UA_NAME:Ljava/lang/String; = "Firefox"

.field public static final MOZ_APP_VENDOR:Ljava/lang/String; = "Mozilla"

.field public static final MOZ_APP_VERSION:Ljava/lang/String; = "136.0.2"

.field public static final MOZ_CRASHREPORTER:Z = true

.field public static final MOZ_UPDATE_CHANNEL:Ljava/lang/String; = "release"

.field public static final NIGHTLY_BUILD:Z = false

.field public static final OMNIJAR_NAME:Ljava/lang/String; = "assets/omni.ja"

.field public static final RELEASE_OR_BETA:Z = true

.field public static final USER_AGENT_GECKOVIEW_MOBILE:Ljava/lang/String;

.field public static final USER_AGENT_GECKOVIEW_MOBILE_ANDROID_10:Ljava/lang/String; = "Mozilla/5.0 (Android 10; Mobile; rv:136.0) Gecko/136.0 Firefox/136.0"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Mozilla/5.0 (Android "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; Mobile; rv:136.0) Gecko/136.0 Firefox/136.0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/BuildConfig;->USER_AGENT_GECKOVIEW_MOBILE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
