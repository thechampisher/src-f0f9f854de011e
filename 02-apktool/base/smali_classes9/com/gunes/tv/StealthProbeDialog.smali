.class public final Lcom/gunes/tv/StealthProbeDialog;
.super Ljava/lang/Object;
.source "StealthProbeDialog.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J&\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0016\u0008\u0002\u0010\u000c\u001a\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t\u0018\u00010\r\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/gunes/tv/StealthProbeDialog;",
        "",
        "<init>",
        "()V",
        "isStealthProbeCommand",
        "",
        "input",
        "",
        "show",
        "",
        "context",
        "Landroid/content/Context;",
        "onNavigateUrl",
        "Lkotlin/Function1;",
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

.field public static final INSTANCE:Lcom/gunes/tv/StealthProbeDialog;


# direct methods
.method public static synthetic $r8$lambda$Dwsu_0TGGi_tNUqyKshgNDwecBY(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/StealthProbeDialog;->show$lambda$7(Landroid/content/Context;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$IMQel-i7pLYyd0ch4HxymWDX0wA(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/StealthProbeDialog;->show$lambda$6(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$WUbHZsdqrkPIUNY8CSvRnrrLUas(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/StealthProbeDialog;->show$lambda$5(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$dIBWP6UHo67bvRJ6zj87KlY_OYA(Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/StealthProbeDialog;->show$lambda$3(Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/StealthProbeDialog;

    invoke-direct {v0}, Lcom/gunes/tv/StealthProbeDialog;-><init>()V

    sput-object v0, Lcom/gunes/tv/StealthProbeDialog;->INSTANCE:Lcom/gunes/tv/StealthProbeDialog;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic show$default(Lcom/gunes/tv/StealthProbeDialog;Landroid/content/Context;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 23
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/StealthProbeDialog;->show(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final show$lambda$3(Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;)Ljava/lang/CharSequence;
    .locals 7

    const-string/jumbo v0, "r"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    invoke-virtual {p0}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getPreferredTier()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getSuccessCount()I

    move-result v2

    invoke-virtual {p0}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getFailureCount()I

    move-result v3

    invoke-virtual {p0}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->getAvgDurationMs()J

    move-result-wide v4

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u2022 "

    invoke-direct {p0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": ["

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] \u2705"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u274c"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " (~"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms)"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private static final show$lambda$5(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 81
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 82
    const-string p1, "https://bot.sannysoft.com"

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final show$lambda$6(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 85
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 86
    const-string p1, "https://tls.peet.ws/api/all"

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final show$lambda$7(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 90
    sget-object p2, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {p2}, Lcom/gunes/tv/IframeResolverPipeline;->clearMemoryCache()V

    .line 91
    const-string p2, "Iframe ak\u0131\u015f \u00f6nbelle\u011fi temizlendi"

    check-cast p2, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-static {p0, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 92
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method


# virtual methods
.method public final isStealthProbeCommand(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    const-string v0, "gunes://stealth"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 18
    const-string v0, "gunestv://stealth"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 19
    const-string v0, "about:stealth"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 20
    const-string/jumbo v0, "stealth"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public final show(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v0, "context"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    sget-object v0, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/BrowserIdentityProfile;->init(Landroid/content/Context;)V

    .line 25
    sget-object v0, Lcom/gunes/tv/CronetNetworkEngine;->INSTANCE:Lcom/gunes/tv/CronetNetworkEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/CronetNetworkEngine;->isCronetActive()Z

    move-result v3

    .line 26
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/StealthProbeDialog;

    .line 27
    const-string v0, "REQUESTED_WITH_HEADER_ALLOW_LIST"

    invoke-static {v0}, Landroidx/webkit/WebViewFeature;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 26
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    const/4 v4, 0x0

    .line 28
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v0, v5

    :cond_0
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    .line 29
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/StealthProbeDialog;

    .line 30
    const-string v0, "USER_AGENT_METADATA"

    invoke-static {v0}, Landroidx/webkit/WebViewFeature;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 29
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 31
    :goto_1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move-object v0, v6

    :cond_1
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    .line 32
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/StealthProbeDialog;

    .line 33
    const-string v0, "DOCUMENT_START_SCRIPT"

    invoke-static {v0}, Landroidx/webkit/WebViewFeature;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 32
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 34
    :goto_2
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    move-object v0, v4

    :cond_2
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 36
    sget-object v4, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v4, v1}, Lcom/gunes/tv/IframeResolverPipeline;->getAllRecipes(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    .line 37
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 38
    const-string v4, "Hen\u00fcz kay\u0131tl\u0131 domain re\u00e7etesi yok."

    goto :goto_3

    .line 40
    :cond_3
    check-cast v4, Ljava/lang/Iterable;

    const/16 v7, 0x8

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Ljava/lang/Iterable;

    const-string v4, "\n"

    move-object v8, v4

    check-cast v8, Ljava/lang/CharSequence;

    new-instance v13, Lcom/gunes/tv/StealthProbeDialog$$ExternalSyntheticLambda0;

    invoke-direct {v13}, Lcom/gunes/tv/StealthProbeDialog$$ExternalSyntheticLambda0;-><init>()V

    const/16 v14, 0x1e

    const/4 v15, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v7 .. v15}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 45
    :goto_3
    sget-object v7, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v7, v1}, Lcom/gunes/tv/BrowserIdentityProfile;->mobileUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 46
    sget-object v8, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v8, v7}, Lcom/gunes/tv/BrowserIdentityProfile;->extractChromeMajor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 48
    sget-object v9, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    invoke-virtual {v9}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->isExtensionReady()Z

    move-result v9

    .line 50
    new-instance v10, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "\ud83e\udd8a 1. Evrensel Hayalet Motor: Mozilla GeckoView (A\u015fama 2)\n\u2022 Motor: Mozilla GeckoView (Tam Masa\u00fcst\u00fc/Mobil Firefox \u00c7ekirde\u011fi)\n"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v9, :cond_4

    .line 53
    const-string v9, "Aktif (ghost-sniffer@gunestv.internal)"

    goto :goto_4

    :cond_4
    const-string v9, "Haz\u0131rlan\u0131yor (\u0130lk \u0130frame\'de Ba\u015flar)"

    :goto_4
    const-string/jumbo v11, "\u2022 Yerle\u015fik WebExtension: "

    invoke-virtual {v11, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\n\u2022 A\u011f Yakalama: C++/Rust webRequest (Sayfa JS\'sine %100 G\u00f6r\u00fcnmez)\n\u2022 Main-World JS Kancas\u0131: YOK (S\u0131f\u0131r window / console.log \u0130zi)\n\u2022 Otomatik Oynatma: \u0130zole Sandbox Koordinat Tespiti + Donan\u0131m MotionEvent\n\n\ud83d\udee1\ufe0f 2. Birle\u015fik A\u011f & TLS Parmak \u0130zi (Faz 1)\n"

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_5

    .line 59
    const-string v3, "Chromium Cronet (BoringSSL + HTTP/2 + QUIC)"

    goto :goto_5

    :cond_5
    const-string v3, "OkHttp Fallback"

    :goto_5
    const-string/jumbo v9, "\u2022 Motor: "

    invoke-virtual {v9, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 60
    new-instance v9, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "\u2022 Chrome S\u00fcr\u00fcm\u00fc: v"

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v8, 0x4e

    .line 61
    invoke-static {v7, v8}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "\u2022 Mobil UA: "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "..."

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 62
    sget-object v8, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v8, v7}, Lcom/gunes/tv/BrowserIdentityProfile;->buildSecChUa(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "\u2022 Sec-CH-UA: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n\n\ud83d\udc7b 3. Yedek Hayalet WebView & \u0130zolasyon\n"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_6

    .line 65
    const-string v5, "Aktif (S\u0131f\u0131r Paket S\u0131z\u0131nt\u0131s\u0131)"

    goto :goto_6

    :cond_6
    const-string v5, "WebView S\u00fcr\u00fcm\u00fc Desteklemiyor"

    :goto_6
    const-string/jumbo v7, "\u2022 X-Requested-With Bast\u0131rma: "

    invoke-virtual {v7, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_7

    .line 66
    const-string v5, "Aktif (Tam Senkron)"

    goto :goto_7

    :cond_7
    const-string v5, "Pasif"

    :goto_7
    const-string/jumbo v6, "\u2022 Client Hints (UA Metadata): "

    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_8

    .line 67
    const-string v0, "Aktif (Sayfa \u00d6ncesi Kanca)"

    goto :goto_8

    :cond_8
    const-string v0, "Fallback (onPageStarted)"

    :goto_8
    const-string/jumbo v5, "\u2022 DOCUMENT_START Enjeksiyon: "

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u2022 Dokunu\u015f Motoru: Ger\u00e7ek Android MotionEvent (isTrusted = true)\n\n\u26a1 4. Kademeli \u00c7\u00f6z\u00fcc\u00fc & Domain Re\u00e7eteleri\n"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 50
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 74
    new-instance v3, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v3, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 75
    const-string/jumbo v4, "\ud83d\udd75\ufe0f Hayalet Motor & Stealth Tan\u0131lama"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    .line 76
    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 77
    const-string v3, "Kapat"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    if-eqz v2, :cond_9

    .line 80
    const-string v1, "Bot Testi (Sannysoft)"

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/StealthProbeDialog$$ExternalSyntheticLambda1;

    invoke-direct {v3, v2}, Lcom/gunes/tv/StealthProbeDialog$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v0, v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 84
    const-string v1, "TLS / HTTP2 Testi"

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/StealthProbeDialog$$ExternalSyntheticLambda2;

    invoke-direct {v3, v2}, Lcom/gunes/tv/StealthProbeDialog$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v0, v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    goto :goto_9

    .line 89
    :cond_9
    const-string/jumbo v2, "\u00d6nbelle\u011fi Temizle"

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/StealthProbeDialog$$ExternalSyntheticLambda3;

    invoke-direct {v3, v1}, Lcom/gunes/tv/StealthProbeDialog$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 96
    :goto_9
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
