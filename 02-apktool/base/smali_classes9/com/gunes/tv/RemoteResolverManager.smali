.class public final Lcom/gunes/tv/RemoteResolverManager;
.super Ljava/lang/Object;
.source "RemoteResolverManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;,
        Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;,
        Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;,
        Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;,
        Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;,
        Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;,
        Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRemoteResolverManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RemoteResolverManager.kt\ncom/gunes/tv/RemoteResolverManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,524:1\n1#2:525\n1#2:536\n1617#3,9:526\n1869#3:535\n1870#3:537\n1626#3:538\n1869#3,2:539\n*S KotlinDebug\n*F\n+ 1 RemoteResolverManager.kt\ncom/gunes/tv/RemoteResolverManager\n*L\n465#1:536\n465#1:526,9\n465#1:535\n465#1:537\n465#1:538\n471#1:539,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00a8\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\t\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0007[\\]^_`aB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u00109\u001a\u00020:2\u0006\u0010;\u001a\u00020<J\u0010\u0010=\u001a\u00020:2\u0006\u0010;\u001a\u00020<H\u0002J\u0018\u0010>\u001a\u00020:2\u0006\u0010;\u001a\u00020<2\u0008\u0008\u0002\u0010?\u001a\u00020@J\u0018\u0010A\u001a\u00020@2\u0006\u0010B\u001a\u00020\u00052\u0006\u0010C\u001a\u00020\u0005H\u0002Jf\u0010D\u001a\u00020$2\u000c\u0010E\u001a\u0008\u0012\u0004\u0012\u00020\u0005042\u000c\u0010F\u001a\u0008\u0012\u0004\u0012\u00020\u0005042\u0008\u0010G\u001a\u0004\u0018\u00010\u00052\u0008\u0010H\u001a\u0004\u0018\u00010\u00052\u0006\u0010I\u001a\u00020\u00142\u0006\u0010J\u001a\u00020\u00142\u000c\u0010K\u001a\u0008\u0012\u0004\u0012\u00020L042\u0006\u0010M\u001a\u00020@2\u0006\u0010N\u001a\u00020$H\u0002J\u001f\u0010O\u001a\u00020$2\u0006\u0010P\u001a\u00020Q2\u0008\u0008\u0002\u0010N\u001a\u00020$H\u0000\u00a2\u0006\u0002\u0008RJ\u001f\u0010S\u001a\u00020$2\u0006\u0010B\u001a\u00020\u00052\u0008\u0008\u0002\u0010N\u001a\u00020$H\u0000\u00a2\u0006\u0002\u0008TJ\u001b\u0010U\u001a\u0008\u0012\u0004\u0012\u000205042\u0006\u0010B\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008VJ\u0018\u0010W\u001a\u0008\u0012\u0004\u0012\u00020\u0005042\u0008\u0010X\u001a\u0004\u0018\u00010YH\u0002J\u0006\u0010Z\u001a\u00020QR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0015\u001a\u00020\u00142\u0006\u0010\u0013\u001a\u00020\u0014@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u001e\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u0013\u001a\u00020\u0018@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u001e\u0010\u001d\u001a\u00020\u001c2\u0006\u0010\u0013\u001a\u00020\u001c@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001fR\u001e\u0010!\u001a\u00020 2\u0006\u0010\u0013\u001a\u00020 @BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010#R\u001e\u0010%\u001a\u00020$2\u0006\u0010\u0013\u001a\u00020$@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\'R6\u0010)\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00140(2\u0012\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00140(@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008*\u0010+R\u001e\u0010-\u001a\u00020,2\u0006\u0010\u0013\u001a\u00020,@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008.\u0010/R\u001e\u00101\u001a\u0002002\u0006\u0010\u0013\u001a\u000200@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00082\u00103R*\u00106\u001a\u0008\u0012\u0004\u0012\u000205042\u000c\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020504@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00087\u00108\u00a8\u0006b"
    }
    d2 = {
        "Lcom/gunes/tv/RemoteResolverManager;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "PREFS_NAME",
        "KEY_CONFIG_JSON",
        "KEY_LAST_FETCH_TIME",
        "ASSET_FILE",
        "FETCH_MIN_INTERVAL_MS",
        "",
        "REMOTE_CONFIG_URL",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "isInitialized",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "value",
        "",
        "configVersion",
        "getConfigVersion",
        "()I",
        "Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;",
        "dizipalConfig",
        "getDizipalConfig",
        "()Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;",
        "Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;",
        "rapidVidConfig",
        "getRapidVidConfig",
        "()Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;",
        "Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;",
        "pilavyerConfig",
        "getPilavyerConfig",
        "()Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;",
        "Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;",
        "closeLoadConfig",
        "getCloseLoadConfig",
        "()Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;",
        "",
        "domainSeeds",
        "getDomainSeeds",
        "()Ljava/util/Map;",
        "Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;",
        "browserRules",
        "getBrowserRules",
        "()Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;",
        "Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;",
        "subtitleRules",
        "getSubtitleRules",
        "()Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;",
        "",
        "Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;",
        "dynamicSites",
        "getDynamicSites",
        "()Ljava/util/List;",
        "init",
        "",
        "context",
        "Landroid/content/Context;",
        "loadBaselineFromAssets",
        "fetchRemoteConfigAsync",
        "force",
        "",
        "applyConfigJson",
        "rawJson",
        "source",
        "buildCloseLoadConfig",
        "embedHostKeywords",
        "pageDomains",
        "pageIframeRegex",
        "dcHelloRegex",
        "shiftMod",
        "shiftOffset",
        "pipelines",
        "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
        "hasPipelinesField",
        "fallback",
        "parseCloseLoadConfig",
        "cObj",
        "Lorg/json/JSONObject;",
        "parseCloseLoadConfig$app_release",
        "parseCloseLoadConfigFromJson",
        "parseCloseLoadConfigFromJson$app_release",
        "parseDynamicSitesFromJson",
        "parseDynamicSitesFromJson$app_release",
        "jsonArrayToStringList",
        "arr",
        "Lorg/json/JSONArray;",
        "getBrowserRulesJsonObject",
        "DizipalConfig",
        "RapidVidConfig",
        "PilavyerConfig",
        "CloseLoadConfig",
        "BrowserRulesConfig",
        "SubtitleRulesConfig",
        "DynamicSiteRecipe",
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

.field private static final ASSET_FILE:Ljava/lang/String; = "vod_resolver_config.json"

.field private static final FETCH_MIN_INTERVAL_MS:J = 0xdbba0L

.field public static final INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

.field private static final KEY_CONFIG_JSON:Ljava/lang/String; = "key_resolver_config_json"

.field private static final KEY_LAST_FETCH_TIME:Ljava/lang/String; = "key_last_fetch_time"

.field private static final PREFS_NAME:Ljava/lang/String; = "remote_resolver_config_prefs"

.field public static final REMOTE_CONFIG_URL:Ljava/lang/String; = "https://raw.githubusercontent.com/Oktay2617/gunestv/refs/heads/main/vod_resolver_config.json"

.field private static final TAG:Ljava/lang/String; = "RemoteResolverManager"

.field private static volatile browserRules:Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

.field private static volatile closeLoadConfig:Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

.field private static volatile configVersion:I

.field private static volatile dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

.field private static volatile domainSeeds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile dynamicSites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;",
            ">;"
        }
    .end annotation
