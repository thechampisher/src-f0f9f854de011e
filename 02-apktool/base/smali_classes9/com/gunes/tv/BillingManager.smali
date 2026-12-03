.class public final Lcom/gunes/tv/BillingManager;
.super Ljava/lang/Object;
.source "BillingManager.kt"

# interfaces
.implements Lcom/android/billingclient/api/PurchasesUpdatedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/BillingManager$Companion;,
        Lcom/gunes/tv/BillingManager$SubscriptionPlan;,
        Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;,
        Lcom/gunes/tv/BillingManager$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBillingManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BillingManager.kt\ncom/gunes/tv/BillingManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,364:1\n1761#2,3:365\n1761#2,3:368\n*S KotlinDebug\n*F\n+ 1 BillingManager.kt\ncom/gunes/tv/BillingManager\n*L\n290#1:365,3\n141#1:368,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000x\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0008\u0007\u0018\u0000 62\u00020\u0001:\u0003456B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\u0015\u001a\u00020\u00142\u0010\u0008\u0002\u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u0017J\u001e\u0010\u0018\u001a\u00020\u00142\u0016\u0008\u0002\u0010\u0019\u001a\u0010\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u001aJ$\u0010\u001b\u001a\u00020\u00142\u0008\u0008\u0002\u0010\u001c\u001a\u00020\u00112\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u001d\u0012\u0004\u0012\u00020\u00140\u001aJ.\u0010\u001e\u001a\u00020\u00142\u0008\u0008\u0002\u0010\u001f\u001a\u00020 2\u001c\u0010\u0019\u001a\u0018\u0012\u0006\u0012\u0004\u0018\u00010\u000f\u0012\u0006\u0012\u0004\u0018\u00010\u000e\u0012\u0004\u0012\u00020\u00140\u0013J4\u0010!\u001a\u00020\u00142\u0006\u0010\"\u001a\u00020#2\u0008\u0008\u0002\u0010\u001f\u001a\u00020 2\u001a\u0010\u0019\u001a\u0016\u0012\u0004\u0012\u00020\u0011\u0012\u0006\u0012\u0004\u0018\u00010\u000e\u0012\u0004\u0012\u00020\u00140\u0013J \u0010$\u001a\u00020\u00142\u0006\u0010%\u001a\u00020&2\u000e\u0010\'\u001a\n\u0012\u0004\u0012\u00020)\u0018\u00010(H\u0016J\u0010\u0010*\u001a\u00020\u00142\u0006\u0010+\u001a\u00020)H\u0002J\u0010\u0010,\u001a\u00020\u00142\u0006\u0010-\u001a\u00020\u0011H\u0002J\u0018\u0010.\u001a\u00020\u00142\u0006\u0010/\u001a\u00020\u00112\u0006\u00100\u001a\u00020\u000eH\u0002J\u0008\u00101\u001a\u00020\u001dH\u0002J\u0014\u00102\u001a\u0004\u0018\u00010\u000e2\u0008\u00103\u001a\u0004\u0018\u00010\u000fH\u0002R\u0016\u0010\u0006\u001a\n \u0007*\u0004\u0018\u00010\u00030\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u0010\u0012\u001a\u0018\u0012\u0004\u0012\u00020\u0011\u0012\u0006\u0012\u0004\u0018\u00010\u000e\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00067"
    }
    d2 = {
        "Lcom/gunes/tv/BillingManager;",
        "Lcom/android/billingclient/api/PurchasesUpdatedListener;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "appContext",
        "kotlin.jvm.PlatformType",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "billingClient",
        "Lcom/android/billingclient/api/BillingClient;",
        "cachedProductDetailsMap",
        "",
        "",
        "Lcom/android/billingclient/api/ProductDetails;",
        "hasQueriedAllPlans",
        "",
        "onPurchaseResultListener",
        "Lkotlin/Function2;",
        "",
        "startConnection",
        "onConnected",
        "Lkotlin/Function0;",
        "checkSubscriptionStatus",
        "onResult",
        "Lkotlin/Function1;",
        "queryAllSubscriptionPlans",
        "forceRefresh",
        "Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;",
        "querySubscriptionProductDetails",
        "plan",
        "Lcom/gunes/tv/BillingManager$SubscriptionPlan;",
        "launchSubscriptionFlow",
        "activity",
        "Landroid/app/Activity;",
        "onPurchasesUpdated",
        "billingResult",
        "Lcom/android/billingclient/api/BillingResult;",
        "purchases",
        "",
        "Lcom/android/billingclient/api/Purchase;",
        "acknowledgePurchase",
        "purchase",
        "saveSubscriptionStatus",
        "isSubscribed",
        "notifyPurchaseResult",
        "success",
        "message",
        "buildPlansInfoFromCache",
        "getFormattedPrice",
        "productDetails",
        "SubscriptionPlan",
        "SubscriptionPlansInfo",
        "Companion",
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

.field private static final ALL_SUBSCRIPTION_PRODUCT_IDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/gunes/tv/BillingManager$Companion;

.field private static volatile INSTANCE:Lcom/gunes/tv/BillingManager; = null

.field private static final KEY_IS_SUBSCRIBED:Ljava/lang/String; = "is_subscribed_remove_ads"

.field private static final KEY_LAST_CHECK_TIME:Ljava/lang/String; = "subscription_last_check_time"

.field private static final PREFS_NAME:Ljava/lang/String; = "ad_preferences"

.field public static final PRODUCT_ID_REMOVE_ADS_MONTHLY:Ljava/lang/String; = "sub_remove_ads_monthly"

.field public static final PRODUCT_ID_REMOVE_ADS_YEARLY:Ljava/lang/String; = "sub_remove_ads_yearly"

.field public static final TAG:Ljava/lang/String; = "BillingManager"


# instance fields
.field private final appContext:Landroid/content/Context;

.field private billingClient:Lcom/android/billingclient/api/BillingClient;

.field private final cachedProductDetailsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/billingclient/api/ProductDetails;",
            ">;"
        }
    .end annotation
