.class public final Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;
.super Ljava/lang/Object;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->configureGeckoSession(Lorg/mozilla/geckoview/GeckoSession;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00005\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\nH\u0016J\u0018\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0018\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u0010H\u0016\u00a8\u0006\u0011"
    }
    d2 = {
        "com/gunes/tv/WebBrowserFragment$configureGeckoSession$2",
        "Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;",
        "onPageStart",
        "",
        "session",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "url",
        "",
        "onProgressChange",
        "progress",
        "",
        "onPageStop",
        "success",
        "",
        "onSessionStateChange",
        "sessionState",
        "Lorg/mozilla/geckoview/GeckoSession$SessionState;",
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


# instance fields
.field final synthetic $tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method public static synthetic $r8$lambda$H8tqBUi3wjT3pR-Ido0zt9ec1Ac(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->onPageStop$lambda$2(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$WouhF3uCnTAIjOQ-B5L5c2tQF2k(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->onPageStart$lambda$0(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$b0PNQjFGKx0R8UuW75Ys4lsBDe4(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->onProgressChange$lambda$1(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;I)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    .line 2298
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onPageStart$lambda$0(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;)V
    .locals 3

    .line 2313
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2314
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 2315
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getProgressBar$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object p1

    const-string v0, "progressBar"

    const/4 v1, 0x0

    if-nez p1, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_1
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2316
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getProgressBar$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_2
    const/16 v0, 0xf

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2317
    invoke-static {p0, p2}, Lcom/gunes/tv/WebBrowserFragment;->access$setCurrentPageUrl$p(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V

    .line 2318
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getEtUrl$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, "etUrl"

    if-nez p1, :cond_3

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_3
    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_5

    .line 2319
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getEtUrl$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/EditText;

    move-result-object p1

    if-nez p1, :cond_4

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    move-object v1, p1

    :goto_0
    invoke-static {p0, p2}, Lcom/gunes/tv/WebBrowserFragment;->access$getDisplayUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2321
    :cond_5
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$updatePlayButtonState(Lcom/gunes/tv/WebBrowserFragment;)V

    .line 2323
    :cond_6
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$renderTabs(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method private static final onPageStop$lambda$2(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Z)V
    .locals 3

    .line 2353
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2354
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2355
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getProgressBar$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const-string v0, "progressBar"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2356
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$updateNavButtons(Lcom/gunes/tv/WebBrowserFragment;)V

    .line 2357
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$updatePlayButtonState(Lcom/gunes/tv/WebBrowserFragment;)V

    if-nez p2, :cond_6

    .line 2358
    sget-object p2, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 2359
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    instance-of v0, p2, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_2

    check-cast p2, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_2
    move-object p2, v1

    :goto_0
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/gunes/tv/MainActivity;->getBottomNavigation$app_release()Lcom/gunes/tv/CustomBottomNavBar;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/gunes/tv/CustomBottomNavBar;->hasFocus()Z

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_3

    goto :goto_1

    .line 2360
    :cond_3
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getGeckoView()Lorg/mozilla/geckoview/GeckoView;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoView;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    :cond_4
    if-nez v1, :cond_6

    .line 2361
    :cond_5
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$focusTopBarSafe(Lcom/gunes/tv/WebBrowserFragment;)V

    .line 2365
    :cond_6
    :goto_1
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$renderTabs(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method private static final onProgressChange$lambda$1(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;I)V
    .locals 2

    .line 2332
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 2333
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2334
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getProgressBar$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "progressBar"

    if-nez p1, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_1
    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    const/16 p1, 0x64

    if-lt p2, p1, :cond_3

    .line 2336
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getProgressBar$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object p0

    if-nez p0, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v0, p0

    :goto_0
    const/16 p0, 0x8

    invoke-virtual {v0, p0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void

    .line 2338
    :cond_3
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getProgressBar$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object p0

    if-nez p0, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v0, p0

    :goto_1
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_5
    :goto_2
    return-void
.end method


# virtual methods
.method public onPageStart(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 5

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "url"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2300
    move-object p1, p2

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "about:blank"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "gunestv://"

    const/4 v0, 0x1

    invoke-static {p2, p1, v0}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 2303
    :cond_0
    sget-object p1, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result p1

    .line 2304
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1, p2}, Lcom/gunes/tv/WebBrowserFragment;->access$normalizePageComparisonUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2305
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v3}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/gunes/tv/WebBrowserFragment;->access$normalizePageComparisonUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2306
    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v0, v1

    invoke-static {v3, v4, p2, v0}, Lcom/gunes/tv/WebBrowserFragment;->access$resetTabMediaState(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;Z)V

    .line 2307
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setUrl(Ljava/lang/String;)V

    .line 2308
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setPageLoading(Z)V

    .line 2309
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setHasLoadError(Z)V

    .line 2310
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setPageNavReady(Z)V

    .line 2312
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, v1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onPageStop(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 6

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2345
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setPageLoading(Z)V

    const/4 p1, 0x1

    if-nez p2, :cond_0

    .line 2346
    sget-object v1, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2347
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v1, p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setHasLoadError(Z)V

    .line 2348
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setPageNavReady(Z)V

    goto :goto_0

    .line 2349
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getHasLoadError()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2350
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setPageNavReady(Z)V

    .line 2352
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, v1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Z)V

    invoke-virtual {p1, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2368
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->isAutoDispatchMode$app_release()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$isAutoplayDispatched$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_3

    .line 2369
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-static {p1, p2}, Lcom/gunes/tv/WebBrowserFragment;->access$triggerOnPageVideoScan(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    .line 2373
    :cond_3
    sget-object p1, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 2374
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object p1

    .line 2375
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    check-cast p2, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {p2}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance p2, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/4 v4, 0x0

    invoke-direct {p2, p1, v2, v3, v4}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2;-><init>(Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Lkotlin/coroutines/Continuation;)V

    move-object v3, p2

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_4
    return-void
.end method

.method public onProgressChange(Lorg/mozilla/geckoview/GeckoSession;I)V
    .locals 3

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p1, 0x64

    if-lt p2, p1, :cond_0

    .line 2328
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getHasLoadError()Z

    move-result p1

    if-nez p1, :cond_0

    .line 2329
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setPageLoading(Z)V

    .line 2331
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0, v1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;I)V

    invoke-virtual {p1, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public onSessionStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "sessionState"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2393
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setSavedSessionState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    return-void
.end method
