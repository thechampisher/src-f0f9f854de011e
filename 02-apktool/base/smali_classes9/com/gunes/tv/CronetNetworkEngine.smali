.class public final Lcom/gunes/tv/CronetNetworkEngine;
.super Ljava/lang/Object;
.source "CronetNetworkEngine.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCronetNetworkEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CronetNetworkEngine.kt\ncom/gunes/tv/CronetNetworkEngine\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,404:1\n1#2:405\n774#3:406\n865#3,2:407\n295#3,2:409\n*S KotlinDebug\n*F\n+ 1 CronetNetworkEngine.kt\ncom/gunes/tv/CronetNetworkEngine\n*L\n92#1:406\n92#1:407,2\n94#1:409,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013J\u0014\u0010\u0014\u001a\u0004\u0018\u00010\u00072\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0013J\u0006\u0010\u0015\u001a\u00020\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000RQ\u0010\u000b\u001aB\u0012\u000c\u0012\n \r*\u0004\u0018\u00010\u00050\u0005\u0012\u000c\u0012\n \r*\u0004\u0018\u00010\t0\t \r* \u0012\u000c\u0012\n \r*\u0004\u0018\u00010\u00050\u0005\u0012\u000c\u0012\n \r*\u0004\u0018\u00010\t0\t\u0018\u00010\u000c0\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/CronetNetworkEngine;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "cronetEngine",
        "Lorg/chromium/net/CronetEngine;",
        "initAttempted",
        "",
        "initLock",
        "cronetBypassHosts",
        "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;",
        "kotlin.jvm.PlatformType",
        "getCronetBypassHosts",
        "()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;",
        "warmUp",
        "",
        "context",
        "Landroid/content/Context;",
        "getOrCreateEngine",
        "isCronetActive",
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

.field public static final INSTANCE:Lcom/gunes/tv/CronetNetworkEngine;

.field private static final TAG:Ljava/lang/String; = "CronetNetworkEngine"

.field private static final cronetBypassHosts:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cronetEngine:Lorg/chromium/net/CronetEngine;

.field private static volatile initAttempted:Z

.field private static final initLock:Ljava/lang/Object;


