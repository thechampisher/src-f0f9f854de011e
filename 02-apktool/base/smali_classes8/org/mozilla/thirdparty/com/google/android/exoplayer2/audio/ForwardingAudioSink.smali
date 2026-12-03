.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;
.super Ljava/lang/Object;
.source "ForwardingAudioSink.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;


# instance fields
.field private final sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    return-void
.end method


# virtual methods
.method public configure(IIII[III)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    move v7, p7

    invoke-interface/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->configure(IIII[III)V

    return-void
.end method

.method public disableTunneling()V
    .locals 1

    .line 129
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->disableTunneling()V

    return-void
.end method

.method public enableTunnelingV21(I)V
    .locals 1

    .line 124
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->enableTunnelingV21(I)V

    return-void
.end method

.method public flush()V
    .locals 1

    .line 144
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->flush()V

    return-void
.end method

.method public getCurrentPositionUs(Z)J
    .locals 2

    .line 43
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->getCurrentPositionUs(Z)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    return-object v0
.end method

.method public handleBuffer(Ljava/nio/ByteBuffer;J)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$InitializationException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->handleBuffer(Ljava/nio/ByteBuffer;J)Z

    move-result p1

    return p1
.end method

.method public handleDiscontinuity()V
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->handleDiscontinuity()V

    return-void
.end method

.method public hasPendingData()Z
    .locals 1

    .line 94
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->hasPendingData()Z

    move-result v0

    return v0
.end method

.method public isEnded()Z
    .locals 1

    .line 89
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->isEnded()Z

    move-result v0

    return v0
.end method

.method public pause()V
    .locals 1

    .line 139
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->pause()V

    return-void
.end method

.method public play()V
    .locals 1

    .line 68
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->play()V

    return-void
.end method

.method public playToEndOfStream()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->playToEndOfStream()V

    return-void
.end method

.method public reset()V
    .locals 1

    .line 149
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->reset()V

    return-void
.end method

.method public setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V
    .locals 1

    .line 109
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V

    return-void
.end method

.method public setAudioSessionId(I)V
    .locals 1

    .line 114
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setAudioSessionId(I)V

    return-void
.end method

.method public setAuxEffectInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setAuxEffectInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;)V

    return-void
.end method

.method public setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;)V
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;)V

    return-void
.end method

.method public setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 1

    .line 99
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    return-void
.end method

.method public setVolume(F)V
    .locals 1

    .line 134
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setVolume(F)V

    return-void
.end method

.method public supportsOutput(II)Z
    .locals 1

    .line 38
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->supportsOutput(II)Z

    move-result p1

    return p1
.end method
