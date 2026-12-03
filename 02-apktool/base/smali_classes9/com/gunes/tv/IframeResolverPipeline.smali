.class public final Lcom/gunes/tv/IframeResolverPipeline;
.super Ljava/lang/Object;
.source "IframeResolverPipeline.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;,
        Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIframeResolverPipeline.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IframeResolverPipeline.kt\ncom/gunes/tv/IframeResolverPipeline\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,928:1\n1761#2,3:929\n1068#2:933\n1869#2,2:934\n1761#2,3:936\n2423#2,14:939\n295#2,2:953\n1068#2:955\n1#3:932\n*S KotlinDebug\n*F\n+ 1 IframeResolverPipeline.kt\ncom/gunes/tv/IframeResolverPipeline\n*L\n680#1:929,3\n718#1:933\n720#1:934,2\n763#1:936,3\n824#1:939,14\n883#1:953,2\n921#1:955\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000h\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0008\u0007\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u000212B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0005J\u0012\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0002J\u0012\u0010\u001c\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0002J\u0010\u0010\u001d\u001a\u00020\u00052\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010 \u001a\u00020\u0005J\u001c\u0010!\u001a\u00020\u00192\u0008\u0010 \u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\"\u001a\u0004\u0018\u00010\u0005J\u0006\u0010#\u001a\u00020\u0019J0\u0010$\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010 \u001a\u00020\u00052\u0006\u0010%\u001a\u00020\u001f2\u0006\u0010&\u001a\u00020\u00052\u0006\u0010\'\u001a\u00020\tJ\u0018\u0010(\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010 \u001a\u00020\u0005J$\u0010)\u001a\u0004\u0018\u00010*2\u0006\u0010 \u001a\u00020\u00052\u0012\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050,J.\u0010-\u001a\u0004\u0018\u00010*2\u0006\u0010 \u001a\u00020\u00052\u0014\u0008\u0002\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050,H\u0086@\u00a2\u0006\u0002\u0010.J\u0018\u0010/\u001a\u0008\u0012\u0004\u0012\u00020\u00160\r2\n\u0008\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u001bJ\u0006\u00100\u001a\u00020\u0019R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00140\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00160\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00063"
    }
    d2 = {
        "Lcom/gunes/tv/IframeResolverPipeline;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "PREFS_NAME",
        "KEY_RECIPES_JSON",
        "STREAM_CACHE_TTL_MS",
        "",
        "MAX_CACHE_ENTRIES",
        "",
        "nativeResolvers",
        "",
        "Lcom/gunes/tv/NativeStreamResolver;",
        "canHandleNative",
        "",
        "url",
        "streamCache",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;",
        "domainRecipes",
        "Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;",
        "recipesLoaded",
        "ensureRecipesLoaded",
        "",
        "context",
        "Landroid/content/Context;",
        "saveRecipesAsync",
        "extractHost",
        "getCachedStream",
        "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;",
        "iframeUrl",
        "invalidateCachedStream",
        "resolvedVideoUrl",
        "clearCache",
        "recordExtractionSuccess",
        "result",
        "tierName",
        "durationMs",
        "recordExtractionFailure",
        "tryResolveNativeSync",
        "Lcom/gunes/tv/ResolvedStreamCandidate;",
        "initialHeaders",
        "",
        "tryResolveNative",
        "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getAllRecipes",
        "clearMemoryCache",
        "DomainRecipe",
        "CachedExtraction",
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

.field public static final INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

.field private static final KEY_RECIPES_JSON:Ljava/lang/String; = "domain_recipes_json"

.field private static final MAX_CACHE_ENTRIES:I = 0x78

.field private static final PREFS_NAME:Ljava/lang/String; = "iframe_domain_recipes_v2"

.field private static final STREAM_CACHE_TTL_MS:J = 0x107ac0L

.field private static final TAG:Ljava/lang/String; = "IframePipeline"

.field private static final domainRecipes:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;",
            ">;"
        }
    .end annotation
.end field

.field private static final nativeResolvers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/NativeStreamResolver;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile recipesLoaded:Z

