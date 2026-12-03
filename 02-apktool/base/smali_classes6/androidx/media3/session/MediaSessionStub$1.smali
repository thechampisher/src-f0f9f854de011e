.class Landroidx/media3/session/MediaSessionStub$1;
.super Ljava/lang/Object;
.source "MediaSessionStub.java"

# interfaces
.implements Lcom/google/common/util/concurrent/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/session/MediaSessionStub;->connect(Landroidx/media3/session/IMediaController;Landroidx/media3/session/MediaSession$ControllerInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/common/util/concurrent/FutureCallback<",
        "Landroidx/media3/session/MediaSession$ConnectionResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/media3/session/MediaSessionStub;

.field final synthetic val$caller:Landroidx/media3/session/IMediaController;

.field final synthetic val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

.field final synthetic val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;


# direct methods
.method constructor <init>(Landroidx/media3/session/MediaSessionStub;Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/session/MediaSessionImpl;Landroidx/media3/session/IMediaController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 543
    iput-object p1, p0, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    iput-object p2, p0, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    iput-object p3, p0, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    iput-object p4, p0, Landroidx/media3/session/MediaSessionStub$1;->val$caller:Landroidx/media3/session/IMediaController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .locals 1

    .line 674
    iget-object p1, p0, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    invoke-static {p1}, Landroidx/media3/session/MediaSessionStub;->access$000(Landroidx/media3/session/MediaSessionStub;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object p1

    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 675
    iget-object p1, p0, Landroidx/media3/session/MediaSessionStub$1;->val$caller:Landroidx/media3/session/IMediaController;

    invoke-static {p1}, Landroidx/media3/session/SessionUtil;->disconnectIMediaController(Landroidx/media3/session/IMediaController;)V

    return-void
.end method

.method public onSuccess(Landroidx/media3/session/MediaSession$ConnectionResult;)V
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "Controller "

    .line 546
    iget-object v3, v1, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    invoke-static {v3}, Landroidx/media3/session/MediaSessionStub;->access$000(Landroidx/media3/session/MediaSessionStub;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v3

    iget-object v4, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    .line 549
    :try_start_0
    iget-object v4, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    invoke-virtual {v4}, Landroidx/media3/session/MediaSessionImpl;->isReleased()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_0

    .line 667
    :goto_0
    iget-object v0, v1, Landroidx/media3/session/MediaSessionStub$1;->val$caller:Landroidx/media3/session/IMediaController;

    invoke-static {v0}, Landroidx/media3/session/SessionUtil;->disconnectIMediaController(Landroidx/media3/session/IMediaController;)V

    return-void

    .line 552
    :cond_0
    :try_start_1
    iget-object v4, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    .line 553
    invoke-virtual {v4}, Landroidx/media3/session/MediaSession$ControllerInfo;->getControllerCb()Landroidx/media3/session/MediaSession$ControllerCb;

    move-result-object v4

    check-cast v4, Landroidx/media3/session/MediaSessionStub$Controller2Cb;

    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/session/MediaSessionStub$Controller2Cb;

    .line 554
    invoke-virtual {v4}, Landroidx/media3/session/MediaSessionStub$Controller2Cb;->getCallbackBinder()Landroid/os/IBinder;

    move-result-object v4

    .line 556
    iget-boolean v5, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->isAccepted:Z

    if-nez v5, :cond_1

    iget-object v5, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    invoke-virtual {v5}, Landroidx/media3/session/MediaSession$ControllerInfo;->isTrusted()Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 560
    :cond_1
    iget-boolean v5, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->isAccepted:Z

    if-nez v5, :cond_2

    .line 566
    sget-object v0, Landroidx/media3/session/SessionCommands;->EMPTY:Landroidx/media3/session/SessionCommands;

    sget-object v5, Landroidx/media3/common/Player$Commands;->EMPTY:Landroidx/media3/common/Player$Commands;

    .line 567
    invoke-static {v0, v5}, Landroidx/media3/session/MediaSession$ConnectionResult;->accept(Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;)Landroidx/media3/session/MediaSession$ConnectionResult;

    move-result-object v0

    .line 571
    :cond_2
    iget-object v5, v1, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    invoke-static {v5}, Landroidx/media3/session/MediaSessionStub;->access$100(Landroidx/media3/session/MediaSessionStub;)Landroidx/media3/session/ConnectedControllersManager;

    move-result-object v5

    iget-object v6, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    invoke-virtual {v5, v6}, Landroidx/media3/session/ConnectedControllersManager;->isConnected(Landroidx/media3/session/MediaSession$ControllerInfo;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v6, "MediaSessionStub"

    if-eqz v5, :cond_3

    .line 572
    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " has sent connection request multiple times"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 579
    :cond_3
    iget-object v2, v1, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    invoke-static {v2}, Landroidx/media3/session/MediaSessionStub;->access$100(Landroidx/media3/session/MediaSessionStub;)Landroidx/media3/session/ConnectedControllersManager;

    move-result-object v2

    iget-object v5, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    iget-object v7, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->availableSessionCommands:Landroidx/media3/session/SessionCommands;

    iget-object v8, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->availablePlayerCommands:Landroidx/media3/common/Player$Commands;

    invoke-virtual {v2, v4, v5, v7, v8}, Landroidx/media3/session/ConnectedControllersManager;->addController(Ljava/lang/Object;Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;)V

    .line 584
    iget-object v2, v1, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    .line 585
    invoke-static {v2}, Landroidx/media3/session/MediaSessionStub;->access$100(Landroidx/media3/session/MediaSessionStub;)Landroidx/media3/session/ConnectedControllersManager;

    move-result-object v2

    iget-object v4, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    invoke-virtual {v2, v4}, Landroidx/media3/session/ConnectedControllersManager;->getSequencedFutureManager(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/session/SequencedFutureManager;

    move-result-object v2

    if-nez v2, :cond_4

    .line 587
    const-string v0, "Ignoring connection request from unknown controller info"

    invoke-static {v6, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 593
    :cond_4
    iget-object v4, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    invoke-virtual {v4}, Landroidx/media3/session/MediaSessionImpl;->getPlayerWrapper()Landroidx/media3/session/PlayerWrapper;

    move-result-object v4

    .line 595
    iget-object v5, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    invoke-virtual {v5}, Landroidx/media3/session/MediaSessionImpl;->getPlayerInfo()Landroidx/media3/session/PlayerInfo;

    move-result-object v5

    .line 597
    iget-object v6, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    invoke-virtual {v6}, Landroidx/media3/session/MediaSessionImpl;->getPlaybackException()Landroidx/media3/common/PlaybackException;

    move-result-object v6

    if-nez v6, :cond_5

    .line 599
    iget-object v6, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->availablePlayerCommands:Landroidx/media3/common/Player$Commands;

    :goto_1
    move-object v15, v6

    goto :goto_2

    .line 601
    :cond_5
    iget-object v7, v1, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    invoke-static {v7}, Landroidx/media3/session/MediaSessionStub;->access$100(Landroidx/media3/session/MediaSessionStub;)Landroidx/media3/session/ConnectedControllersManager;

    move-result-object v7

    iget-object v8, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    iget-object v9, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->availablePlayerCommands:Landroidx/media3/common/Player$Commands;

    invoke-virtual {v7, v8, v6, v9}, Landroidx/media3/session/ConnectedControllersManager;->setPlaybackException(Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/common/PlaybackException;Landroidx/media3/common/Player$Commands;)V

    .line 606
    invoke-static {v5, v6}, Landroidx/media3/session/MediaSessionImpl;->createPlayerInfoForCustomPlaybackException(Landroidx/media3/session/PlayerInfo;Landroidx/media3/common/PlaybackException;)Landroidx/media3/session/PlayerInfo;

    move-result-object v5

    .line 608
    iget-object v6, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->availablePlayerCommands:Landroidx/media3/common/Player$Commands;

    .line 610
    invoke-static {v6}, Landroidx/media3/session/MediaSessionImpl;->createPlayerCommandsForCustomErrorState(Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    move-result-object v6

    .line 609
    invoke-static {v6}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/common/Player$Commands;

    goto :goto_1

    .line 613
    :goto_2
    iget-object v6, v1, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    invoke-virtual {v6, v5}, Landroidx/media3/session/MediaSessionStub;->updatePlayerInfoWithUniqueTrackGroupIds(Landroidx/media3/session/PlayerInfo;)Landroidx/media3/session/PlayerInfo;

    move-result-object v5

    .line 614
    iget-object v6, v1, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    invoke-virtual {v6, v5}, Landroidx/media3/session/MediaSessionStub;->updatePlayerInfoWithUniqueTimelineUids(Landroidx/media3/session/PlayerInfo;)Landroidx/media3/session/PlayerInfo;

    move-result-object v5

    .line 615
    iget-object v6, v1, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    invoke-static {v6}, Landroidx/media3/session/MediaSessionStub;->access$100(Landroidx/media3/session/MediaSessionStub;)Landroidx/media3/session/ConnectedControllersManager;

    move-result-object v6

    iget-object v7, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    invoke-virtual {v6, v7}, Landroidx/media3/session/ConnectedControllersManager;->isConnected(Landroidx/media3/session/MediaSession$ControllerInfo;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 616
    iget-object v6, v1, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    invoke-static {v6}, Landroidx/media3/session/MediaSessionStub;->access$100(Landroidx/media3/session/MediaSessionStub;)Landroidx/media3/session/ConnectedControllersManager;

    move-result-object v6

    iget-object v7, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    iget-object v8, v5, Landroidx/media3/session/PlayerInfo;->timeline:Landroidx/media3/common/Timeline;

    iget-object v9, v5, Landroidx/media3/session/PlayerInfo;->currentTracks:Landroidx/media3/common/Tracks;

    invoke-virtual {v6, v7, v8, v9}, Landroidx/media3/session/ConnectedControllersManager;->updateLastSentTimelineAndTracks(Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/common/Timeline;Landroidx/media3/common/Tracks;)V

    .line 619
    :cond_6
    iget-object v6, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    invoke-virtual {v6}, Landroidx/media3/session/MediaSessionImpl;->getPlatformToken()Landroid/media/session/MediaSession$Token;

    move-result-object v20

    .line 620
    new-instance v6, Landroidx/media3/session/ConnectionState;

    iget-object v9, v1, Landroidx/media3/session/MediaSessionStub$1;->this$0:Landroidx/media3/session/MediaSessionStub;

    .line 625
    iget-object v7, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->sessionActivity:Landroid/app/PendingIntent;

    if-eqz v7, :cond_7

    .line 626
    iget-object v7, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->sessionActivity:Landroid/app/PendingIntent;

    goto :goto_3

    .line 627
    :cond_7
    iget-object v7, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    invoke-virtual {v7}, Landroidx/media3/session/MediaSessionImpl;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object v7

    :goto_3
    move-object v10, v7

    .line 628
    iget-object v7, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->customLayout:Lcom/google/common/collect/ImmutableList;

    if-eqz v7, :cond_8

    .line 629
    iget-object v7, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->customLayout:Lcom/google/common/collect/ImmutableList;

    goto :goto_4

    .line 630
    :cond_8
    iget-object v7, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    invoke-virtual {v7}, Landroidx/media3/session/MediaSessionImpl;->getCustomLayout()Lcom/google/common/collect/ImmutableList;

    move-result-object v7

    :goto_4
    move-object v11, v7

    .line 631
    iget-object v7, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->mediaButtonPreferences:Lcom/google/common/collect/ImmutableList;

    if-eqz v7, :cond_9

    .line 632
    iget-object v7, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->mediaButtonPreferences:Lcom/google/common/collect/ImmutableList;

    goto :goto_5

    .line 633
    :cond_9
    iget-object v7, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    invoke-virtual {v7}, Landroidx/media3/session/MediaSessionImpl;->getMediaButtonPreferences()Lcom/google/common/collect/ImmutableList;

    move-result-object v7

    :goto_5
    move-object v12, v7

    iget-object v7, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    .line 634
    invoke-virtual {v7}, Landroidx/media3/session/MediaSessionImpl;->getCommandButtonsForMediaItems()Lcom/google/common/collect/ImmutableList;

    move-result-object v13

    iget-object v14, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->availableSessionCommands:Landroidx/media3/session/SessionCommands;

    .line 637
    invoke-virtual {v4}, Landroidx/media3/session/PlayerWrapper;->getAvailableCommands()Landroidx/media3/common/Player$Commands;

    move-result-object v16

    iget-object v4, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    .line 638
    invoke-virtual {v4}, Landroidx/media3/session/MediaSessionImpl;->getToken()Landroidx/media3/session/SessionToken;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/media3/session/SessionToken;->getExtras()Landroid/os/Bundle;

    move-result-object v17

    .line 639
    iget-object v4, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->sessionExtras:Landroid/os/Bundle;

    if-eqz v4, :cond_a

    .line 640
    iget-object v0, v0, Landroidx/media3/session/MediaSession$ConnectionResult;->sessionExtras:Landroid/os/Bundle;

    goto :goto_6

    .line 641
    :cond_a
    iget-object v0, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    invoke-virtual {v0}, Landroidx/media3/session/MediaSessionImpl;->getSessionExtras()Landroid/os/Bundle;

    move-result-object v0

    :goto_6
    move-object/from16 v18, v0

    iget-object v0, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    .line 644
    invoke-virtual {v0}, Landroidx/media3/session/MediaSessionImpl;->getPackageNameOverride()Ljava/lang/String;

    move-result-object v21

    const v7, 0x3c42a7d4

    const/16 v8, 0xa

    move-object/from16 v19, v5

    invoke-direct/range {v6 .. v21}, Landroidx/media3/session/ConnectionState;-><init>(IILandroidx/media3/session/IMediaSession;Landroid/app/PendingIntent;Lcom/google/common/collect/ImmutableList;Lcom/google/common/collect/ImmutableList;Lcom/google/common/collect/ImmutableList;Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;Landroidx/media3/common/Player$Commands;Landroid/os/Bundle;Landroid/os/Bundle;Landroidx/media3/session/PlayerInfo;Landroid/media/session/MediaSession$Token;Ljava/lang/String;)V

    .line 648
    iget-object v0, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    invoke-virtual {v0}, Landroidx/media3/session/MediaSessionImpl;->isReleased()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_b

    goto/16 :goto_0

    .line 652
    :cond_b
    :try_start_3
    iget-object v0, v1, Landroidx/media3/session/MediaSessionStub$1;->val$caller:Landroidx/media3/session/IMediaController;

    .line 653
    invoke-virtual {v2}, Landroidx/media3/session/SequencedFutureManager;->obtainNextSequenceNumber()I

    move-result v2

    .line 654
    iget-object v4, v1, Landroidx/media3/session/MediaSessionStub$1;->val$caller:Landroidx/media3/session/IMediaController;

    instance-of v4, v4, Landroidx/media3/session/MediaControllerStub;

    if-eqz v4, :cond_c

    .line 655
    invoke-virtual {v6}, Landroidx/media3/session/ConnectionState;->toBundleInProcess()Landroid/os/Bundle;

    move-result-object v4

    goto :goto_7

    .line 656
    :cond_c
    iget-object v4, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    .line 657
    invoke-virtual {v4}, Landroidx/media3/session/MediaSession$ControllerInfo;->getInterfaceVersion()I

    move-result v4

    .line 656
    invoke-virtual {v6, v4}, Landroidx/media3/session/ConnectionState;->toBundleForRemoteProcess(I)Landroid/os/Bundle;

    move-result-object v4

    .line 652
    :goto_7
    invoke-interface {v0, v2, v4}, Landroidx/media3/session/IMediaController;->onConnected(ILandroid/os/Bundle;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v0, 0x1

    move v3, v0

    :catch_0
    if-eqz v3, :cond_d

    .line 663
    :try_start_4
    iget-object v0, v1, Landroidx/media3/session/MediaSessionStub$1;->val$sessionImpl:Landroidx/media3/session/MediaSessionImpl;

    iget-object v2, v1, Landroidx/media3/session/MediaSessionStub$1;->val$controllerInfo:Landroidx/media3/session/MediaSession$ControllerInfo;

    invoke-virtual {v0, v2}, Landroidx/media3/session/MediaSessionImpl;->onPostConnectOnHandler(Landroidx/media3/session/MediaSession$ControllerInfo;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_d
    if-nez v3, :cond_e

    .line 667
    iget-object v0, v1, Landroidx/media3/session/MediaSessionStub$1;->val$caller:Landroidx/media3/session/IMediaController;

    invoke-static {v0}, Landroidx/media3/session/SessionUtil;->disconnectIMediaController(Landroidx/media3/session/IMediaController;)V

    :cond_e
    return-void

    :catchall_0
    move-exception v0

    if-nez v3, :cond_f

    iget-object v2, v1, Landroidx/media3/session/MediaSessionStub$1;->val$caller:Landroidx/media3/session/IMediaController;

    invoke-static {v2}, Landroidx/media3/session/SessionUtil;->disconnectIMediaController(Landroidx/media3/session/IMediaController;)V

    .line 669
    :cond_f
    throw v0
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 543
    check-cast p1, Landroidx/media3/session/MediaSession$ConnectionResult;

    invoke-virtual {p0, p1}, Landroidx/media3/session/MediaSessionStub$1;->onSuccess(Landroidx/media3/session/MediaSession$ConnectionResult;)V

    return-void
.end method
