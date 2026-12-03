.class public final Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;
.super Ljava/lang/Object;
.source "PlayerFragmentSetup.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentSetupKt;->startLiveQualityMonitorTicker(Lcom/gunes/tv/PlayerFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1",
        "Ljava/lang/Runnable;",
        "run",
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
.field final synthetic $this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    .line 1199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1201
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/PlayerFragment;->setLiveQualityMonitorRunnable$app_release(Ljava/lang/Runnable;)V

    .line 1202
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1203
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v2, "live"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_4

    .line 1205
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isInPictureInPictureModeCompat$app_release()Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-ne v0, v2, :cond_2

    goto/16 :goto_3

    .line 1206
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object v0

    .line 1207
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_3
    move-object v3, v1

    :goto_0
    const-wide/16 v4, 0x0

    if-eqz v0, :cond_6

    .line 1208
    move-object v6, v3

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_6

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_2

    :cond_4
    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v6}, Lcom/gunes/tv/PlayerFragment;->getLiveStreamQualityMonitor$app_release()Lcom/gunes/tv/LiveStreamQualityMonitor;

    move-result-object v6

    invoke-static {v6, v4, v5, v2, v1}, Lcom/gunes/tv/LiveStreamQualityMonitor;->shouldPromoteAsHealthy$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 1209
    sget-object v6, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1210
    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v7}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 1211
    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v8}, Lcom/gunes/tv/PlayerFragment;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Lcom/gunes/tv/PlayerViewModel;->getProviderId()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_5
    move-object v8, v1

    .line 1209
    :goto_1
    invoke-virtual {v6, v7, v8, v0, v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->markPlaybackSuccess(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;)V

    .line 1215
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/gunes/tv/PlayerFragment;->setBehindLiveWindowRecoveryAttempts$app_release(I)V

    .line 1216
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateStreamSourceButtonUI(Lcom/gunes/tv/PlayerFragment;)V

    .line 1219
    :cond_6
    :goto_2
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getLiveStreamQualityMonitor$app_release()Lcom/gunes/tv/LiveStreamQualityMonitor;

    move-result-object v0

    invoke-static {v0, v4, v5, v2, v1}, Lcom/gunes/tv/LiveStreamQualityMonitor;->evaluate$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)Lcom/gunes/tv/QualityAssessment;

    move-result-object v0

    .line 1220
    invoke-virtual {v0}, Lcom/gunes/tv/QualityAssessment;->getVerdict()Lcom/gunes/tv/QualityVerdict;

    move-result-object v1

    sget-object v3, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/gunes/tv/QualityVerdict;->ordinal()I

    move-result v1

    aget v1, v3, v1

    if-eq v1, v2, :cond_9

    const/4 v2, 0x2

    if-eq v1, v2, :cond_8

    const/4 v0, 0x3

    if-ne v1, v0, :cond_7

    goto :goto_3

    :cond_7
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 1225
    :cond_8
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/QualityAssessment;->getReason()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->handleMildLiveStreamDegradation(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    goto :goto_3

    .line 1222
    :cond_9
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/QualityAssessment;->getReason()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->handleSevereLiveStreamIssue(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    .line 1231
    :cond_a
    :goto_3
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/PlayerFragment;->setLiveQualityMonitorRunnable$app_release(Ljava/lang/Runnable;)V

    .line 1232
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1;->$this_startLiveQualityMonitorTicker:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_b
    :goto_4
    return-void
.end method
