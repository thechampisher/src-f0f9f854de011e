.class public final Lcom/gunes/tv/PlayerFragmentGestureKt;
.super Ljava/lang/Object;
.source "PlayerFragmentGesture.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentGesture.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentGesture.kt\ncom/gunes/tv/PlayerFragmentGestureKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,726:1\n1#2:727\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\u001a\u000c\u0010\u0007\u001a\u00020\u0008*\u00020\tH\u0002\u001a\u000c\u0010\n\u001a\u00020\u000b*\u00020\tH\u0002\u001a,\u0010\u000c\u001a\u00020\u000b*\u00020\t2\u0006\u0010\r\u001a\u00020\u00012\u0006\u0010\u000e\u001a\u00020\u00012\u0006\u0010\u000f\u001a\u00020\u00012\u0006\u0010\u0010\u001a\u00020\u0001H\u0002\u001a\u000c\u0010\u0011\u001a\u00020\u0012*\u00020\tH\u0000\u001a\u001c\u0010\u0013\u001a\u00020\u000b*\u00020\t2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0000\u001a\u0014\u0010\u0018\u001a\u00020\u0012*\u00020\t2\u0006\u0010\u0019\u001a\u00020\u0008H\u0000\u001a\u000c\u0010\u001a\u001a\u00020\u0012*\u00020\tH\u0000\u001a\u000c\u0010\u001b\u001a\u00020\u0012*\u00020\tH\u0000\u001a\u0016\u0010\u001c\u001a\u00020\u0012*\u00020\t2\u0008\u0008\u0002\u0010\u001d\u001a\u00020\u0015H\u0000\u001a\u000c\u0010\u001e\u001a\u00020\u0012*\u00020\tH\u0000\u001a\u000c\u0010\u001f\u001a\u00020\u0012*\u00020\tH\u0000\u001a\u0016\u0010 \u001a\u00020\u0012*\u00020\t2\u0008\u0008\u0002\u0010\u001d\u001a\u00020\u0015H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "CHANNEL_SWIPE_EDGE_GUARD_DP",
        "",
        "CHANNEL_SWIPE_EDGE_GUARD_RATIO",
        "CHANNEL_SWIPE_MIN_DISTANCE_DP",
        "CHANNEL_SWIPE_MIN_DISTANCE_RATIO",
        "CHANNEL_SWIPE_VERTICAL_MARGIN_RATIO",
        "CHANNEL_SWIPE_HORIZONTAL_DOMINANCE_RATIO",
        "activeGestureView",
        "Landroid/view/View;",
        "Lcom/gunes/tv/PlayerFragment;",
        "canHandleHiddenControlsChannelSwipe",
        "",
        "handleHiddenControlsChannelSwipe",
        "startX",
        "startY",
        "endX",
        "endY",
        "setupGestureDetector",
        "",
        "handleSmartSeekKey",
        "keyCode",
        "",
        "event",
        "Landroid/view/KeyEvent;",
        "setupTvSpecificLogic",
        "view",
        "setupBackPressCallback",
        "setupSeekbarKeyInterceptor",
        "applyEffectiveScaleMode",
        "orientation",
        "toggleScreenOrientation",
        "changeScaleMode",
        "updateScaleButtonUI",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final CHANNEL_SWIPE_EDGE_GUARD_DP:F = 48.0f

.field private static final CHANNEL_SWIPE_EDGE_GUARD_RATIO:F = 0.08f

.field private static final CHANNEL_SWIPE_HORIZONTAL_DOMINANCE_RATIO:F = 1.05f

.field private static final CHANNEL_SWIPE_MIN_DISTANCE_DP:F = 32.0f

.field private static final CHANNEL_SWIPE_MIN_DISTANCE_RATIO:F = 0.07f

.field private static final CHANNEL_SWIPE_VERTICAL_MARGIN_RATIO:F = 0.06f


