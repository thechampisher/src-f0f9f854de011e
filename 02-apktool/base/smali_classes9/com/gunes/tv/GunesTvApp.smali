.class public Lcom/gunes/tv/GunesTvApp;
.super Landroid/app/Application;
.source "GunesTvApp.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/GunesTvApp$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGunesTvApp.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GunesTvApp.kt\ncom/gunes/tv/GunesTvApp\n+ 2 Strings.kt\nkotlin/text/StringsKt__StringsKt\n*L\n1#1,87:1\n106#2:88\n78#2,22:89\n*S KotlinDebug\n*F\n+ 1 GunesTvApp.kt\ncom/gunes/tv/GunesTvApp\n*L\n59#1:88\n59#1:89,22\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \u00082\u00020\u0001:\u0001\u0008B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0007H\u0002\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/gunes/tv/GunesTvApp;",
        "Landroid/app/Application;",
        "<init>",
        "()V",
        "onCreate",
        "",
        "isIsolatedOrChildProcess",
        "",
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

.field public static final Companion:Lcom/gunes/tv/GunesTvApp$Companion;

.field private static final PREFS_NAME:Ljava/lang/String; = "AppSettings"

.field private static final THEME_KEY:Ljava/lang/String; = "theme_mode"

.field private static volatile appContext:Landroid/content/Context;

.field private static final processScope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public static synthetic $r8$lambda$SNMQsYtGE3HG76KJWlYnVQTVuA0(Lcom/gunes/tv/GunesTvApp;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesTvApp;->onCreate$lambda$0(Lcom/gunes/tv/GunesTvApp;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/GunesTvApp$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/GunesTvApp$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/GunesTvApp;->$stable:I

    const/4 v0, 0x1

    .line 74
    invoke-static {v1, v0, v1}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/GunesTvApp;->processScope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public static final synthetic access$getAppContext$cp()Landroid/content/Context;
    .locals 1

    .line 12
    sget-object v0, Lcom/gunes/tv/GunesTvApp;->appContext:Landroid/content/Context;

    return-object v0
.end method

.method public static final synthetic access$getProcessScope$cp()Lkotlinx/coroutines/CoroutineScope;
    .locals 1

    .line 12
    sget-object v0, Lcom/gunes/tv/GunesTvApp;->processScope:Lkotlinx/coroutines/CoroutineScope;

    return-object v0
.end method

.method private final isIsolatedOrChildProcess()Z
    .locals 9

    const/4 v0, 0x1

    .line 52
    :try_start_0
    invoke-static {}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    return v0

    :catchall_0
    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 56
    :try_start_1
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-lt v3, v4, :cond_1

    .line 57
    invoke-static {}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m()Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    .line 59
    :cond_1
    new-instance v3, Ljava/io/File;

    const-string v4, "/proc/self/cmdline"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v1, v0, v1}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 88
    check-cast v3, Ljava/lang/CharSequence;

    .line 90
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    sub-int/2addr v4, v0

    move v5, v2

    move v6, v5

    :goto_0
    if-gt v5, v4, :cond_8

    if-nez v6, :cond_2

    move v7, v5

    goto :goto_1

    :cond_2
    move v7, v4

    .line 95
    :goto_1
    invoke-interface {v3, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    const/16 v8, 0x20

    .line 59
    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v8

    if-lez v8, :cond_4

    if-nez v7, :cond_3

    goto :goto_2

    :cond_3
    move v7, v2

    goto :goto_3

    :cond_4
    :goto_2
    move v7, v0

    :goto_3
    if-nez v6, :cond_6

    if-nez v7, :cond_5

    move v6, v0

    goto :goto_0

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_6
    if-nez v7, :cond_7

    goto :goto_4

    :cond_7
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_8
    :goto_4
    add-int/2addr v4, v0

    .line 110
    invoke-interface {v3, v5, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    .line 88
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :catchall_1
    move-object v3, v1

    .line 64
    :goto_5
    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_a

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_6

    :cond_9
    const-string v4, ":"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    invoke-static {v3, v4, v2, v5, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_7

    :cond_a
    :goto_6
    move v0, v2

    :goto_7
    return v0
.end method

.method private static final onCreate$lambda$0(Lcom/gunes/tv/GunesTvApp;)V
    .locals 2

    .line 43
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 44
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->getOrCreateRuntime(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;

    .line 45
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->warmUpHomeSession(Landroid/content/Context;)V

    .line 46
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 43
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 4

    .line 15
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 16
    invoke-direct {p0}, Lcom/gunes/tv/GunesTvApp;->isIsolatedOrChildProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 23
    :cond_0
    sget-object v0, Lcom/gunes/tv/AppCrashReporter;->INSTANCE:Lcom/gunes/tv/AppCrashReporter;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppCrashReporter;->install(Landroid/content/Context;)V

    .line 24
    invoke-static {v1}, Lcom/gunes/tv/AnnouncementMessagingKt;->createAnnouncementNotificationChannel(Landroid/content/Context;)V

    .line 25
    invoke-static {}, Lcom/gunes/tv/AnnouncementMessagingKt;->subscribeToGeneralAnnouncements()V

    .line 30
    invoke-static {}, Lorg/conscrypt/Conscrypt;->newProvider()Ljava/security/Provider;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v0, v2}, Ljava/security/Security;->insertProviderAt(Ljava/security/Provider;I)I

    .line 34
    invoke-virtual {p0}, Lcom/gunes/tv/GunesTvApp;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/GunesTvApp;->appContext:Landroid/content/Context;

    .line 35
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/RemoteResolverManager;->init(Landroid/content/Context;)V

    .line 36
    sget-object v0, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/BrowserIdentityProfile;->init(Landroid/content/Context;)V

    .line 37
    sget-object v0, Lcom/gunes/tv/CronetNetworkEngine;->INSTANCE:Lcom/gunes/tv/CronetNetworkEngine;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/CronetNetworkEngine;->warmUp(Landroid/content/Context;)V

    .line 38
    sget-object v0, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesTvApp$Companion;->applyThemeFromPrefs(Landroid/content/Context;)V

    .line 39
    sget-object v0, Lcom/gunes/tv/AppLanguageManager;->INSTANCE:Lcom/gunes/tv/AppLanguageManager;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppLanguageManager;->applyFromPrefs(Landroid/content/Context;)V

    .line 42
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/GunesTvApp;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