.end field

.field private hasQueriedAllPlans:Z

.field private onPurchaseResultListener:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Boolean;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public static synthetic $r8$lambda$3nXJ5DUqyiI-eC6PO_VXlOCfxrY(Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/BillingManager;Landroid/app/Activity;Lcom/android/billingclient/api/ProductDetails;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/BillingManager;->launchSubscriptionFlow$lambda$0(Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/BillingManager;Landroid/app/Activity;Lcom/android/billingclient/api/ProductDetails;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7d_NiGYavUBVT3rnO82BWqDvMoo(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/BillingManager;->queryAllSubscriptionPlans$lambda$1(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RWqXdgG3-ZcNJjM9HInzV_vqOCE(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/BillingManager;->querySubscriptionProductDetails$lambda$0(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VIGLJ6pSvt9-8zSsKbnn_EwFNgs(Lcom/gunes/tv/BillingManager;Lcom/android/billingclient/api/BillingResult;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/BillingManager;->acknowledgePurchase$lambda$0(Lcom/gunes/tv/BillingManager;Lcom/android/billingclient/api/BillingResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ieRZ6aqwRvekK2M3-UdviEtHSug(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/BillingManager;->launchSubscriptionFlow$lambda$1(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jTUU4v4npVITXXWA6oUGThMNz9w(Lcom/gunes/tv/BillingManager;ZLkotlin/jvm/functions/Function1;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/BillingManager;->queryAllSubscriptionPlans$lambda$0(Lcom/gunes/tv/BillingManager;ZLkotlin/jvm/functions/Function1;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tGziQ_ZCosT4KOA-srW-yP1mYvM(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/BillingManager;->checkSubscriptionStatus$lambda$1(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zPK7tim5AISncebBKbze006w4_w(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/BillingManager;->checkSubscriptionStatus$lambda$0(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/BillingManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/BillingManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/BillingManager;->Companion:Lcom/gunes/tv/BillingManager$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/BillingManager;->$stable:I

    .line 46
    const-string/jumbo v0, "sub_remove_ads_monthly"

    .line 47
    const-string/jumbo v1, "sub_remove_ads_yearly"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 45
    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/BillingManager;->ALL_SUBSCRIPTION_PRODUCT_IDS:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/BillingManager;->appContext:Landroid/content/Context;

    .line 80
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/BillingManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 81
    invoke-static {p1}, Lcom/android/billingclient/api/BillingClient;->newBuilder(Landroid/content/Context;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object p1

    .line 82
    move-object v0, p0

    check-cast v0, Lcom/android/billingclient/api/PurchasesUpdatedListener;

    invoke-virtual {p1, v0}, Lcom/android/billingclient/api/BillingClient$Builder;->setListener(Lcom/android/billingclient/api/PurchasesUpdatedListener;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object p1

    .line 84
    invoke-static {}, Lcom/android/billingclient/api/PendingPurchasesParams;->newBuilder()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;

    move-result-object v0

    .line 85
    invoke-virtual {v0}, Lcom/android/billingclient/api/PendingPurchasesParams$Builder;->enableOneTimeProducts()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;

    move-result-object v0

    .line 86
    invoke-virtual {v0}, Lcom/android/billingclient/api/PendingPurchasesParams$Builder;->enablePrepaidPlans()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Lcom/android/billingclient/api/PendingPurchasesParams$Builder;->build()Lcom/android/billingclient/api/PendingPurchasesParams;

    move-result-object v0

    .line 83
    invoke-virtual {p1, v0}, Lcom/android/billingclient/api/BillingClient$Builder;->enablePendingPurchases(Lcom/android/billingclient/api/PendingPurchasesParams;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object p1

    .line 89
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingClient$Builder;->build()Lcom/android/billingclient/api/BillingClient;

    move-result-object p1

    const-string v0, "build(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/gunes/tv/BillingManager;->billingClient:Lcom/android/billingclient/api/BillingClient;

    .line 91
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lcom/gunes/tv/BillingManager;->cachedProductDetailsMap:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/gunes/tv/BillingManager;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic access$buildPlansInfoFromCache(Lcom/gunes/tv/BillingManager;)Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/gunes/tv/BillingManager;->buildPlansInfoFromCache()Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getALL_SUBSCRIPTION_PRODUCT_IDS$cp()Ljava/util/Set;
    .locals 1

    .line 27
    sget-object v0, Lcom/gunes/tv/BillingManager;->ALL_SUBSCRIPTION_PRODUCT_IDS:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getCachedProductDetailsMap$p(Lcom/gunes/tv/BillingManager;)Ljava/util/Map;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/gunes/tv/BillingManager;->cachedProductDetailsMap:Ljava/util/Map;

    return-object p0
.end method

.method public static final synthetic access$getINSTANCE$cp()Lcom/gunes/tv/BillingManager;
    .locals 1

    .line 27
    sget-object v0, Lcom/gunes/tv/BillingManager;->INSTANCE:Lcom/gunes/tv/BillingManager;

    return-object v0
.end method

.method public static final synthetic access$getOnPurchaseResultListener$p(Lcom/gunes/tv/BillingManager;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/gunes/tv/BillingManager;->onPurchaseResultListener:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$setHasQueriedAllPlans$p(Lcom/gunes/tv/BillingManager;Z)V
    .locals 0

    .line 27
    iput-boolean p1, p0, Lcom/gunes/tv/BillingManager;->hasQueriedAllPlans:Z

    return-void
.end method

.method public static final synthetic access$setINSTANCE$cp(Lcom/gunes/tv/BillingManager;)V
    .locals 0

    .line 27
    sput-object p0, Lcom/gunes/tv/BillingManager;->INSTANCE:Lcom/gunes/tv/BillingManager;

    return-void
.end method

.method public static final synthetic access$setOnPurchaseResultListener$p(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function2;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/gunes/tv/BillingManager;->onPurchaseResultListener:Lkotlin/jvm/functions/Function2;

    return-void
.end method

.method private final acknowledgePurchase(Lcom/android/billingclient/api/Purchase;)V
    .locals 2

    .line 310
    invoke-static {}, Lcom/android/billingclient/api/AcknowledgePurchaseParams;->newBuilder()Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;

    move-result-object v0

    .line 311
    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;->setPurchaseToken(Ljava/lang/String;)Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;

    move-result-object p1

    .line 312
    invoke-virtual {p1}, Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;->build()Lcom/android/billingclient/api/AcknowledgePurchaseParams;

    move-result-object p1

    const-string v0, "build(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 314
    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->billingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v1, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/BillingManager;)V

    invoke-virtual {v0, p1, v1}, Lcom/android/billingclient/api/BillingClient;->acknowledgePurchase(Lcom/android/billingclient/api/AcknowledgePurchaseParams;Lcom/android/billingclient/api/AcknowledgePurchaseResponseListener;)V

    return-void
.end method

.method private static final acknowledgePurchase$lambda$0(Lcom/gunes/tv/BillingManager;Lcom/android/billingclient/api/BillingResult;)V
    .locals 2

    const-string v0, "billingResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 315
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    const-string v1, "BillingManager"

    if-nez v0, :cond_0

    .line 316
    const-string p1, "Satin alma basariyla dogrulandi (acknowledged)."

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 317
    invoke-direct {p0, p1}, Lcom/gunes/tv/BillingManager;->saveSubscriptionStatus(Z)V

    .line 318
    const-string v0, "Tebrikler! Reklamlar ba\u015far\u0131yla kapat\u0131ld\u0131."

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/BillingManager;->notifyPurchaseResult(ZLjava/lang/String;)V

    return-void

    .line 320
    :cond_0
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Satin alma dogrulanamadi: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private final buildPlansInfoFromCache()Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;
    .locals 5

    .line 344
    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->cachedProductDetailsMap:Ljava/util/Map;

    const-string/jumbo v1, "sub_remove_ads_monthly"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/billingclient/api/ProductDetails;

    .line 345
    iget-object v1, p0, Lcom/gunes/tv/BillingManager;->cachedProductDetailsMap:Ljava/util/Map;

    const-string/jumbo v2, "sub_remove_ads_yearly"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/billingclient/api/ProductDetails;

    .line 346
    new-instance v2, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;

    .line 348
    invoke-direct {p0, v0}, Lcom/gunes/tv/BillingManager;->getFormattedPrice(Lcom/android/billingclient/api/ProductDetails;)Ljava/lang/String;

    move-result-object v3

    .line 350
    invoke-direct {p0, v1}, Lcom/gunes/tv/BillingManager;->getFormattedPrice(Lcom/android/billingclient/api/ProductDetails;)Ljava/lang/String;

    move-result-object v4

    .line 346
    invoke-direct {v2, v0, v3, v1, v4}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;-><init>(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)V

    return-object v2
.end method

.method public static synthetic checkSubscriptionStatus$default(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 125
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/BillingManager;->checkSubscriptionStatus(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final checkSubscriptionStatus$lambda$0(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;)Lkotlin/Unit;
    .locals 0

    .line 128
    invoke-virtual {p0, p1}, Lcom/gunes/tv/BillingManager;->checkSubscriptionStatus(Lkotlin/jvm/functions/Function1;)V

    .line 129
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final checkSubscriptionStatus$lambda$1(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 9

    const-string v0, "billingResult"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "purchases"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    invoke-virtual {p2}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    const/4 v1, 0x0

    const-string v2, "BillingManager"

    if-nez v0, :cond_4

    .line 139
    new-instance p2, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {p2}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 140
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/billingclient/api/Purchase;

    .line 141
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v3

    const-string v4, "getProducts(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 368
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_1

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 369
    :cond_1
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 141
    sget-object v5, Lcom/gunes/tv/BillingManager;->ALL_SUBSCRIPTION_PRODUCT_IDS:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 143
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    .line 145
    iput-boolean v4, p2, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 148
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->isAcknowledged()Z

    move-result v3

    if-nez v3, :cond_0

    .line 149
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Lcom/gunes/tv/BillingManager;->acknowledgePurchase(Lcom/android/billingclient/api/Purchase;)V

    goto :goto_0

    .line 154
    :cond_3
    iget-boolean p3, p2, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    invoke-direct {p0, p3}, Lcom/gunes/tv/BillingManager;->saveSubscriptionStatus(Z)V

    .line 155
    iget-boolean p3, p2, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Abonelik durumu g\u00fcncellendi: isSubscribed="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    iget-object v3, p0, Lcom/gunes/tv/BillingManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p0

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance p0, Lcom/gunes/tv/BillingManager$checkSubscriptionStatus$2$1;

    invoke-direct {p0, p1, p2, v1}, Lcom/gunes/tv/BillingManager$checkSubscriptionStatus$2$1;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/coroutines/Continuation;)V

    move-object v6, p0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    .line 161
    :cond_4
    invoke-virtual {p2}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Abonelik sorgulanamadi: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    sget-object p2, Lcom/gunes/tv/BillingManager;->Companion:Lcom/gunes/tv/BillingManager$Companion;

    iget-object p3, p0, Lcom/gunes/tv/BillingManager;->appContext:Landroid/content/Context;

    const-string v0, "appContext"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lcom/gunes/tv/BillingManager$Companion;->isSubscribed(Landroid/content/Context;)Z

    move-result p2

    .line 163
    iget-object v2, p0, Lcom/gunes/tv/BillingManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p0

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance p0, Lcom/gunes/tv/BillingManager$checkSubscriptionStatus$2$2;

    invoke-direct {p0, p1, p2, v1}, Lcom/gunes/tv/BillingManager$checkSubscriptionStatus$2$2;-><init>(Lkotlin/jvm/functions/Function1;ZLkotlin/coroutines/Continuation;)V

    move-object v5, p0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final getFormattedPrice(Lcom/android/billingclient/api/ProductDetails;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 355
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getSubscriptionOfferDetails()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 356
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;

    if-eqz p1, :cond_0

    .line 357
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;->getPricingPhases()Lcom/android/billingclient/api/ProductDetails$PricingPhases;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 358
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails$PricingPhases;->getPricingPhaseList()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 359
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/billingclient/api/ProductDetails$PricingPhase;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_1

    .line 361
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails$PricingPhase;->getFormattedPrice()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v0
.end method

.method public static synthetic launchSubscriptionFlow$default(Lcom/gunes/tv/BillingManager;Landroid/app/Activity;Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    .line 241
    sget-object p2, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->MONTHLY:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    .line 239
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/BillingManager;->launchSubscriptionFlow(Landroid/app/Activity;Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method private static final launchSubscriptionFlow$lambda$0(Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/BillingManager;Landroid/app/Activity;Lcom/android/billingclient/api/ProductDetails;)Lkotlin/Unit;
    .locals 3

    const/4 v0, 0x0

    .line 249
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    if-nez p3, :cond_0

    const-string p1, "Google Play \u00fczerinde abonelik \u00fcr\u00fcn\u00fc bulunamad\u0131."

    invoke-interface {p0, v0, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 251
    :cond_0
    invoke-virtual {p3}, Lcom/android/billingclient/api/ProductDetails;->getSubscriptionOfferDetails()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;->getOfferToken()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_2

    .line 253
    const-string p1, "Google Play abonelik teklifi al\u0131namad\u0131."

    invoke-interface {p0, v0, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 256
    :cond_2
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;

    move-result-object v2

    .line 257
    invoke-virtual {v2, p3}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;->setProductDetails(Lcom/android/billingclient/api/ProductDetails;)Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;

    move-result-object p3

    .line 258
    invoke-virtual {p3, v1}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;->setOfferToken(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;

    move-result-object p3

    .line 259
    invoke-virtual {p3}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;

    move-result-object p3

    .line 255
    invoke-static {p3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    .line 262
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v1

    .line 263
    invoke-virtual {v1, p3}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setProductDetailsParamsList(Ljava/util/List;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object p3

    .line 264
    invoke-virtual {p3}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams;

    move-result-object p3

    const-string v1, "build(...)"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 266
    iget-object p1, p1, Lcom/gunes/tv/BillingManager;->billingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {p1, p2, p3}, Lcom/android/billingclient/api/BillingClient;->launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/BillingFlowParams;)Lcom/android/billingclient/api/BillingResult;

    move-result-object p1

    const-string p2, "launchBillingFlow(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 267
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p2

    if-eqz p2, :cond_3

    .line 268
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u00d6deme ak\u0131\u015f\u0131 ba\u015flat\u0131lamad\u0131: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    :cond_3
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final launchSubscriptionFlow$lambda$1(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;
    .locals 1

    const-string v0, "plans"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 278
    sget-object v0, Lcom/gunes/tv/BillingManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    .line 280
    invoke-virtual {p2}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->getYearlyDetails()Lcom/android/billingclient/api/ProductDetails;

    move-result-object p0

    goto :goto_0

    .line 278
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 279
    :cond_1
    invoke-virtual {p2}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->getMonthlyDetails()Lcom/android/billingclient/api/ProductDetails;

    move-result-object p0

    .line 282
    :goto_0
    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final notifyPurchaseResult(ZLjava/lang/String;)V
    .locals 6

    .line 337
    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lcom/gunes/tv/BillingManager$notifyPurchaseResult$1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p1, p2, v3}, Lcom/gunes/tv/BillingManager$notifyPurchaseResult$1;-><init>(Lcom/gunes/tv/BillingManager;ZLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v3, v2

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic queryAllSubscriptionPlans$default(Lcom/gunes/tv/BillingManager;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    .line 173
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/BillingManager;->queryAllSubscriptionPlans(ZLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final queryAllSubscriptionPlans$lambda$0(Lcom/gunes/tv/BillingManager;ZLkotlin/jvm/functions/Function1;)Lkotlin/Unit;
    .locals 0

    .line 184
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/BillingManager;->queryAllSubscriptionPlans(ZLkotlin/jvm/functions/Function1;)V

    .line 185
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final queryAllSubscriptionPlans$lambda$1(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)V
    .locals 9

    const-string v0, "billingResult"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "productDetailsResult"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 205
    iget-object v1, p0, Lcom/gunes/tv/BillingManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/BillingManager$queryAllSubscriptionPlans$2$1;

    const/4 v8, 0x0

    move-object v6, p0

    move-object v7, p1

    move-object v5, p2

    move-object v4, p3

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/BillingManager$queryAllSubscriptionPlans$2$1;-><init>(Lcom/android/billingclient/api/QueryProductDetailsResult;Lcom/android/billingclient/api/BillingResult;Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic querySubscriptionProductDetails$default(Lcom/gunes/tv/BillingManager;Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 225
    sget-object p1, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->MONTHLY:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    .line 224
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/BillingManager;->querySubscriptionProductDetails(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method private static final querySubscriptionProductDetails$lambda$0(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;
    .locals 1

    const-string v0, "plans"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 229
    sget-object v0, Lcom/gunes/tv/BillingManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    .line 231
    invoke-virtual {p2}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->getYearlyDetails()Lcom/android/billingclient/api/ProductDetails;

    move-result-object p0

    invoke-virtual {p2}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->getYearlyFormattedPrice()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p0, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 229
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 230
    :cond_1
    invoke-virtual {p2}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->getMonthlyDetails()Lcom/android/billingclient/api/ProductDetails;

    move-result-object p0

    invoke-virtual {p2}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->getMonthlyFormattedPrice()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p0, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final saveSubscriptionStatus(Z)V
    .locals 5

    .line 326
    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->appContext:Landroid/content/Context;

    const-string v1, "ad_preferences"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 327
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 328
    const-string v2, "is_subscribed_remove_ads"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 329
    const-string/jumbo v2, "subscription_last_check_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 330
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 333
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "isAdsDisabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static synthetic startConnection$default(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 98
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/BillingManager;->startConnection(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method


# virtual methods
.method public final checkSubscriptionStatus(Lkotlin/jvm/functions/Function1;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->billingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->isReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 127
    new-instance v0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {p0, v0}, Lcom/gunes/tv/BillingManager;->startConnection(Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 133
    :cond_0
    invoke-static {}, Lcom/android/billingclient/api/QueryPurchasesParams;->newBuilder()Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v0

    .line 134
    const-string/jumbo v1, "subs"

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->build()Lcom/android/billingclient/api/QueryPurchasesParams;

    move-result-object v0

    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    iget-object v1, p0, Lcom/gunes/tv/BillingManager;->billingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v2, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v1, v0, v2}, Lcom/android/billingclient/api/BillingClient;->queryPurchasesAsync(Lcom/android/billingclient/api/QueryPurchasesParams;Lcom/android/billingclient/api/PurchasesResponseListener;)V

    return-void
.end method

.method public final launchSubscriptionFlow(Landroid/app/Activity;Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/gunes/tv/BillingManager$SubscriptionPlan;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Boolean;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "plan"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onResult"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    iput-object p3, p0, Lcom/gunes/tv/BillingManager;->onPurchaseResultListener:Lkotlin/jvm/functions/Function2;

    .line 246
    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->cachedProductDetailsMap:Ljava/util/Map;

    invoke-virtual {p2}, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->getProductId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/billingclient/api/ProductDetails;

    .line 247
    new-instance v1, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p3, p0, p1}, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/BillingManager;Landroid/app/Activity;)V

    if-eqz v0, :cond_0

    .line 275
    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 277
    :cond_0
    new-instance p1, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda1;

    invoke-direct {p1, p2, v1}, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function1;)V

    const/4 p2, 0x1

    invoke-virtual {p0, p2, p1}, Lcom/gunes/tv/BillingManager;->queryAllSubscriptionPlans(ZLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public onPurchasesUpdated(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    const-string v0, "billingResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 288
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_5

    if-eqz p2, :cond_5

    .line 289
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/billingclient/api/Purchase;

    .line 290
    invoke-virtual {p2}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v0

    const-string v2, "getProducts(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 365
    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_1

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 366
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 290
    sget-object v3, Lcom/gunes/tv/BillingManager;->ALL_SUBSCRIPTION_PRODUCT_IDS:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 292
    invoke-virtual {p2}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v0

    if-ne v0, v1, :cond_0

    .line 294
    invoke-virtual {p2}, Lcom/android/billingclient/api/Purchase;->isAcknowledged()Z

    move-result v0

    if-nez v0, :cond_3

    .line 295
    invoke-direct {p0, p2}, Lcom/gunes/tv/BillingManager;->acknowledgePurchase(Lcom/android/billingclient/api/Purchase;)V

    goto :goto_0

    .line 297
    :cond_3
    invoke-direct {p0, v1}, Lcom/gunes/tv/BillingManager;->saveSubscriptionStatus(Z)V

    .line 298
    const-string p2, "Aboneli\u011finiz ba\u015far\u0131yla aktif edildi!"

    invoke-direct {p0, v1, p2}, Lcom/gunes/tv/BillingManager;->notifyPurchaseResult(ZLjava/lang/String;)V

    goto :goto_0

    :cond_4
    return-void

    .line 302
    :cond_5
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p2

    const/4 v0, 0x0

    if-ne p2, v1, :cond_6

    .line 303
    const-string p1, "Sat\u0131n alma i\u015flemi iptal edildi."

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/BillingManager;->notifyPurchaseResult(ZLjava/lang/String;)V

    return-void

    .line 305
    :cond_6
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Sat\u0131n alma hatas\u0131: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/BillingManager;->notifyPurchaseResult(ZLjava/lang/String;)V

    return-void
.end method

.method public final queryAllSubscriptionPlans(ZLkotlin/jvm/functions/Function1;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "onResult"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 177
    iget-boolean v0, p0, Lcom/gunes/tv/BillingManager;->hasQueriedAllPlans:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->cachedProductDetailsMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 178
    invoke-direct {p0}, Lcom/gunes/tv/BillingManager;->buildPlansInfoFromCache()Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;

    move-result-object p1

    invoke-interface {p2, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 182
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->billingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->isReady()Z

    move-result v0

    if-nez v0, :cond_1

    .line 183
    new-instance v0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1, p2}, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/BillingManager;ZLkotlin/jvm/functions/Function1;)V

    invoke-virtual {p0, v0}, Lcom/gunes/tv/BillingManager;->startConnection(Lkotlin/jvm/functions/Function0;)V

    return-void

    :cond_1
    const/4 p1, 0x2

    .line 190
    new-array p1, p1, [Lcom/android/billingclient/api/QueryProductDetailsParams$Product;

    invoke-static {}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product;->newBuilder()Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v0

    .line 191
    const-string/jumbo v1, "sub_remove_ads_monthly"

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->setProductId(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v0

    .line 192
    const-string/jumbo v1, "subs"

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->build()Lcom/android/billingclient/api/QueryProductDetailsParams$Product;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, p1, v2

    .line 194
    invoke-static {}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product;->newBuilder()Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v0

    .line 195
    const-string/jumbo v2, "sub_remove_ads_yearly"

    invoke-virtual {v0, v2}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->setProductId(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v0

    .line 196
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v0

    .line 197
    invoke-virtual {v0}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->build()Lcom/android/billingclient/api/QueryProductDetailsParams$Product;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    .line 189
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 200
    invoke-static {}, Lcom/android/billingclient/api/QueryProductDetailsParams;->newBuilder()Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;

    move-result-object v0

    .line 201
    invoke-virtual {v0, p1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;->setProductList(Ljava/util/List;)Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;

    move-result-object p1

    .line 202
    invoke-virtual {p1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;->build()Lcom/android/billingclient/api/QueryProductDetailsParams;

    move-result-object p1

    const-string v0, "build(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 204
    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->billingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v1, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p2}, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/BillingManager;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v0, p1, v1}, Lcom/android/billingclient/api/BillingClient;->queryProductDetailsAsync(Lcom/android/billingclient/api/QueryProductDetailsParams;Lcom/android/billingclient/api/ProductDetailsResponseListener;)V

    return-void
.end method

.method public final querySubscriptionProductDetails(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/BillingManager$SubscriptionPlan;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/android/billingclient/api/ProductDetails;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "plan"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onResult"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    new-instance v0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1, p2}, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function2;)V

    const/4 p1, 0x1

    const/4 p2, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1, p2}, Lcom/gunes/tv/BillingManager;->queryAllSubscriptionPlans$default(Lcom/gunes/tv/BillingManager;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    return-void
.end method

.method public final startConnection(Lkotlin/jvm/functions/Function0;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->billingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->isReady()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 100
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    return-void

    .line 104
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/BillingManager;->billingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v1, Lcom/gunes/tv/BillingManager$startConnection$1;

    invoke-direct {v1, p1, p0}, Lcom/gunes/tv/BillingManager$startConnection$1;-><init>(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/BillingManager;)V

    check-cast v1, Lcom/android/billingclient/api/BillingClientStateListener;

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient;->startConnection(Lcom/android/billingclient/api/BillingClientStateListener;)V

    return-void
.end method
