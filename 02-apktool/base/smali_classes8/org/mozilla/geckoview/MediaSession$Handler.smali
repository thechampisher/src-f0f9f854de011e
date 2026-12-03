.class Lorg/mozilla/geckoview/MediaSession$Handler;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Handler"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/MediaSession$Delegate;",
        ">;"
    }
.end annotation


# instance fields
.field private final mMediaSession:Lorg/mozilla/geckoview/MediaSession;

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 9

    .line 581
    const-string v7, "GeckoView:MediaSession:Playback:Playing"

    const-string v8, "GeckoView:MediaSession:Features"

    const-string v0, "GeckoView:MediaSession:Activated"

    const-string v1, "GeckoView:MediaSession:Deactivated"

    const-string v2, "GeckoView:MediaSession:Metadata"

    const-string v3, "GeckoView:MediaSession:Fullscreen"

    const-string v4, "GeckoView:MediaSession:PositionState"

    const-string v5, "GeckoView:MediaSession:Playback:None"

    const-string v6, "GeckoView:MediaSession:Playback:Paused"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeckoViewMediaControl"

    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 595
    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 596
    new-instance v0, Lorg/mozilla/geckoview/MediaSession;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/MediaSession;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 575
    check-cast p1, Lorg/mozilla/geckoview/MediaSession$Delegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/MediaSession$Handler;->handleMessage(Lorg/mozilla/geckoview/MediaSession$Delegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/MediaSession$Delegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 609
    const-string v0, "GeckoView:MediaSession:Activated"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 610
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-virtual {p2, v1}, Lorg/mozilla/geckoview/MediaSession;->setActive(Z)V

    .line 611
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onActivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V

    return-void

    .line 612
    :cond_0
    const-string v0, "GeckoView:MediaSession:Deactivated"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 613
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-virtual {p2, v2}, Lorg/mozilla/geckoview/MediaSession;->setActive(Z)V

    .line 614
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onDeactivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V

    return-void

    .line 615
    :cond_1
    const-string v0, "GeckoView:MediaSession:Metadata"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "metadata"

    if-eqz v0, :cond_2

    .line 616
    invoke-virtual {p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    invoke-static {p2}, Lorg/mozilla/geckoview/MediaSession$Metadata;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$Metadata;

    move-result-object p2

    .line 617
    iget-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object p4, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-interface {p1, p3, p4, p2}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onMetadata(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Lorg/mozilla/geckoview/MediaSession$Metadata;)V

    return-void

    .line 618
    :cond_2
    const-string v0, "GeckoView:MediaSession:PositionState"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 619
    const-string p2, "state"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    invoke-static {p2}, Lorg/mozilla/geckoview/MediaSession$PositionState;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$PositionState;

    move-result-object p2

    .line 620
    iget-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object p4, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-interface {p1, p3, p4, p2}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onPositionState(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Lorg/mozilla/geckoview/MediaSession$PositionState;)V

    return-void

    .line 621
    :cond_3
    const-string v0, "GeckoView:MediaSession:Playback:None"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 622
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onStop(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V

    return-void

    .line 623
    :cond_4
    const-string v0, "GeckoView:MediaSession:Playback:Paused"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 624
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onPause(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V

    return-void

    .line 625
    :cond_5
    const-string v0, "GeckoView:MediaSession:Playback:Playing"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 626
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onPlay(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V

    return-void

    .line 627
    :cond_6
    const-string v0, "GeckoView:MediaSession:Features"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 628
    const-string p2, "features"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    invoke-static {p2}, Lorg/mozilla/geckoview/MediaSession$Feature;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)J

    move-result-wide p2

    .line 629
    iget-object p4, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-interface {p1, p4, v0, p2, p3}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onFeatures(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;J)V

    return-void

    .line 630
    :cond_7
    const-string v0, "GeckoView:MediaSession:Fullscreen"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    .line 631
    const-string p2, "enabled"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    .line 632
    invoke-virtual {p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p3

    invoke-static {p3}, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    move-result-object p3

    .line 633
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession;->isActive()Z

    move-result v0

    if-nez v0, :cond_8

    .line 637
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void

    .line 640
    :cond_8
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-interface {p1, v0, v2, p2, p3}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onFullscreen(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;ZLorg/mozilla/geckoview/MediaSession$ElementMetadata;)V

    .line 641
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    :cond_9
    return-void
.end method
