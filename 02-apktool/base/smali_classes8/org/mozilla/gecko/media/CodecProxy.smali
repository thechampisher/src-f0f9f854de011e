.class public final Lorg/mozilla/gecko/media/CodecProxy;
.super Ljava/lang/Object;
.source "CodecProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/CodecProxy$Callbacks;,
        Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;,
        Lorg/mozilla/gecko/media/CodecProxy$NativeCallbacks;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final INVALID_SESSION:J = -0x1L
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRemoteCodecProxy"


# instance fields
.field private mCallbacks:Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

.field private mFlushed:Z

.field private mFormat:Lorg/mozilla/gecko/media/FormatParam;

.field private mInputBuffers:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/gecko/media/SampleBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mIsEncoder:Z

.field private mOutputBuffers:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/gecko/media/SampleBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

.field private mRemote:Lorg/mozilla/gecko/media/ICodec;

.field private mRemoteDrmStubId:Ljava/lang/String;

.field private mSession:J

.field private mSurfaceOutputs:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/mozilla/gecko/media/Sample;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmOutputSurface(Lorg/mozilla/gecko/media/CodecProxy;)Lorg/mozilla/gecko/gfx/GeckoSurface;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSurfaceOutputs(Lorg/mozilla/gecko/media/CodecProxy;)Ljava/util/Queue;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetOutputBuffer(Lorg/mozilla/gecko/media/CodecProxy;I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/CodecProxy;->getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)V
    .locals 1

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFlushed:Z

    .line 41
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    .line 42
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    .line 177
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mIsEncoder:Z

    .line 178
    new-instance p1, Lorg/mozilla/gecko/media/FormatParam;

    invoke-direct {p1, p2}, Lorg/mozilla/gecko/media/FormatParam;-><init>(Landroid/media/MediaFormat;)V

    iput-object p1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    .line 179
    iput-object p3, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 180
    iput-object p5, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemoteDrmStubId:Ljava/lang/String;

    .line 181
    new-instance p1, Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

    invoke-direct {p1, p0, p4}, Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;-><init>(Lorg/mozilla/gecko/media/CodecProxy;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;)V

    iput-object p1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mCallbacks:Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

    return-void
.end method