.field private static final streamCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$I-FiLUVMd5oSYjh9CoMsHX9n9oI(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/IframeResolverPipeline;->invalidateCachedStream$lambda$1(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$dGZUe-7XNUfY8Q7YTLxWLxP0bgg(Ljava/lang/String;Ljava/util/Map$Entry;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/IframeResolverPipeline;->invalidateCachedStream$lambda$0(Ljava/lang/String;Ljava/util/Map$Entry;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/gunes/tv/IframeResolverPipeline;

    invoke-direct {v0}, Lcom/gunes/tv/IframeResolverPipeline;-><init>()V

    sput-object v0, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    const/4 v0, 0x6

    .line 672
    new-array v0, v0, [Lcom/gunes/tv/NativeStreamResolver;

    const/4 v1, 0x0

    sget-object v2, Lcom/gunes/tv/DynamicRemoteStreamResolver;->INSTANCE:Lcom/gunes/tv/DynamicRemoteStreamResolver;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 673
    sget-object v2, Lcom/gunes/tv/TurkuvazStreamResolver;->INSTANCE:Lcom/gunes/tv/TurkuvazStreamResolver;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 674
    sget-object v2, Lcom/gunes/tv/PilavyerStreamResolver;->INSTANCE:Lcom/gunes/tv/PilavyerStreamResolver;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 675
    sget-object v2, Lcom/gunes/tv/RapidVidStreamResolver;->INSTANCE:Lcom/gunes/tv/RapidVidStreamResolver;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 676
    sget-object v2, Lcom/gunes/tv/CloseLoadStreamResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadStreamResolver;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    .line 677
    sget-object v2, Lcom/gunes/tv/DizipalStreamResolver;->INSTANCE:Lcom/gunes/tv/DizipalStreamResolver;

    aput-object v2, v0, v1

    .line 671
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/IframeResolverPipeline;->nativeResolvers:Ljava/util/List;

    .line 682
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    .line 683
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/IframeResolverPipeline;->domainRecipes:Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/IframeResolverPipeline;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 646
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final ensureRecipesLoaded(Landroid/content/Context;)V
    .locals 18

    .line 689
    sget-boolean v0, Lcom/gunes/tv/IframeResolverPipeline;->recipesLoaded:Z

    if-nez v0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_6

    .line 690
    :cond_0
    monitor-enter p0

    .line 691
    :try_start_0
    sget-boolean v0, Lcom/gunes/tv/IframeResolverPipeline;->recipesLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_1

    .line 690
    monitor-exit p0

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 692
    :try_start_1
    sput-boolean v0, Lcom/gunes/tv/IframeResolverPipeline;->recipesLoaded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 693
    :try_start_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 694
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "iframe_domain_recipes_v2"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 695
    const-string v2, "domain_recipes_json"

    const/4 v4, 0x0

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    goto/16 :goto_4

    .line 696
    :cond_2
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 697
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    move v5, v3

    :goto_0
    if-ge v5, v1, :cond_6

    .line 698
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_3

    :goto_1
    move/from16 p1, v1

    goto :goto_3

    .line 699
    :cond_3
    const-string v7, "host"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_4

    move-object v10, v7

    goto :goto_2

    :cond_4
    move-object v10, v4

    :goto_2
    if-nez v10, :cond_5

    goto :goto_1

    .line 700
    :cond_5
    sget-object v7, Lcom/gunes/tv/IframeResolverPipeline;->domainRecipes:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v7, Ljava/util/Map;

    new-instance v9, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;

    .line 702
    const-string v8, "preferredTier"

    const-string v11, "STEALTH_WEBVIEW"

    invoke-virtual {v6, v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v8, "optString(...)"

    invoke-static {v11, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 703
    const-string/jumbo v8, "successCount"

    invoke-virtual {v6, v8, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 704
    const-string v8, "failureCount"

    invoke-virtual {v6, v8, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    .line 705
    const-string v8, "avgDurationMs"

    const-wide/16 v14, 0x0

    invoke-virtual {v6, v8, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 706
    const-string v8, "lastUpdatedMs"

    move/from16 p1, v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {v6, v8, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v16

    .line 700
    invoke-direct/range {v9 .. v17}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;-><init>(Ljava/lang/String;Ljava/lang/String;IIJJ)V

    invoke-interface {v7, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3
    add-int/lit8 v5, v5, 0x1

    move/from16 v1, p1

    const/4 v0, 0x1

    goto :goto_0

    .line 709
    :cond_6
    :goto_4
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 693
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    :try_start_3
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 690
    :goto_5
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_7
    :goto_6
    return-void
.end method

.method public static synthetic getAllRecipes$default(Lcom/gunes/tv/IframeResolverPipeline;Landroid/content/Context;ILjava/lang/Object;)Ljava/util/List;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 919
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/IframeResolverPipeline;->getAllRecipes(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic invalidateCachedStream$default(Lcom/gunes/tv/IframeResolverPipeline;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 786
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/IframeResolverPipeline;->invalidateCachedStream(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static final invalidateCachedStream$lambda$0(Ljava/lang/String;Ljava/util/Map$Entry;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 792
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;

    invoke-virtual {p1}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->getResult()Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final invalidateCachedStream$lambda$1(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)Z
    .locals 0

    .line 792
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final saveRecipesAsync(Landroid/content/Context;)V
    .locals 7

    if-eqz p1, :cond_0

    .line 714
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_1

    :cond_0
    sget-object p1, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/GunesTvApp$Companion;->getAppContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 715
    :cond_1
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/IframeResolverPipeline;

    .line 716
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 717
    sget-object v1, Lcom/gunes/tv/IframeResolverPipeline;->domainRecipes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const-string v2, "<get-values>(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 933
    new-instance v2, Lcom/gunes/tv/IframeResolverPipeline$saveRecipesAsync$lambda$0$$inlined$sortedByDescending$1;

    invoke-direct {v2}, Lcom/gunes/tv/IframeResolverPipeline$saveRecipesAsync$lambda$0$$inlined$sortedByDescending$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    const/16 v2, 0xc8

    .line 719
    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 934
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;

    .line 722
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 723
    const-string v4, "host"

    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 724
    const-string v4, "preferredTier"

    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getPreferredTier()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 725
    const-string/jumbo v4, "successCount"

    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getSuccessCount()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 726
    const-string v4, "failureCount"

    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getFailureCount()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 727
    const-string v4, "avgDurationMs"

    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getAvgDurationMs()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 728
    const-string v4, "lastUpdatedMs"

    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getLastUpdatedMs()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 721
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 732
    :cond_2
    const-string v1, "iframe_domain_recipes_v2"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 733
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 734
    const-string v1, "domain_recipes_json"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 735
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 736
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 715
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static synthetic tryResolveNative$default(Lcom/gunes/tv/IframeResolverPipeline;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    .line 911
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    .line 909
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/IframeResolverPipeline;->tryResolveNative(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final canHandleNative(Ljava/lang/String;)Z
    .locals 3

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 680
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->nativeResolvers:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 929
    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    .line 930
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/NativeStreamResolver;

    .line 680
    invoke-interface {v1, p1}, Lcom/gunes/tv/NativeStreamResolver;->canHandle(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v2
.end method

.method public final clearCache()V
    .locals 1

    .line 797
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method public final clearMemoryCache()V
    .locals 1

    .line 925
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method public final extractHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 740
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, ""

    if-eqz v0, :cond_4

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 741
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/IframeResolverPipeline;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    const-string/jumbo v0, "www."

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_2

    move-object p1, v1

    :cond_2
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 742
    :goto_1
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    move-object v1, p1

    :goto_2
    check-cast v1, Ljava/lang/String;

    :cond_4
    :goto_3
    return-object v1
.end method

.method public final getAllRecipes(Landroid/content/Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;",
            ">;"
        }
    .end annotation

    .line 920
    invoke-direct {p0, p1}, Lcom/gunes/tv/IframeResolverPipeline;->ensureRecipesLoaded(Landroid/content/Context;)V

    .line 921
    sget-object p1, Lcom/gunes/tv/IframeResolverPipeline;->domainRecipes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    const-string v0, "<get-values>(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 955
    new-instance v0, Lcom/gunes/tv/IframeResolverPipeline$getAllRecipes$$inlined$sortedByDescending$1;

    invoke-direct {v0}, Lcom/gunes/tv/IframeResolverPipeline$getAllRecipes$$inlined$sortedByDescending$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final getCachedStream(Ljava/lang/String;)Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;
    .locals 13

    const-string v0, "iframeUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 749
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 750
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;

    const/4 v1, 0x0

    if-nez v2, :cond_0

    return-object v1

    .line 751
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 752
    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->getExpiresAtMs()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-ltz v3, :cond_1

    .line 753
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 756
    :cond_1
    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->getResult()Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object v3

    .line 757
    sget-object v4, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    invoke-virtual {v4, v3}, Lcom/gunes/tv/FormatDetector;->normalizeStreamUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 758
    sget-object v4, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    invoke-virtual {v4, v6}, Lcom/gunes/tv/FormatDetector;->isAudioOnlyStreamUrl(Ljava/lang/String;)Z

    move-result v4

    const/16 v5, 0x64

    const-string v7, "IframePipeline"

    if-eqz v4, :cond_2

    .line 759
    invoke-static {v3, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u26a1 [Tier 0 Cache] \u00d6nbellekteki ak\u0131\u015f yaln\u0131zca ses (audio-only) oldu\u011fu i\u00e7in temizlendi: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 763
    :cond_2
    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->getResult()Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getSubtitles()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->getResult()Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getSubtitles()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 936
    instance-of v4, v0, Ljava/util/Collection;

    if-eqz v4, :cond_3

    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_0

    .line 937
    :cond_3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 763
    invoke-virtual {v4}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v8

    const-string v9, "Bilinmeyen"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    invoke-virtual {v4}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 765
    :cond_5
    invoke-static {p1, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u26a1 [Tier 0 Cache] \u00d6nbellekteki altyaz\u0131lar \'Bilinmeyen\' veya genel oldu\u011fu i\u00e7in temizlendi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 766
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 769
    :cond_6
    :goto_0
    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 770
    invoke-static {v6, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u26a1 [Tier 0 Cache] stream.php alt ak\u0131\u015f\u0131 master URL ile onar\u0131ld\u0131: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 771
    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->getResult()Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object v5

    const/16 v11, 0x1e

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v5 .. v12}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->copy$default(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;ILjava/lang/Object;)Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object v4

    .line 772
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v0, Ljava/util/Map;

    const/16 v10, 0x1d

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    invoke-static/range {v2 .. v11}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->copy$default(Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;JJILjava/lang/Object;)Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v4

    .line 775
    :cond_7
    invoke-virtual {v2}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->getResult()Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object p1

    return-object p1
.end method

.method public final invalidateCachedStream(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 787
    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_1

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 788
    :cond_0
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 790
    :cond_1
    :goto_0
    check-cast p2, Ljava/lang/CharSequence;

    if-eqz p2, :cond_3

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 791
    :cond_2
    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 792
    sget-object p2, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    new-instance v0, Lcom/gunes/tv/IframeResolverPipeline$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/gunes/tv/IframeResolverPipeline$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    new-instance p1, Lcom/gunes/tv/IframeResolverPipeline$$ExternalSyntheticLambda1;

    invoke-direct {p1, v0}, Lcom/gunes/tv/IframeResolverPipeline$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-interface {p2, p1}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    :cond_3
    :goto_1
    return-void
.end method

.method public final recordExtractionFailure(Landroid/content/Context;Ljava/lang/String;)V
    .locals 11

    const-string v0, "iframeUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 861
    invoke-direct {p0, p1}, Lcom/gunes/tv/IframeResolverPipeline;->ensureRecipesLoaded(Landroid/content/Context;)V

    .line 862
    invoke-virtual {p0, p2}, Lcom/gunes/tv/IframeResolverPipeline;->extractHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 863
    move-object p2, v2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 864
    :cond_0
    sget-object p2, Lcom/gunes/tv/IframeResolverPipeline;->domainRecipes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;

    .line 865
    check-cast p2, Ljava/util/Map;

    new-instance v1, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;

    if-eqz v0, :cond_1

    .line 867
    invoke-virtual {v0}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getPreferredTier()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    :cond_1
    const-string v3, "STEALTH_WEBVIEW"

    :cond_2
    const/4 v4, 0x0

    if-eqz v0, :cond_3

    .line 868
    invoke-virtual {v0}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getSuccessCount()I

    move-result v5

    goto :goto_0

    :cond_3
    move v5, v4

    :goto_0
    if-eqz v0, :cond_4

    .line 869
    invoke-virtual {v0}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getFailureCount()I

    move-result v4

    :cond_4
    add-int/lit8 v4, v4, 0x1

    if-eqz v0, :cond_5

    .line 870
    invoke-virtual {v0}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getAvgDurationMs()J

    move-result-wide v6

    goto :goto_1

    :cond_5
    const-wide/16 v6, 0x0

    .line 871
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    move v10, v5

    move v5, v4

    move v4, v10

    .line 865
    invoke-direct/range {v1 .. v9}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;-><init>(Ljava/lang/String;Ljava/lang/String;IIJJ)V

    invoke-interface {p2, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 873
    invoke-direct {p0, p1}, Lcom/gunes/tv/IframeResolverPipeline;->saveRecipesAsync(Landroid/content/Context;)V

    return-void
.end method

.method public final recordExtractionSuccess(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;J)V
    .locals 17

    move-object/from16 v0, p2

    move-wide/from16 v1, p5

    const-string v3, "iframeUrl"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v3, "result"

    move-object/from16 v4, p3

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v3, "tierName"

    move-object/from16 v12, p4

    invoke-static {v12, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 810
    sget-object v3, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    invoke-virtual {v4}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/gunes/tv/FormatDetector;->normalizeStreamUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 811
    sget-object v3, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    invoke-virtual {v3, v5}, Lcom/gunes/tv/FormatDetector;->isAudioOnlyStreamUrl(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 812
    invoke-virtual {v4}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x64

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\ud83d\udeab Yaln\u0131zca ses ta\u015f\u0131yan ak\u0131\u015f \u00f6nbelle\u011fe kaydedilmedi: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "IframePipeline"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 815
    :cond_0
    invoke-virtual {v4}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const/16 v10, 0x1e

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 816
    invoke-static/range {v4 .. v11}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->copy$default(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;ILjava/lang/Object;)Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object v3

    move-object v6, v3

    goto :goto_0

    :cond_1
    move-object/from16 v6, p3

    .line 820
    :goto_0
    invoke-direct/range {p0 .. p1}, Lcom/gunes/tv/IframeResolverPipeline;->ensureRecipesLoaded(Landroid/content/Context;)V

    .line 821
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 823
    sget-object v3, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v4

    const/16 v5, 0x78

    if-lt v4, v5, :cond_7

    .line 824
    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    const-string v4, "<get-entries>(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 939
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 940
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_2

    move-object v4, v5

    goto :goto_1

    .line 941
    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 942
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_3

    goto :goto_1

    .line 943
    :cond_3
    move-object v7, v4

    check-cast v7, Ljava/util/Map$Entry;

    .line 824
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;

    invoke-virtual {v7}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->getCachedAtMs()J

    move-result-wide v10

    .line 945
    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 946
    move-object v13, v7

    check-cast v13, Ljava/util/Map$Entry;

    .line 824
    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;

    invoke-virtual {v13}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->getCachedAtMs()J

    move-result-wide v13

    cmp-long v15, v10, v13

    if-lez v15, :cond_5

    move-object v4, v7

    move-wide v10, v13

    .line 951
    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_4

    .line 824
    :goto_1
    check-cast v4, Ljava/util/Map$Entry;

    if-eqz v4, :cond_6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ljava/lang/String;

    :cond_6
    if-eqz v5, :cond_7

    .line 825
    sget-object v3, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v5}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 828
    :cond_7
    sget-object v3, Lcom/gunes/tv/IframeResolverPipeline;->streamCache:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v3, Ljava/util/Map;

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    move-object v5, v4

    new-instance v4, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;

    .line 829
    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide/32 v10, 0x107ac0

    add-long/2addr v10, v8

    move-object v7, v12

    .line 828
    invoke-direct/range {v4 .. v11}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;-><init>(Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;JJ)V

    move-wide v11, v8

    invoke-interface {v3, v13, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v3, p0

    .line 836
    invoke-virtual {v3, v0}, Lcom/gunes/tv/IframeResolverPipeline;->extractHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 837
    move-object v0, v5

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 838
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->domainRecipes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;

    if-eqz v4, :cond_8

    .line 839
    invoke-virtual {v4}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getSuccessCount()I

    move-result v7

    goto :goto_2

    :cond_8
    const/4 v7, 0x0

    :goto_2
    add-int/lit8 v7, v7, 0x1

    const-wide/16 v8, 0x1

    if-eqz v4, :cond_a

    .line 840
    invoke-virtual {v4}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getAvgDurationMs()J

    move-result-wide v13

    const-wide/16 v15, 0x0

    cmp-long v10, v13, v15

    if-gtz v10, :cond_9

    goto :goto_3

    .line 843
    :cond_9
    invoke-virtual {v4}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getAvgDurationMs()J

    move-result-wide v13

    const/4 v10, 0x3

    move/from16 p3, v7

    int-to-long v6, v10

    mul-long/2addr v13, v6

    invoke-static {v1, v2, v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v1

    add-long/2addr v13, v1

    const/4 v1, 0x4

    int-to-long v1, v1

    div-long/2addr v13, v1

    goto :goto_4

    :cond_a
    :goto_3
    move/from16 p3, v7

    .line 841
    invoke-static {v1, v2, v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v13

    :goto_4
    move-wide v9, v13

    .line 845
    check-cast v0, Ljava/util/Map;

    move-object v1, v4

    new-instance v4, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;

    if-eqz v1, :cond_b

    .line 849
    invoke-virtual {v1}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getFailureCount()I

    move-result v6

    move v8, v6

    goto :goto_5

    :cond_b
    const/4 v8, 0x0

    :goto_5
    move/from16 v7, p3

    move-object/from16 v6, p4

    .line 845
    invoke-direct/range {v4 .. v12}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;-><init>(Ljava/lang/String;Ljava/lang/String;IIJJ)V

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 853
    invoke-direct/range {p0 .. p1}, Lcom/gunes/tv/IframeResolverPipeline;->saveRecipesAsync(Landroid/content/Context;)V

    :cond_c
    return-void
.end method

.method public final tryResolveNative(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ResolvedStreamCandidate;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 912
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/IframeResolverPipeline$tryResolveNative$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, Lcom/gunes/tv/IframeResolverPipeline$tryResolveNative$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final tryResolveNativeSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/ResolvedStreamCandidate;"
        }
    .end annotation

    const-string v0, "iframeUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initialHeaders"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 883
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->nativeResolvers:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 953
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/gunes/tv/NativeStreamResolver;

    .line 883
    invoke-interface {v3, p1}, Lcom/gunes/tv/NativeStreamResolver;->canHandle(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    check-cast v1, Lcom/gunes/tv/NativeStreamResolver;

    .line 884
    const-string v0, "IframePipeline"

    if-eqz v1, :cond_4

    .line 885
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/gunes/tv/IframeResolverPipeline;

    .line 886
    invoke-interface {v1, p1, p2}, Lcom/gunes/tv/NativeStreamResolver;->resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object v3

    .line 885
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 887
    :goto_1
    invoke-static {v3}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 888
    invoke-interface {v1}, Lcom/gunes/tv/NativeStreamResolver;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Tier 1 NativeResolver ("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") hatas\u0131: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    :cond_2
    invoke-static {v3}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move-object v3, v2

    :cond_3
    check-cast v3, Lcom/gunes/tv/ResolvedStreamCandidate;

    if-eqz v3, :cond_4

    .line 890
    invoke-virtual {v3}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    return-object v3

    .line 896
    :cond_4
    sget-object v1, Lcom/gunes/tv/UniversalIframeStreamResolver;->INSTANCE:Lcom/gunes/tv/UniversalIframeStreamResolver;

    invoke-virtual {v1, p1}, Lcom/gunes/tv/UniversalIframeStreamResolver;->canHandle(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 897
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/IframeResolverPipeline;

    .line 898
    sget-object v1, Lcom/gunes/tv/UniversalIframeStreamResolver;->INSTANCE:Lcom/gunes/tv/UniversalIframeStreamResolver;

    invoke-virtual {v1, p1, p2}, Lcom/gunes/tv/UniversalIframeStreamResolver;->resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object p1

    .line 897
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 899
    :goto_2
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 900
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "UniversalIframeStreamResolver hatas\u0131: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 901
    :cond_5
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    move-object p1, v2

    :cond_6
    check-cast p1, Lcom/gunes/tv/ResolvedStreamCandidate;

    if-eqz p1, :cond_7

    .line 902
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_7

    return-object p1

    :cond_7
    return-object v2
.end method
