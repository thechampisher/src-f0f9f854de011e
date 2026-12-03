.class public final Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;
.super Ljava/lang/Object;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->configureGeckoSession(Lorg/mozilla/geckoview/GeckoSession;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWebBrowserFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$configureGeckoSession$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6060:1\n1761#2,3:6061\n1#3:6064\n*S KotlinDebug\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$configureGeckoSession$1\n*L\n2171#1:6061,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000I\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u0007H\u0016J0\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u000c\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e2\u0006\u0010\u0010\u001a\u00020\u0007H\u0016J \u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u00122\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0015H\u0016J \u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u00122\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u000cH\u0016J*\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u00122\u0006\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u0019\u001a\u00020\u001aH\u0016\u00a8\u0006\u001b"
    }
    d2 = {
        "com/gunes/tv/WebBrowserFragment$configureGeckoSession$1",
        "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;",
        "onCanGoBack",
        "",
        "session",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "canGoBack",
        "",
        "onCanGoForward",
        "canGoForward",
        "onLocationChange",
        "url",
        "",
        "perms",
        "",
        "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
        "hasUserGesture",
        "onLoadRequest",
        "Lorg/mozilla/geckoview/GeckoResult;",
        "Lorg/mozilla/geckoview/AllowOrDeny;",
        "request",
        "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;",
        "onNewSession",
        "uri",
        "onLoadError",
        "error",
        "Lorg/mozilla/geckoview/WebRequestError;",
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
.method public static synthetic $r8$lambda$1f-sH9tUIW_HHRvARXmmc_IQ7W0(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$11(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5Y7GZhASHlypNJCBXZ5TYAw9Qp4(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onCanGoBack$lambda$0(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6LoFXTNiMDw_8bWoLpAqOM-yuCk(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$18(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9GWJVNIg8j4ERHQj6AwiMzl0fLQ(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$7(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$E9JWyQM_JZNx6EF17pPYorg4u1Q(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$16(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EWuoarfOGG-2zQhyVg5em-bOBNU(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onCanGoForward$lambda$1(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LsVloGkZRpLkeyfXjBM_MZkHvio(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLocationChange$lambda$3(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OmrBkDmdw92Uz8qlP4C9QAa3k6Q(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadError$lambda$20(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    return-void
.end method

.method public static synthetic $r8$lambda$P6tX35w38D-7TBR856Sly-KiMC8(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLocationChange$lambda$2(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RCqodvitOvuxCqZz9AaISLGn5Mc(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$5(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RhDM6fIc9VesYnMd-J6NcEdIUDs(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$6(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ThhjrT1bDVG8e2xhBx6x5MxfSzw(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onNewSession$lambda$19(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZO8-CZtY9ZeBs4cTDxsZ0XprlZc(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$4(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e06n7dlc9EnaUZToXyOGw3UhmwE(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$8(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$h0FGUfBw9snW8F-_xWnFrYIVzEs(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$17(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qTiRJn8kctBvw1qulSeUxkIBKYs(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$9(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$s3WT8M9aiY7ex91_waDoIhLZ9h0(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$13(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    return-void
.end method

.method public static synthetic $r8$lambda$skBVs07P_KACvE3nEO8vlWVa0iQ(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLoadRequest$lambda$10(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 2000
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onCanGoBack$lambda$0(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    .line 2004
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$updateNavButtons(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method private static final onCanGoForward$lambda$1(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    .line 2011
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$updateNavButtons(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method private static final onLoadError$lambda$20(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 3

    .line 2265
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 2266
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getBottomNavigation$app_release()Lcom/gunes/tv/CustomBottomNavBar;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/CustomBottomNavBar;->hasFocus()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    return-void

    .line 2267
    :cond_2
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getGeckoView()Lorg/mozilla/geckoview/GeckoView;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoView;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p1

    goto :goto_1

    :cond_3
    move-object p1, v2

    :goto_1
    if-nez p1, :cond_7

    .line 2268
    :cond_4
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnRefresh$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageButton;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 2269
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnRefresh$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageButton;

    move-result-object p0

    if-nez p0, :cond_5

    const-string p0, "btnRefresh"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object v2, p0

    :goto_2
    invoke-virtual {v2}, Landroid/widget/ImageButton;->requestFocus()Z

    return-void

    .line 2271
    :cond_6
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$focusTopBarSafe(Lcom/gunes/tv/WebBrowserFragment;)V

    :cond_7
    :goto_3
    return-void
.end method

.method private static final onLoadRequest$lambda$10(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V
    .locals 0

    .line 2130
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/WebBrowserFragment;->loadUrlOrSearch(Ljava/lang/String;)V

    return-void
.end method

.method private static final onLoadRequest$lambda$11(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V
    .locals 8

    .line 2142
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$shouldInterceptYouTubeIdNow(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v6, 0xe

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    .line 2143
    invoke-static/range {v1 .. v7}, Lcom/gunes/tv/WebBrowserFragment;->openYouTubePlayer$default(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private static final onLoadRequest$lambda$13(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 1

    .line 2181
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2182
    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment;->access$handleMHubPlayInterception(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static final onLoadRequest$lambda$16(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 2

    .line 2201
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2202
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    sget v0, Lcom/gunes/tv/R$string;->ui_browser_popup_ad_blocked:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method private static final onLoadRequest$lambda$17(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 2

    .line 2213
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2214
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    sget v0, Lcom/gunes/tv/R$string;->ui_browser_popup_blocked:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method private static final onLoadRequest$lambda$18(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 8

    .line 2223
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2224
    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode()Z

    move-result v4

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v3, 0x1

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lcom/gunes/tv/WebBrowserFragment;->createNewTab$default(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;ZZLjava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    :cond_0
    return-void
.end method

.method private static final onLoadRequest$lambda$4(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 2087
    invoke-static {p0, v2, v0, v1}, Lcom/gunes/tv/WebBrowserFragment;->focusUrlInput$default(Lcom/gunes/tv/WebBrowserFragment;ZILjava/lang/Object;)V

    return-void
.end method

.method private static final onLoadRequest$lambda$5(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 3

    .line 2091
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getGeckoView()Lorg/mozilla/geckoview/GeckoView;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->clearFocus()V

    .line 2092
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$requestDownloadStripFocus(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 2095
    :cond_1
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutShortcutChips$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "layoutShortcutChips"

    const/4 v2, 0x0

    if-nez v0, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_2
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_4

    .line 2096
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutShortcutChips$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/LinearLayout;

    move-result-object p0

    if-nez p0, :cond_3

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v2, p0

    :goto_0
    const/4 p0, 0x0

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void

    .line 2098
    :cond_4
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnHome$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageButton;

    move-result-object p0

    if-nez p0, :cond_5

    const-string p0, "btnHome"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    move-object v2, p0

    :goto_1
    invoke-virtual {v2}, Landroid/widget/ImageButton;->requestFocus()Z

    return-void
.end method

.method private static final onLoadRequest$lambda$6(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 1

    .line 2104
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2105
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_1

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->requestBottomNavFocus()V

    :cond_2
    :goto_1
    return-void
.end method

.method private static final onLoadRequest$lambda$7(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 1

    const/4 v0, 0x1

    .line 2109
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/gunes/tv/WebBrowserFragment;->toggleMouseMode$app_release(Ljava/lang/Boolean;)V

    return-void
.end method

.method private static final onLoadRequest$lambda$8(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 13

    .line 2116
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    return-void

    .line 2117
    :cond_1
    new-instance v1, Lcom/gunes/tv/MediaHubProvider;

    const/16 v11, 0x1f8

    const/4 v12, 0x0

    const-string v4, "channels"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v12}, Lcom/gunes/tv/MediaHubProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 2118
    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object p1

    new-instance p2, Lcom/gunes/tv/Provider$MediaHub;

    const-string v3, "TV"

    invoke-direct {p2, v1, v3}, Lcom/gunes/tv/Provider$MediaHub;-><init>(Lcom/gunes/tv/MediaHubProvider;Ljava/lang/String;)V

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2119
    invoke-static {v0}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 2120
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->ui_browser_mhub_added_format:I

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Lcom/gunes/tv/WebBrowserFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p2, 0x1

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final onLoadRequest$lambda$9(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 1

    .line 2125
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->openYouTubeHub()V

    :cond_1
    return-void
.end method

.method private static final onLocationChange$lambda$2(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 8

    .line 2038
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2039
    :cond_0
    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getTitle()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "YouTube"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    move-object v3, v0

    const/16 v6, 0xc

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lcom/gunes/tv/WebBrowserFragment;->openYouTubePlayer$default(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)V

    .line 2040
    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getCanGoBack()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 2041
    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getSession()Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p0

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->goBack()V

    :cond_2
    :goto_1
    return-void
.end method

.method private static final onLocationChange$lambda$3(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;)V
    .locals 2

    .line 2057
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2058
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2059
    invoke-static {p0, p2}, Lcom/gunes/tv/WebBrowserFragment;->access$setCurrentPageUrl$p(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V

    .line 2060
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getEtUrl$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, "etUrl"

    const/4 v1, 0x0

    if-nez p1, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_1
    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_3

    .line 2061
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getEtUrl$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/EditText;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_2
    invoke-static {p0, p2}, Lcom/gunes/tv/WebBrowserFragment;->access$getDisplayUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2063
    :cond_3
    sget-object p1, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2064
    invoke-static {p0, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$updateBookmarkIcon(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V

    goto :goto_0

    .line 2066
    :cond_4
    invoke-static {p0, p2}, Lcom/gunes/tv/WebBrowserFragment;->access$updateBookmarkIcon(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V

    .line 2068
    :goto_0
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$updateNavButtons(Lcom/gunes/tv/WebBrowserFragment;)V

    .line 2069
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$updatePlayButtonState(Lcom/gunes/tv/WebBrowserFragment;)V

    .line 2071
    :cond_5
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$renderTabs(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method private static final onNewSession$lambda$19(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 8

    .line 2245
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "about:blank"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2246
    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode()Z

    move-result v4

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v3, 0x1

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lcom/gunes/tv/WebBrowserFragment;->createNewTab$default(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;ZZLjava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    :cond_0
    return-void
.end method


# virtual methods
.method public onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2002
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setCanGoBack(Z)V

    .line 2003
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2004
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda11;

    invoke-direct {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2009
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setCanGoForward(Z)V

    .line 2010
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2011
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda7;

    invoke-direct {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebRequestError;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "error"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    .line 2257
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object p2

    .line 2258
    :cond_0
    move-object p1, p2

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_3

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "gunestv://"

    invoke-static {p2, v2, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_2

    sget-object v2, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    invoke-virtual {v2, p2}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    return-object v0

    .line 2261
    :cond_3
    :goto_0
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setHasLoadError(Z)V

    .line 2262
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setPageLoading(Z)V

    .line 2263
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v2, v3}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setPageNavReady(Z)V

    .line 2264
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    new-instance v5, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda8;

    invoke-direct {v5, v3, v4}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    invoke-virtual {v2, v5}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2275
    :cond_4
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v2

    iget v3, p3, Lorg/mozilla/geckoview/WebRequestError;->category:I

    iget v4, p3, Lorg/mozilla/geckoview/WebRequestError;->code:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "GeckoView onLoadError: uri="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", category="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", code="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_7

    .line 2276
    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_1

    :cond_5
    sget-object v2, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    invoke-virtual {v2, p2}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 2277
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    check-cast v2, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v2}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$onLoadError$2;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-direct {v2, p2, v5, v0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$onLoadError$2;-><init>(Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment;Lkotlin/coroutines/Continuation;)V

    move-object v6, v2

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 2287
    iget p3, p3, Lorg/mozilla/geckoview/WebRequestError;->category:I

    const/4 v2, 0x2

    if-ne p3, v2, :cond_7

    .line 2288
    const-string p3, "geil.to"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p1, p3, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p3

    if-nez p3, :cond_6

    const-string p3, "mhub"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p1, p3, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 2290
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1, p2}, Lcom/gunes/tv/WebBrowserFragment;->access$buildMHubErrorPageHtml(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2291
    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "data:text/html;charset=utf-8,"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    :cond_7
    :goto_1
    return-object v0
.end method

.method public onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    const-string v0, ""

    const-string/jumbo v1, "session"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "request"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2080
    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    const-string/jumbo v1, "uri"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2081
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2083
    const-string v3, "gunestv://action/"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {p1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 2084
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {p1, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    .line 2086
    const-string v0, "focus_search"

    invoke-static {p2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2087
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda12;

    invoke-direct {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 2089
    :cond_0
    const-string v0, "focus_top_bar"

    invoke-static {p2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2090
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda15;

    invoke-direct {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 2102
    :cond_1
    const-string v0, "focus_bottom_bar"

    invoke-static {p2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2103
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda16;

    invoke-direct {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda16;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 2108
    :cond_2
    const-string v0, "mouse_mode"

    invoke-static {p2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2109
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda17;

    invoke-direct {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda17;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 2111
    :cond_3
    const-string v0, "add_mhub"

    invoke-static {p2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2112
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 2113
    const-string/jumbo p2, "url"

    invoke-virtual {p1, p2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_4

    const-string p2, "https://geil.to"

    .line 2114
    :cond_4
    const-string v0, "name"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_5

    const-string p1, "mHub TV"

    .line 2115
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 2123
    :cond_6
    const-string p1, "open_youtube_hub"

    invoke-static {p2, p1, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 2124
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda2;

    invoke-direct {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 2128
    :cond_7
    const-string/jumbo p1, "search?q="

    invoke-static {p2, p1, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2129
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p2, p1}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2130
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    if-eqz p2, :cond_8

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v1, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0, p1}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2133
    :cond_8
    :goto_0
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2138
    :cond_9
    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/WebBrowserFragment;->isAutoDispatchMode$app_release()Z

    move-result v3

    if-nez v3, :cond_b

    iget v3, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->target:I

    if-eq v3, v5, :cond_b

    .line 2139
    sget-object v3, Lcom/gunes/tv/YouTubeHelper;->INSTANCE:Lcom/gunes/tv/YouTubeHelper;

    invoke-virtual {v3, p1}, Lcom/gunes/tv/YouTubeHelper;->extractVideoId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 2140
    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    const-string v8, "/embed/"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v7, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b

    .line 2141
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_a

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2, v3}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2146
    :cond_a
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2151
    :cond_b
    const-string v3, "http://"

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 2152
    const-string v3, "https://"

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 2153
    const-string/jumbo v3, "resource://"

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 2154
    const-string v3, "file://"

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 2155
    const-string v3, "about:"

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 2156
    const-string v3, " blob:"

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 2157
    const-string v3, "data:"

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 2159
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2162
    :cond_c
    check-cast v1, Ljava/lang/CharSequence;

    const-string/jumbo v3, "theajack.github.io"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20

    .line 2163
    const-string v3, "disable-devtool"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20

    .line 2164
    const-string v3, "devtools-detector"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20

    .line 2165
    const-string v3, "devtools-detect"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20

    .line 2166
    const-string v3, "console-ban"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    goto/16 :goto_7

    .line 2171
    :cond_d
    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getAdBlockManager$p(Lcom/gunes/tv/WebBrowserFragment;)Lcom/gunes/tv/BrowserAdBlockManager;

    move-result-object v3

    const-string v7, "adBlockManager"

    if-nez v3, :cond_e

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v6

    :cond_e
    invoke-virtual {v3}, Lcom/gunes/tv/BrowserAdBlockManager;->isNetworkAdBlockingEnabled()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-static {}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->getAD_VIDEO_DOMAINS()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 6061
    instance-of v8, v3, Ljava/util/Collection;

    if-eqz v8, :cond_f

    move-object v8, v3

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_f

    goto :goto_1

    .line 6062
    :cond_f
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_11

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 2171
    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v1, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_10

    goto :goto_2

    :cond_11
    :goto_1
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$isAdOrSpamUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 2172
    :goto_2
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p2}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\ud83d\udee1\ufe0f Reklam navigasyonu engellendi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2173
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2178
    :cond_12
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment;->isAutoDispatchMode$app_release()Z

    move-result v1

    if-nez v1, :cond_14

    sget-object v1, Lcom/gunes/tv/MHubEngine;->INSTANCE:Lcom/gunes/tv/MHubEngine;

    invoke-virtual {v1, p1}, Lcom/gunes/tv/MHubEngine;->isMHubPlayUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 2179
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p2}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\ud83d\udce1 mHub yay\u0131n\u0131 yakaland\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2180
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    if-eqz p2, :cond_13

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0, p1, v1}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    invoke-virtual {p2, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2185
    :cond_13
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2189
    :cond_14
    iget p2, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->target:I

    if-ne p2, v5, :cond_1f

    .line 2190
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_15

    move-object p2, v0

    :cond_15
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p2

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    :goto_3
    invoke-static {p2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    move-object p2, v0

    :cond_16
    check-cast p2, Ljava/lang/String;

    .line 2191
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_17

    move-object v1, v0

    :cond_17
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_4
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_5

    :cond_18
    move-object v0, v1

    :goto_5
    check-cast v0, Ljava/lang/String;

    .line 2192
    sget-object v1, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    invoke-virtual {v1, p2}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isGoogleDomain(Ljava/lang/String;)Z

    move-result v1

    .line 2193
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2, p2, v0}, Lcom/gunes/tv/WebBrowserFragment;->access$isSameDomain(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 2194
    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$isAdOrSpamUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Z

    move-result v3

    .line 2196
    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v4}, Lcom/gunes/tv/WebBrowserFragment;->access$getAdBlockManager$p(Lcom/gunes/tv/WebBrowserFragment;)Lcom/gunes/tv/BrowserAdBlockManager;

    move-result-object v4

    if-nez v4, :cond_19

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_6

    :cond_19
    move-object v6, v4

    :goto_6
    invoke-virtual {v6}, Lcom/gunes/tv/BrowserAdBlockManager;->isPopUpShieldEnabled()Z

    move-result v4

    if-eqz v4, :cond_1d

    .line 2198
    const-string v4, "): "

    const-string v5, " -> "

    if-eqz v3, :cond_1b

    .line 2199
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83d\udee1\ufe0f Reklam/Bahis pop-up engellendi ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2200
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_1a

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda6;

    invoke-direct {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2205
    :cond_1a
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    :cond_1b
    if-nez v2, :cond_1d

    if-nez v1, :cond_1d

    .line 2211
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83d\udee1\ufe0f Harici pop-up pencere engellendi ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2212
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_1c

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda13;

    invoke-direct {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2217
    :cond_1c
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2222
    :cond_1d
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    if-eqz p2, :cond_1e

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda14;

    invoke-direct {v2, v0, p1, v1}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    invoke-virtual {p2, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2227
    :cond_1e
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2233
    :cond_1f
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2168
    :cond_20
    :goto_7
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)V
    .locals 0

    .line 2000
    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Z)V

    return-void
.end method

.method public onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ">;Z)V"
        }
    .end annotation

    const-string/jumbo p4, "session"

    invoke-static {p1, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "perms"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    .line 2021
    const-string p2, ""

    :cond_0
    move-object v2, p2

    .line 2022
    move-object p1, v2

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "about:blank"

    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "gunestv://"

    const/4 p2, 0x2

    const/4 p3, 0x0

    const/4 p4, 0x0

    invoke-static {v2, p1, p3, p2, p4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    .line 2023
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$normalizePageComparisonUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2024
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getLastCommittedLocationUrl()Ljava/lang/String;

    move-result-object p2

    .line 2025
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$normalizePageComparisonUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2026
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 2027
    move-object v1, p2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 2028
    :cond_1
    move-object p2, v0

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 2030
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/WebBrowserFragment;->resetTabMediaState$default(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 2032
    :cond_3
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p2, p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setLastCommittedLocationUrl(Ljava/lang/String;)V

    .line 2035
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->isAutoDispatchMode$app_release()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Lcom/gunes/tv/YouTubeHelper;->INSTANCE:Lcom/gunes/tv/YouTubeHelper;

    invoke-virtual {p1, v2}, Lcom/gunes/tv/YouTubeHelper;->extractVideoId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_4
    move-object p1, p4

    :goto_0
    if-eqz p1, :cond_5

    .line 2036
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p2, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$shouldInterceptYouTubeIdNow(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 2037
    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    if-eqz p2, :cond_9

    iget-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3, p1, p4}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    invoke-virtual {p2, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 2047
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, v2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setUrl(Ljava/lang/String;)V

    .line 2048
    sget-object p1, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    invoke-virtual {p1, v2}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 2049
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    sget p4, Lcom/gunes/tv/R$string;->ui_ana_sayfa:I

    invoke-virtual {p2, p4}, Lcom/gunes/tv/WebBrowserFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string p4, "getString(...)"

    invoke-static {p2, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setTitle(Ljava/lang/String;)V

    .line 2050
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, p3}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setPageLoading(Z)V

    .line 2051
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, p3}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setHasLoadError(Z)V

    .line 2052
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setPageNavReady(Z)V

    goto :goto_2

    .line 2053
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$isIncognitoMode$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->isAutoDispatchMode$app_release()Z

    move-result p1

    if-nez p1, :cond_8

    .line 2054
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getHistoryManager$p(Lcom/gunes/tv/WebBrowserFragment;)Lcom/gunes/tv/BrowserHistoryManager;

    move-result-object p1

    if-nez p1, :cond_7

    const-string p1, "historyManager"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    move-object p4, p1

    :goto_1
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, v2, p1}, Lcom/gunes/tv/BrowserHistoryManager;->recordVisit(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2056
    :cond_8
    :goto_2
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_9

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    new-instance p4, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda9;

    invoke-direct {p4, p2, p3, v2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_9
    return-void
.end method

.method public onNewSession(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "uri"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2240
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getAdBlockManager$p(Lcom/gunes/tv/WebBrowserFragment;)Lcom/gunes/tv/BrowserAdBlockManager;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const-string p1, "adBlockManager"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/BrowserAdBlockManager;->isPopUpShieldEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2241
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\ud83d\udee1\ufe0f onNewSession (Pop-up engellendi): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2242
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2244
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    new-instance v3, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda10;

    invoke-direct {v3, v1, p2, v2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$1$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    invoke-virtual {p1, v3}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2249
    :cond_2
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
