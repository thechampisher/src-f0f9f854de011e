.class public interface abstract Landroidx/media3/exoplayer/audio/AudioSink;
.super Ljava/lang/Object;
.source "AudioSink.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;,
        Landroidx/media3/exoplayer/audio/AudioSink$OffloadMode;,
        Landroidx/media3/exoplayer/audio/AudioSink$SinkFormatSupport;,
        Landroidx/media3/exoplayer/audio/AudioSink$UnexpectedDiscontinuityException;,
        Landroidx/media3/exoplayer/audio/AudioSink$WriteException;,
        Landroidx/media3/exoplayer/audio/AudioSink$InitializationException;,
        Landroidx/media3/exoplayer/audio/AudioSink$ConfigurationException;,
        Landroidx/media3/exoplayer/audio/AudioSink$AudioTrackConfig;,
        Landroidx/media3/exoplayer/audio/AudioSink$Listener;
    }
.end annotation


# static fields
.field public static final CURRENT_POSITION_NOT_SET:J = -0x8000000000000000L

.field public static final OFFLOAD_MODE_DISABLED:I = 0x0

.field public static final OFFLOAD_MODE_ENABLED_GAPLESS_NOT_REQUIRED:I = 0x2

.field public static final OFFLOAD_MODE_ENABLED_GAPLESS_REQUIRED:I = 0x1

.field public static final SINK_FORMAT_SUPPORTED_DIRECTLY:I = 0x2

.field public static final SINK_FORMAT_SUPPORTED_WITH_TRANSCODING:I = 0x1

.field public static final SINK_FORMAT_UNSUPPORTED:I


# virtual methods
.method public configure(Landroidx/media3/common/Format;I[I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/audio/AudioSink$ConfigurationException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 703
    new-instance v0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;

    invoke-direct {v0, p1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;-><init>(Landroidx/media3/common/Format;)V

    .line 705
    invoke-virtual {v0, p2}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->setPreferredBufferSizeOverride(I)Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;

    move-result-object p1

    if-nez p3, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 707
    :cond_0
    invoke-static {p3}, Lcom/google/common/primitives/ImmutableIntArray;->copyOf([I)Lcom/google/common/primitives/ImmutableIntArray;

    move-result-object p2

    .line 706
    :goto_0
    invoke-virtual {p1, p2}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->setOutputChannelMapping(Lcom/google/common/primitives/ImmutableIntArray;)Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;

    move-result-object p1

    .line 708
    invoke-virtual {p1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->build()Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;

    move-result-object p1

    .line 703
    invoke-interface {p0, p1}, Landroidx/media3/exoplayer/audio/AudioSink;->configure(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;)V

    return-void
.end method

.method public configure(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/audio/AudioSink$ConfigurationException;
        }
    .end annotation

    .line 718
    iget-object v0, p1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->format:Landroidx/media3/common/Format;

    iget v1, p1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->preferredBufferSizeOverride:I

    .line 721
    iget-object v2, p1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    if-nez v2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 723
    :cond_0
    iget-object p1, p1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    invoke-virtual {p1}, Lcom/google/common/primitives/ImmutableIntArray;->toArray()[I

    move-result-object p1

    .line 718
    :goto_0
    invoke-interface {p0, v0, v1, p1}, Landroidx/media3/exoplayer/audio/AudioSink;->configure(Landroidx/media3/common/Format;I[I)V

    return-void
.end method

.method public abstract disableTunneling()V
.end method

.method public abstract enableTunnelingV21()V
.end method

.method public abstract flush()V
.end method

.method public abstract getAudioAttributes()Landroidx/media3/common/AudioAttributes;
.end method

.method public getAudioCapabilities()Landroidx/media3/exoplayer/audio/AudioCapabilities;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract getAudioTrackBufferSizeUs()J
.end method

.method public abstract getCurrentPositionUs(Z)J
.end method

.method public getFormatOffloadSupport(Landroidx/media3/common/Format;)Landroidx/media3/exoplayer/audio/AudioOffloadSupport;
    .locals 0

    .line 684
    sget-object p1, Landroidx/media3/exoplayer/audio/AudioOffloadSupport;->DEFAULT_UNSUPPORTED:Landroidx/media3/exoplayer/audio/AudioOffloadSupport;

    return-object p1
.end method

.method public abstract getFormatSupport(Landroidx/media3/common/Format;)I
.end method

.method public abstract getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;
.end method

.method public abstract getSkipSilenceEnabled()Z
.end method

.method public abstract handleBuffer(Ljava/nio/ByteBuffer;JI)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/audio/AudioSink$InitializationException;,
            Landroidx/media3/exoplayer/audio/AudioSink$WriteException;
        }
    .end annotation
.end method

.method public abstract handleDiscontinuity()V
.end method

.method public abstract hasPendingData()Z
.end method

.method public abstract isEnded()Z
.end method

.method public abstract pause()V
.end method

.method public abstract play()V
.end method

.method public abstract playToEndOfStream()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/audio/AudioSink$WriteException;
        }
    .end annotation
.end method

.method public release()V
    .locals 0

    return-void
.end method

.method public abstract reset()V
.end method

.method public abstract setAudioAttributes(Landroidx/media3/common/AudioAttributes;)V
.end method

.method public setAudioOutputProvider(Landroidx/media3/exoplayer/audio/AudioOutputProvider;)V
    .locals 1

    .line 883
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "AudioSink doesn\'t support setAudioOutputProvider"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract setAudioSessionId(I)V
.end method

.method public abstract setAuxEffectInfo(Landroidx/media3/common/AuxEffectInfo;)V
.end method

.method public setClock(Landroidx/media3/common/util/Clock;)V
    .locals 0

    return-void
.end method

.method public abstract setListener(Landroidx/media3/exoplayer/audio/AudioSink$Listener;)V
.end method

.method public setOffloadDelayPadding(II)V
    .locals 0

    return-void
.end method

.method public setOffloadMode(I)V
    .locals 0

    return-void
.end method

.method public setOutputStreamOffsetUs(J)V
    .locals 0

    return-void
.end method

.method public abstract setPlaybackParameters(Landroidx/media3/common/PlaybackParameters;)V
.end method

.method public setPlayerId(Landroidx/media3/exoplayer/analytics/PlayerId;)V
    .locals 0

    return-void
.end method

.method public setPreferredDevice(Landroid/media/AudioDeviceInfo;)V
    .locals 0

    return-void
.end method

.method public abstract setSkipSilenceEnabled(Z)V
.end method

.method public setVirtualDeviceId(I)V
    .locals 0

    return-void
.end method

.method public abstract setVolume(F)V
.end method

.method public abstract supportsFormat(Landroidx/media3/common/Format;)Z
.end method
