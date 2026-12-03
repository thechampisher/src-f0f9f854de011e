.class public abstract Lorg/mozilla/gecko/media/GeckoHlsRendererBase;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;
.source "GeckoHlsRendererBase.java"


# static fields
.field protected static final QUEUED_INPUT_SAMPLE_DURATION_THRESHOLD:I = 0xf4240


# instance fields
.field protected DEBUG:Z

.field protected LOGTAG:Ljava/lang/String;

.field private mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

.field protected mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/gecko/media/GeckoHLSSample;",
            ">;"
        }
    .end annotation
.end field

.field protected mFirstSampleStartTime:J

.field private final mFlagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

.field protected final mFormatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

.field protected mFormats:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field protected mInitialized:Z

.field protected mInputBuffer:Ljava/nio/ByteBuffer;

.field protected mInputStreamEnded:Z

.field protected mPlayerEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

.field protected mWaitingForData:Z


# direct methods
.method public constructor <init>(ILorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V
    .locals 3

    .line 73
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;-><init>(I)V

    .line 23
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    invoke-direct {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    .line 34
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    const/4 p1, 0x0

    .line 37
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 38
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    const/4 p1, 0x0

    .line 39
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z

    const/4 v0, 0x1

    .line 40
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mWaitingForData:Z

    .line 41
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputStreamEnded:Z

    const-wide/high16 v1, -0x8000000000000000L

    .line 42
    iput-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFirstSampleStartTime:J

    .line 61
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-direct {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;-><init>(I)V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 63
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->newFlagsOnlyInstance()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFlagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 74
    iput-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mPlayerEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    return-void
.end method

.method private isQueuedEnoughData()Z
    .locals 7

    .line 78
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 82
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 84
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 85
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 86
    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v2, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x0

    :goto_0
    move-wide v4, v2

    .line 89
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 90
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 91
    iget-object v4, v4, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v4, v4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    goto :goto_1

    :cond_2
    sub-long/2addr v4, v2

    .line 93
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    cmp-long v0, v2, v4

    if-lez v0, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    return v1
.end method

.method private maybeNotifyDataArrived()V
    .locals 2

    .line 268
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mWaitingForData:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->isQueuedEnoughData()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 269
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 270
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    const-string v1, "onDataArrived"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mPlayerEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->getTrackType()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->onDataArrived(I)V

    const/4 v0, 0x0

    .line 273
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mWaitingForData:Z

    :cond_1
    return-void
.end method

.method private readFormat()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 278
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFlagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 279
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFlagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v0

    const/4 v1, -0x5

    if-ne v0, v1, :cond_0

    .line 281
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected assertTrue(Z)V
    .locals 1

    .line 66
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "Expected condition to be true"

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method protected canReconfigure(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected abstract clearInputSamplesQueue()Z
.end method

.method protected abstract createInputBuffer()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation
.end method

.method protected declared-synchronized feedInputBuffersQueue()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    monitor-enter p0

    .line 219
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputStreamEnded:Z

    if-nez v0, :cond_6

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->isQueuedEnoughData()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 225
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputBuffer:Ljava/nio/ByteBuffer;

    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    .line 226
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_1

    .line 227
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 230
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->handleReconfiguration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0, v2, v1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, -0x3

    if-ne v0, v2, :cond_2

    .line 242
    monitor-exit p0

    return v1

    :cond_2
    const/4 v2, -0x5

    const/4 v3, 0x1

    if-ne v0, v2, :cond_3

    .line 246
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->handleFormatRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 247
    monitor-exit p0

    return v3

    .line 251
    :cond_3
    :try_start_3
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 252
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v0, :cond_4

    .line 253
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    const-string v2, "Now we\'re at the End Of Stream."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    :cond_4
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->handleEndOfStream(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 256
    monitor-exit p0

    return v1

    .line 259
    :cond_5
    :try_start_4
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->flip()V

    .line 261
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->handleSamplePreparation(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 263
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->maybeNotifyDataArrived()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 264
    monitor-exit p0

    return v3

    :catch_0
    move-exception v0

    .line 237
    :try_start_5
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    const-string v3, "[feedInput] Exception when readSource :"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 238
    monitor-exit p0

    return v1

    .line 222
    :cond_6
    :goto_0
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0
.end method

.method public declared-synchronized getFirstSamplePTS()J
    .locals 2

    monitor-enter p0

    .line 106
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFirstSampleStartTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 4

    if-ltz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 97
    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->assertTrue(Z)V

    .line 98
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 99
    :goto_1
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v1, :cond_2

    .line 100
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getFormat : index = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", format : "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v0
.end method

.method public declared-synchronized getQueuedSamples(I)Ljava/util/concurrent/ConcurrentLinkedQueue;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/gecko/media/GeckoHLSSample;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 110
    :try_start_0
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 114
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    if-lt v2, p1, :cond_0

    goto :goto_1

    .line 119
    :cond_0
    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 120
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 123
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    :goto_2
    if-nez p1, :cond_4

    .line 125
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz p1, :cond_3

    .line 126
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    const-string v1, "getQueuedSamples isEmpty, mWaitingForData = true !"

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    const/4 p1, 0x1

    .line 128
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mWaitingForData:Z

    goto :goto_3

    .line 129
    :cond_4
    iget-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFirstSampleStartTime:J

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v1, v1, v3

    if-nez v1, :cond_5

    .line 130
    iget-object p1, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v1, p1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iput-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFirstSampleStartTime:J

    .line 131
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz p1, :cond_5

    .line 132
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mFirstSampleStartTime = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFirstSampleStartTime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 135
    :cond_5
    :goto_3
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected handleDrmInitChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 0

    if-nez p1, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 140
    :goto_0
    iget-object p1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    return-void
.end method

.method protected abstract handleEndOfStream(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
.end method

.method protected abstract handleFormatRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation
.end method

.method protected abstract handleReconfiguration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
.end method

.method protected abstract handleSamplePreparation(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
.end method

.method public isEnded()Z
    .locals 1

    .line 303
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputStreamEnded:Z

    return v0
.end method

.method public isReady()Z
    .locals 1

    .line 298
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected maybeInitRenderer()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 190
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 193
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v0, :cond_1

    .line 194
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    const-string v1, "Initializing ... "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 v0, 0x1

    .line 197
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->createInputBuffer()V

    .line 198
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 200
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 202
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->getIndex()I

    move-result v1

    .line 203
    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    :goto_0
    const/4 v3, 0x4

    .line 200
    invoke-static {v2, v1, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->createForRenderer(Ljava/lang/Exception;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v0

    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method protected abstract notifyPlayerInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
.end method

.method protected onDisabled()V
    .locals 1

    .line 292
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 293
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->resetRenderer()V

    return-void
.end method

.method protected onEnabled(Z)V
    .locals 0

    return-void
.end method

.method protected onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 168
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 172
    :goto_0
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v1, :cond_0

    .line 173
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[onInputFormatChanged] old : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " => new : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->handleDrmInitChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 178
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->canReconfigure(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 179
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->prepareReconfiguration()V

    goto :goto_1

    .line 181
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->resetRenderer()V

    .line 182
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->maybeInitRenderer()V

    .line 185
    :goto_1
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->updateCSDInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 186
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->notifyPlayerInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method

.method protected declared-synchronized onPositionReset(JZ)V
    .locals 2

    const-string p3, "onPositionReset : positionUs = "

    monitor-enter p0

    .line 308
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 309
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    .line 311
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputStreamEnded:Z

    .line 312
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z

    if-eqz p1, :cond_1

    .line 313
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->clearInputSamplesQueue()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 315
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected prepareReconfiguration()V
    .locals 0

    return-void
.end method

.method public render(JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 328
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputStreamEnded:Z

    if-eqz p1, :cond_0

    goto :goto_1

    .line 331
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_1

    .line 332
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->readFormat()V

    .line 335
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->maybeInitRenderer()V

    .line 336
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->feedInputBuffersQueue()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method protected abstract resetRenderer()V
.end method

.method protected updateCSDInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 0

    return-void
.end method
