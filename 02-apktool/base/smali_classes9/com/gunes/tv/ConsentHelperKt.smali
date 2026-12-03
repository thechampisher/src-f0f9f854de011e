.class public final Lcom/gunes/tv/ConsentHelperKt;
.super Ljava/lang/Object;
.source "ConsentHelper.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u000c\u0010\u0007\u001a\u00020\u0008*\u00020\tH\u0001\u001a\u000c\u0010\n\u001a\u00020\u0008*\u00020\tH\u0001\u001a\u0010\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0000\u001a\u0014\u0010\u000f\u001a\u00020\u0008*\u00020\t2\u0006\u0010\u0010\u001a\u00020\u0011H\u0003\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0006X\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "TAG",
        "",
        "isMobileAdsInitialized",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "TEST_DEVICE_HASH_ID",
        "TEST_GEOGRAPHY",
        "",
        "initConsent",
        "",
        "Lcom/gunes/tv/MainActivity;",
        "showPrivacyOptions",
        "isPrivacyOptionsRequired",
        "",
        "context",
        "Landroid/content/Context;",
        "startMobileAds",
        "consentInfo",
        "Lcom/google/android/ump/ConsentInformation;",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Consent"

.field private static final TEST_DEVICE_HASH_ID:Ljava/lang/String; = ""

.field private static final TEST_GEOGRAPHY:I