# direct methods
.method public static synthetic $r8$lambda$4W-wrwAdWKxc_T50snBqSQ4OZRE(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/PlayerFragmentGestureKt;->setupSeekbarKeyInterceptor$lambda$0(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$BaesdlHf7mBJJaYDxBlZxGbdU_k(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/PlayerFragmentGestureKt;->setupTvSpecificLogic$lambda$0(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$TcZI_AWAVfqKlEZKd-syIowI1s0(Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/PlayerFragment;FLandroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/PlayerFragmentGestureKt;->setupGestureDetector$lambda$0(Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/PlayerFragment;FLandroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Z_MFtDLGNYkn7ZBUSiZUplfesu0(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentGestureKt;->setupTvSpecificLogic$lambda$0$4(Lcom/gunes/tv/PlayerFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vbVSnfoHjh7X4bsnSlS7GvR3Gy0(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentGestureKt;->setupGestureDetector$lambda$0$1(Lcom/gunes/tv/PlayerFragment;)V

    return-void
.end method

.method public static final synthetic access$activeGestureView(Lcom/gunes/tv/PlayerFragment;)Landroid/view/View;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentGestureKt;->activeGestureView(Lcom/gunes/tv/PlayerFragment;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static final activeGestureView(Lcom/gunes/tv/PlayerFragment;)Landroid/view/View;
    .locals 1

    .line 28
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 29
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0

    .line 31
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method public static final applyEffectiveScaleMode(Lcom/gunes/tv/PlayerFragment;I)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 650
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 651
    :cond_0
    sget-object v1, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentScaleMode$app_release()I

    move-result v2

    invoke-virtual {v1, v0, v2, p1}, Lcom/gunes/tv/PlayerSettingsManager;->resolveResizeMode(Landroid/content/Context;II)I

    move-result v0

    .line 652
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerViewInitialized$app_release()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 653
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/media3/ui/PlayerView;->setResizeMode(I)V

    .line 655
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isAnimationPlayerViewInitialized$app_release()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 656
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/media3/ui/PlayerView;->setResizeMode(I)V

    .line 658
    :cond_2
    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentGestureKt;->updateScaleButtonUI(Lcom/gunes/tv/PlayerFragment;I)V

    return-void
.end method

.method public static synthetic applyEffectiveScaleMode$default(Lcom/gunes/tv/PlayerFragment;IILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 649
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    :cond_0
    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentGestureKt;->applyEffectiveScaleMode(Lcom/gunes/tv/PlayerFragment;I)V

    return-void
.end method

.method private static final canHandleHiddenControlsChannelSwipe(Lcom/gunes/tv/PlayerFragment;)Z
    .locals 3

    .line 36
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 37
    :cond_0
    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 38
    sget-object v2, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/PlayerSettingsManager;->isGesturesEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 39
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isScreenLocked$app_release()Z

    move-result v0

    if-nez v0, :cond_4

    .line 40
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v2, "live"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 41
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    if-nez v0, :cond_4

    .line 42
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isInPictureInPictureModeCompat$app_release()Z

    move-result v0

    if-nez v0, :cond_4

    .line 43
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isEpgOverlayOpen$app_release()Z

    move-result v0

    if-nez v0, :cond_4

    .line 44
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getVisionStudioOverlay$app_release()Lcom/gunes/tv/GunesVisionStudioOverlay;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->isStudioOpen()Z

    move-result v0

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 45
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getAudioStudioOverlay$app_release()Lcom/gunes/tv/GunesAudioStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->isStudioOpen()Z

    move-result v0

    if-ne v0, v2, :cond_2

    goto :goto_0

    .line 46
    :cond_2
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipeEnabled()Z

    move-result v0

    if-nez v0, :cond_4

    .line 47
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->isNextEpisodeOverlayVisible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 48
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getMainActivity$app_release()Lcom/gunes/tv/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {v0}, Lcom/gunes/tv/MainActivityDrawerKt;->isDrawerOpen(Lcom/gunes/tv/MainActivity;)Z

    move-result v0

    if-ne v0, v2, :cond_3

    goto :goto_0

    .line 49
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 50
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    :goto_0
    return v1
.end method

.method public static final changeScaleMode(Lcom/gunes/tv/PlayerFragment;)V
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 676
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentScaleMode$app_release()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, -0x1

    if-eq v0, v4, :cond_2

    if-eqz v0, :cond_1

    if-eq v0, v3, :cond_0

    move v0, v4

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v3

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setCurrentScaleMode$app_release(I)V

    .line 682
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_3

    return-void

    .line 683
    :cond_3
    sget-object v5, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentScaleMode$app_release()I

    move-result v6

    invoke-virtual {v5, v0, v6}, Lcom/gunes/tv/PlayerSettingsManager;->setResizeMode(Landroid/content/Context;I)V

    const/4 v5, 0x0

    const/4 v6, 0x1

    .line 684
    invoke-static {p0, v2, v6, v5}, Lcom/gunes/tv/PlayerFragmentGestureKt;->applyEffectiveScaleMode$default(Lcom/gunes/tv/PlayerFragment;IILjava/lang/Object;)V

    .line 686
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentScaleMode$app_release()I

    move-result v5

    if-eq v5, v4, :cond_6

    if-eq v5, v3, :cond_5

    if-eq v5, v1, :cond_4

    .line 698
    sget v1, Lcom/gunes/tv/R$string;->player_scale_toast_fit:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 697
    :cond_4
    sget v1, Lcom/gunes/tv/R$string;->player_scale_toast_zoom:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 696
    :cond_5
    sget v1, Lcom/gunes/tv/R$string;->player_scale_toast_fill:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 688
    :cond_6
    sget-object v1, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 689
    sget v1, Lcom/gunes/tv/R$string;->player_scale_toast_auto_tv:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 690
    :cond_7
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-ne v1, v6, :cond_8

    .line 691
    sget v1, Lcom/gunes/tv/R$string;->player_scale_toast_auto_portrait:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 693
    :cond_8
    sget v1, Lcom/gunes/tv/R$string;->player_scale_toast_auto_landscape:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 686
    :goto_1
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 700
    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {v0, p0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final handleHiddenControlsChannelSwipe(Lcom/gunes/tv/PlayerFragment;FFFF)Z
    .locals 8

    .line 59
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentGestureKt;->canHandleHiddenControlsChannelSwipe(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 61
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentGestureKt;->activeGestureView(Lcom/gunes/tv/PlayerFragment;)Landroid/view/View;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 63
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v3, 0x0

    cmpg-float v4, v2, v3

    if-lez v4, :cond_7

    cmpg-float v4, v0, v3

    if-gtz v4, :cond_1

    goto :goto_1

    .line 66
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x42400000    # 48.0f

    mul-float/2addr v5, v4

    const v6, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v2

    .line 67
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const v6, 0x3d75c28f    # 0.06f

    mul-float/2addr v6, v0

    cmpg-float v7, p1, v5

    if-ltz v7, :cond_7

    sub-float v5, v2, v5

    cmpl-float v5, p1, v5

    if-lez v5, :cond_2

    goto :goto_1

    :cond_2
    cmpg-float v5, p2, v6

    if-ltz v5, :cond_7

    sub-float/2addr v0, v6

    cmpl-float v0, p2, v0

    if-lez v0, :cond_3

    goto :goto_1

    :cond_3
    sub-float/2addr p3, p1

    sub-float/2addr p4, p2

    .line 74
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 75
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 p4, 0x42000000    # 32.0f

    mul-float/2addr v4, p4

    const p4, 0x3d8f5c29    # 0.07f

    mul-float/2addr v2, p4

    .line 76
    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result p4

    cmpg-float p4, p1, p4

    if-gez p4, :cond_4

    return v1

    :cond_4
    const p4, 0x3f866666    # 1.05f

    mul-float/2addr p2, p4

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_5

    return v1

    :cond_5
    cmpl-float p1, p3, v3

    const/4 p2, 0x1

    if-lez p1, :cond_6

    .line 81
    invoke-static {p0, p2, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->playPreviousChannel(Lcom/gunes/tv/PlayerFragment;ZZ)V

    goto :goto_0

    .line 83
    :cond_6
    invoke-static {p0, p2, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->playNextChannel(Lcom/gunes/tv/PlayerFragment;ZZ)V

    :goto_0
    return p2

    :cond_7
    :goto_1
    return v1
.end method

.method public static final handleSmartSeekKey(Lcom/gunes/tv/PlayerFragment;ILandroid/view/KeyEvent;)Z
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "event"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 321
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 322
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->stopSpeedBoost(Lcom/gunes/tv/PlayerFragment;)V

    :cond_0
    const/16 v0, 0x15

    const/16 v1, 0x16

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p1, v0, :cond_5

    if-eq p1, v1, :cond_5

    const/16 v0, 0x59

    const/16 v1, 0x5a

    if-eq p1, v0, :cond_1

    if-eq p1, v1, :cond_1

    goto :goto_2

    :cond_1
    if-ne p1, v1, :cond_2

    move p1, v3

    goto :goto_0

    :cond_2
    move p1, v2

    .line 334
    :goto_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-eqz p2, :cond_4

    if-eq p2, v3, :cond_3

    goto :goto_2

    .line 336
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getSmartSeekManager$app_release()Lcom/gunes/tv/SmartSeekManager;

    move-result-object p0

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Lcom/gunes/tv/SmartSeekManager;->onSeekKeyUp()Z

    move-result p0

    if-ne p0, v3, :cond_9

    return v3

    .line 335
    :cond_4
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getSmartSeekManager$app_release()Lcom/gunes/tv/SmartSeekManager;

    move-result-object p0

    if-eqz p0, :cond_9

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SmartSeekManager;->onSeekKeyDown(Z)Z

    move-result p0

    if-ne p0, v3, :cond_9

    return v3

    :cond_5
    if-ne p1, v1, :cond_6

    move p1, v3

    goto :goto_1

    :cond_6
    move p1, v2

    .line 327
    :goto_1
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-eqz p2, :cond_8

    if-eq p2, v3, :cond_7

    goto :goto_2

    .line 329
    :cond_7
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getSmartSeekManager$app_release()Lcom/gunes/tv/SmartSeekManager;

    move-result-object p0

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Lcom/gunes/tv/SmartSeekManager;->onSeekKeyUp()Z

    move-result p0

    if-ne p0, v3, :cond_9

    return v3

    .line 328
    :cond_8
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getSmartSeekManager$app_release()Lcom/gunes/tv/SmartSeekManager;

    move-result-object p0

    if-eqz p0, :cond_9

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SmartSeekManager;->onSeekKeyDown(Z)Z

    move-result p0

    if-ne p0, v3, :cond_9

    return v3

    :cond_9
    :goto_2
    return v2
.end method

.method public static final setupBackPressCallback(Lcom/gunes/tv/PlayerFragment;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 588
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTvBackCallback$app_release()Landroidx/activity/OnBackPressedCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 590
    :cond_0
    new-instance v0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;

    invoke-direct {v0, p0, p0}, Lcom/gunes/tv/PlayerFragmentGestureKt$setupBackPressCallback$1;-><init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/PlayerFragment;)V

    check-cast v0, Landroidx/activity/OnBackPressedCallback;

    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setTvBackCallback$app_release(Landroidx/activity/OnBackPressedCallback;)V

    .line 631
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTvBackCallback$app_release()Landroidx/activity/OnBackPressedCallback;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, v1, p0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    return-void
.end method

.method public static final setupGestureDetector(Lcom/gunes/tv/PlayerFragment;)V
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v7, v0

    .line 93
    new-instance v3, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 94
    new-instance v4, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 95
    new-instance v2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    const/4 v0, -0x1

    iput v0, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 96
    new-instance v5, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 97
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    new-instance v6, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;

    invoke-direct {v6, p0, p0}, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;-><init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/PlayerFragment;)V

    check-cast v6, Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v0, v1, v6}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setGestureDetector$app_release(Landroid/view/GestureDetector;)V

    .line 206
    new-instance v1, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;

    move-object v6, p0

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/PlayerFragment;F)V

    .line 314
    invoke-virtual {v6}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroidx/media3/ui/PlayerView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 315
    invoke-virtual {v6}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroidx/media3/ui/PlayerView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static final setupGestureDetector$lambda$0(Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/PlayerFragment;FLandroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p7

    .line 207
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v6, :cond_1

    const/4 v9, 0x5

    if-eq v6, v9, :cond_0

    goto :goto_0

    .line 232
    :cond_0
    iput-boolean v8, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    goto :goto_0

    .line 209
    :cond_1
    invoke-virtual {v5, v7}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v6

    iput v6, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 210
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    iput v6, v1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 211
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    iput v6, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 212
    iput-boolean v7, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 214
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getTouchSpeedBoostHoldRunnable$app_release()Ljava/lang/Runnable;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 215
    :cond_2
    invoke-virtual {v4, v7}, Lcom/gunes/tv/PlayerFragment;->setTouchSpeedBoostHolding$app_release(Z)V

    .line 217
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isScreenLocked$app_release()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-static {v4}, Lcom/gunes/tv/PlayerFragmentUIKt;->isSpeedBoostEligible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 218
    new-instance v6, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda4;

    invoke-direct {v6, v4}, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/PlayerFragment;)V

    .line 227
    invoke-virtual {v4, v6}, Lcom/gunes/tv/PlayerFragment;->setTouchSpeedBoostHoldRunnable$app_release(Ljava/lang/Runnable;)V

    .line 228
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v9

    const-wide/16 v10, 0x168

    invoke-virtual {v9, v6, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 236
    :cond_3
    :goto_0
    iget-boolean v6, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    const/4 v9, 0x0

    const/4 v10, 0x3

    const/4 v11, -0x1

    const/16 v12, 0x8

    if-eqz v6, :cond_8

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isTouchSpeedBoostHolding$app_release()Z

    move-result v6

    if-nez v6, :cond_8

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v6

    if-nez v6, :cond_8

    .line 237
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getTouchSpeedBoostHoldRunnable$app_release()Ljava/lang/Runnable;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 238
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 239
    invoke-virtual {v4, v9}, Lcom/gunes/tv/PlayerFragment;->setTouchSpeedBoostHoldRunnable$app_release(Ljava/lang/Runnable;)V

    .line 241
    :cond_4
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eq v1, v8, :cond_5

    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-ne v1, v10, :cond_7

    .line 242
    :cond_5
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getGestureFeedbackContainer$app_release()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1, v12}, Landroid/view/View;->setVisibility(I)V

    .line 243
    :cond_6
    iput v11, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 244
    iput-boolean v7, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    :cond_7
    return v8

    .line 249
    :cond_8
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    const/4 v13, 0x2

    if-ne v6, v13, :cond_b

    .line 250
    iget v6, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v5, v6}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v6

    if-ltz v6, :cond_9

    .line 251
    invoke-virtual {v5, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v14

    goto :goto_1

    :cond_9
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getX()F

    move-result v14

    :goto_1
    if-ltz v6, :cond_a

    .line 252
    invoke-virtual {v5, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    goto :goto_2

    :cond_a
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    .line 253
    :goto_2
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v15

    iget v15, v15, Landroid/util/DisplayMetrics;->density:F

    const v16, 0x40333333    # 2.8f

    mul-float v13, p5, v16

    const/high16 v16, 0x42000000    # 32.0f

    mul-float v15, v15, v16

    .line 254
    invoke-static {v13, v15}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 255
    iget v15, v1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v14, v15

    float-to-double v14, v14

    iget v11, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v6, v11

    move/from16 v17, v13

    float-to-double v12, v6

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    double-to-float v6, v12

    .line 257
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isTouchSpeedBoostHolding$app_release()Z

    move-result v12

    if-nez v12, :cond_b

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v12

    if-nez v12, :cond_b

    cmpl-float v6, v6, v17

    if-lez v6, :cond_b

    .line 259
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getTouchSpeedBoostHoldRunnable$app_release()Ljava/lang/Runnable;

    move-result-object v6

    if-eqz v6, :cond_b

    .line 260
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v12

    invoke-virtual {v12, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 261
    invoke-virtual {v4, v9}, Lcom/gunes/tv/PlayerFragment;->setTouchSpeedBoostHoldRunnable$app_release(Ljava/lang/Runnable;)V

    .line 267
    :cond_b
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    if-eq v6, v8, :cond_c

    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    if-ne v6, v10, :cond_11

    .line 268
    :cond_c
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getTouchSpeedBoostHoldRunnable$app_release()Ljava/lang/Runnable;

    move-result-object v6

    if-eqz v6, :cond_d

    .line 269
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v12

    invoke-virtual {v12, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 270
    invoke-virtual {v4, v9}, Lcom/gunes/tv/PlayerFragment;->setTouchSpeedBoostHoldRunnable$app_release(Ljava/lang/Runnable;)V

    .line 272
    :cond_d
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isTouchSpeedBoostHolding$app_release()Z

    move-result v6

    if-nez v6, :cond_e

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v6

    if-eqz v6, :cond_11

    .line 273
    :cond_e
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isTouchSpeedBoostHolding$app_release()Z

    move-result v6

    .line 274
    invoke-virtual {v4, v7}, Lcom/gunes/tv/PlayerFragment;->setTouchSpeedBoostHolding$app_release(Z)V

    .line 275
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostToggled$app_release()Z

    move-result v9

    if-nez v9, :cond_f

    .line 276
    invoke-static {v4}, Lcom/gunes/tv/PlayerFragmentUIKt;->stopSpeedBoost(Lcom/gunes/tv/PlayerFragment;)V

    .line 278
    :cond_f
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getGestureFeedbackContainer$app_release()Landroid/view/View;

    move-result-object v9

    if-eqz v9, :cond_10

    const/16 v11, 0x8

    invoke-virtual {v9, v11}, Landroid/view/View;->setVisibility(I)V

    :cond_10
    const/4 v9, -0x1

    .line 279
    iput v9, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 280
    iput-boolean v7, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v6, :cond_11

    return v8

    .line 287
    :cond_11
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isTouchSpeedBoostHolding$app_release()Z

    move-result v6

    if-nez v6, :cond_1c

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v6

    if-eqz v6, :cond_12

    goto/16 :goto_5

    .line 291
    :cond_12
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getGestureDetector$app_release()Landroid/view/GestureDetector;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 293
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    const/4 v9, 0x2

    if-eq v6, v9, :cond_13

    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    if-ne v6, v8, :cond_19

    .line 294
    :cond_13
    iget v6, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v5, v6}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v6

    if-ltz v6, :cond_14

    .line 295
    invoke-virtual {v5, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v9

    goto :goto_3

    :cond_14
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getX()F

    move-result v9

    :goto_3
    if-ltz v6, :cond_15

    .line 296
    invoke-virtual {v5, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    goto :goto_4

    :cond_15
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    .line 298
    :goto_4
    iget v12, v1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float v12, v9, v12

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpl-float v12, v12, p5

    if-gtz v12, :cond_16

    iget v12, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float v12, v6, v12

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpl-float v12, v12, p5

    if-lez v12, :cond_19

    .line 299
    :cond_16
    iget v1, v1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    iget v2, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    invoke-static {v4, v1, v2, v9, v6}, Lcom/gunes/tv/PlayerFragmentGestureKt;->handleHiddenControlsChannelSwipe(Lcom/gunes/tv/PlayerFragment;FFFF)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 300
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getGestureFeedbackContainer$app_release()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_17

    const/16 v11, 0x8

    invoke-virtual {v1, v11}, Landroid/view/View;->setVisibility(I)V

    :cond_17
    const/4 v9, -0x1

    .line 301
    iput v9, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 302
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v0, v8, :cond_18

    move v7, v8

    :cond_18
    iput-boolean v7, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return v8

    .line 307
    :cond_19
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eq v1, v8, :cond_1a

    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-ne v1, v10, :cond_1c

    .line 308
    :cond_1a
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getGestureFeedbackContainer$app_release()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1b

    const/16 v11, 0x8

    invoke-virtual {v1, v11}, Landroid/view/View;->setVisibility(I)V

    :cond_1b
    const/4 v9, -0x1

    .line 309
    iput v9, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 310
    iput-boolean v7, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    :cond_1c
    :goto_5
    return v8
.end method

.method private static final setupGestureDetector$lambda$0$1(Lcom/gunes/tv/PlayerFragment;)V
    .locals 1

    .line 219
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isScreenLocked$app_release()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->isSpeedBoostEligible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    .line 220
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setTouchSpeedBoostHolding$app_release(Z)V

    .line 221
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isChannelListUserActive$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 222
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->hideControls(Lcom/gunes/tv/PlayerFragment;)V

    :cond_1
    const/4 v0, 0x0

    .line 224
    invoke-static {p0, v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->startSpeedBoost(Lcom/gunes/tv/PlayerFragment;Z)V

    :cond_2
    return-void
.end method

.method public static final setupSeekbarKeyInterceptor(Lcom/gunes/tv/PlayerFragment;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 635
    new-instance v0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/PlayerFragment;)V

    .line 641
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v1

    sget v2, Landroidx/media3/ui/R$id;->exo_progress:I

    invoke-virtual {v1, v2}, Landroidx/media3/ui/PlayerView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 642
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 643
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p0

    sget v1, Landroidx/media3/ui/R$id;->exo_progress:I

    invoke-virtual {p0, v1}, Landroidx/media3/ui/PlayerView;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 644
    invoke-virtual {p0, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_1
    return-void
.end method

.method private static final setupSeekbarKeyInterceptor$lambda$0(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/16 p1, 0x15

    if-eq p2, p1, :cond_0

    const/16 p1, 0x16

    if-eq p2, p1, :cond_0

    goto :goto_0

    .line 637
    :cond_0
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0, p2, p3}, Lcom/gunes/tv/PlayerFragmentGestureKt;->handleSmartSeekKey(Lcom/gunes/tv/PlayerFragment;ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static final setupTvSpecificLogic(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 346
    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 347
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 349
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentGestureKt;->setupSeekbarKeyInterceptor(Lcom/gunes/tv/PlayerFragment;)V

    .line 351
    new-instance v0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/PlayerFragment;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 584
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentGestureKt;->setupBackPressCallback(Lcom/gunes/tv/PlayerFragment;)V

    return-void
.end method

.method private static final setupTvSpecificLogic$lambda$0(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 19

    move-object/from16 v1, p0

    move/from16 v2, p2

    move-object/from16 v3, p3

    .line 352
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1, v3}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->handleRemoteKeyEvent(Lcom/gunes/tv/PlayerFragment;Landroid/view/KeyEvent;)Z

    move-result v0

    const/4 v4, 0x1

    if-eqz v0, :cond_0

    return v4

    .line 355
    :cond_0
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/16 v5, 0x6f

    const/4 v6, 0x4

    if-nez v0, :cond_3

    if-eq v2, v6, :cond_1

    if-ne v2, v5, :cond_3

    .line 357
    :cond_1
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getVisionStudioOverlay$app_release()Lcom/gunes/tv/GunesVisionStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->handleBackPress()Z

    move-result v0

    if-ne v0, v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getAudioStudioOverlay$app_release()Lcom/gunes/tv/GunesAudioStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->handleBackPress()Z

    move-result v0

    if-ne v0, v4, :cond_3

    :goto_0
    return v4

    .line 361
    :cond_3
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->isAnyStudioDrawerOpen(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    const/16 v7, 0x42

    const/4 v8, 0x0

    if-eqz v0, :cond_b

    .line 362
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_a

    if-eq v2, v7, :cond_4

    const/16 v0, 0xa0

    if-eq v2, v0, :cond_4

    packed-switch v2, :pswitch_data_0

    goto :goto_2

    .line 371
    :cond_4
    :pswitch_0
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getVisionStudioOverlay$app_release()Lcom/gunes/tv/GunesVisionStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->isStudioOpen()Z

    move-result v0

    if-ne v0, v4, :cond_7

    .line 372
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getVisionStudioOverlay$app_release()Lcom/gunes/tv/GunesVisionStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->hasFocusInsideDrawer()Z

    move-result v0

    if-ne v0, v4, :cond_5

    goto :goto_1

    .line 374
    :cond_5
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getVisionStudioOverlay$app_release()Lcom/gunes/tv/GunesVisionStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->ensureFocusInsideDrawer()Z

    :cond_6
    return v4

    .line 377
    :cond_7
    :goto_1
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getAudioStudioOverlay$app_release()Lcom/gunes/tv/GunesAudioStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->isStudioOpen()Z

    move-result v0

    if-ne v0, v4, :cond_a

    .line 378
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getAudioStudioOverlay$app_release()Lcom/gunes/tv/GunesAudioStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->hasFocusInsideDrawer()Z

    move-result v0

    if-ne v0, v4, :cond_8

    goto :goto_2

    .line 380
    :cond_8
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getAudioStudioOverlay$app_release()Lcom/gunes/tv/GunesAudioStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->ensureFocusInsideDrawer()Z

    :cond_9
    return v4

    :cond_a
    :goto_2
    return v8

    .line 388
    :cond_b
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    if-nez v0, :cond_d

    .line 389
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getVisionStudioOverlay$app_release()Lcom/gunes/tv/GunesVisionStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->isStudioOpen()Z

    move-result v0

    if-ne v0, v4, :cond_c

    goto :goto_3

    .line 390
    :cond_c
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getVisionStudioOverlay$app_release()Lcom/gunes/tv/GunesVisionStudioOverlay;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v0, v2, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->handleTvKeyWhenDrawerClosed(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-ne v0, v4, :cond_d

    return v4

    .line 394
    :cond_d
    :goto_3
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->isNextEpisodeOverlayVisible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 395
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_f

    if-eq v2, v6, :cond_e

    if-ne v2, v5, :cond_f

    .line 398
    :cond_e
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->cancelNextEpisodeCountdown(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    .line 401
    :cond_f
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->isStreamSourceBannerVisible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 402
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_11

    if-eq v2, v6, :cond_10

    if-ne v2, v5, :cond_11

    .line 405
    :cond_10
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->dismissStreamSourceBannerFromUser(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    .line 409
    :cond_11
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v9, 0x0

    if-nez v0, :cond_15

    if-eq v2, v6, :cond_12

    if-ne v2, v5, :cond_15

    .line 412
    :cond_12
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isTvOkKeyHolding$app_release()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getTvOkKeyHoldRunnable$app_release()Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 413
    :cond_13
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getTvOkKeyHoldRunnable$app_release()Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 414
    :cond_14
    invoke-virtual {v1, v9}, Lcom/gunes/tv/PlayerFragment;->setTvOkKeyHoldRunnable$app_release(Ljava/lang/Runnable;)V

    .line 415
    invoke-virtual {v1, v8}, Lcom/gunes/tv/PlayerFragment;->setTvOkKeyHolding$app_release(Z)V

    .line 416
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->stopSpeedBoost(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    .line 421
    :cond_15
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const-string v10, "live"

    if-nez v0, :cond_16

    const/16 v0, 0xac

    if-ne v2, v0, :cond_16

    .line 423
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 424
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result v0

    if-nez v0, :cond_16

    .line 426
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->toggleEpgOverlay(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    .line 430
    :cond_16
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isEpgOverlayOpen$app_release()Z

    move-result v0

    const/16 v11, 0x13

    const/16 v12, 0x16

    const/16 v13, 0x15

    const/16 v14, 0x14

    const/4 v15, 0x3

    if-eqz v0, :cond_1f

    .line 431
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getInPlayerChannelRecyclerView$app_release()Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->hasFocus()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    sget-object v16, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_4
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_17

    move-object/from16 v0, v16

    :cond_17
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 433
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1b

    if-eq v2, v6, :cond_1a

    if-eq v2, v5, :cond_1a

    packed-switch v2, :pswitch_data_1

    goto :goto_6

    .line 453
    :pswitch_1
    invoke-static {v1, v8, v8, v15, v9}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->playNextChannel$default(Lcom/gunes/tv/PlayerFragment;ZZILjava/lang/Object;)V

    return v4

    .line 449
    :pswitch_2
    invoke-static {v1, v8, v8, v15, v9}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->playPreviousChannel$default(Lcom/gunes/tv/PlayerFragment;ZZILjava/lang/Object;)V

    return v4

    .line 440
    :pswitch_3
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getEpgTimelineContainer$app_release()Landroid/widget/ScrollView;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 441
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_19

    .line 442
    invoke-virtual {v0}, Landroid/widget/ScrollView;->requestFocus()Z

    .line 443
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    const/16 v3, 0x48

    invoke-static {v1, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    if-ne v2, v14, :cond_18

    goto :goto_5

    :cond_18
    neg-int v1, v1

    .line 444
    :goto_5
    invoke-virtual {v0, v8, v1}, Landroid/widget/ScrollView;->scrollBy(II)V

    :cond_19
    return v4

    .line 436
    :cond_1a
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->toggleEpgOverlay(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    .line 458
    :cond_1b
    :goto_6
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v4, :cond_1f

    if-eq v2, v14, :cond_1c

    if-eq v2, v11, :cond_1c

    if-eq v2, v13, :cond_1c

    if-eq v2, v12, :cond_1c

    if-eq v2, v6, :cond_1c

    if-ne v2, v5, :cond_1f

    :cond_1c
    return v4

    .line 468
    :cond_1d
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1f

    if-eq v2, v6, :cond_1e

    if-ne v2, v5, :cond_1f

    .line 471
    :cond_1e
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->toggleEpgOverlay(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    .line 476
    :cond_1f
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    const/16 v5, 0x5a

    const/16 v6, 0x59

    if-nez v0, :cond_24

    .line 478
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 479
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isChannelListUserActive$app_release()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 480
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getInPlayerChannelRecyclerView$app_release()Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->hasFocus()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    sget-object v17, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_7
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_20

    move-object/from16 v0, v17

    :cond_20
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 483
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_21

    .line 484
    invoke-static {v2}, Lcom/gunes/tv/PlayerFragmentUIKt;->isPlayerChannelListInteractionKey(I)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 486
    invoke-static {v1, v8, v4, v9}, Lcom/gunes/tv/PlayerFragmentUIKt;->keepChannelListVisibleAfterInteraction$default(Lcom/gunes/tv/PlayerFragment;ZILjava/lang/Object;)V

    :cond_21
    return v8

    :cond_22
    if-eq v2, v13, :cond_23

    if-eq v2, v12, :cond_23

    if-eq v2, v6, :cond_23

    if-eq v2, v5, :cond_23

    goto :goto_8

    .line 492
    :cond_23
    invoke-static {v1, v2, v3}, Lcom/gunes/tv/PlayerFragmentGestureKt;->handleSmartSeekKey(Lcom/gunes/tv/PlayerFragment;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_24

    return v4

    .line 496
    :cond_24
    :goto_8
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/16 v12, 0x17

    if-nez v0, :cond_32

    .line 497
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    if-nez v0, :cond_2e

    if-eq v2, v11, :cond_2c

    if-eq v2, v14, :cond_29

    if-eq v2, v12, :cond_25

    if-eq v2, v7, :cond_25

    goto/16 :goto_a

    .line 500
    :cond_25
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->isSpeedBoostEligible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 501
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_27

    .line 502
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getTvOkKeyHoldRunnable$app_release()Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_26

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 503
    :cond_26
    invoke-virtual {v1, v8}, Lcom/gunes/tv/PlayerFragment;->setTvOkKeyHolding$app_release(Z)V

    .line 504
    new-instance v0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda1;

    invoke-direct {v0, v1}, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/PlayerFragment;)V

    .line 510
    invoke-virtual {v1, v0}, Lcom/gunes/tv/PlayerFragment;->setTvOkKeyHoldRunnable$app_release(Ljava/lang/Runnable;)V

    .line 511
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v1

    const-wide/16 v2, 0x17c

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_27
    return v4

    .line 515
    :cond_28
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->showControls(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    .line 529
    :cond_29
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 530
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 531
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->stopSpeedBoost(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    .line 534
    :cond_2a
    invoke-static {v1, v8, v8, v15, v9}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->playPreviousChannel$default(Lcom/gunes/tv/PlayerFragment;ZZILjava/lang/Object;)V

    return v4

    .line 536
    :cond_2b
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostToggled$app_release()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 537
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->stopSpeedBoost(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    .line 520
    :cond_2c
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 521
    invoke-static {v1, v8, v8, v15, v9}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->playNextChannel$default(Lcom/gunes/tv/PlayerFragment;ZZILjava/lang/Object;)V

    return v4

    .line 523
    :cond_2d
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result v0

    if-nez v0, :cond_32

    .line 524
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->toggleSpeedBoost(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    :cond_2e
    const/4 v10, 0x4

    if-eq v2, v10, :cond_2f

    const/16 v7, 0x6f

    if-eq v2, v7, :cond_2f

    .line 544
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->resetControllerTimeout(Lcom/gunes/tv/PlayerFragment;)V

    :cond_2f
    if-eq v2, v6, :cond_30

    if-eq v2, v5, :cond_30

    goto :goto_9

    .line 547
    :cond_30
    invoke-static {v1, v2, v3}, Lcom/gunes/tv/PlayerFragmentGestureKt;->handleSmartSeekKey(Lcom/gunes/tv/PlayerFragment;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_31

    return v4

    :cond_31
    :goto_9
    return v8

    .line 552
    :cond_32
    :goto_a
    invoke-virtual {v3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v4, :cond_3a

    if-eq v2, v12, :cond_33

    if-eq v2, v7, :cond_33

    goto :goto_d

    .line 554
    :cond_33
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isTvOkKeyHolding$app_release()Z

    move-result v0

    .line 555
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getTvOkKeyHoldRunnable$app_release()Ljava/lang/Runnable;

    move-result-object v7

    if-eqz v7, :cond_34

    move v7, v4

    goto :goto_b

    :cond_34
    move v7, v8

    .line 556
    :goto_b
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getTvOkKeyHoldRunnable$app_release()Ljava/lang/Runnable;

    move-result-object v10

    if-eqz v10, :cond_35

    .line 557
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 558
    invoke-virtual {v1, v9}, Lcom/gunes/tv/PlayerFragment;->setTvOkKeyHoldRunnable$app_release(Ljava/lang/Runnable;)V

    .line 560
    :cond_35
    invoke-virtual {v1, v8}, Lcom/gunes/tv/PlayerFragment;->setTvOkKeyHolding$app_release(Z)V

    if-eqz v0, :cond_36

    .line 563
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->stopSpeedBoost(Lcom/gunes/tv/PlayerFragment;)V

    return v4

    :cond_36
    if-eqz v7, :cond_38

    .line 567
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    if-nez v0, :cond_38

    .line 568
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostToggled$app_release()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 569
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->stopSpeedBoost(Lcom/gunes/tv/PlayerFragment;)V

    goto :goto_c

    .line 571
    :cond_37
    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->showControls(Lcom/gunes/tv/PlayerFragment;)V

    :goto_c
    return v4

    .line 577
    :cond_38
    :goto_d
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    if-eqz v0, :cond_3a

    if-eq v2, v6, :cond_39

    if-ne v2, v5, :cond_3a

    .line 578
    :cond_39
    invoke-static {v1, v2, v3}, Lcom/gunes/tv/PlayerFragmentGestureKt;->handleSmartSeekKey(Lcom/gunes/tv/PlayerFragment;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_3a

    return v4

    :cond_3a
    return v8

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static final setupTvSpecificLogic$lambda$0$4(Lcom/gunes/tv/PlayerFragment;)V
    .locals 1

    .line 505
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->isSpeedBoostEligible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 506
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setTvOkKeyHolding$app_release(Z)V

    const/4 v0, 0x0

    .line 507
    invoke-static {p0, v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->startSpeedBoost(Lcom/gunes/tv/PlayerFragment;Z)V

    :cond_0
    return-void
.end method

.method public static final toggleScreenOrientation(Lcom/gunes/tv/PlayerFragment;)V
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 662
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 663
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    xor-int/lit8 v4, v1, 0x1

    .line 668
    invoke-virtual {v0, v4}, Landroidx/fragment/app/FragmentActivity;->setRequestedOrientation(I)V

    if-eqz v1, :cond_2

    const/4 v3, 0x2

    .line 670
    :cond_2
    invoke-static {p0, v3}, Lcom/gunes/tv/PlayerFragmentGestureKt;->applyEffectiveScaleMode(Lcom/gunes/tv/PlayerFragment;I)V

    if-eqz v1, :cond_3

    .line 671
    const-string p0, "Tam Ekran (Yatay)"

    goto :goto_1

    :cond_3
    const-string p0, "Orijinal (Dikey)"

    .line 672
    :goto_1
    check-cast v0, Landroid/content/Context;

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {v0, p0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static final updateScaleButtonUI(Lcom/gunes/tv/PlayerFragment;I)V
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 704
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 705
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentScaleMode$app_release()I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x3

    if-eq v1, v2, :cond_2

    if-eq v1, v3, :cond_1

    const/4 p1, 0x4

    if-eq v1, p1, :cond_0

    .line 720
    new-instance p1, Lkotlin/Pair;

    sget v0, Lcom/gunes/tv/R$drawable;->ic_scale_fit:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "\ud83d\udcd0 Orijinal"

    invoke-direct {p1, v0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 719
    :cond_0
    new-instance p1, Lkotlin/Pair;

    sget v0, Lcom/gunes/tv/R$drawable;->ic_scale_zoom:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "\ud83d\udd0d Yak\u0131nla\u015ft\u0131r"

    invoke-direct {p1, v0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 718
    :cond_1
    new-instance p1, Lkotlin/Pair;

    sget v0, Lcom/gunes/tv/R$drawable;->ic_scale_zoom:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "\u26f6 Tam Ekran"

    invoke-direct {p1, v0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    :cond_2
    if-eqz v0, :cond_3

    .line 708
    sget-object v1, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentScaleMode$app_release()I

    move-result v2

    invoke-virtual {v1, v0, v2, p1}, Lcom/gunes/tv/PlayerSettingsManager;->resolveResizeMode(Landroid/content/Context;II)I

    move-result p1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    if-ne p1, v3, :cond_4

    .line 712
    const-string v0, "Tam"

    goto :goto_1

    :cond_4
    const-string v0, "Orijinal"

    .line 713
    :goto_1
    new-instance v1, Lkotlin/Pair;

    if-ne p1, v3, :cond_5

    .line 714
    sget p1, Lcom/gunes/tv/R$drawable;->ic_scale_zoom:I

    goto :goto_2

    :cond_5
    sget p1, Lcom/gunes/tv/R$drawable;->ic_scale_fit:I

    :goto_2
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 715
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u26a1 Otomatik ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 713
    invoke-direct {v1, p1, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object p1, v1

    .line 705
    :goto_3
    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 722
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getIvScaleIcon$app_release()Landroid/widget/ImageView;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 723
    :cond_6
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getBtnScale$app_release()Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/ImageView;

    if-eqz v2, :cond_7

    check-cast v1, Landroid/widget/ImageView;

    goto :goto_4

    :cond_7
    const/4 v1, 0x0

    :goto_4
    if-eqz v1, :cond_8

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 724
    :cond_8
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_9

    sget v0, Lcom/gunes/tv/R$id;->tv_scale_text:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    if-eqz p0, :cond_9

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_9
    return-void
.end method

.method public static synthetic updateScaleButtonUI$default(Lcom/gunes/tv/PlayerFragment;IILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 703
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    :cond_0
    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentGestureKt;->updateScaleButtonUI(Lcom/gunes/tv/PlayerFragment;I)V

    return-void
.end method