.method public static create(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 158
    invoke-static {}, Lorg/mozilla/gecko/media/RemoteManager;->getInstance()Lorg/mozilla/gecko/media/RemoteManager;

    move-result-object v0

    move v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 159
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/gecko/media/RemoteManager;->createCodec(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;

    move-result-object p0

    return-object p0
.end method

.method public static createCodecProxy(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;
    .locals 6

    .line 168
    new-instance v0, Lorg/mozilla/gecko/media/CodecProxy;

    move v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/gecko/media/CodecProxy;-><init>(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)V

    return-object v0
.end method

.method private fillInputBuffer(ILjava/nio/ByteBuffer;II)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 290
    const-string v0, "GeckoRemoteCodecProxy"

    if-eqz p2, :cond_3

    if-nez p4, :cond_0

    goto :goto_0

    .line 295
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/SampleBuffer;

    if-nez v1, :cond_1

    .line 297
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/media/ICodec;->getInputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 299
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 303
    :cond_1
    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SampleBuffer;->capacity()I

    move-result p1

    if-lt p1, p4, :cond_2

    .line 310
    invoke-virtual {v1, p2, p3, p4}, Lorg/mozilla/gecko/media/SampleBuffer;->readFromByteBuffer(Ljava/nio/ByteBuffer;II)V

    return-void

    .line 304
    :cond_2
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "data larger than capacity: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " > "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SampleBuffer;->capacity()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 306
    const-string p2, "cannot fill input."

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 307
    throw p1

    .line 291
    :cond_3
    :goto_0
    const-string p1, "empty input"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private declared-synchronized getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 5

    const-string v0, "cannot get buffer#"

    const-string v1, "cannot get buffer#"

    monitor-enter p0

    .line 459
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 460
    const-string v0, "GeckoRemoteCodecProxy"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " from an ended codec"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 461
    monitor-exit p0

    return-object v3

    .line 464
    :cond_0
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    if-nez v1, :cond_4

    const/4 v1, -0x1

    if-ne p1, v1, :cond_1

    goto :goto_0

    .line 468
    :cond_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/SampleBuffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_2

    .line 470
    monitor-exit p0

    return-object v1

    .line 474
    :cond_2
    :try_start_2
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/media/ICodec;->getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_3

    .line 480
    :try_start_3
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 483
    :cond_3
    monitor-exit p0

    return-object v0

    :catch_0
    move-exception v1

    .line 476
    :try_start_4
    const-string v2, "GeckoRemoteCodecProxy"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 477
    monitor-exit p0

    return-object v3

    .line 465
    :cond_4
    :goto_0
    monitor-exit p0

    return-object v3

    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method private resetBuffers()V
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 353
    :goto_0
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 354
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/media/SampleBuffer;

    invoke-virtual {v2}, Lorg/mozilla/gecko/media/SampleBuffer;->dispose()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 356
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 357
    :goto_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 358
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/SampleBuffer;

    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SampleBuffer;->dispose()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 360
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method private sendInput(Lorg/mozilla/gecko/media/Sample;)J
    .locals 3

    .line 315
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/ICodec;->queueInput(Lorg/mozilla/gecko/media/Sample;)V

    if-eqz p1, :cond_0

    .line 317
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V

    const/4 v0, 0x0

    .line 318
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFlushed:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 324
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSession:J

    return-wide v0

    :catch_0
    move-exception v0

    .line 321
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fail to queue input:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "GeckoRemoteCodecProxy"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public static setCryptoPatternIfNeeded(Landroid/media/MediaCodec$CryptoInfo;II)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 497
    invoke-static {}, Lorg/mozilla/gecko/media/CodecProxy;->supportsCBCS()Z

    move-result v0

    if-eqz v0, :cond_1

    if-gtz p1, :cond_0

    if-lez p2, :cond_1

    .line 498
    :cond_0
    new-instance v0, Landroid/media/MediaCodec$CryptoInfo$Pattern;

    invoke-direct {v0, p1, p2}, Landroid/media/MediaCodec$CryptoInfo$Pattern;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/media/MediaCodec$CryptoInfo;->setPattern(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static supportsCBCS()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 490
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public GetInputFormatStride()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 137
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/FormatParam;->asFormat()Landroid/media/MediaFormat;

    move-result-object v0

    const-string v1, "stride"

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 138
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/FormatParam;->asFormat()Landroid/media/MediaFormat;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public GetInputFormatYPlaneHeight()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 145
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/FormatParam;->asFormat()Landroid/media/MediaFormat;

    move-result-object v0

    const-string v1, "slice-height"

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 146
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/FormatParam;->asFormat()Landroid/media/MediaFormat;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method deinit()Z
    .locals 1

    .line 206
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->stop()V

    .line 207
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->release()V

    const/4 v0, 0x0

    .line 208
    iput-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 211
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public declared-synchronized flush()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 329
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFlushed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 330
    monitor-exit p0

    return v1

    .line 332
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 333
    const-string v0, "GeckoRemoteCodecProxy"

    const-string v1, "cannot flush an ended codec"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 334
    monitor-exit p0

    return v2

    .line 340
    :cond_1
    :try_start_2
    invoke-direct {p0}, Lorg/mozilla/gecko/media/CodecProxy;->resetBuffers()V

    .line 341
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->flush()V

    .line 342
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFlushed:Z
    :try_end_2
    .catch Landroid/os/DeadObjectException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 349
    monitor-exit p0

    return v1

    :catch_0
    move-exception v0

    .line 346
    :try_start_3
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 347
    monitor-exit p0

    return v2

    .line 344
    :catch_1
    monitor-exit p0

    return v2

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method init(Lorg/mozilla/gecko/media/ICodec;)Z
    .locals 5

    const/4 v0, 0x0

    .line 186
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mCallbacks:Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

    invoke-interface {p1, v1}, Lorg/mozilla/gecko/media/ICodec;->setCallbacks(Lorg/mozilla/gecko/media/ICodecCallbacks;)V

    .line 187
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 190
    iget-boolean v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->mIsEncoder:Z

    iget-object v4, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemoteDrmStubId:Ljava/lang/String;

    .line 187
    invoke-interface {p1, v1, v2, v3, v4}, Lorg/mozilla/gecko/media/ICodec;->configure(Lorg/mozilla/gecko/media/FormatParam;Lorg/mozilla/gecko/gfx/GeckoSurface;ILjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 194
    :cond_0
    invoke-interface {p1}, Lorg/mozilla/gecko/media/ICodec;->start()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 200
    iput-object p1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 196
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    return v0
.end method

.method public declared-synchronized input(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;)J
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 261
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const-wide/16 v1, -0x1

    if-nez v0, :cond_0

    .line 262
    const-string p1, "GeckoRemoteCodecProxy"

    const-string p2, "cannot send input to an ended codec"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    monitor-exit p0

    return-wide v1

    .line 266
    :cond_0
    :try_start_1
    iget v0, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v3, 0x4

    if-ne v0, v3, :cond_1

    .line 269
    sget-object p1, Lorg/mozilla/gecko/media/Sample;->EOS:Lorg/mozilla/gecko/media/Sample;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/CodecProxy;->sendInput(Lorg/mozilla/gecko/media/Sample;)J

    move-result-wide p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-wide p1

    .line 273
    :cond_1
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    iget v3, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-interface {v0, v3}, Lorg/mozilla/gecko/media/ICodec;->dequeueInput(I)Lorg/mozilla/gecko/media/Sample;

    move-result-object v0

    .line 274
    iget v3, v0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    iget v4, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v5, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-direct {p0, v3, p1, v4, v5}, Lorg/mozilla/gecko/media/CodecProxy;->fillInputBuffer(ILjava/nio/ByteBuffer;II)V

    .line 275
    iget-wide v3, v0, Lorg/mozilla/gecko/media/Sample;->session:J

    iput-wide v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSession:J

    .line 276
    invoke-virtual {v0, p2, p3}, Lorg/mozilla/gecko/media/Sample;->set(Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;)Lorg/mozilla/gecko/media/Sample;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/CodecProxy;->sendInput(Lorg/mozilla/gecko/media/Sample;)J

    move-result-wide p1
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-wide p1

    :catch_0
    move-exception p1

    .line 280
    :try_start_3
    const-string p2, "GeckoRemoteCodecProxy"

    const-string p3, "fail to copy input data."

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 282
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/CodecProxy;->sendInput(Lorg/mozilla/gecko/media/Sample;)J

    goto :goto_1

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    .line 278
    :goto_0
    const-string p2, "GeckoRemoteCodecProxy"

    const-string p3, "fail to dequeue input buffer"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 284
    :goto_1
    monitor-exit p0

    return-wide v1

    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method public declared-synchronized isAdaptivePlaybackSupported()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 218
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 219
    const-string v0, "GeckoRemoteCodecProxy"

    const-string v2, "cannot check isAdaptivePlaybackSupported with an ended codec"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 220
    monitor-exit p0

    return v1

    .line 223
    :cond_0
    :try_start_1
    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->isAdaptivePlaybackSupported()Z

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    :catch_0
    move-exception v0

    .line 225
    :try_start_2
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 226
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public declared-synchronized isHardwareAccelerated()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 232
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 233
    const-string v0, "GeckoRemoteCodecProxy"

    const-string v2, "cannot check isHardwareAccelerated with an ended codec"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 234
    monitor-exit p0

    return v1

    .line 237
    :cond_0
    :try_start_1
    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->isHardwareAccelerated()Z

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    :catch_0
    move-exception v0

    .line 239
    :try_start_2
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 240
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public declared-synchronized isTunneledPlaybackSupported()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 246
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 247
    const-string v0, "GeckoRemoteCodecProxy"

    const-string v2, "cannot check isTunneledPlaybackSupported with an ended codec"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 248
    monitor-exit p0

    return v1

    .line 251
    :cond_0
    :try_start_1
    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->isTunneledPlaybackSupported()Z

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    :catch_0
    move-exception v0

    .line 253
    :try_start_2
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 254
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public release()Z
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-string v0, "release codec when "

    .line 365
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mCallbacks:Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

    invoke-static {v1}, Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;->-$$Nest$msetCodecProxyReleased(Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;)V

    .line 366
    monitor-enter p0

    .line 367
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 368
    const-string v0, "GeckoRemoteCodecProxy"

    const-string v1, "codec already ended"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    monitor-exit p0

    return v2

    .line 375
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 378
    const-string v1, "GeckoRemoteCodecProxy"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " output buffers unhandled"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 380
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/Sample;

    .line 381
    iget-object v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v3, v1, v2}, Lorg/mozilla/gecko/media/ICodec;->releaseOutput(Lorg/mozilla/gecko/media/Sample;Z)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 384
    :try_start_2
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 386
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    .line 389
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/gecko/media/CodecProxy;->resetBuffers()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v0, 0x0

    .line 392
    :try_start_3
    invoke-static {}, Lorg/mozilla/gecko/media/RemoteManager;->getInstance()Lorg/mozilla/gecko/media/RemoteManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lorg/mozilla/gecko/media/RemoteManager;->releaseCodec(Lorg/mozilla/gecko/media/CodecProxy;)V
    :try_end_3
    .catch Landroid/os/DeadObjectException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 399
    :try_start_4
    monitor-exit p0

    return v2

    :catch_1
    move-exception v1

    .line 396
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 397
    monitor-exit p0

    return v0

    .line 394
    :catch_2
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    .line 400
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method public declared-synchronized releaseOutput(Lorg/mozilla/gecko/media/Sample;Z)Z
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-string v0, "already released: "

    const-string v1, "remote fail to release output:"

    monitor-enter p0

    .line 426
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 427
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    invoke-interface {v2, p1}, Ljava/util/Queue;->remove(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 428
    iget-object p2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    if-eqz p2, :cond_0

    const-string p2, "GeckoRemoteCodecProxy"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 429
    :cond_0
    monitor-exit p0

    return v3

    .line 437
    :cond_1
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    if-nez v0, :cond_2

    .line 438
    const-string p2, "GeckoRemoteCodecProxy"

    const-string v0, "codec already ended"

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 440
    monitor-exit p0

    return v3

    .line 444
    :cond_2
    :try_start_2
    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/ICodec;->releaseOutput(Lorg/mozilla/gecko/media/Sample;Z)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 446
    :try_start_3
    const-string v0, "GeckoRemoteCodecProxy"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v4, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    invoke-virtual {p2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 449
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 451
    monitor-exit p0

    return v3

    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method reportError(Z)V
    .locals 1

    .line 455
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mCallbacks:Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;->-$$Nest$mreportError(Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;Z)V

    return-void
.end method

.method public declared-synchronized setBitrate(I)Z
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-string v0, "remote fail to set rates:"

    monitor-enter p0

    .line 405
    :try_start_0
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mIsEncoder:Z

    if-nez v1, :cond_0

    .line 406
    const-string p1, "GeckoRemoteCodecProxy"

    const-string v0, "this api is encoder-only"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 407
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 410
    :cond_0
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 411
    const-string p1, "GeckoRemoteCodecProxy"

    const-string v0, "codec already ended"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 412
    monitor-exit p0

    return v2

    .line 416
    :cond_1
    :try_start_2
    invoke-interface {v1, p1}, Lorg/mozilla/gecko/media/ICodec;->setBitrate(I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 418
    :try_start_3
    const-string v3, "GeckoRemoteCodecProxy"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 421
    :goto_0
    monitor-exit p0

    return v2

    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method
