.class public final Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;
.super Ljava/lang/Object;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;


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
        "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u001a\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0016J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "com/gunes/tv/WebBrowserFragment$configureGeckoSession$3",
        "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
        "onCrash",
        "",
        "session",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "onKill",
        "onTitleChange",
        "title",
        "",
        "onCloseRequest",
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
.method public static synthetic $r8$lambda$XDX5PMmTJx5PN-1aLTxJiMIKo78(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->onCloseRequest$lambda$1(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    return-void
.end method

.method public static synthetic $r8$lambda$c9XrjBbNnmThWJVZngqF7wxmaPE(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->onTitleChange$lambda$0(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    .line 2397
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onCloseRequest$lambda$1(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 1

    .line 2422
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getTabs$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 2423
    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$closeTab(Lcom/gunes/tv/WebBrowserFragment;I)V

    :cond_0
    return-void
.end method

.method private static final onTitleChange$lambda$0(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 1

    .line 2415
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$renderTabs(Lcom/gunes/tv/WebBrowserFragment;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onCloseRequest(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 3

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2421
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, v1}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    invoke-virtual {p1, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onCrash(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 3

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2399
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\ud83d\udca5 [GeckoBrowser] \u0130\u00e7erik s\u00fcreci \u00e7\u00f6kt\u00fc (onCrash): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2400
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const-string v1, "onCrash"

    invoke-static {p1, v0, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$handleTabProcessTermination(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;)V

    return-void
.end method

.method public onKill(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 3

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2404
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u26a0\ufe0f [GeckoBrowser] \u0130\u00e7erik s\u00fcreci sistem taraf\u0131ndan kapat\u0131ld\u0131 (onKill): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2405
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const-string v1, "onKill"

    invoke-static {p1, v0, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$handleTabProcessTermination(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;)V

    return-void
.end method

.method public onTitleChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2409
    move-object p1, p2

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_3

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "about:blank"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 2410
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setTitle(Ljava/lang/String;)V

    .line 2411
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$isIncognitoMode$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->isAutoDispatchMode$app_release()Z

    move-result p1

    if-nez p1, :cond_2

    sget-object p1, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 2412
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getHistoryManager$p(Lcom/gunes/tv/WebBrowserFragment;)Lcom/gunes/tv/BrowserHistoryManager;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, "historyManager"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/gunes/tv/BrowserHistoryManager;->updateTitle(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2414
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$3$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_3
    :goto_0
    return-void
.end method