# direct methods
.method public static synthetic $r8$lambda$qEPMyIf80rGXhp8Bksme3O06GoU(Lcom/gunes/tv/CronetNetworkEngine;Landroid/content/Context;Lcom/google/android/gms/tasks/Task;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/CronetNetworkEngine;->warmUp$lambda$0$0(Lcom/gunes/tv/CronetNetworkEngine;Landroid/content/Context;Lcom/google/android/gms/tasks/Task;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/CronetNetworkEngine;

    invoke-direct {v0}, Lcom/gunes/tv/CronetNetworkEngine;-><init>()V

    sput-object v0, Lcom/gunes/tv/CronetNetworkEngine;->INSTANCE:Lcom/gunes/tv/CronetNetworkEngine;

    .line 56
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/gunes/tv/CronetNetworkEngine;->initLock:Ljava/lang/Object;

    .line 59
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/CronetNetworkEngine;->cronetBypassHosts:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/CronetNetworkEngine;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic getOrCreateEngine$default(Lcom/gunes/tv/CronetNetworkEngine;Landroid/content/Context;ILjava/lang/Object;)Lorg/chromium/net/CronetEngine;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 81
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CronetNetworkEngine;->getOrCreateEngine(Landroid/content/Context;)Lorg/chromium/net/CronetEngine;

    move-result-object p0

    return-object p0
.end method

.method private static final warmUp$lambda$0$0(Lcom/gunes/tv/CronetNetworkEngine;Landroid/content/Context;Lcom/google/android/gms/tasks/Task;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    sget-object p2, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    invoke-virtual {p2}, Lcom/gunes/tv/GunesTvApp$Companion;->getProcessScope()Lkotlinx/coroutines/CoroutineScope;

    .line 70
    :try_start_0
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/CronetNetworkEngine;->getOrCreateEngine(Landroid/content/Context;)Lorg/chromium/net/CronetEngine;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final getCronetBypassHosts()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 59
    sget-object v0, Lcom/gunes/tv/CronetNetworkEngine;->cronetBypassHosts:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    return-object v0
.end method

.method public final getOrCreateEngine(Landroid/content/Context;)Lorg/chromium/net/CronetEngine;
    .locals 9

    .line 82
    sget-object v0, Lcom/gunes/tv/CronetNetworkEngine;->cronetEngine:Lorg/chromium/net/CronetEngine;

    if-eqz v0, :cond_0

    return-object v0

    .line 83
    :cond_0
    sget-boolean v0, Lcom/gunes/tv/CronetNetworkEngine;->initAttempted:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    return-object v1

    .line 85
    :cond_1
    sget-object v0, Lcom/gunes/tv/CronetNetworkEngine;->initLock:Ljava/lang/Object;

    monitor-enter v0

    .line 86
    :try_start_0
    sget-object v2, Lcom/gunes/tv/CronetNetworkEngine;->cronetEngine:Lorg/chromium/net/CronetEngine;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_2

    .line 85
    monitor-exit v0

    return-object v2

    :cond_2
    if-eqz p1, :cond_d

    .line 87
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_3

    goto/16 :goto_4

    :cond_3
    const/4 v2, 0x1

    .line 88
    sput-boolean v2, Lcom/gunes/tv/CronetNetworkEngine;->initAttempted:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 90
    :try_start_2
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 91
    invoke-static {p1}, Lorg/chromium/net/CronetProvider;->getAllProviders(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    const-string v4, "getAllProviders(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 406
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 407
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lorg/chromium/net/CronetProvider;

    .line 92
    invoke-virtual {v6}, Lorg/chromium/net/CronetProvider;->isEnabled()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v6}, Lorg/chromium/net/CronetProvider;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Fallback-Cronet-Provider"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 407
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 408
    :cond_5
    check-cast v4, Ljava/util/List;

    .line 94
    move-object v3, v4

    check-cast v3, Ljava/lang/Iterable;

    .line 409
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lorg/chromium/net/CronetProvider;

    .line 95
    invoke-virtual {v6}, Lorg/chromium/net/CronetProvider;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "getName(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/CharSequence;

    const-string v8, "Google-Play-Services"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v7, v8, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_8

    .line 96
    invoke-virtual {v6}, Lorg/chromium/net/CronetProvider;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "getName(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/CharSequence;

    const-string v7, "App-Packaged"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v6, v7, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_1

    :cond_7
    move-object v5, v1

    .line 94
    :cond_8
    :goto_1
    check-cast v5, Lorg/chromium/net/CronetProvider;

    if-nez v5, :cond_9

    .line 97
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lorg/chromium/net/CronetProvider;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_9
    if-nez v5, :cond_a

    .line 85
    monitor-exit v0

    return-object v1

    .line 106
    :cond_a
    :try_start_3
    invoke-virtual {v5}, Lorg/chromium/net/CronetProvider;->createBuilder()Lorg/chromium/net/CronetEngine$Builder;

    move-result-object v3

    .line 107
    invoke-virtual {v3, v2}, Lorg/chromium/net/CronetEngine$Builder;->enableHttp2(Z)Lorg/chromium/net/CronetEngine$Builder;

    move-result-object v3

    const/4 v4, 0x0

    .line 108
    invoke-virtual {v3, v4}, Lorg/chromium/net/CronetEngine$Builder;->enableQuic(Z)Lorg/chromium/net/CronetEngine$Builder;

    move-result-object v3

    .line 109
    invoke-virtual {v3, v2}, Lorg/chromium/net/CronetEngine$Builder;->enableBrotli(Z)Lorg/chromium/net/CronetEngine$Builder;

    move-result-object v2

    .line 110
    sget-object v3, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v3, p1}, Lcom/gunes/tv/BrowserIdentityProfile;->mobileUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/chromium/net/CronetEngine$Builder;->setUserAgent(Ljava/lang/String;)Lorg/chromium/net/CronetEngine$Builder;

    move-result-object p1

    .line 112
    invoke-virtual {p1}, Lorg/chromium/net/CronetEngine$Builder;->build()Lorg/chromium/net/CronetEngine;

    move-result-object p1

    .line 113
    sput-object p1, Lcom/gunes/tv/CronetNetworkEngine;->cronetEngine:Lorg/chromium/net/CronetEngine;

    .line 114
    const-string v2, "CronetNetworkEngine"

    invoke-virtual {v5}, Lorg/chromium/net/CronetProvider;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5}, Lorg/chromium/net/CronetProvider;->getVersion()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\u2705 Ger\u00e7ek CronetEngine aktif ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " v"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    :try_start_4
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 116
    :goto_2
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_b

    .line 117
    const-string v3, "CronetNetworkEngine"

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CronetEngine olu\u015fturulamad\u0131, OkHttp kullan\u0131lacak: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    :cond_b
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_3

    :cond_c
    move-object v1, p1

    :goto_3
    check-cast v1, Lorg/chromium/net/CronetEngine;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 85
    monitor-exit v0

    return-object v1

    :cond_d
    :goto_4
    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final isCronetActive()Z
    .locals 1

    .line 122
    sget-object v0, Lcom/gunes/tv/CronetNetworkEngine;->cronetEngine:Lorg/chromium/net/CronetEngine;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final warmUp(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 66
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/CronetNetworkEngine;

    .line 67
    invoke-static {p1}, Lcom/google/android/gms/net/CronetProviderInstaller;->installProvider(Landroid/content/Context;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    .line 68
    new-instance v1, Lcom/gunes/tv/CronetNetworkEngine$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/CronetNetworkEngine$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/CronetNetworkEngine;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    .line 66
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

    .line 73
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    return-void
.end method
