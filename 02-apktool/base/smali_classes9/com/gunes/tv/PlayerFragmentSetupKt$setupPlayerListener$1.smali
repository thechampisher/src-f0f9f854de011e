.class public final Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;
.super Ljava/lang/Object;
.source "PlayerFragmentSetup.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentSetupKt;->setupPlayerListener(Lcom/gunes/tv/PlayerFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentSetup.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentSetup.kt\ncom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2184:1\n1761#2,3:2185\n1761#2,3:2189\n1#3:2188\n*S KotlinDebug\n*F\n+ 1 PlayerFragmentSetup.kt\ncom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1\n*L\n803#1:2185,3\n973#1:2189,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0018\u0010\u000c\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0016J\u0010\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0012\u001a\u00020\u000eH\u0016J\u0010\u0010\u0013\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u0010H\u0016\u00a8\u0006\u0015"
    }
    d2 = {
        "com/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1",
        "Landroidx/media3/common/Player$Listener;",
        "onTracksChanged",
        "",
        "tracks",
        "Landroidx/media3/common/Tracks;",
        "onVideoSizeChanged",
        "videoSize",
        "Landroidx/media3/common/VideoSize;",
        "onPlayerError",
        "error",
        "Landroidx/media3/common/PlaybackException;",
        "onPlayWhenReadyChanged",
        "playWhenReady",
        "",
        "reason",
        "",
        "onIsPlayingChanged",
        "isPlaying",
        "onPlaybackStateChanged",
        "playbackState",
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
.field final synthetic $this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method public static synthetic $r8$lambda$4lp_DM94UzHX61Js1o0Rapb93sE(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->onVideoSizeChanged$lambda$5(Lcom/gunes/tv/PlayerFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SfPv-TfhDXn0oeZA7yWuKdfTU-Y(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->onPlaybackStateChanged$lambda$7(Lcom/gunes/tv/PlayerFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qXLV6jz8lnHFo0A9RaLmLfM7wWI(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->onTracksChanged$lambda$0(Lcom/gunes/tv/PlayerFragment;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    .line 780
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onPlaybackStateChanged$lambda$7(Lcom/gunes/tv/PlayerFragment;)V
    .locals 2

    const/4 v0, 0x0

    .line 891
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setLiveSpeedBoostBufferingRunnable$app_release(Ljava/lang/Runnable;)V

    .line 892
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v1, "live"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 893
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 894
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->stopSpeedBoost(Lcom/gunes/tv/PlayerFragment;)V

    .line 895
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->showLiveEdgeReachedPill(Lcom/gunes/tv/PlayerFragment;)V

    return-void

    .line 896
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentPlaybackSpeed$app_release()F

    move-result v0

    const v1, 0x3f866666    # 1.05f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 897
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->applyPlaybackSpeed(Lcom/gunes/tv/PlayerFragment;FZ)V

    .line 898
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->showLiveEdgeReachedPill(Lcom/gunes/tv/PlayerFragment;)V

    :cond_1
    return-void
.end method

.method private static final onTracksChanged$lambda$0(Lcom/gunes/tv/PlayerFragment;)V
    .locals 2

    .line 783
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->forceSubtitleButtonVisibility(Lcom/gunes/tv/PlayerFragment;)V

    .line 784
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    invoke-static {p0, v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateOverlayVisibility(Lcom/gunes/tv/PlayerFragment;Z)V

    .line 785
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateMediaInfoOverlay(Lcom/gunes/tv/PlayerFragment;)V

    .line 786
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getBtnQuality$app_release()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->shouldShowQualityButton(Lcom/gunes/tv/PlayerFragment;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 p0, 0x8

    :goto_0
    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private static final onVideoSizeChanged$lambda$5(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    .line 824
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateOsdBadges(Lcom/gunes/tv/PlayerFragment;)V

    .line 825
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateVisionProButtonUI(Lcom/gunes/tv/PlayerFragment;)V

    .line 826
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateMediaInfoOverlay(Lcom/gunes/tv/PlayerFragment;)V

    return-void
.end method


# virtual methods
.method public onIsPlayingChanged(Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 875
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->maybeHandleEpisodeCompletion(Lcom/gunes/tv/PlayerFragment;Z)V

    :cond_0
    return-void
.end method

.method public onPlayWhenReadyChanged(ZI)V
    .locals 0

    .line 868
    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/PlayerFragment;->isAnimationPlayerInitialized$app_release()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 869
    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p2

    invoke-interface {p2, p1}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    :cond_0
    return-void
.end method

.method public onPlaybackStateChanged(I)V
    .locals 11

    .line 881
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v1, "live"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result v0

    if-nez v0, :cond_0

    .line 882
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getLiveStreamQualityMonitor$app_release()Lcom/gunes/tv/LiveStreamQualityMonitor;

    move-result-object v2

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result v4

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-wide/16 v5, 0x0

    move v3, p1

    invoke-static/range {v2 .. v8}, Lcom/gunes/tv/LiveStreamQualityMonitor;->onPlaybackStateChanged$default(Lcom/gunes/tv/LiveStreamQualityMonitor;IZJILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    move v3, p1

    :goto_0
    const/4 p1, 0x2

    const-wide/16 v4, 0x0

    const/4 v0, 0x0

    const/4 v2, 0x1

    const/4 v6, 0x0

    if-eq v3, v2, :cond_22

    if-eq v3, p1, :cond_1d

    const/16 v7, 0x8

    const/4 v8, 0x3

    if-eq v3, v8, :cond_3

    const/4 v1, 0x4

    if-eq v3, v1, :cond_1

    goto/16 :goto_c

    .line 1005
    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1, v4, v5}, Lcom/gunes/tv/PlayerFragment;->setLiveBufferingStartedAtMs$app_release(J)V

    .line 1006
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getLoadingProgressBar$app_release()Landroid/widget/ProgressBar;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, v7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1007
    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->hideZapOverlay(Lcom/gunes/tv/PlayerFragment;)V

    .line 1008
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getTriedFormats$app_release()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 1009
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    const-string/jumbo v3, "state_ended"

    invoke-static {v1, v3, v6, p1, v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->scheduleLivePlaybackRestart$default(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 1010
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1, v2}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->maybeHandleEpisodeCompletion(Lcom/gunes/tv/PlayerFragment;Z)V

    return-void

    .line 923
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->cancelPendingLiveSpeedBoostBufferingCheck(Lcom/gunes/tv/PlayerFragment;)V

    .line 924
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->cancelFastInitialStallWatchdog(Lcom/gunes/tv/PlayerFragment;)V

    .line 925
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1, v2, v2}, Lcom/gunes/tv/PlayerFragmentSetupKt;->cancelPendingLivePlaybackRestart(Lcom/gunes/tv/PlayerFragment;ZZ)V

    .line 926
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1, v2}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$cancelPendingTransientHttpPlaybackRetry(Lcom/gunes/tv/PlayerFragment;Z)V

    .line 927
    sget-object p1, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_4
    move-object v3, v0

    :goto_1
    invoke-virtual {p1, v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->cancelActiveRace(Ljava/lang/String;)V

    .line 928
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getLoadingProgressBar$app_release()Landroid/widget/ProgressBar;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1, v7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 929
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->hideZapOverlay(Lcom/gunes/tv/PlayerFragment;)V

    .line 930
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->showStreamStabilityBriefly(Lcom/gunes/tv/PlayerFragment;)V

    .line 931
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTriedFormats$app_release()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 932
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result p1

    if-nez p1, :cond_7

    .line 933
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->startLiveQualityMonitorTicker(Lcom/gunes/tv/PlayerFragment;)V

    .line 934
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isFirstTimeReady$app_release()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 935
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->schedulePostTuneBackupAudit(Lcom/gunes/tv/PlayerFragment;)V

    .line 937
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateStreamSourceButtonUI(Lcom/gunes/tv/PlayerFragment;)V

    goto :goto_4

    .line 938
    :cond_7
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 939
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1, v6}, Lcom/gunes/tv/PlayerFragment;->setBehindLiveWindowRecoveryAttempts$app_release(I)V

    .line 940
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object p1

    if-eqz p1, :cond_a

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    .line 941
    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_a

    move-object v9, v7

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_8

    goto :goto_2

    :cond_8
    move-object v7, v0

    :goto_2
    if-eqz v7, :cond_a

    .line 942
    sget-object v9, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 943
    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v10

    .line 944
    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/gunes/tv/PlayerViewModel;->getProviderId()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_9
    move-object v3, v0

    .line 942
    :goto_3
    invoke-virtual {v9, v10, v3, p1, v7}, Lcom/gunes/tv/ChannelStreamHealthManager;->markPlaybackSuccess(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;)V

    .line 950
    :cond_a
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateStreamSourceButtonUI(Lcom/gunes/tv/PlayerFragment;)V

    goto :goto_4

    .line 952
    :cond_b
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1, v6}, Lcom/gunes/tv/PlayerFragment;->setBehindLiveWindowRecoveryAttempts$app_release(I)V

    .line 954
    :goto_4
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$notifyAdCounterPlaybackReady(Lcom/gunes/tv/PlayerFragment;)V

    .line 955
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateMediaInfoOverlay(Lcom/gunes/tv/PlayerFragment;)V

    .line 957
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 958
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isChannelListUserActive$app_release()Z

    move-result p1

    if-eqz p1, :cond_c

    .line 959
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-static {p1}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result p1

    if-ne p1, v2, :cond_c

    .line 961
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->restoreChannelListFocusIfNeeded(Lcom/gunes/tv/PlayerFragment;)V

    .line 962
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->scheduleChannelListAutoHide(Lcom/gunes/tv/PlayerFragment;)V

    goto :goto_5

    .line 963
    :cond_c
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isChannelListUserActive$app_release()Z

    move-result p1

    if-eqz p1, :cond_d

    .line 964
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->scheduleChannelListAutoHide(Lcom/gunes/tv/PlayerFragment;)V

    .line 966
    :cond_d
    :goto_5
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "vod"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    const-string v3, "direct"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    const-string v3, "iframe"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    :cond_e
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getVodStartPositionMs$app_release()J

    move-result-wide v9

    cmp-long p1, v9, v4

    if-lez p1, :cond_f

    .line 967
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    const-string v3, "Resume seek tamamland\u0131, bekleyen pozisyon temizleniyor"

    invoke-static {p1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 968
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1, v4, v5}, Lcom/gunes/tv/PlayerFragment;->setVodStartPositionMs$app_release(J)V

    .line 970
    :cond_f
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/PlayerFragment;->setHandledEpisodeCompletionStreamId$app_release(Ljava/lang/String;)V

    .line 971
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->cancelNextEpisodeCountdown(Lcom/gunes/tv/PlayerFragment;)V

    .line 972
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$applySavedOrPreferredAudioLanguage(Lcom/gunes/tv/PlayerFragment;)V

    .line 973
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentTracks()Landroidx/media3/common/Tracks;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    const-string v0, "getGroups(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 2189
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_11

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_10
    move p1, v6

    goto :goto_7

    .line 2190
    :cond_11
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_12
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/Tracks$Group;

    .line 973
    invoke-virtual {v0}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v3

    if-ne v3, v8, :cond_12

    invoke-virtual {v0}, Landroidx/media3/common/Tracks$Group;->isSupported()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual {v0}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v3

    iget v3, v3, Landroidx/media3/common/TrackGroup;->length:I

    invoke-static {v6, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 2189
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_13

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_13

    goto :goto_6

    .line 2190
    :cond_13
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_14
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    move-object v4, v3

    check-cast v4, Lkotlin/collections/IntIterator;

    invoke-virtual {v4}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v4

    .line 973
    invoke-virtual {v0, v4}, Landroidx/media3/common/Tracks$Group;->isTrackSelected(I)Z

    move-result v4

    if-eqz v4, :cond_14

    move p1, v2

    .line 974
    :goto_7
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isSubtitleManagerInitialized$app_release()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getSubtitleManager$app_release()Lcom/gunes/tv/SubtitleManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager;->isExternalSubtitleActive()Z

    move-result v0

    if-eqz v0, :cond_15

    move v0, v2

    goto :goto_8

    :cond_15
    move v0, v6

    .line 975
    :goto_8
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->isFirstTimeReady$app_release()Z

    move-result v3

    if-nez v3, :cond_16

    if-nez v0, :cond_17

    if-nez p1, :cond_17

    .line 976
    :cond_16
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$applySavedOrPreferredSubtitles(Lcom/gunes/tv/PlayerFragment;)V

    .line 978
    :cond_17
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 979
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isFirstTimeReady$app_release()Z

    move-result p1

    if-eqz p1, :cond_1a

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result p1

    if-nez p1, :cond_1a

    .line 980
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v6}, Lcom/gunes/tv/PlayerFragmentUIKt;->applyPlaybackSpeed(Lcom/gunes/tv/PlayerFragment;FZ)V

    goto :goto_a

    .line 982
    :cond_18
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result p1

    if-nez p1, :cond_1a

    .line 983
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_19

    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->getPlaybackSpeed(Landroid/content/Context;)F

    move-result p1

    goto :goto_9

    :cond_19
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentPlaybackSpeed$app_release()F

    move-result p1

    .line 984
    :goto_9
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0, p1, v6}, Lcom/gunes/tv/PlayerFragmentUIKt;->applyPlaybackSpeed(Lcom/gunes/tv/PlayerFragment;FZ)V

    .line 986
    :cond_1a
    :goto_a
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$rememberResolvedPlaybackFormat(Lcom/gunes/tv/PlayerFragment;)V

    .line 987
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isFirstTimeReady$app_release()Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 988
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 989
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/ui/PlayerView;->showController()V

    .line 990
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1, v2}, Lcom/gunes/tv/PlayerFragment;->setControllerVisible$app_release(Z)V

    .line 991
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1, v2}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateOverlayVisibility(Lcom/gunes/tv/PlayerFragment;Z)V

    .line 992
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->postFocusPlayPause(Lcom/gunes/tv/PlayerFragment;)V

    goto :goto_b

    .line 994
    :cond_1b
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->hideControls(Lcom/gunes/tv/PlayerFragment;)V

    .line 996
    :goto_b
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1, v6}, Lcom/gunes/tv/PlayerFragment;->setFirstTimeReady$app_release(Z)V

    .line 998
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result p1

    if-nez p1, :cond_1c

    .line 999
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->tryLoadThumbnailTrack(Lcom/gunes/tv/PlayerFragment;)V

    .line 1000
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getSeekThumbnailProvider$app_release()Lcom/gunes/tv/SeekThumbnailProvider;

    move-result-object p1

    if-eqz p1, :cond_1c

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->schedulePreWarm(J)V

    :cond_1c
    :goto_c
    return-void

    .line 887
    :cond_1d
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 888
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result p1

    if-nez p1, :cond_1e

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentPlaybackSpeed$app_release()F

    move-result p1

    const v0, 0x3f866666    # 1.05f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1f

    .line 889
    :cond_1e
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->cancelPendingLiveSpeedBoostBufferingCheck(Lcom/gunes/tv/PlayerFragment;)V

    .line 890
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    new-instance v0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/PlayerFragment;)V

    .line 902
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/PlayerFragment;->setLiveSpeedBoostBufferingRunnable$app_release(Ljava/lang/Runnable;)V

    .line 903
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v7, 0x320

    invoke-virtual {p1, v0, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 906
    :cond_1f
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getLiveBufferingStartedAtMs$app_release()J

    move-result-wide v0

    cmp-long p1, v0, v4

    if-nez p1, :cond_20

    .line 907
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/PlayerFragment;->setLiveBufferingStartedAtMs$app_release(J)V

    .line 909
    :cond_20
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isInPictureInPictureModeCompat$app_release()Z

    move-result p1

    if-nez p1, :cond_21

    .line 910
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getLoadingProgressBar$app_release()Landroid/widget/ProgressBar;

    move-result-object p1

    if-eqz p1, :cond_21

    invoke-virtual {p1, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 912
    :cond_21
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    .line 913
    const-string v0, "buffering_stall"

    .line 912
    invoke-static {p1, v0, v2}, Lcom/gunes/tv/PlayerFragmentSetupKt;->scheduleLivePlaybackRestart(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Z)V

    return-void

    .line 918
    :cond_22
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1, v4, v5}, Lcom/gunes/tv/PlayerFragment;->setLiveBufferingStartedAtMs$app_release(J)V

    .line 919
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getLoadingProgressBar$app_release()Landroid/widget/ProgressBar;

    move-result-object v1

    if-eqz v1, :cond_23

    invoke-virtual {v1, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 920
    :cond_23
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    const-string/jumbo v2, "state_idle"

    invoke-static {v1, v2, v6, p1, v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->scheduleLivePlaybackRestart$default(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;ZILjava/lang/Object;)V

    return-void
.end method

.method public onPlayerError(Landroidx/media3/common/PlaybackException;)V
    .locals 4

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 831
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 833
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getLoadingProgressBar$app_release()Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_1

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 834
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->hideZapOverlay(Lcom/gunes/tv/PlayerFragment;)V

    .line 835
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v2

    const-string v3, "live"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result v0

    if-nez v0, :cond_2

    .line 836
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 839
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$maybeRecoverFromBehindLiveWindow(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/PlaybackException;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_0

    .line 840
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/PlayerFragmentIframeKt;->maybeRefreshExpiredIframeTokenAfterPlaybackError(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/PlaybackException;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_0

    .line 841
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$maybeRefreshMediaHubMxResolvedUrlAfterPlaybackError(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/PlaybackException;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 842
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$maybeRecoverFromTransientHttpPlaybackError(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/PlaybackException;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    .line 844
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getErrorCodeName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "player_error_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->tryNextBackupSource(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_0

    .line 848
    :cond_7
    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    .line 849
    instance-of v1, v0, Landroidx/media3/common/ParserException;

    if-nez v1, :cond_8

    instance-of v0, v0, Landroidx/media3/exoplayer/source/UnrecognizedInputFormatException;

    if-eqz v0, :cond_b

    .line 851
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$attemptDetectedFormatRecovery(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_0

    .line 852
    :cond_9
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$tryNextKnownFormat(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_0

    .line 853
    :cond_a
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getTriedFormats$app_release()Ljava/util/Set;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Tum formatlar denendi ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "), ExoPlayer varsayilan hata akisina donuluyor"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 857
    :cond_b
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->maybeFallbackToBrowserSnifferAfterPlaybackError(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/PlaybackException;)Z

    move-result p1

    if-eqz p1, :cond_c

    :goto_0
    return-void

    .line 859
    :cond_c
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getWebPageUrl$app_release()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_d

    .line 860
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->showWebStreamExpiredDialog(Lcom/gunes/tv/PlayerFragment;)V

    return-void

    .line 864
    :cond_d
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, "player_error"

    const/4 v3, 0x0

    invoke-static {p1, v2, v3, v0, v1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->scheduleLivePlaybackRestart$default(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;ZILjava/lang/Object;)V

    return-void
.end method

.method public onTracksChanged(Landroidx/media3/common/Tracks;)V
    .locals 9

    const-string/jumbo v0, "tracks"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 782
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    new-instance v2, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/PlayerFragment;)V

    invoke-virtual {v0, v2}, Landroidx/media3/ui/PlayerView;->post(Ljava/lang/Runnable;)Z

    .line 788
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$saveCurrentAudioTrackSelection(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/Tracks;)V

    .line 789
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v0, 0x0

    if-eqz v2, :cond_3

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    .line 790
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result v3

    if-nez v3, :cond_3

    .line 791
    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v3

    invoke-interface {v3}, Landroidx/media3/exoplayer/ExoPlayer;->getVideoFormat()Landroidx/media3/common/Format;

    move-result-object v3

    move-object v4, v1

    .line 792
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    move-object v5, v3

    .line 794
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v3

    if-eqz v5, :cond_0

    .line 795
    iget v6, v5, Landroidx/media3/common/Format;->width:I

    goto :goto_0

    :cond_0
    move v6, v0

    :goto_0
    if-eqz v5, :cond_1

    .line 796
    iget v7, v5, Landroidx/media3/common/Format;->height:I

    goto :goto_1

    :cond_1
    move v7, v0

    :goto_1
    if-eqz v5, :cond_2

    .line 797
    iget v5, v5, Landroidx/media3/common/Format;->frameRate:F

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    .line 798
    :goto_2
    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    move v8, v7

    move-object v7, v4

    move v4, v6

    move v6, v5

    move v5, v8

    .line 792
    invoke-virtual/range {v1 .. v7}, Lcom/gunes/tv/GunesVisionProEngine;->onStreamMetadataChanged(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;IIFLandroid/app/Activity;)V

    .line 803
    :cond_3
    invoke-virtual {p1}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    const-string v1, "getGroups(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 2185
    instance-of v1, p1, Ljava/util/Collection;

    if-eqz v1, :cond_4

    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_4

    .line 2186
    :cond_4
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/Tracks$Group;

    .line 803
    invoke-virtual {v1}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_5

    invoke-virtual {v1}, Landroidx/media3/common/Tracks$Group;->isSupported()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v2

    iget v2, v2, Landroidx/media3/common/TrackGroup;->length:I

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 2185
    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_6

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_3

    .line 2186
    :cond_6
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    move-object v3, v2

    check-cast v3, Lkotlin/collections/IntIterator;

    invoke-virtual {v3}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v3

    .line 803
    invoke-virtual {v1, v3}, Landroidx/media3/common/Tracks$Group;->isTrackSelected(I)Z

    move-result v3

    if-eqz v3, :cond_7

    return-void

    .line 804
    :cond_8
    :goto_4
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isSubtitleManagerInitialized$app_release()Z

    move-result p1

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getSubtitleManager$app_release()Lcom/gunes/tv/SubtitleManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager;->isExternalSubtitleActive()Z

    move-result p1

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_9

    sget-object v0, Lcom/gunes/tv/SubtitleManager;->Companion:Lcom/gunes/tv/SubtitleManager$Companion;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/SubtitleManager$Companion;->isSubtitleEnabledPreference$app_release(Landroid/content/Context;)Z

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_9

    .line 805
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$applySavedOrPreferredSubtitles(Lcom/gunes/tv/PlayerFragment;)V

    :cond_9
    return-void
.end method

.method public onVideoSizeChanged(Landroidx/media3/common/VideoSize;)V
    .locals 9

    const-string/jumbo v0, "videoSize"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 810
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_5

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    .line 811
    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result v1

    if-nez v1, :cond_5

    .line 812
    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v1

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getVideoFormat()Landroidx/media3/common/Format;

    move-result-object v1

    move-object v3, v1

    .line 813
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    move-object v4, v3

    .line 815
    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v3

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    .line 816
    iget v6, v4, Landroidx/media3/common/Format;->width:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    if-lez v7, :cond_0

    goto :goto_0

    :cond_0
    move-object v6, v5

    :goto_0
    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_1

    :cond_1
    iget v6, p1, Landroidx/media3/common/VideoSize;->width:I

    :goto_1
    if-eqz v4, :cond_3

    .line 817
    iget v7, v4, Landroidx/media3/common/Format;->height:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    if-lez v8, :cond_2

    move-object v5, v7

    :cond_2
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_2

    :cond_3
    iget p1, p1, Landroidx/media3/common/VideoSize;->height:I

    :goto_2
    move v5, p1

    if-eqz v4, :cond_4

    .line 818
    iget p1, v4, Landroidx/media3/common/Format;->frameRate:F

    goto :goto_3

    :cond_4
    const/4 p1, 0x0

    .line 819
    :goto_3
    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/app/Activity;

    move v4, v6

    move v6, p1

    .line 813
    invoke-virtual/range {v1 .. v7}, Lcom/gunes/tv/GunesVisionProEngine;->onStreamMetadataChanged(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;IIFLandroid/app/Activity;)V

    .line 823
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    new-instance v1, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/PlayerFragment;)V

    invoke-virtual {p1, v1}, Landroidx/media3/ui/PlayerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
