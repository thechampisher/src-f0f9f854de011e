.class public final Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;
.super Ljava/lang/Object;
.source "PlayerFragmentSetup.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentSetupKt;->scheduleFastInitialStallWatchdog(Lcom/gunes/tv/PlayerFragment;)V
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
        "com/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1",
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
.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $scheduledRequestId:J

.field final synthetic $scheduledUrl:Ljava/lang/String;

.field final synthetic $this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;JLjava/lang/String;Lcom/gunes/tv/Channel;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    iput-wide p2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$scheduledRequestId:J

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$scheduledUrl:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$channel:Lcom/gunes/tv/Channel;

    .line 1148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 1150
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/PlayerFragment;->setFastInitialStallWatchdogRunnable$app_release(Ljava/lang/Runnable;)V

    .line 1151
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->shouldAutoRestartLivePlayback(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 1152
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getActivePlaybackRequestId$app_release()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$scheduledRequestId:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    goto/16 :goto_5

    .line 1153
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$scheduledUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_5

    .line 1154
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isFirstTimeReady$app_release()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_b

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_5

    .line 1158
    :cond_3
    sget-object v0, Lcom/gunes/tv/PlaybackNetworkTracker;->INSTANCE:Lcom/gunes/tv/PlaybackNetworkTracker;

    iget-wide v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$scheduledRequestId:J

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/PlaybackNetworkTracker;->snapshot(J)Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;

    move-result-object v0

    .line 1159
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 1160
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->getInitialStallWatchdogStartedAtMs$app_release()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_4

    .line 1161
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->getInitialStallWatchdogStartedAtMs$app_release()J

    move-result-wide v3

    sub-long v3, v1, v3

    goto :goto_0

    :cond_4
    const-wide/16 v3, 0x1068

    :goto_0
    if-eqz v0, :cond_5

    .line 1166
    invoke-virtual {v0}, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->getLastAnyByteAtMs()J

    move-result-wide v7

    goto :goto_1

    :cond_5
    move-wide v7, v5

    :goto_1
    if-eqz v0, :cond_6

    .line 1167
    invoke-virtual {v0}, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->getLastSegmentByteAtMs()J

    move-result-wide v9

    goto :goto_2

    :cond_6
    move-wide v9, v5

    .line 1165
    :goto_2
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    cmp-long v0, v7, v5

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-lez v0, :cond_7

    sub-long/2addr v1, v7

    const-wide/16 v7, 0x9c4

    cmp-long v0, v1, v7

    if-gez v0, :cond_7

    move v0, v9

    goto :goto_3

    :cond_7
    move v0, v10

    .line 1170
    :goto_3
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v1

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getBufferedPosition()J

    move-result-wide v1

    cmp-long v1, v1, v5

    if-lez v1, :cond_8

    goto :goto_4

    :cond_8
    move v9, v10

    :goto_4
    if-nez v0, :cond_9

    if-eqz v9, :cond_a

    :cond_9
    const-wide/16 v0, 0x2134

    cmp-long v0, v3, v0

    if-gez v0, :cond_a

    .line 1180
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/PlayerFragment;->setFastInitialStallWatchdogRunnable$app_release(Ljava/lang/Runnable;)V

    .line 1181
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x898

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 1186
    :cond_a
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    .line 1187
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$scheduledUrl:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u23f1\ufe0f ["

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] \u0130lk a\u00e7\u0131l\u0131\u015fta zaman a\u015f\u0131m\u0131 ("

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms), alternatif kaynak/ta\u015f\u0131ma de\u011ferlendiriliyor: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1185
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1189
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$this_scheduleFastInitialStallWatchdog:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1;->$scheduledUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->handleInitialStallTimeout(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    :cond_b
    :goto_5
    return-void
.end method
