.class public final Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "PlayerFragmentGesture.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentGestureKt;->setupBackPressCallback(Lcom/gunes/tv/PlayerFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentGesture.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentGesture.kt\ncom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,726:1\n1#2:727\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1",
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
.field final synthetic $playerFrag:Lcom/gunes/tv/PlayerFragment;

.field final synthetic $this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$playerFrag:Lcom/gunes/tv/PlayerFragment;

    const/4 p1, 0x1

    .line 590
    invoke-direct {p0, p1}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 4

    .line 592
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getVisionStudioOverlay$app_release()Lcom/gunes/tv/GunesVisionStudioOverlay;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->handleBackPress()Z

    move-result v0

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getAudioStudioOverlay$app_release()Lcom/gunes/tv/GunesAudioStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->handleBackPress()Z

    move-result v0

    if-ne v0, v1, :cond_1

    return-void

    .line 595
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->isNextEpisodeOverlayVisible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 596
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->cancelNextEpisodeCountdown(Lcom/gunes/tv/PlayerFragment;)V

    return-void

    .line 599
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->isStreamSourceBannerVisible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 600
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->dismissStreamSourceBannerFromUser(Lcom/gunes/tv/PlayerFragment;)V

    return-void

    .line 603
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isEpgOverlayOpen$app_release()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 604
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->toggleEpgOverlay(Lcom/gunes/tv/PlayerFragment;)V

    return-void

    .line 607
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 608
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->stopSpeedBoost(Lcom/gunes/tv/PlayerFragment;)V

    return-void

    .line 611
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getSmartSeekManager$app_release()Lcom/gunes/tv/SmartSeekManager;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/gunes/tv/SmartSeekManager;->isSeeking()Z

    move-result v0

    if-ne v0, v1, :cond_6

    .line 612
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getSmartSeekManager$app_release()Lcom/gunes/tv/SmartSeekManager;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/gunes/tv/SmartSeekManager;->onSeekKeyUp()Z

    return-void

    .line 615
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    if-nez v0, :cond_d

    .line 616
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isChannelListUserActive$app_release()Z

    move-result v0

    if-nez v0, :cond_d

    .line 617
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->isControllerFullyVisible()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    move-object v0, v2

    :cond_7
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_d

    .line 618
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->isControllerFullyVisible()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    move-object v0, v1

    :cond_8
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2

    .line 622
    :cond_9
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getVodStreamId$app_release()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getWebItemId$app_release()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    :cond_a
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->saveCurrentPlaybackState(Lcom/gunes/tv/PlayerFragment;)V

    .line 623
    :cond_b
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    if-lez v0, :cond_c

    .line 624
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    goto :goto_3

    .line 626
    :cond_c
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$playerFrag:Lcom/gunes/tv/PlayerFragment;

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    goto :goto_3

    .line 620
    :cond_d
    :goto_2
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;->$this_setupBackPressCallback:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->hideControls(Lcom/gunes/tv/PlayerFragment;)V

    :cond_e
    :goto_3
    return-void
.end method
