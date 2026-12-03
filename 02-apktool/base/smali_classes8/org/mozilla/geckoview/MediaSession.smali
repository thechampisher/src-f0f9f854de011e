.class public Lorg/mozilla/geckoview/MediaSession;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/MediaSession$Handler;,
        Lorg/mozilla/geckoview/MediaSession$Feature;,
        Lorg/mozilla/geckoview/MediaSession$MSFeature;,
        Lorg/mozilla/geckoview/MediaSession$PositionState;,
        Lorg/mozilla/geckoview/MediaSession$Metadata;,
        Lorg/mozilla/geckoview/MediaSession$ElementMetadata;,
        Lorg/mozilla/geckoview/MediaSession$Delegate;
    }
.end annotation


# static fields
.field private static final ACTIVATED_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Activated"

.field private static final DEACTIVATED_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Deactivated"

.field private static final DEBUG:Z = false

.field private static final FEATURES_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Features"

.field private static final FULLSCREEN_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Fullscreen"

.field private static final LOGTAG:Ljava/lang/String; = "MediaSession"

.field private static final METADATA_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Metadata"

.field private static final MUTE_AUDIO_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:MuteAudio"

.field private static final NEXT_TRACK_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:NextTrack"

.field private static final PAUSE_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Pause"

.field private static final PLAYBACK_NONE_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Playback:None"

.field private static final PLAYBACK_PAUSED_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Playback:Paused"

.field private static final PLAYBACK_PLAYING_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Playback:Playing"

.field private static final PLAY_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Play"

.field private static final POSITION_STATE_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:PositionState"

.field private static final PREV_TRACK_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:PrevTrack"

.field private static final SEEK_BACKWARD_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:SeekBackward"

.field private static final SEEK_FORWARD_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:SeekForward"

.field private static final SEEK_TO_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:SeekTo"

.field private static final SKIP_AD_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:SkipAd"

.field private static final STOP_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Stop"


# instance fields
.field private mIsActive:Z

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method protected constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    return-void
.end method


# virtual methods
.method public isActive()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Lorg/mozilla/geckoview/MediaSession;->mIsActive:Z

    return v0
.end method

.method public muteAudio(Z)V
    .locals 2

    .line 158
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 159
    const-string v1, "mute"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 160
    iget-object p1, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string v1, "GeckoView:MediaSession:MuteAudio"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public nextTrack()V
    .locals 3

    .line 126
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:MediaSession:NextTrack"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public pause()V
    .locals 3

    .line 63
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:MediaSession:Pause"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public play()V
    .locals 3

    .line 79
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:MediaSession:Play"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public previousTrack()V
    .locals 3

    .line 137
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:MediaSession:PrevTrack"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public seekBackward()V
    .locals 4

    .line 114
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 115
    const-string v1, "offset"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putDouble(Ljava/lang/String;D)V

    .line 116
    iget-object v1, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v2, "GeckoView:MediaSession:SeekBackward"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public seekForward()V
    .locals 4

    .line 104
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 105
    const-string v1, "offset"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putDouble(Ljava/lang/String;D)V

    .line 106
    iget-object v1, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v2, "GeckoView:MediaSession:SeekForward"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public seekTo(DZ)V
    .locals 2

    .line 93
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 94
    const-string v1, "time"

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putDouble(Ljava/lang/String;D)V

    .line 95
    const-string p1, "fast"

    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 96
    iget-object p1, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:MediaSession:SeekTo"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method setActive(Z)V
    .locals 0

    .line 55
    iput-boolean p1, p0, Lorg/mozilla/geckoview/MediaSession;->mIsActive:Z

    return-void
.end method

.method public skipAd()V
    .locals 3

    .line 145
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:MediaSession:SkipAd"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public stop()V
    .locals 3

    .line 71
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:MediaSession:Stop"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method
