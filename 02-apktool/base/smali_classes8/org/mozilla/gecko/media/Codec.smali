.class final Lorg/mozilla/gecko/media/Codec;
.super Lorg/mozilla/gecko/media/ICodec$Stub;
.source "Codec.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/Codec$InputProcessor;,
        Lorg/mozilla/gecko/media/Codec$OutputProcessor;,
        Lorg/mozilla/gecko/media/Codec$Callbacks;,
        Lorg/mozilla/gecko/media/Codec$Error;,
        Lorg/mozilla/gecko/media/Codec$Output;,
        Lorg/mozilla/gecko/media/Codec$Input;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRemoteCodec"

.field public static final SW_CODEC_PREFIX:Ljava/lang/String; = "OMX.google."


# instance fields
.field private volatile mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

.field private mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

.field private mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

.field private volatile mIsAdaptivePlaybackSupported:Z

.field private volatile mIsHardwareAccelerated:Z

.field private mIsTunneledPlaybackSupported:Z

.field private mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

.field private mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

.field private mSession:J

.field private mSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallbacks(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/ICodecCallbacks;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInputProcessor(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/Codec$InputProcessor;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOutputProcessor(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/Codec$OutputProcessor;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSession(Lorg/mozilla/gecko/media/Codec;)J
    .locals 2

    iget-wide v0, p0, Lorg/mozilla/gecko/media/Codec;->mSession:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mreportError(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Lorg/mozilla/gecko/media/ICodec$Stub;-><init>()V

    const/4 v0, 0x0

    .line 372
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsAdaptivePlaybackSupported:Z

    .line 373
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsHardwareAccelerated:Z

    .line 374
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsTunneledPlaybackSupported:Z

    return-void
.end method

.method private configureCodec(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/view/Surface;ILjava/lang/String;)Lorg/mozilla/gecko/media/AsyncCodec;
    .locals 2

    const/4 v0, 0x0

    .line 521
    :try_start_0
    invoke-static {p1}, Lorg/mozilla/gecko/media/AsyncCodecFactory;->create(Ljava/lang/String;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object p1

    .line 522
    new-instance v1, Lorg/mozilla/gecko/media/Codec$Callbacks;

    invoke-direct {v1, p0, v0}, Lorg/mozilla/gecko/media/Codec$Callbacks;-><init>(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec-IA;)V

    invoke-interface {p1, v1, v0}, Lorg/mozilla/gecko/media/AsyncCodec;->setCallbacks(Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;Landroid/os/Handler;)V

    .line 524
    invoke-static {p5}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->getMediaCrypto(Ljava/lang/String;)Landroid/media/MediaCrypto;

    move-result-object p5

    if-eqz p3, :cond_0

    .line 532
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec;->setupAdaptivePlayback(Lorg/mozilla/gecko/media/AsyncCodec;Landroid/media/MediaFormat;)V

    .line 535
    :cond_0
    invoke-interface {p1, p2, p3, p5, p4}, Lorg/mozilla/gecko/media/AsyncCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 538
    const-string p2, "GeckoRemoteCodec"

    const-string p3, "codec creation error"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private findMatchingCodecNames(Landroid/media/MediaFormat;Z)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/media/MediaFormat;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 462
    const-string v0, "mime"

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 466
    const-string/jumbo v1, "width"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v3

    .line 468
    :goto_0
    const-string v2, "height"

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v3

    .line 471
    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 473
    :try_start_0
    invoke-static {}, Landroid/media/MediaCodecList;->getCodecCount()I

    move-result v4
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move v5, v3

    :goto_2
    if-ge v5, v4, :cond_6

    .line 480
    invoke-static {v5}, Landroid/media/MediaCodecList;->getCodecInfoAt(I)Landroid/media/MediaCodecInfo;

    move-result-object v6

    .line 481
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v7

    xor-int/lit8 v8, p2, 0x1

    if-ne v7, v8, :cond_2

    goto :goto_5

    .line 485
    :cond_2
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v7

    .line 486
    array-length v8, v7

    move v9, v3

    :goto_3
    if-ge v9, v8, :cond_5

    aget-object v10, v7, v9

    .line 487
    invoke-virtual {v10, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_3

    goto :goto_4

    .line 490
    :cond_3
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v10

    if-eqz p2, :cond_4

    if-lez v1, :cond_4

    if-lez p1, :cond_4

    .line 494
    invoke-virtual {v6, v0}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v11

    invoke-virtual {v11}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v11

    if-eqz v11, :cond_4

    .line 495
    invoke-virtual {v11, v1, p1}, Landroid/media/MediaCodecInfo$VideoCapabilities;->isSizeSupported(II)Z

    move-result v11

    if-nez v11, :cond_4

    goto :goto_4

    .line 503
    :cond_4
    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_5
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_6
    return-object v2

    :catch_0
    move-exception p1

    .line 475
    const-string p2, "GeckoRemoteCodec"

    const-string v0, "Failed retrieving codec count finding matching codec names"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v2
.end method

.method private reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 588
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 591
    :cond_0
    :try_start_0
    iget-object p2, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    sget-object v0, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p2, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks;->onError(Z)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 595
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :catch_1
    return-void
.end method

.method private setupAdaptivePlayback(Lorg/mozilla/gecko/media/AsyncCodec;Landroid/media/MediaFormat;)V
    .locals 1

    .line 545
    const-string v0, "mime"

    .line 546
    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/AsyncCodec;->isAdaptivePlaybackSupported(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/Codec;->mIsAdaptivePlaybackSupported:Z

    .line 547
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/Codec;->mIsAdaptivePlaybackSupported:Z

    if-eqz p1, :cond_0

    .line 552
    const-string p1, "max-width"

    const/16 v0, 0x780

    invoke-virtual {p2, p1, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 553
    const-string p1, "max-height"

    const/16 v0, 0x438

    invoke-virtual {p2, p1, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized binderDied()V
    .locals 2

    monitor-enter p0

    .line 384
    :try_start_0
    const-string v0, "GeckoRemoteCodec"

    const-string v1, "Callbacks is dead"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 386
    :try_start_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/Codec;->release()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 390
    :catch_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public declared-synchronized configure(Lorg/mozilla/gecko/media/FormatParam;Lorg/mozilla/gecko/gfx/GeckoSurface;ILjava/lang/String;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "invalid MIME type: "

    monitor-enter p0

    .line 396
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 397
    :try_start_1
    const-string p1, "GeckoRemoteCodec"

    const-string p2, "FAIL: callbacks must be set before calling configure()"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 398
    monitor-exit p0

    return v2

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v3, p0

    goto/16 :goto_5

    .line 401
    :cond_0
    :try_start_2
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_1

    .line 405
    :try_start_3
    invoke-interface {v1}, Lorg/mozilla/gecko/media/AsyncCodec;->release()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 412
    :cond_1
    :try_start_4
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/FormatParam;->asFormat()Landroid/media/MediaFormat;

    move-result-object v5

    .line 413
    const-string p1, "mime"

    invoke-virtual {v5, p1}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 414
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_3

    :cond_2
    const/4 v0, 0x1

    if-ne p3, v0, :cond_3

    move v1, v0

    goto :goto_0

    :cond_3
    move v1, v2

    .line 420
    :goto_0
    invoke-direct {p0, v5, v1}, Lorg/mozilla/gecko/media/Codec;->findMatchingCodecNames(Landroid/media/MediaFormat;Z)Ljava/util/List;

    move-result-object v1

    .line 421
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 v9, 0x0

    if-eqz p2, :cond_4

    .line 424
    :try_start_5
    invoke-virtual {p2}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getSurface()Landroid/view/Surface;

    move-result-object v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object v6, v3

    move v7, p3

    move-object v8, p4

    move-object v3, p0

    goto :goto_2

    :cond_4
    move-object v6, v9

    move-object v3, p0

    move v7, p3

    move-object v8, p4

    .line 423
    :goto_2
    :try_start_6
    invoke-direct/range {v3 .. v8}, Lorg/mozilla/gecko/media/Codec;->configureCodec(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/view/Surface;ILjava/lang/String;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object p3

    if-nez p3, :cond_5

    .line 426
    const-string p3, "GeckoRemoteCodec"

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "unable to configure "

    invoke-virtual {p4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ". Try next."

    invoke-virtual {p4, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move p3, v7

    move-object p4, v8

    goto :goto_1

    .line 429
    :cond_5
    const-string p4, "OMX.google."

    invoke-virtual {v4, p4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p4

    xor-int/2addr p4, v0

    iput-boolean p4, v3, Lorg/mozilla/gecko/media/Codec;->mIsHardwareAccelerated:Z

    .line 430
    iput-object p3, v3, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    if-ne v7, v0, :cond_7

    .line 432
    const-string/jumbo p3, "width"

    invoke-virtual {v5, p3}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_7

    .line 433
    iget-object p3, v3, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {p3}, Lorg/mozilla/gecko/media/AsyncCodec;->getInputFormat()Landroid/media/MediaFormat;

    move-result-object p3

    if-eqz p3, :cond_7

    .line 435
    const-string p4, "stride"

    invoke-virtual {p3, p4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_6

    .line 436
    const-string p4, "stride"

    const-string v1, "stride"

    invoke-virtual {p3, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v5, p4, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 438
    :cond_6
    const-string p4, "slice-height"

    invoke-virtual {p3, p4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_7

    .line 439
    const-string p4, "slice-height"

    const-string v1, "slice-height"

    .line 440
    invoke-virtual {p3, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p3

    .line 439
    invoke-virtual {v5, p4, p3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 444
    :cond_7
    new-instance p3, Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-direct {p3, p0, v9}, Lorg/mozilla/gecko/media/Codec$InputProcessor;-><init>(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec-IA;)V

    iput-object p3, v3, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    if-eqz p2, :cond_8

    move v2, v0

    .line 446
    :cond_8
    new-instance p3, Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-direct {p3, p0, v2, v9}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;-><init>(Lorg/mozilla/gecko/media/Codec;ZLorg/mozilla/gecko/media/Codec-IA;)V

    iput-object p3, v3, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    .line 447
    new-instance p3, Lorg/mozilla/gecko/media/SamplePool;

    invoke-direct {p3, v4, v2}, Lorg/mozilla/gecko/media/SamplePool;-><init>(Ljava/lang/String;Z)V

    iput-object p3, v3, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

    if-eqz v2, :cond_9

    .line 449
    iget-object p3, v3, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/media/AsyncCodec;->isTunneledPlaybackSupported(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, v3, Lorg/mozilla/gecko/media/Codec;->mIsTunneledPlaybackSupported:Z

    .line 450
    iput-object p2, v3, Lorg/mozilla/gecko/media/Codec;->mSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 455
    :cond_9
    monitor-exit p0

    return v0

    :cond_a
    move-object v3, p0

    .line 458
    monitor-exit p0

    return v2

    :cond_b
    :goto_3
    move-object v3, p0

    .line 415
    :try_start_7
    const-string p2, "GeckoRemoteCodec"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 416
    monitor-exit p0

    return v2

    :catchall_1
    move-exception v0

    move-object v3, p0

    :goto_4
    move-object p1, v0

    :goto_5
    :try_start_8
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw p1

    :catchall_2
    move-exception v0

    goto :goto_4
.end method

.method public declared-synchronized dequeueInput(I)Lorg/mozilla/gecko/media/Sample;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 639
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$monAllocate(Lorg/mozilla/gecko/media/Codec$InputProcessor;I)Lorg/mozilla/gecko/media/Sample;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 642
    :try_start_1
    new-instance v0, Landroid/os/RemoteException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized flush()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 620
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V

    .line 621
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V

    .line 623
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/AsyncCodec;->flush()V

    .line 627
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V

    .line 628
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V

    .line 629
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/AsyncCodec;->resumeReceivingInputs()V

    .line 630
    iget-wide v0, p0, Lorg/mozilla/gecko/media/Codec;->mSession:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/gecko/media/Codec;->mSession:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 632
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 634
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public declared-synchronized getInputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 1

    monitor-enter p0

    .line 648
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 649
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 651
    :cond_0
    :try_start_1
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/SamplePool;->getInputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 1

    monitor-enter p0

    .line 656
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 657
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 659
    :cond_0
    :try_start_1
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/SamplePool;->getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized isAdaptivePlaybackSupported()Z
    .locals 1

    monitor-enter p0

    .line 559
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsAdaptivePlaybackSupported:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized isHardwareAccelerated()Z
    .locals 1

    monitor-enter p0

    .line 564
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsHardwareAccelerated:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized isTunneledPlaybackSupported()Z
    .locals 1

    monitor-enter p0

    .line 569
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsTunneledPlaybackSupported:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized queueInput(Lorg/mozilla/gecko/media/Sample;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 665
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$monSample(Lorg/mozilla/gecko/media/Codec$InputProcessor;Lorg/mozilla/gecko/media/Sample;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 669
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 667
    :try_start_1
    new-instance v0, Landroid/os/RemoteException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized release()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 696
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V

    .line 697
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V

    .line 699
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/AsyncCodec;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 701
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V

    :goto_0
    const/4 v0, 0x0

    .line 703
    iput-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    .line 704
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SamplePool;->reset()V

    .line 705
    iput-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

    .line 706
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    invoke-interface {v1}, Lorg/mozilla/gecko/media/ICodecCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 707
    iput-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    .line 708
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec;->mSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    if-eqz v1, :cond_0

    .line 709
    invoke-virtual {v1}, Lorg/mozilla/gecko/gfx/GeckoSurface;->release()V

    .line 710
    iput-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 712
    :cond_0
    monitor-exit p0

    return-void

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public declared-synchronized releaseOutput(Lorg/mozilla/gecko/media/Sample;Z)V
    .locals 1

    monitor-enter p0

    .line 683
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0, p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$monRelease(Lorg/mozilla/gecko/media/Codec$OutputProcessor;Lorg/mozilla/gecko/media/Sample;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 685
    :try_start_1
    sget-object p2, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, p2, p1}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 687
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized setBitrate(I)V
    .locals 1

    monitor-enter p0

    .line 674
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/AsyncCodec;->setBitrate(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 676
    :try_start_1
    sget-object v0, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 678
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized setCallbacks(Lorg/mozilla/gecko/media/ICodecCallbacks;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 377
    :try_start_0
    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    .line 378
    invoke-interface {p1}, Lorg/mozilla/gecko/media/ICodecCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, p0, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 379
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

.method public declared-synchronized start()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 577
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V

    .line 578
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 580
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/AsyncCodec;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 582
    :try_start_2
    sget-object v1, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 584
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public declared-synchronized stop()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 605
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V

    .line 606
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V

    .line 608
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/AsyncCodec;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 610
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 612
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