.field private static final isMobileAdsInitialized:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public static synthetic $r8$lambda$2uGR1scKVFyMebnkj8VAUtVp530(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ConsentHelperKt;->initConsent$lambda$0(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XrmflgxsIjhasLPmyD5ZpwHM8Zc(Lcom/gunes/tv/MainActivity;Lcom/google/android/gms/ads/initialization/InitializationStatus;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ConsentHelperKt;->startMobileAds$lambda$0(Lcom/gunes/tv/MainActivity;Lcom/google/android/gms/ads/initialization/InitializationStatus;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gnr_DtqPjaTgSuTuBqqOC0jNY_0(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/FormError;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ConsentHelperKt;->showPrivacyOptions$lambda$0(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/FormError;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kalFmvZKzgnBnI5NJ_CSJ_huUcA(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;Lcom/google/android/ump/FormError;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ConsentHelperKt;->initConsent$lambda$1(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;Lcom/google/android/ump/FormError;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pyFswAN3CK9bjHYpZ2jCKqYdYz4(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;Lcom/google/android/ump/FormError;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ConsentHelperKt;->initConsent$lambda$0$0(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;Lcom/google/android/ump/FormError;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/gunes/tv/ConsentHelperKt;->isMobileAdsInitialized:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    .line 35
    sput v0, Lcom/gunes/tv/ConsentHelperKt;->TEST_GEOGRAPHY:I

    return-void
.end method

.method public static final initConsent(Lcom/gunes/tv/MainActivity;)V
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/google/android/ump/UserMessagingPlatform;->getConsentInformation(Landroid/content/Context;)Lcom/google/android/ump/ConsentInformation;

    move-result-object v0

    .line 48
    new-instance v1, Lcom/google/android/ump/ConsentRequestParameters$Builder;

    invoke-direct {v1}, Lcom/google/android/ump/ConsentRequestParameters$Builder;-><init>()V

    const/4 v2, 0x0

    .line 49
    invoke-virtual {v1, v2}, Lcom/google/android/ump/ConsentRequestParameters$Builder;->setTagForUnderAgeOfConsent(Z)Lcom/google/android/ump/ConsentRequestParameters$Builder;

    move-result-object v1

    .line 61
    invoke-virtual {v1}, Lcom/google/android/ump/ConsentRequestParameters$Builder;->build()Lcom/google/android/ump/ConsentRequestParameters;

    move-result-object v1

    .line 64
    invoke-interface {v0}, Lcom/google/android/ump/ConsentInformation;->canRequestAds()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 65
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0, v0}, Lcom/gunes/tv/ConsentHelperKt;->startMobileAds(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V

    .line 70
    :cond_0
    move-object v2, p0

    check-cast v2, Landroid/app/Activity;

    .line 69
    new-instance v3, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v0}, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V

    new-instance v4, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, v0}, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V

    invoke-interface {v0, v2, v1, v3, v4}, Lcom/google/android/ump/ConsentInformation;->requestConsentInfoUpdate(Landroid/app/Activity;Lcom/google/android/ump/ConsentRequestParameters;Lcom/google/android/ump/ConsentInformation$OnConsentInfoUpdateSuccessListener;Lcom/google/android/ump/ConsentInformation$OnConsentInfoUpdateFailureListener;)V

    return-void
.end method

.method private static final initConsent$lambda$0(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V
    .locals 2

    .line 74
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V

    invoke-static {v0, v1}, Lcom/google/android/ump/UserMessagingPlatform;->loadAndShowConsentFormIfRequired(Landroid/app/Activity;Lcom/google/android/ump/ConsentForm$OnConsentFormDismissedListener;)V

    return-void
.end method

.method private static final initConsent$lambda$0$0(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;Lcom/google/android/ump/FormError;)V
    .locals 3

    if-eqz p2, :cond_0

    .line 76
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getTAG$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/google/android/ump/FormError;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "R\u0131za formu hatas\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    :cond_0
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lcom/gunes/tv/ConsentHelperKt;->startMobileAds(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V

    return-void
.end method

.method private static final initConsent$lambda$1(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;Lcom/google/android/ump/FormError;)V
    .locals 3

    .line 84
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getTAG$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/google/android/ump/FormError;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "R\u0131za bilgisi g\u00fcncellenemedi: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lcom/gunes/tv/ConsentHelperKt;->startMobileAds(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V

    return-void
.end method

.method public static final isPrivacyOptionsRequired(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    invoke-static {p0}, Lcom/google/android/ump/UserMessagingPlatform;->getConsentInformation(Landroid/content/Context;)Lcom/google/android/ump/ConsentInformation;

    move-result-object p0

    .line 110
    invoke-interface {p0}, Lcom/google/android/ump/ConsentInformation;->getPrivacyOptionsRequirementStatus()Lcom/google/android/ump/ConsentInformation$PrivacyOptionsRequirementStatus;

    move-result-object p0

    .line 111
    sget-object v0, Lcom/google/android/ump/ConsentInformation$PrivacyOptionsRequirementStatus;->REQUIRED:Lcom/google/android/ump/ConsentInformation$PrivacyOptionsRequirementStatus;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static final showPrivacyOptions(Lcom/gunes/tv/MainActivity;)V
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/MainActivity;)V

    invoke-static {v0, v1}, Lcom/google/android/ump/UserMessagingPlatform;->showPrivacyOptionsForm(Landroid/app/Activity;Lcom/google/android/ump/ConsentForm$OnConsentFormDismissedListener;)V

    return-void
.end method

.method private static final showPrivacyOptions$lambda$0(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/FormError;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getTAG$app_release()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/google/android/ump/FormError;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Gizlilik tercihleri formu hatas\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private static final startMobileAds(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V
    .locals 1

    .line 115
    invoke-interface {p1}, Lcom/google/android/ump/ConsentInformation;->canRequestAds()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 117
    :cond_0
    sget-object p1, Lcom/gunes/tv/ConsentHelperKt;->isMobileAdsInitialized:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result p1

    if-nez p1, :cond_1

    .line 119
    move-object p1, p0

    check-cast p1, Landroid/content/Context;

    new-instance v0, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/MainActivity;)V

    invoke-static {p1, v0}, Lcom/google/android/gms/ads/MobileAds;->initialize(Landroid/content/Context;Lcom/google/android/gms/ads/initialization/OnInitializationCompleteListener;)V

    return-void

    .line 126
    :cond_1
    invoke-static {p0}, Lcom/gunes/tv/MainActivityAdsKt;->loadMobileAds(Lcom/gunes/tv/MainActivity;)V

    return-void
.end method

.method private static final startMobileAds$lambda$0(Lcom/gunes/tv/MainActivity;Lcom/google/android/gms/ads/initialization/InitializationStatus;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 120
    invoke-static {p1}, Lcom/google/android/gms/ads/MobileAds;->setAppMuted(Z)V

    .line 121
    invoke-static {p0}, Lcom/gunes/tv/MainActivityAdsKt;->loadMobileAds(Lcom/gunes/tv/MainActivity;)V

    return-void
.end method
