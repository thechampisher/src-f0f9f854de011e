.class public Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;
.super Lorg/mozilla/gecko/media/GeckoHlsRendererBase;
.source "GeckoHlsAudioRenderer.java"


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V
    .locals 1

    const/4 v0, 0x1

    .line 26
    invoke-direct {p0, v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;-><init>(ILorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V

    .line 27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->LOGTAG:Ljava/lang/String;

    const/4 p1, 0x0

    .line 28
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->DEBUG:Z

    return-void
.end method


# virtual methods
.method protected clearInputSamplesQueue()Z
    .locals 2

    .line 156
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->LOGTAG:Ljava/lang/String;

    const-string v1, "clearInputSamplesQueue"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    const/4 v0, 0x1

    return v0
.end method

.method protected final createInputBuffer()V
    .locals 1

    const/4 v0, 0x0

    .line 88
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method protected handleEndOfStream(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 1

    const/4 p1, 0x1

    .line 110
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInputStreamEnded:Z

    .line 111
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    sget-object v0, Lorg/mozilla/gecko/media/GeckoHLSSample;->EOS:Lorg/mozilla/gecko/media/GeckoHLSSample;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method protected handleFormatRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 105
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mFormatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method

.method protected handleReconfiguration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 0

    return-void
.end method

.method protected handleSamplePreparation(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 9

    .line 116
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    .line 117
    new-array v0, v3, [B

    .line 118
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    const/4 v7, 0x0

    invoke-virtual {v1, v0, v7, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 119
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 120
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 121
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 124
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEncrypted()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->cryptoInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->getFrameworkCryptoInfoV16()Landroid/media/MediaCodec$CryptoInfo;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object v8, v1

    .line 125
    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 128
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isKeyFrame()Z

    move-result v2

    .line 129
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x4

    goto :goto_1

    :cond_1
    move v4, v7

    :goto_1
    or-int v6, v2, v4

    const/4 v2, 0x0

    .line 130
    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 132
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v2, 0x1

    if-ltz p1, :cond_2

    move v7, v2

    :cond_2
    invoke-virtual {p0, v7}, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->assertTrue(Z)V

    .line 135
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mFormats:Ljava/util/ArrayList;

    .line 136
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v2

    invoke-static {v0, v1, v8, p1}, Lorg/mozilla/gecko/media/GeckoHLSSample;->create(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;I)Lorg/mozilla/gecko/media/GeckoHLSSample;

    move-result-object p1

    .line 138
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method protected notifyPlayerInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 1

    .line 165
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mPlayerEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->onAudioInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method

.method protected resetRenderer()V
    .locals 1

    const/4 v0, 0x0

    .line 93
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    .line 94
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInitialized:Z

    return-void
.end method

.method public final supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 4

    .line 52
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 53
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 54
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result p1

    return p1

    .line 58
    :cond_0
    :try_start_0
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    .line 59
    invoke-interface {v1, v0, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 61
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->LOGTAG:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_5

    .line 63
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 66
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 73
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_2

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    .line 75
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isAudioSampleRateSupportedV21(I)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    if-eq v1, v3, :cond_4

    iget p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    .line 77
    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isAudioChannelCountSupportedV21(I)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 p1, 0x3

    goto :goto_2

    :cond_4
    :goto_1
    const/4 p1, 0x4

    :goto_2
    const/16 v0, 0x8

    .line 78
    invoke-static {p1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(III)I

    move-result p1

    return p1

    :cond_5
    :goto_3
    const/4 p1, 0x1

    .line 64
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result p1

    return p1
.end method
