.class public final Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "WebBrowserFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->setupBackPressHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1",
        "Landroidx/activity/OnBackPressedCallback;",
        "handleOnBackPressed",
        "",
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
.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    const/4 p1, 0x1

    .line 2627
    invoke-direct {p0, p1}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 5

    .line 2629
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_2

    .line 2630
    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getDrawerLayout$app_release()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v1

    const v3, 0x800003

    invoke-virtual {v1, v3}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(I)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getDrawerLayout$app_release()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerVisible(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2631
    :cond_1
    invoke-static {v0}, Lcom/gunes/tv/MainActivityDrawerKt;->closeDrawer(Lcom/gunes/tv/MainActivity;)V

    return-void

    .line 2635
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->isHidden()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->isResumed()Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_5

    .line 2641
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v4, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v4, :cond_4

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_1

    :cond_4
    move-object v0, v2

    :goto_1
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getActiveMainFragment$app_release()Landroidx/fragment/app/Fragment;

    move-result-object v0

    goto :goto_2

    :cond_5
    move-object v0, v2

    :goto_2
    if-eqz v0, :cond_6

    .line 2642
    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    if-eq v0, v4, :cond_6

    .line 2643
    invoke-virtual {p0, v3}, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->setEnabled(Z)V

    .line 2644
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    .line 2645
    invoke-virtual {p0, v1}, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->setEnabled(Z)V

    return-void

    .line 2649
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->isAutoDispatchMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2650
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$showCancelAutoDispatchDialog(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void

    .line 2654
    :cond_7
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$isFullScreenWebMode$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2655
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0, v3}, Lcom/gunes/tv/WebBrowserFragment;->toggleFullScreenWebMode(Z)V

    return-void

    .line 2657
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->isMouseModeActive$app_release()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 2658
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/gunes/tv/WebBrowserFragment;->toggleMouseMode$app_release(Ljava/lang/Boolean;)V

    return-void

    .line 2659
    :cond_9
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutExtractingOverlay$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_a

    const-string v0, "layoutExtractingOverlay"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_a
    move-object v2, v0

    :goto_3
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$isPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_4

    .line 2662
    :cond_b
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 2663
    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getCanGoBack()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 2664
    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getSession()Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack()V

    return-void

    .line 2665
    :cond_c
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getTabs$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v1, :cond_d

    .line 2666
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getActiveTabIndex$p(Lcom/gunes/tv/WebBrowserFragment;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$closeTab(Lcom/gunes/tv/WebBrowserFragment;I)V

    return-void

    .line 2668
    :cond_d
    invoke-virtual {p0, v3}, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->setEnabled(Z)V

    .line 2669
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    .line 2670
    invoke-virtual {p0, v1}, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->setEnabled(Z)V

    return-void

    .line 2660
    :cond_e
    :goto_4
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$cancelExtraction(Lcom/gunes/tv/WebBrowserFragment;)V

    return-void

    .line 2636
    :cond_f
    :goto_5
    invoke-virtual {p0, v3}, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->setEnabled(Z)V

    .line 2637
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    .line 2638
    invoke-virtual {p0, v1}, Lcom/gunes/tv/WebBrowserFragment$setupBackPressHandler$callback$1;->setEnabled(Z)V

    return-void
.end method
