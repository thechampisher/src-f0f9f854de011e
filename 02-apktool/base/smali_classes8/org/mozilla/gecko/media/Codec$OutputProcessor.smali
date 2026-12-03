.class Lorg/mozilla/gecko/media/Codec$OutputProcessor;
.super Ljava/lang/Object;
.source "Codec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/Codec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OutputProcessor"
.end annotation


# instance fields
.field private mHasOutputCapacitySet:Z

.field private final mRenderToSurface:Z

.field private mSentOutputs:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/mozilla/gecko/media/Codec$Output;",
            ">;"
        }
    .end annotation
.end field

.field private mStopped:Z

.field final synthetic this$0:Lorg/mozilla/gecko/media/Codec;


# direct methods
.method static bridge synthetic -$$Nest$monBuffer(Lorg/mozilla/gecko/media/Codec$OutputProcessor;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->onBuffer(ILandroid/media/MediaCodec$BufferInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monFormatChanged(Lorg/mozilla/gecko/media/Codec$OutputProcessor;Landroid/media/MediaFormat;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->onFormatChanged(Landroid/media/MediaFormat;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monRelease(Lorg/mozilla/gecko/media/Codec$OutputProcessor;Lorg/mozilla/gecko/media/Sample;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->onRelease(Lorg/mozilla/gecko/media/Sample;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->start()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->stop()V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/media/Codec;Z)V
    .locals 0

    .line 251
    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 248
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mSentOutputs:Ljava/util/Queue;

    .line 252
    iput-boolean p2, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mRenderToSurface:Z

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/Codec;ZLorg/mozilla/gecko/media/Codec-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;-><init>(Lorg/mozilla/gecko/media/Codec;Z)V

    return-void
.end method

.method private isValidBuffer(I)Z
    .locals 2

    const/4 v0, 0x0

    .line 278
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v1

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/media/AsyncCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mRenderToSurface:Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    return v0

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1

    :catch_0
    return v0
.end method

.method private obtainOutputSample(ILandroid/media/MediaCodec$BufferInfo;)Lorg/mozilla/gecko/media/Sample;
    .locals 3

    .line 288
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/mozilla/gecko/media/SamplePool;->obtainOutput(Landroid/media/MediaCodec$BufferInfo;)Lorg/mozilla/gecko/media/Sample;

    move-result-object v0

    .line 290
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mRenderToSurface:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 294
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v1

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/media/AsyncCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 295
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mHasOutputCapacitySet:Z

    if-nez v1, :cond_1

    .line 296
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    if-lez v1, :cond_1

    .line 298
    iget-object v2, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/media/SamplePool;->setOutputBufferSize(I)V

    const/4 v1, 0x1

    .line 299
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mHasOutputCapacitySet:Z

    .line 303
    :cond_1
    iget v1, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v1, :cond_2

    .line 305
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v1

    iget v2, v0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    .line 306
    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/media/SamplePool;->getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object v1

    iget v2, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget p2, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 307
    invoke-virtual {v1, p1, v2, p2}, Lorg/mozilla/gecko/media/SampleBuffer;->readFromByteBuffer(Ljava/nio/ByteBuffer;II)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 309
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Fail to read output buffer:"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "GeckoRemoteCodec"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-object v0
.end method

.method private declared-synchronized onBuffer(ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 3

    monitor-enter p0

    .line 256
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->isValidBuffer(I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    goto :goto_1

    .line 261
    :cond_0
    :try_start_1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->obtainOutputSample(ILandroid/media/MediaCodec$BufferInfo;)Lorg/mozilla/gecko/media/Sample;

    move-result-object v0

    .line 262
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mSentOutputs:Ljava/util/Queue;

    new-instance v2, Lorg/mozilla/gecko/media/Codec$Output;

    invoke-direct {v2, v0, p1}, Lorg/mozilla/gecko/media/Codec$Output;-><init>(Lorg/mozilla/gecko/media/Sample;I)V

    invoke-interface {v1, v2}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 263
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSession(Lorg/mozilla/gecko/media/Codec;)J

    move-result-wide v1

    iput-wide v1, v0, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 264
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCallbacks(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/ICodecCallbacks;

    move-result-object v1

    invoke-interface {v1, v0}, Lorg/mozilla/gecko/media/ICodecCallbacks;->onOutput(Lorg/mozilla/gecko/media/Sample;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 266
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 267
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lorg/mozilla/gecko/media/AsyncCodec;->releaseOutputBuffer(IZ)V

    .line 270
    :goto_0
    iget p1, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 274
    monitor-exit p0

    return-void

    .line 257
    :cond_1
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private declared-synchronized onFormatChanged(Landroid/media/MediaFormat;)V
    .locals 2

    monitor-enter p0

    .line 329
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 330
    monitor-exit p0

    return-void

    .line 333
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCallbacks(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/ICodecCallbacks;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/media/FormatParam;

    invoke-direct {v1, p1}, Lorg/mozilla/gecko/media/FormatParam;-><init>(Landroid/media/MediaFormat;)V

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/media/ICodecCallbacks;->onOutputFormatChanged(Lorg/mozilla/gecko/media/FormatParam;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 336
    :try_start_2
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 338
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private declared-synchronized onRelease(Lorg/mozilla/gecko/media/Sample;Z)V
    .locals 3

    monitor-enter p0

    .line 317
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mSentOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/Codec$Output;

    if-eqz v0, :cond_0

    .line 319
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v1

    iget v2, v0, Lorg/mozilla/gecko/media/Codec$Output;->index:I

    invoke-interface {v1, v2, p2}, Lorg/mozilla/gecko/media/AsyncCodec;->releaseOutputBuffer(IZ)V

    .line 320
    iget-object p2, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {p2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object p2

    iget-object v0, v0, Lorg/mozilla/gecko/media/Codec$Output;->sample:Lorg/mozilla/gecko/media/Sample;

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/media/SamplePool;->recycleOutput(Lorg/mozilla/gecko/media/Sample;)V

    .line 325
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 326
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

.method private declared-synchronized reset()V
    .locals 5

    monitor-enter p0

    .line 341
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mSentOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/Codec$Output;

    .line 342
    iget-object v2, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v2

    iget v3, v1, Lorg/mozilla/gecko/media/Codec$Output;->index:I

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Lorg/mozilla/gecko/media/AsyncCodec;->releaseOutputBuffer(IZ)V

    .line 343
    iget-object v2, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v2

    iget-object v1, v1, Lorg/mozilla/gecko/media/Codec$Output;->sample:Lorg/mozilla/gecko/media/Sample;

    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/media/SamplePool;->recycleOutput(Lorg/mozilla/gecko/media/Sample;)V

    goto :goto_0

    .line 345
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mSentOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 346
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private declared-synchronized start()V
    .locals 1

    monitor-enter p0

    .line 349
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 350
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 352
    :try_start_1
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 353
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

.method private declared-synchronized stop()V
    .locals 1

    monitor-enter p0

    .line 356
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 357
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 359
    :try_start_1
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z

    .line 360
    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->reset()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 361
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