.end field

.field private static final isInitialized:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static volatile pilavyerConfig:Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

.field private static prefs:Landroid/content/SharedPreferences;

.field private static volatile rapidVidConfig:Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

.field private static final scope:Lkotlinx/coroutines/CoroutineScope;

.field private static volatile subtitleRules:Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;


# direct methods
.method static constructor <clinit>()V
    .locals 18

    new-instance v0, Lcom/gunes/tv/RemoteResolverManager;

    invoke-direct {v0}, Lcom/gunes/tv/RemoteResolverManager;-><init>()V

    sput-object v0, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    .line 118
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v1, v2, v1}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-virtual {v0, v1}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/RemoteResolverManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 119
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/gunes/tv/RemoteResolverManager;->isInitialized:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 122
    sput v2, Lcom/gunes/tv/RemoteResolverManager;->configVersion:I

    .line 124
    new-instance v3, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    const/16 v16, 0xfff

    const/16 v17, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v3 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v3, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    .line 126
    new-instance v4, Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    const/4 v8, 0x7

    const/4 v9, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v4 .. v9}, Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v4, Lcom/gunes/tv/RemoteResolverManager;->rapidVidConfig:Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    .line 128
    new-instance v5, Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    const/4 v9, 0x7

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v5, Lcom/gunes/tv/RemoteResolverManager;->pilavyerConfig:Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    .line 130
    new-instance v6, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    const/16 v14, 0x7f

    const/4 v15, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v6 .. v15}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v6, Lcom/gunes/tv/RemoteResolverManager;->closeLoadConfig:Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    const/16 v0, 0x63b

    .line 132
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "dizipal.com"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/RemoteResolverManager;->domainSeeds:Ljava/util/Map;

    .line 134
    new-instance v1, Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    const/16 v6, 0xf

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v1, Lcom/gunes/tv/RemoteResolverManager;->browserRules:Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    .line 136
    new-instance v2, Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;

    const/4 v6, 0x7

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v2, Lcom/gunes/tv/RemoteResolverManager;->subtitleRules:Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;

    .line 138
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/RemoteResolverManager;->dynamicSites:Ljava/util/List;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/RemoteResolverManager;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$applyConfigJson(Lcom/gunes/tv/RemoteResolverManager;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/RemoteResolverManager;->applyConfigJson(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getPrefs$p()Landroid/content/SharedPreferences;
    .locals 1

    .line 22
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->prefs:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method private final declared-synchronized applyConfigJson(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    monitor-enter p0

    .line 220
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/gunes/tv/RemoteResolverManager;

    .line 221
    new-instance v0, Lorg/json/JSONObject;

    move-object/from16 v4, p1

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 222
    const-string/jumbo v4, "version"

    sget v5, Lcom/gunes/tv/RemoteResolverManager;->configVersion:I

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/gunes/tv/RemoteResolverManager;->configVersion:I

    .line 225
    const-string v4, "dizipal"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_c

    .line 227
    const-string v6, "aes_key"

    sget-object v7, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v7}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getAesKey()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    if-nez v6, :cond_1

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getAesKey()Ljava/lang/String;

    move-result-object v6

    :cond_1
    move-object v7, v6

    .line 228
    const-string v6, "pbkdf2_iterations"

    sget-object v8, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v8}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getPbkdf2Iterations()I

    move-result v8

    invoke-virtual {v4, v6, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 229
    const-string v6, "enc_regex"

    sget-object v9, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v9}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getEncRegex()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    :goto_1
    if-nez v6, :cond_3

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getEncRegex()Ljava/lang/String;

    move-result-object v6

    :cond_3
    move-object v9, v6

    .line 230
    const-string v6, "data_rm_k_regex"

    sget-object v10, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v10}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getDataRmKRegex()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_4

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    :goto_2
    if-nez v6, :cond_5

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getDataRmKRegex()Ljava/lang/String;

    move-result-object v6

    :cond_5
    move-object v10, v6

    .line 231
    const-string v6, "open_player_regex"

    sget-object v11, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v11}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getOpenPlayerRegex()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v6

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_6

    goto :goto_3

    :cond_6
    const/4 v6, 0x0

    :goto_3
    if-nez v6, :cond_7

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getOpenPlayerRegex()Ljava/lang/String;

    move-result-object v6

    :cond_7
    move-object v11, v6

    .line 232
    const-string v6, "domain_seed"

    sget-object v12, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v12}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getDomainSeed()I

    move-result v12

    invoke-virtual {v4, v6, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 233
    const-string v6, "dplayer_native_enabled"

    sget-object v13, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v13}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getDplayerNativeEnabled()Z

    move-result v13

    invoke-virtual {v4, v6, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v13

    .line 234
    const-string v6, "np_gate_salt_regex"

    sget-object v14, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v14}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getNpGateSaltRegex()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v6, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v14, v6

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_8

    goto :goto_4

    :cond_8
    const/4 v6, 0x0

    :goto_4
    if-nez v6, :cond_9

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getNpGateSaltRegex()Ljava/lang/String;

    move-result-object v6

    :cond_9
    move-object v14, v6

    .line 235
    const-string v6, "np_gate_format"

    sget-object v15, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v15}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getNpGateFormat()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v6, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v15, v6

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_a

    goto :goto_5

    :cond_a
    const/4 v6, 0x0

    :goto_5
    if-nez v6, :cond_b

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getNpGateFormat()Ljava/lang/String;

    move-result-object v6

    :cond_b
    move-object v15, v6

    .line 236
    const-string v6, "np_gate_radix"

    sget-object v16, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v19, 0x0

    :try_start_1
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getNpGateRadix()I

    move-result v3

    invoke-virtual {v4, v6, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v16

    .line 237
    const-string v3, "np_gate_bits"

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getNpGateBits()I

    move-result v6

    invoke-virtual {v4, v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v17

    .line 238
    const-string v3, "np_gate_word_index"

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;->getNpGateWordIndex()I

    move-result v6

    invoke-virtual {v4, v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    .line 226
    new-instance v6, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    invoke-direct/range {v6 .. v18}, Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;III)V

    sput-object v6, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    .line 240
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 225
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_6

    :cond_c
    const/16 v19, 0x0

    .line 243
    :goto_6
    const-string/jumbo v3, "rapidvid"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_13

    .line 245
    const-string v4, "p8_shift_key"

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->rapidVidConfig:Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;->getP8ShiftKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_d

    goto :goto_7

    :cond_d
    const/4 v4, 0x0

    :goto_7
    if-nez v4, :cond_e

    sget-object v4, Lcom/gunes/tv/RemoteResolverManager;->rapidVidConfig:Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    invoke-virtual {v4}, Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;->getP8ShiftKey()Ljava/lang/String;

    move-result-object v4

    .line 246
    :cond_e
    const-string v6, "p8_regex"

    sget-object v7, Lcom/gunes/tv/RemoteResolverManager;->rapidVidConfig:Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    invoke-virtual {v7}, Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;->getP8Regex()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_f

    goto :goto_8

    :cond_f
    const/4 v6, 0x0

    :goto_8
    if-nez v6, :cond_10

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->rapidVidConfig:Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;->getP8Regex()Ljava/lang/String;

    move-result-object v6

    .line 247
    :cond_10
    const-string/jumbo v7, "scx_regex"

    sget-object v8, Lcom/gunes/tv/RemoteResolverManager;->rapidVidConfig:Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    invoke-virtual {v8}, Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;->getScxRegex()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_11

    goto :goto_9

    :cond_11
    const/4 v3, 0x0

    :goto_9
    if-nez v3, :cond_12

    sget-object v3, Lcom/gunes/tv/RemoteResolverManager;->rapidVidConfig:Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    invoke-virtual {v3}, Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;->getScxRegex()Ljava/lang/String;

    move-result-object v3

    .line 244
    :cond_12
    new-instance v7, Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    invoke-direct {v7, v4, v6, v3}, Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lcom/gunes/tv/RemoteResolverManager;->rapidVidConfig:Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    .line 249
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 243
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 252
    :cond_13
    const-string v3, "pilavyer"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1a

    .line 254
    const-string v4, "data_pv_regex"

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->pilavyerConfig:Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;->getDataPvRegex()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_14

    goto :goto_a

    :cond_14
    const/4 v4, 0x0

    :goto_a
    if-nez v4, :cond_15

    sget-object v4, Lcom/gunes/tv/RemoteResolverManager;->pilavyerConfig:Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    invoke-virtual {v4}, Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;->getDataPvRegex()Ljava/lang/String;

    move-result-object v4

    .line 255
    :cond_15
    const-string/jumbo v6, "script_src_regex"

    sget-object v7, Lcom/gunes/tv/RemoteResolverManager;->pilavyerConfig:Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    invoke-virtual {v7}, Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;->getScriptSrcRegex()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_16

    goto :goto_b

    :cond_16
    const/4 v6, 0x0

    :goto_b
    if-nez v6, :cond_17

    sget-object v6, Lcom/gunes/tv/RemoteResolverManager;->pilavyerConfig:Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;->getScriptSrcRegex()Ljava/lang/String;

    move-result-object v6

    .line 256
    :cond_17
    const-string v7, "player_json_regex"

    sget-object v8, Lcom/gunes/tv/RemoteResolverManager;->pilavyerConfig:Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    invoke-virtual {v8}, Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;->getPlayerJsonRegex()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_18

    goto :goto_c

    :cond_18
    const/4 v3, 0x0

    :goto_c
    if-nez v3, :cond_19

    sget-object v3, Lcom/gunes/tv/RemoteResolverManager;->pilavyerConfig:Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    invoke-virtual {v3}, Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;->getPlayerJsonRegex()Ljava/lang/String;

    move-result-object v3

    .line 253
    :cond_19
    new-instance v7, Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    invoke-direct {v7, v4, v6, v3}, Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lcom/gunes/tv/RemoteResolverManager;->pilavyerConfig:Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    .line 258
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 252
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 261
    :cond_1a
    const-string v3, "closeload"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1b

    .line 262
    sget-object v4, Lcom/gunes/tv/RemoteResolverManager;->closeLoadConfig:Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    invoke-virtual {v1, v3, v4}, Lcom/gunes/tv/RemoteResolverManager;->parseCloseLoadConfig$app_release(Lorg/json/JSONObject;Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object v3

    sput-object v3, Lcom/gunes/tv/RemoteResolverManager;->closeLoadConfig:Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    .line 263
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 261
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 266
    :cond_1b
    const-string v3, "domain_seeds"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1f

    .line 267
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v4, Ljava/util/Map;

    .line 268
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    .line 269
    :cond_1c
    :goto_d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1d

    .line 270
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const/4 v8, -0x1

    .line 271
    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    if-lez v8, :cond_1c

    .line 272
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v4, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    .line 274
    :cond_1d
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1e

    .line 275
    sput-object v4, Lcom/gunes/tv/RemoteResolverManager;->domainSeeds:Ljava/util/Map;

    .line 277
    :cond_1e
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 266
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 280
    :cond_1f
    const-string v3, "browser_rules"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_21

    .line 281
    const-string v4, "extra_ad_skip_selectors"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/gunes/tv/RemoteResolverManager;->jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v4

    .line 282
    const-string v6, "extra_top_frame_gate_selectors"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-direct {v1, v6}, Lcom/gunes/tv/RemoteResolverManager;->jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v6

    .line 283
    const-string v7, "extra_blocked_hosts"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-direct {v1, v7}, Lcom/gunes/tv/RemoteResolverManager;->jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v7

    .line 284
    const-string v8, "auto_activate_iframe_hosts"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_20

    .line 286
    const-string v8, "auto_activate_iframe_hosts"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/gunes/tv/RemoteResolverManager;->jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v3

    goto :goto_e

    .line 288
    :cond_20
    sget-object v3, Lcom/gunes/tv/RemoteResolverManager;->browserRules:Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    invoke-virtual {v3}, Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;->getAutoActivateIframeHosts()Ljava/util/List;

    move-result-object v3

    .line 291
    :goto_e
    new-instance v8, Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    invoke-direct {v8, v4, v6, v7, v3}, Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    sput-object v8, Lcom/gunes/tv/RemoteResolverManager;->browserRules:Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    .line 297
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 280
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 300
    :cond_21
    const-string/jumbo v3, "subtitle_rules"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_25

    .line 301
    const-string v4, "gate_param_keys"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/gunes/tv/RemoteResolverManager;->jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v4

    .line 302
    const-string v6, "extra_subtitle_keywords"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-direct {v1, v6}, Lcom/gunes/tv/RemoteResolverManager;->jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v6

    .line 303
    const-string/jumbo v7, "referer_strategy"

    const-string v8, "origin_first"

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "optString(...)"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 305
    new-instance v7, Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;

    .line 306
    move-object v8, v4

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_22

    goto :goto_f

    :cond_22
    const-string v9, "p"

    const-string/jumbo v10, "token"

    const-string v11, "gate"

    const-string/jumbo v12, "sig"

    const-string v13, "key"

    const-string v14, "auth"

    const-string/jumbo v15, "t"

    filled-new-array/range {v9 .. v15}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 307
    :goto_f
    move-object v8, v6

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_23

    goto :goto_10

    :cond_23
    const-string v9, "nsub.php"

    const-string/jumbo v10, "sub.php"

    const-string/jumbo v11, "subtitle.php"

    const-string v12, "captions.php"

    const-string v13, "/subtitles/"

    const-string v14, "/subtitle/"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 308
    :goto_10
    move-object v8, v3

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_24

    goto :goto_11

    :cond_24
    const-string v3, "origin_first"

    .line 305
    :goto_11
    invoke-direct {v7, v4, v6, v3}, Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    sput-object v7, Lcom/gunes/tv/RemoteResolverManager;->subtitleRules:Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;

    .line 310
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 300
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 313
    :cond_25
    const-string v3, "dynamic_sites"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 314
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 315
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    move/from16 v6, v19

    :goto_12
    if-ge v6, v4, :cond_33

    .line 316
    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_26

    goto/16 :goto_1a

    .line 317
    :cond_26
    const-string v8, "id"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_27

    goto :goto_13

    :cond_27
    const/4 v8, 0x0

    :goto_13
    if-nez v8, :cond_28

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "dyn_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 318
    :cond_28
    const-string v9, "domains"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    invoke-direct {v1, v9}, Lcom/gunes/tv/RemoteResolverManager;->jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v9

    .line 319
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_32

    .line 320
    const-string v10, "iframe_regex"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_29

    goto :goto_14

    :cond_29
    const/4 v10, 0x0

    .line 321
    :goto_14
    const-string/jumbo v11, "stream_regex"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v12, v11

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_2a

    goto :goto_15

    :cond_2a
    const/4 v11, 0x0

    .line 323
    :goto_15
    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v12, Ljava/util/Map;

    .line 324
    const-string v13, "headers"

    invoke-virtual {v7, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    if-eqz v13, :cond_2d

    .line 325
    invoke-virtual {v13}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v14

    .line 326
    :cond_2b
    :goto_16
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_2c

    .line 327
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 328
    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 329
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v16, v5

    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_2b

    invoke-interface {v12, v15, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    .line 331
    :cond_2c
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 324
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 333
    :cond_2d
    sget-object v5, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    .line 334
    const-string/jumbo v13, "steps"

    invoke-virtual {v7, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    if-eqz v13, :cond_2e

    invoke-virtual {v13}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_17

    :cond_2e
    const/4 v13, 0x0

    .line 333
    :goto_17
    invoke-virtual {v5, v13}, Lcom/gunes/tv/DeclarativeRecipeEngine;->parseStepsFromJsonArray(Ljava/lang/String;)Ljava/util/List;

    move-result-object v13

    .line 336
    const-string/jumbo v5, "result_var"

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v14, v5

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_2f

    goto :goto_18

    :cond_2f
    const/4 v5, 0x0

    :goto_18
    if-nez v5, :cond_30

    const-string/jumbo v5, "stream_url"

    :cond_30
    move-object v14, v5

    .line 337
    const-string/jumbo v5, "referer_var"

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v5

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_31

    move-object v15, v5

    goto :goto_19

    :cond_31
    const/4 v15, 0x0

    .line 340
    :goto_19
    new-instance v7, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;

    invoke-direct/range {v7 .. v15}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_32
    :goto_1a
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_12

    .line 352
    :cond_33
    sput-object v3, Lcom/gunes/tv/RemoteResolverManager;->dynamicSites:Ljava/util/List;

    .line 353
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 313
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 355
    :cond_34
    const-string v0, "RemoteResolverManager"

    sget v3, Lcom/gunes/tv/RemoteResolverManager;->configVersion:I

    sget-object v4, Lcom/gunes/tv/RemoteResolverManager;->dynamicSites:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\ud83d\udd27 Resolver kurallar\u0131 g\u00fcncellendi ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "]: v"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " (Dinamik Site: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 356
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 220
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1c

    :catchall_0
    move-exception v0

    goto :goto_1b

    :catchall_1
    move-exception v0

    const/16 v19, 0x0

    :goto_1b
    :try_start_2
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 357
    :goto_1c
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v3

    if-nez v3, :cond_35

    goto :goto_1d

    .line 358
    :cond_35
    const-string v0, "RemoteResolverManager"

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Resolver JSON ayr\u0131\u015ft\u0131rma hatas\u0131 ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "): "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 359
    invoke-static/range {v19 .. v19}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 357
    :goto_1d
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 220
    monitor-exit p0

    return v0

    :catchall_2
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw v0
.end method

.method private final buildCloseLoadConfig(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;ZLcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
            ">;Z",
            "Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;",
            ")",
            "Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;"
        }
    .end annotation

    .line 375
    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getEmbedHostKeywords()Ljava/util/List;

    move-result-object p1

    :cond_0
    check-cast p1, Ljava/util/List;

    .line 376
    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getPageDomains()Ljava/util/List;

    move-result-object p2

    :cond_1
    check-cast p2, Ljava/util/List;

    const/4 v0, 0x0

    if-eqz p3, :cond_3

    .line 377
    move-object v1, p3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    move-object p3, v0

    :goto_0
    if-nez p3, :cond_4

    :cond_3
    invoke-virtual {p9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getPageIframeRegex()Ljava/lang/String;

    move-result-object p3

    :cond_4
    if-eqz p4, :cond_6

    .line 378
    move-object v1, p4

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_1

    :cond_5
    move-object p4, v0

    :goto_1
    if-nez p4, :cond_7

    :cond_6
    invoke-virtual {p9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getDcHelloRegex()Ljava/lang/String;

    move-result-object p4

    :cond_7
    if-lez p5, :cond_8

    goto :goto_2

    .line 379
    :cond_8
    invoke-virtual {p9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result p5

    :goto_2
    if-lez p6, :cond_9

    goto :goto_3

    .line 380
    :cond_9
    invoke-virtual {p9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result p6

    :goto_3
    if-eqz p8, :cond_a

    goto :goto_4

    .line 381
    :cond_a
    invoke-virtual {p9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getPipelines()Ljava/util/List;

    move-result-object p7

    :goto_4
    move p8, p6

    move-object p9, p7

    move-object p6, p4

    move-object p4, p2

    .line 374
    new-instance p2, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move p7, p5

    move-object p5, p3

    move-object p3, p1

    invoke-direct/range {p2 .. p9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;)V

    return-object p2
.end method

.method public static synthetic fetchRemoteConfigAsync$default(Lcom/gunes/tv/RemoteResolverManager;Landroid/content/Context;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 173
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/RemoteResolverManager;->fetchRemoteConfigAsync(Landroid/content/Context;Z)V

    return-void
.end method

.method private final jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 499
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 500
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 501
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 502
    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "optString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 503
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 504
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private final loadBaselineFromAssets(Landroid/content/Context;)V
    .locals 3

    .line 161
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/RemoteResolverManager;

    .line 162
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string/jumbo v0, "vod_resolver_config.json"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    check-cast p1, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    move-object v0, p1

    check-cast v0, Ljava/io/InputStream;

    .line 163
    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v1, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v0, v1

    check-cast v0, Ljava/io/InputStreamReader;

    .line 164
    check-cast v0, Ljava/io/Reader;

    invoke-static {v0}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0

    .line 165
    const-string v2, "Assets_Baseline"

    invoke-direct {p0, v0, v2}, Lcom/gunes/tv/RemoteResolverManager;->applyConfigJson(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v2, 0x0

    .line 163
    :try_start_3
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 162
    :try_start_4
    invoke-static {p1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 167
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 161
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 163
    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    .line 162
    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-static {p1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception p1

    .line 161
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 168
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 169
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Dahili assets config okunamad\u0131, varsay\u0131lanlar devrede: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RemoteResolverManager"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static synthetic parseCloseLoadConfig$app_release$default(Lcom/gunes/tv/RemoteResolverManager;Lorg/json/JSONObject;Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;ILjava/lang/Object;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;
    .locals 10

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 387
    new-instance v0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    const/16 v8, 0x7f

    const/4 v9, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object p2, v0

    .line 385
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/RemoteResolverManager;->parseCloseLoadConfig$app_release(Lorg/json/JSONObject;Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic parseCloseLoadConfigFromJson$app_release$default(Lcom/gunes/tv/RemoteResolverManager;Ljava/lang/String;Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;ILjava/lang/Object;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;
    .locals 10

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 406
    new-instance v0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    const/16 v8, 0x7f

    const/4 v9, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object p2, v0

    .line 404
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/RemoteResolverManager;->parseCloseLoadConfigFromJson$app_release(Ljava/lang/String;Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object p0

    return-object p0
.end method

.method private static final parseCloseLoadConfigFromJson$lambda$0$readInt(Lcom/gunes/tv/RemoteResolverManager;Lcom/google/gson/JsonObject;Ljava/lang/String;I)I
    .locals 0

    .line 432
    :try_start_0
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 433
    invoke-virtual {p1, p2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result p0

    goto :goto_1

    :cond_1
    move p0, p3

    :goto_1
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 432
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_2
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 434
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    move-object p0, p1

    :cond_2
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static final parseCloseLoadConfigFromJson$lambda$0$readStr(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 429
    invoke-virtual {p0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, p1

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p1
.end method

.method private static final parseCloseLoadConfigFromJson$lambda$0$readStrList(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/gson/JsonObject;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 418
    invoke-virtual {p0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_2

    .line 419
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/List;

    .line 420
    invoke-virtual {p0}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v0, "iterator(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/gson/JsonElement;

    .line 421
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 422
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getAsString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 423
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    return-object p1

    .line 418
    :cond_4
    :goto_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final fetchRemoteConfigAsync(Landroid/content/Context;Z)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 174
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 175
    sget-object v1, Lcom/gunes/tv/RemoteResolverManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Lcom/gunes/tv/RemoteResolverManager$fetchRemoteConfigAsync$1;

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lcom/gunes/tv/RemoteResolverManager$fetchRemoteConfigAsync$1;-><init>(ZLkotlin/coroutines/Continuation;)V

    move-object v4, p1

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getBrowserRules()Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;
    .locals 1

    .line 134
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->browserRules:Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    return-object v0
.end method

.method public final getBrowserRulesJsonObject()Lorg/json/JSONObject;
    .locals 3

    .line 511
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 512
    const-string/jumbo v1, "type"

    const-string/jumbo v2, "set_remote_config"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 513
    const-string/jumbo v1, "version"

    sget v2, Lcom/gunes/tv/RemoteResolverManager;->configVersion:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 514
    new-instance v1, Lorg/json/JSONArray;

    sget-object v2, Lcom/gunes/tv/RemoteResolverManager;->browserRules:Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    invoke-virtual {v2}, Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;->getExtraAdSkipSelectors()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v2, "extra_ad_skip_selectors"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 515
    new-instance v1, Lorg/json/JSONArray;

    sget-object v2, Lcom/gunes/tv/RemoteResolverManager;->browserRules:Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    invoke-virtual {v2}, Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;->getExtraTopFrameGateSelectors()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v2, "extra_top_frame_gate_selectors"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 516
    new-instance v1, Lorg/json/JSONArray;

    sget-object v2, Lcom/gunes/tv/RemoteResolverManager;->browserRules:Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    invoke-virtual {v2}, Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;->getExtraBlockedHosts()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v2, "extra_blocked_hosts"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 517
    new-instance v1, Lorg/json/JSONArray;

    sget-object v2, Lcom/gunes/tv/RemoteResolverManager;->browserRules:Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    invoke-virtual {v2}, Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;->getAutoActivateIframeHosts()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v2, "auto_activate_iframe_hosts"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 518
    new-instance v1, Lorg/json/JSONArray;

    sget-object v2, Lcom/gunes/tv/RemoteResolverManager;->subtitleRules:Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;

    invoke-virtual {v2}, Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;->getGateParamKeys()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string/jumbo v2, "subtitle_gate_param_keys"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 519
    new-instance v1, Lorg/json/JSONArray;

    sget-object v2, Lcom/gunes/tv/RemoteResolverManager;->subtitleRules:Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;

    invoke-virtual {v2}, Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;->getExtraSubtitleKeywords()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v2, "extra_subtitle_keywords"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 520
    sget-object v1, Lcom/gunes/tv/RemoteResolverManager;->subtitleRules:Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;

    invoke-virtual {v1}, Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;->getRefererStrategy()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "subtitle_referer_strategy"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method public final getCloseLoadConfig()Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;
    .locals 1

    .line 130
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->closeLoadConfig:Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    return-object v0
.end method

.method public final getConfigVersion()I
    .locals 1

    .line 122
    sget v0, Lcom/gunes/tv/RemoteResolverManager;->configVersion:I

    return v0
.end method

.method public final getDizipalConfig()Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;
    .locals 1

    .line 124
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->dizipalConfig:Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;

    return-object v0
.end method

.method public final getDomainSeeds()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 132
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->domainSeeds:Ljava/util/Map;

    return-object v0
.end method

.method public final getDynamicSites()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;",
            ">;"
        }
    .end annotation

    .line 138
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->dynamicSites:Ljava/util/List;

    return-object v0
.end method

.method public final getPilavyerConfig()Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;
    .locals 1

    .line 128
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->pilavyerConfig:Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;

    return-object v0
.end method

.method public final getRapidVidConfig()Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;
    .locals 1

    .line 126
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->rapidVidConfig:Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;

    return-object v0
.end method

.method public final getSubtitleRules()Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;
    .locals 1

    .line 136
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->subtitleRules:Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;

    return-object v0
.end method

.method public final init(Landroid/content/Context;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 142
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->isInitialized:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 143
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 144
    const-string/jumbo v0, "remote_resolver_config_prefs"

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/RemoteResolverManager;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 147
    const-string v3, "key_resolver_config_json"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 148
    :cond_0
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 149
    :cond_1
    const-string v0, "Cached_Prefs"

    invoke-direct {p0, v1, v0}, Lcom/gunes/tv/RemoteResolverManager;->applyConfigJson(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_1

    .line 152
    :cond_2
    :goto_0
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/gunes/tv/RemoteResolverManager;->loadBaselineFromAssets(Landroid/content/Context;)V

    .line 156
    :goto_1
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v2}, Lcom/gunes/tv/RemoteResolverManager;->fetchRemoteConfigAsync(Landroid/content/Context;Z)V

    :cond_3
    return-void
.end method

.method public final parseCloseLoadConfig$app_release(Lorg/json/JSONObject;Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;
    .locals 13

    const-string v0, "cObj"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fallback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 389
    const-string v0, "pipelines"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 390
    sget-object v1, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Lcom/gunes/tv/DeclarativeRecipeEngine;->parsePipelinesFromJsonArray(Ljava/lang/String;)Ljava/util/List;

    move-result-object v10

    .line 392
    const-string v1, "embed_host_keywords"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/gunes/tv/RemoteResolverManager;->jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v4

    .line 393
    const-string v1, "page_domains"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/gunes/tv/RemoteResolverManager;->jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v5

    .line 394
    const-string v1, "page_iframe_regex"

    invoke-virtual {p2}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getPageIframeRegex()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 395
    const-string v1, "dc_hello_regex"

    invoke-virtual {p2}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getDcHelloRegex()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 396
    const-string/jumbo v1, "shift_mod"

    invoke-virtual {p2}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 397
    const-string/jumbo v1, "shift_offset"

    invoke-virtual {p2}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    move-object v3, p0

    move v11, p1

    move-object v12, p2

    .line 391
    invoke-direct/range {v3 .. v12}, Lcom/gunes/tv/RemoteResolverManager;->buildCloseLoadConfig(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;ZLcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object p1

    return-object p1
.end method

.method public final parseCloseLoadConfigFromJson$app_release(Ljava/lang/String;Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;
    .locals 11

    const-string v0, "closeload"

    const-string/jumbo v1, "rawJson"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "fallback"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 408
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/RemoteResolverManager;

    .line 409
    invoke-static {p1}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 410
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v1

    if-nez v1, :cond_0

    move-object p1, p2

    move-object v10, p1

    goto/16 :goto_4

    .line 411
    :cond_0
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object p1

    .line 412
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_1

    :try_start_1
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 413
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v10, p2

    goto/16 :goto_6

    .line 436
    :cond_1
    :goto_0
    :try_start_2
    const-string v0, "pipelines"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    :try_start_3
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v0

    goto :goto_2

    :cond_3
    move-object v0, v1

    :goto_2
    if-eqz v0, :cond_4

    .line 437
    sget-object v1, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/DeclarativeRecipeEngine;->parsePipelines$app_release(Lcom/google/gson/JsonArray;)Ljava/util/List;

    move-result-object v1

    :cond_4
    if-nez v1, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_5
    move-object v8, v1

    .line 440
    :try_start_4
    const-string v1, "embed_host_keywords"

    invoke-static {p1, v1}, Lcom/gunes/tv/RemoteResolverManager;->parseCloseLoadConfigFromJson$lambda$0$readStrList(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 441
    const-string v1, "page_domains"

    invoke-static {p1, v1}, Lcom/gunes/tv/RemoteResolverManager;->parseCloseLoadConfigFromJson$lambda$0$readStrList(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 442
    const-string v1, "page_iframe_regex"

    invoke-static {p1, v1}, Lcom/gunes/tv/RemoteResolverManager;->parseCloseLoadConfigFromJson$lambda$0$readStr(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 443
    const-string v1, "dc_hello_regex"

    invoke-static {p1, v1}, Lcom/gunes/tv/RemoteResolverManager;->parseCloseLoadConfigFromJson$lambda$0$readStr(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 444
    const-string/jumbo v1, "shift_mod"

    invoke-virtual {p2}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result v6

    invoke-static {p0, p1, v1, v6}, Lcom/gunes/tv/RemoteResolverManager;->parseCloseLoadConfigFromJson$lambda$0$readInt(Lcom/gunes/tv/RemoteResolverManager;Lcom/google/gson/JsonObject;Ljava/lang/String;I)I

    move-result v6

    .line 445
    const-string/jumbo v1, "shift_offset"

    invoke-virtual {p2}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result v7

    invoke-static {p0, p1, v1, v7}, Lcom/gunes/tv/RemoteResolverManager;->parseCloseLoadConfigFromJson$lambda$0$readInt(Lcom/gunes/tv/RemoteResolverManager;Lcom/google/gson/JsonObject;Ljava/lang/String;I)I

    move-result v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v0, :cond_6

    const/4 p1, 0x1

    goto :goto_3

    :cond_6
    const/4 p1, 0x0

    :goto_3
    move-object v1, p0

    move v9, p1

    move-object v10, p2

    .line 439
    :try_start_5
    invoke-direct/range {v1 .. v10}, Lcom/gunes/tv/RemoteResolverManager;->buildCloseLoadConfig(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;ZLcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object p1

    .line 408
    :goto_4
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object v10, p2

    :goto_5
    move-object p1, v0

    :goto_6
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 450
    :goto_7
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    move-object p2, v10

    goto :goto_8

    :cond_7
    move-object p2, p1

    :goto_8
    check-cast p2, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    return-object p2
.end method

.method public final parseDynamicSitesFromJson$app_release(Ljava/lang/String;)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;",
            ">;"
        }
    .end annotation

    const-string/jumbo v0, "rawJson"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 454
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/RemoteResolverManager;

    .line 455
    invoke-static {v1}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 456
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    goto/16 :goto_16

    .line 457
    :cond_0
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    const-string v1, "dynamic_sites"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_20

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v0

    if-nez v0, :cond_2

    goto/16 :goto_15

    .line 459
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 460
    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1f

    add-int/lit8 v4, v3, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/gson/JsonElement;

    .line 461
    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v6

    if-eqz v6, :cond_1e

    .line 462
    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v5

    .line 463
    const-string v6, "id"

    invoke-virtual {v5, v6}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_2

    :cond_3
    move-object v6, v2

    :goto_2
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_5

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_3

    :cond_4
    move-object v6, v2

    :goto_3
    if-nez v6, :cond_6

    :cond_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "dyn_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_6
    move-object v8, v6

    .line 464
    const-string v3, "domains"

    invoke-virtual {v5, v3}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_4

    :cond_7
    move-object v3, v2

    :goto_4
    if-eqz v3, :cond_c

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v3

    if-eqz v3, :cond_c

    check-cast v3, Ljava/lang/Iterable;

    .line 526
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .line 535
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 534
    check-cast v7, Lcom/google/gson/JsonElement;

    .line 465
    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v9

    if-eqz v9, :cond_9

    goto :goto_6

    :cond_9
    move-object v7, v2

    :goto_6
    if-eqz v7, :cond_a

    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_a

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_a

    move-object v9, v7

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_a

    goto :goto_7

    :cond_a
    move-object v7, v2

    :goto_7
    if-eqz v7, :cond_8

    .line 534
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 538
    :cond_b
    check-cast v6, Ljava/util/List;

    .line 464
    check-cast v6, Ljava/lang/Iterable;

    .line 466
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    goto :goto_8

    :cond_c
    move-object v3, v2

    :goto_8
    if-nez v3, :cond_d

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :cond_d
    move-object v9, v3

    .line 467
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1e

    .line 468
    const-string v3, "iframe_regex"

    invoke-virtual {v5, v3}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    if-eqz v3, :cond_f

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v6

    if-eqz v6, :cond_e

    goto :goto_9

    :cond_e
    move-object v3, v2

    :goto_9
    if-eqz v3, :cond_f

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_f

    move-object v6, v3

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_f

    move-object v10, v3

    goto :goto_a

    :cond_f
    move-object v10, v2

    .line 469
    :goto_a
    const-string/jumbo v3, "stream_regex"

    invoke-virtual {v5, v3}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    if-eqz v3, :cond_11

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v6

    if-eqz v6, :cond_10

    goto :goto_b

    :cond_10
    move-object v3, v2

    :goto_b
    if-eqz v3, :cond_11

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_11

    move-object v6, v3

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_11

    move-object v11, v3

    goto :goto_c

    :cond_11
    move-object v11, v2

    .line 470
    :goto_c
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 471
    const-string v6, "headers"

    invoke-virtual {v5, v6}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v6

    if-eqz v6, :cond_14

    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v7

    if-eqz v7, :cond_12

    goto :goto_d

    :cond_12
    move-object v6, v2

    :goto_d
    if-eqz v6, :cond_14

    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v6

    if-eqz v6, :cond_14

    invoke-virtual {v6}, Lcom/google/gson/JsonObject;->entrySet()Ljava/util/Set;

    move-result-object v6

    if-eqz v6, :cond_14

    check-cast v6, Ljava/lang/Iterable;

    .line 539
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_13
    :goto_e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/gson/JsonElement;

    .line 472
    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v13

    if-eqz v13, :cond_13

    .line 473
    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v7

    const-string v13, "getAsString(...)"

    invoke-static {v7, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 474
    move-object v13, v7

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_13

    move-object v13, v3

    check-cast v13, Ljava/util/Map;

    invoke-interface {v13, v12, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    .line 477
    :cond_14
    const-string/jumbo v6, "steps"

    invoke-virtual {v5, v6}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v6

    if-eqz v6, :cond_16

    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v7

    if-eqz v7, :cond_15

    goto :goto_f

    :cond_15
    move-object v6, v2

    :goto_f
    if-eqz v6, :cond_16

    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v6

    if-eqz v6, :cond_16

    .line 478
    sget-object v7, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v7, v6}, Lcom/gunes/tv/DeclarativeRecipeEngine;->parseSteps$app_release(Lcom/google/gson/JsonArray;)Ljava/util/List;

    move-result-object v6

    goto :goto_10

    :cond_16
    move-object v6, v2

    :goto_10
    if-nez v6, :cond_17

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    :cond_17
    move-object v13, v6

    .line 479
    const-string/jumbo v6, "result_var"

    invoke-virtual {v5, v6}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v6

    if-eqz v6, :cond_1a

    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v7

    if-eqz v7, :cond_18

    goto :goto_11

    :cond_18
    move-object v6, v2

    :goto_11
    if-eqz v6, :cond_1a

    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1a

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_19

    goto :goto_12

    :cond_19
    move-object v6, v2

    :goto_12
    if-nez v6, :cond_1b

    :cond_1a
    const-string/jumbo v6, "stream_url"

    :cond_1b
    move-object v14, v6

    .line 480
    const-string/jumbo v6, "referer_var"

    invoke-virtual {v5, v6}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    if-eqz v5, :cond_1d

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v6

    if-eqz v6, :cond_1c

    goto :goto_13

    :cond_1c
    move-object v5, v2

    :goto_13
    if-eqz v5, :cond_1d

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1d

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1d

    move-object v15, v5

    goto :goto_14

    :cond_1d
    move-object v15, v2

    .line 482
    :goto_14
    new-instance v7, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;

    .line 487
    move-object v12, v3

    check-cast v12, Ljava/util/Map;

    .line 482
    invoke-direct/range {v7 .. v15}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1e
    move v3, v4

    goto/16 :goto_1

    :cond_1f
    move-object v0, v1

    goto :goto_16

    .line 458
    :cond_20
    :goto_15
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 454
    :goto_16
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_17

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 495
    :goto_17
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    move-object v0, v1

    :cond_21
    check-cast v0, Ljava/util/List;

    return-object v0
.end method
