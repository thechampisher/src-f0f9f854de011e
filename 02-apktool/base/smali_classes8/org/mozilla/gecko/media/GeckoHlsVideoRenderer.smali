.class public Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;
.super Lorg/mozilla/gecko/media/GeckoHlsRendererBase;
.source "GeckoHlsVideoRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;,
        Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;
    }
.end annotation


# instance fields
.field private mCSDInfo:[B

.field private mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

.field private mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/gecko/media/GeckoHLSSample;",
            ">;"
        }
    .end annotation
.end field

.field private mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

.field private mRendererReconfigured:Z

.field private mStreamFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V
    .locals 1

    const/4 v0, 0x2

    .line 55
    invoke-direct {p0, v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;-><init>(ILorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V

    .line 39
    sget-object p1, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->NONE:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    .line 46
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    const/4 p1, 0x0

    .line 52
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    .line 56
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    const/4 p1, 0x0

    .line 57
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    return-void
.end method

.method private static areAdaptationCompatible(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 2

    .line 483
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 484
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getRotationDegrees(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result p0

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getRotationDegrees(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private calculatDuration(Lorg/mozilla/gecko/media/GeckoHLSSample;)V
    .locals 6

    if-eqz p1, :cond_0

    .line 360
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 362
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result p1

    const/16 v0, 0x11

    if-lt p1, v0, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, p1

    .line 365
    :goto_0
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-array v3, p1, [Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 366
    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lorg/mozilla/gecko/media/GeckoHLSSample;

    if-lt v1, v0, :cond_2

    .line 367
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputStreamEnded:Z

    if-nez v0, :cond_2

    .line 368
    invoke-direct {p0, v2, v1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->calculateSamplesWithin([Lorg/mozilla/gecko/media/GeckoHLSSample;I)V

    .line 370
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 371
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    return-void

    .line 388
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputStreamEnded:Z

    if-eqz v0, :cond_5

    .line 389
    invoke-direct {p0, v2, p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->calculateSamplesWithin([Lorg/mozilla/gecko/media/GeckoHLSSample;I)V

    .line 395
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    const-wide/32 v0, 0x8235

    :goto_1
    if-eqz p1, :cond_5

    .line 398
    iget-wide v2, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    const-wide v4, 0x7fffffffffffffffL

    cmp-long v2, v2, v4

    if-nez v2, :cond_3

    .line 399
    iput-wide v0, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 400
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v0, :cond_3

    .line 401
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Adjust the PTS of the last sample to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " (us)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    :cond_3
    iget-wide v0, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 405
    iget-boolean v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v2, :cond_4

    .line 406
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "last loop to offer samples - PTS : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v4, v4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", Duration : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", isEOS : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 413
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/GeckoHLSSample;->isEOS()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 406
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    :cond_4
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v2, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 397
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    goto :goto_1

    :cond_5
    return-void
.end method

.method private calculateSamplesWithin([Lorg/mozilla/gecko/media/GeckoHLSSample;I)V
    .locals 10

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_2

    const/4 v1, -0x2

    :goto_1
    const/16 v2, 0xe

    if-ge v1, v2, :cond_1

    add-int v2, v0, v1

    if-ltz v2, :cond_0

    if-ge v2, p2, :cond_0

    .line 328
    aget-object v3, p1, v2

    iget-object v3, v3, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v3, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    aget-object v5, p1, v0

    iget-object v5, v5, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v5, v5, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 331
    aget-object v3, p1, v0

    iget-wide v4, v3, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    aget-object v2, p1, v2

    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v6, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    aget-object v2, p1, v0

    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v8, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    sub-long/2addr v6, v8

    .line 332
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    iput-wide v4, v3, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static getCodecMaxValues(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;
    .locals 7

    .line 441
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    .line 442
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    .line 443
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v2

    .line 444
    array-length v3, p1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, p1, v4

    .line 445
    invoke-static {p0, v5}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->areAdaptationCompatible(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 446
    iget v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 447
    iget v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 448
    invoke-static {v5}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 451
    :cond_1
    new-instance p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    invoke-direct {p0, v0, v1, v2}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;-><init>(III)V

    return-object p0
.end method

.method private static getMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 3

    .line 455
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 457
    iget p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    return p0

    .line 460
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    if-eq v0, v1, :cond_3

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 468
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    const-string/jumbo v2, "video/avc"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 471
    :cond_2
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    add-int/lit8 v0, v0, 0xf

    div-int/lit8 v0, v0, 0x10

    iget p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    add-int/lit8 p0, p0, 0xf

    div-int/lit8 p0, p0, 0x10

    mul-int/2addr v0, p0

    mul-int/lit16 v0, v0, 0x300

    .line 479
    div-int/lit8 v0, v0, 0x4

    return v0

    :cond_3
    :goto_0
    return v1
.end method

.method private static getRotationDegrees(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 2

    .line 488
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    return p0
.end method


# virtual methods
.method protected canReconfigure(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 2

    .line 281
    invoke-static {p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->areAdaptationCompatible(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    iget v0, v0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->width:I

    if-gt p1, v0, :cond_0

    iget p1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    iget v0, v0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->height:I

    if-gt p1, v0, :cond_0

    iget p1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    iget p2, p2, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->inputSize:I

    if-gt p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 285
    :goto_0
    iget-boolean p2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz p2, :cond_1

    .line 286
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[canReconfigure] : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return p1
.end method

.method protected clearInputSamplesQueue()Z
    .locals 2

    .line 270
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 271
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    const-string v1, "clearInputSamplesQueue"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 274
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    const/4 v0, 0x1

    return v0
.end method

.method protected final createInputBuffer()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->assertTrue(Z)V

    .line 126
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 127
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mStreamFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v0, v2}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getCodecMaxValues(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    .line 134
    :try_start_0
    iget v0, v0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->inputSize:I

    new-array v0, v0, [B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 136
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "cannot allocate input buffer of size "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    iget v4, v4, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->inputSize:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 137
    new-instance v2, Ljava/lang/Exception;

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 139
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getIndex()I

    move-result v0

    .line 140
    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    :goto_1
    const/4 v3, 0x4

    .line 137
    invoke-static {v2, v0, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->createForRenderer(Ljava/lang/Exception;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v0

    throw v0
.end method

.method public getNextKeyFrameTime()J
    .locals 3

    .line 425
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    if-eqz v1, :cond_0

    .line 426
    iget-object v2, v1, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v2, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_0

    .line 427
    iget-object v0, v1, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v0, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    return-wide v0

    :cond_1
    const-wide v0, 0x7fffffffffffffffL

    return-wide v0
.end method

.method protected handleEndOfStream(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 2

    .line 201
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->QUEUE_PENDING:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    if-ne v0, v1, :cond_1

    .line 202
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 203
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    const-string v1, "[feedInput][QUEUE_PENDING] isEndOfStream."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 209
    sget-object p1, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->WRITE_PENDING:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    :cond_1
    const/4 p1, 0x1

    .line 211
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputStreamEnded:Z

    .line 212
    sget-object p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->EOS:Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 213
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->calculatDuration(Lorg/mozilla/gecko/media/GeckoHLSSample;)V

    return-void
.end method

.method protected handleFormatRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 187
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->QUEUE_PENDING:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    if-ne v0, v1, :cond_1

    .line 188
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    const-string v1, "[feedInput][QUEUE_PENDING] 2 formats in a row."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 194
    sget-object p1, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->WRITE_PENDING:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    .line 196
    :cond_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method

.method protected handleReconfiguration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 4

    .line 164
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->assertTrue(Z)V

    .line 165
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    sget-object v3, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->WRITE_PENDING:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    if-ne v0, v3, :cond_4

    .line 166
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_1

    .line 167
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz p1, :cond_4

    .line 168
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    const-string v0, "[feedInput][WRITE_PENDING] bufferForRead.data is not initialized."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 172
    :cond_1
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v0, :cond_2

    .line 173
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    const-string v3, "[feedInput][WRITE_PENDING] put initialization data"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :cond_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 176
    :goto_1
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 177
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 178
    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 180
    :cond_3
    sget-object p1, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->QUEUE_PENDING:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    :cond_4
    return-void
.end method

.method protected handleSamplePreparation(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 10

    .line 218
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    array-length v0, v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 219
    :goto_0
    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    .line 220
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isKeyFrame()Z

    move-result v3

    if-eqz v3, :cond_1

    add-int v3, v0, v2

    move v6, v3

    goto :goto_1

    :cond_1
    move v6, v2

    .line 221
    :goto_1
    new-array v3, v6, [B

    .line 222
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isKeyFrame()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 224
    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    invoke-static {v4, v1, v3, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 225
    iget-object v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v3, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    goto :goto_2

    .line 227
    :cond_2
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v3, v1, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 229
    :goto_2
    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 230
    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 231
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 234
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEncrypted()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->cryptoInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->getFrameworkCryptoInfoV16()Landroid/media/MediaCodec$CryptoInfo;

    move-result-object v2

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    .line 235
    :goto_3
    new-instance v4, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v4}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 238
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isKeyFrame()Z

    move-result v3

    .line 239
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x4

    goto :goto_4

    :cond_4
    move v5, v1

    :goto_4
    or-int v9, v3, v5

    const/4 v5, 0x0

    .line 240
    iget-wide v7, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    invoke-virtual/range {v4 .. v9}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 242
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v3, 0x1

    if-lez p1, :cond_5

    move v1, v3

    :cond_5
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->assertTrue(Z)V

    .line 245
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    .line 246
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v3

    invoke-static {v0, v4, v2, p1}, Lorg/mozilla/gecko/media/GeckoHLSSample;->create(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;I)Lorg/mozilla/gecko/media/GeckoHLSSample;

    move-result-object p1

    .line 250
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->calculatDuration(Lorg/mozilla/gecko/media/GeckoHLSSample;)V

    .line 251
    sget-object p1, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->NONE:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    return-void
.end method

.method protected notifyPlayerInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 1

    .line 320
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mPlayerEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->onVideoInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method

.method protected onPositionReset(JZ)V
    .locals 0

    .line 256
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->onPositionReset(JZ)V

    .line 257
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInitialized:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigured:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-eqz p1, :cond_1

    .line 258
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz p1, :cond_0

    .line 259
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    const-string p2, "[onPositionReset] WRITE_PENDING"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    :cond_0
    sget-object p1, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->WRITE_PENDING:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    :cond_1
    return-void
.end method

.method protected onStreamChanged([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)V
    .locals 0

    .line 436
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mStreamFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-void
.end method

.method protected prepareReconfiguration()V
    .locals 2

    .line 293
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 294
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    const-string v1, "[onInputFormatChanged] starting reconfiguration !"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x1

    .line 296
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigured:Z

    .line 297
    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->WRITE_PENDING:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    return-void
.end method

.method protected resetRenderer()V
    .locals 3

    .line 147
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 148
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[resetRenderer] mInitialized = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInitialized:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInitialized:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 151
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigured:Z

    .line 152
    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;->NONE:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mRendererReconfigurationState:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$RECONFIGURATION_STATE;

    const/4 v1, 0x0

    .line 153
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 154
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    .line 155
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInitialized:Z

    :cond_1
    return-void
.end method

.method public final supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 7

    .line 87
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 88
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isVideo(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 89
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result p1

    return p1

    :cond_0
    const/4 v1, 0x0

    .line 94
    :try_start_0
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    .line 95
    invoke-interface {v3, v0, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 97
    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    :goto_0
    const/4 v3, 0x1

    if-eqz v0, :cond_7

    .line 99
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_4

    .line 105
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v4, v2

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 106
    invoke-virtual {v5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isCodecSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v6

    if-eqz v6, :cond_2

    move v4, v3

    move-object v1, v5

    goto :goto_1

    :cond_3
    if-eqz v4, :cond_4

    .line 111
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    if-lez v0, :cond_4

    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-lez v0, :cond_4

    .line 112
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    float-to-double v4, p1

    .line 113
    invoke-virtual {v1, v0, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isVideoSizeAndRateSupportedV21(IID)Z

    move-result v4

    :cond_4
    if-eqz v4, :cond_5

    const/4 p1, 0x4

    goto :goto_2

    :cond_5
    const/4 p1, 0x3

    :goto_2
    if-eqz v1, :cond_6

    .line 118
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->adaptive:Z

    if-eqz v0, :cond_6

    const/16 v0, 0x10

    goto :goto_3

    :cond_6
    const/16 v0, 0x8

    .line 116
    :goto_3
    invoke-static {p1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(III)I

    move-result p1

    return p1

    .line 100
    :cond_7
    :goto_4
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result p1

    return p1
.end method

.method public final supportsMixedMimeTypeAdaptation()I
    .locals 1

    const/16 v0, 0x8

    return v0
.end method

.method protected updateCSDInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 303
    :goto_0
    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_0

    .line 304
    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 307
    :cond_0
    new-array v1, v2, [B

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    move v1, v0

    move v2, v1

    .line 308
    :goto_1
    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 309
    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 310
    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    array-length v5, v3

    invoke-static {v3, v0, v4, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 311
    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 313
    :cond_1
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz p1, :cond_2

    .line 314
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mCSDInfo ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    invoke-static {v1}, Lorg/mozilla/gecko/media/Utils;->bytesToHex([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void
.end method
