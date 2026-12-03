.class final Lorg/mozilla/gecko/media/Codec$InputProcessor;
.super Ljava/lang/Object;
.source "Codec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/Codec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "InputProcessor"
.end annotation


# instance fields
.field private mAvailableInputBuffers:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mDequeuedSamples:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/mozilla/gecko/media/Sample;",
            ">;"
        }
    .end annotation
.end field

.field private mHasInputCapacitySet:Z

.field private mInputSamples:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/mozilla/gecko/media/Codec$Input;",
            ">;"
        }
    .end annotation
.end field

.field private mStopped:Z

.field final synthetic this$0:Lorg/mozilla/gecko/media/Codec;


# direct methods
.method static bridge synthetic -$$Nest$monAllocate(Lorg/mozilla/gecko/media/Codec$InputProcessor;I)Lorg/mozilla/gecko/media/Sample;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->onAllocate(I)Lorg/mozilla/gecko/media/Sample;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monBuffer(Lorg/mozilla/gecko/media/Codec$InputProcessor;I)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->onBuffer(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSample(Lorg/mozilla/gecko/media/Codec$InputProcessor;Lorg/mozilla/gecko/media/Sample;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->onSample(Lorg/mozilla/gecko/media/Sample;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->start()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->stop()V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/media/Codec;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mAvailableInputBuffers:Ljava/util/Queue;

    .line 70
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mDequeuedSamples:Ljava/util/Queue;

    .line 71
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mInputSamples:Ljava/util/Queue;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$InputProcessor;-><init>(Lorg/mozilla/gecko/media/Codec;)V

    return-void
.end method

.method private feedSampleToBuffer()V
    .locals 11

    .line 149
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mAvailableInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mInputSamples:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 150
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mAvailableInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 151
    invoke-direct {p0, v2}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->isValidBuffer(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mInputSamples:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/Codec$Input;

    iget-object v1, v0, Lorg/mozilla/gecko/media/Codec$Input;->sample:Lorg/mozilla/gecko/media/Sample;

    .line 156
    iget-object v0, v1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v5, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 157
    iget-object v0, v1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v7, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 158
    iget-object v4, v1, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    .line 159
    invoke-virtual {v1}, Lorg/mozilla/gecko/media/Sample;->isEOS()Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_1

    iget v0, v1, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    const/4 v8, -0x1

    if-eq v0, v8, :cond_1

    .line 160
    iget-object v0, v1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 161
    iget-object v8, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v8}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v8

    invoke-interface {v8, v2}, Lorg/mozilla/gecko/media/AsyncCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 163
    :try_start_0
    iget-object v9, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v9}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v9

    iget v10, v1, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    .line 164
    invoke-virtual {v9, v10}, Lorg/mozilla/gecko/media/SamplePool;->getInputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object v9

    iget-object v10, v1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v10, v10, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 165
    invoke-virtual {v9, v8, v10, v0}, Lorg/mozilla/gecko/media/SampleBuffer;->writeToByteBuffer(Ljava/nio/ByteBuffer;II)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move v3, v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 167
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 170
    :goto_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/media/SamplePool;->recycleInput(Lorg/mozilla/gecko/media/Sample;)V

    :cond_1
    if-eqz v4, :cond_2

    if-lez v3, :cond_2

    .line 175
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface/range {v1 .. v7}, Lorg/mozilla/gecko/media/AsyncCodec;->queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V

    goto :goto_2

    .line 177
    :cond_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v1

    move v4, v3

    const/4 v3, 0x0

    invoke-interface/range {v1 .. v7}, Lorg/mozilla/gecko/media/AsyncCodec;->queueInputBuffer(IIIJI)V

    .line 179
    :goto_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCallbacks(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/ICodecCallbacks;

    move-result-object v0

    invoke-interface {v0, v5, v6}, Lorg/mozilla/gecko/media/ICodecCallbacks;->onInputQueued(J)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_0

    :catch_1
    move-exception v0

    .line 183
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    sget-object v2, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-static {v1, v2, v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$mreportError(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V

    return-void

    :catch_2
    move-exception v0

    .line 181
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    goto/16 :goto_0

    .line 187
    :cond_3
    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->reportPendingInputs()V

    return-void
.end method

.method private isValidBuffer(I)Z
    .locals 2

    const/4 v0, 0x0

    .line 139
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v1

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/media/AsyncCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return v0
.end method

.method private declared-synchronized onAllocate(I)Lorg/mozilla/gecko/media/Sample;
    .locals 2

    monitor-enter p0

    .line 75
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/SamplePool;->obtainInput(I)Lorg/mozilla/gecko/media/Sample;

    move-result-object p1

    .line 76
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSession(Lorg/mozilla/gecko/media/Codec;)J

    move-result-wide v0

    iput-wide v0, p1, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 77
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mDequeuedSamples:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private declared-synchronized onBuffer(I)V
    .locals 3

    monitor-enter p0

    .line 118
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mStopped:Z

    if-nez v0, :cond_3

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->isValidBuffer(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 122
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mHasInputCapacitySet:Z

    if-nez v0, :cond_1

    .line 123
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/AsyncCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    if-lez v0, :cond_1

    .line 125
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/media/SamplePool;->setInputBufferSize(I)V

    const/4 v0, 0x1

    .line 126
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mHasInputCapacitySet:Z

    .line 130
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mAvailableInputBuffers:Ljava/util/Queue;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 131
    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->feedSampleToBuffer()V

    goto :goto_0

    .line 133
    :cond_2
    iget-object p1, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    sget-object v0, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "FAIL: input buffer queue is full"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0, v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$mreportError(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 135
    :goto_0
    monitor-exit p0

    return-void

    .line 119
    :cond_3
    :goto_1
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

.method private declared-synchronized onSample(Lorg/mozilla/gecko/media/Sample;)V
    .locals 4

    monitor-enter p0

    if-nez p1, :cond_0

    .line 84
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {p1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object p1

    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mDequeuedSamples:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/Sample;

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/media/SamplePool;->recycleInput(Lorg/mozilla/gecko/media/Sample;)V

    .line 85
    const-string p1, "GeckoRemoteCodec"

    const-string v0, "WARN: empty input sample"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    monitor-exit p0

    return-void

    .line 89
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->isEOS()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 90
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->queueSample(Lorg/mozilla/gecko/media/Sample;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 91
    monitor-exit p0

    return-void

    .line 94
    :cond_1
    :try_start_2
    iget-wide v0, p1, Lorg/mozilla/gecko/media/Sample;->session:J

    iget-object v2, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSession(Lorg/mozilla/gecko/media/Codec;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_2

    .line 95
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mDequeuedSamples:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/Sample;

    .line 96
    iget-object v1, p1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/media/Sample;->setBufferInfo(Landroid/media/MediaCodec$BufferInfo;)V

    .line 97
    iget-object v1, p1, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/media/Sample;->setCryptoInfo(Landroid/media/MediaCodec$CryptoInfo;)V

    .line 98
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->queueSample(Lorg/mozilla/gecko/media/Sample;)V

    .line 101
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 102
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

.method private queueSample(Lorg/mozilla/gecko/media/Sample;)V
    .locals 3

    .line 105
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mInputSamples:Ljava/util/Queue;

    new-instance v1, Lorg/mozilla/gecko/media/Codec$Input;

    invoke-direct {v1, p1}, Lorg/mozilla/gecko/media/Codec$Input;-><init>(Lorg/mozilla/gecko/media/Sample;)V

    invoke-interface {v0, v1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 106
    iget-object p1, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    sget-object v0, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "FAIL: input sample queue is full"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0, v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$mreportError(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V

    return-void

    .line 111
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->feedSampleToBuffer()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 113
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    sget-object v1, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-static {v0, v1, p1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$mreportError(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V

    return-void
.end method

.method private reportPendingInputs()V
    .locals 5

    .line 192
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mInputSamples:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/Codec$Input;

    .line 193
    iget-boolean v2, v1, Lorg/mozilla/gecko/media/Codec$Input;->reported:Z

    if-nez v2, :cond_0

    const/4 v2, 0x1

    .line 194
    iput-boolean v2, v1, Lorg/mozilla/gecko/media/Codec$Input;->reported:Z

    .line 195
    iget-object v2, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCallbacks(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/ICodecCallbacks;

    move-result-object v2

    iget-object v1, v1, Lorg/mozilla/gecko/media/Codec$Input;->sample:Lorg/mozilla/gecko/media/Sample;

    iget-object v1, v1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v3, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-interface {v2, v3, v4}, Lorg/mozilla/gecko/media/ICodecCallbacks;->onInputPending(J)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    .line 199
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    return-void
.end method

.method private declared-synchronized reset()V
    .locals 3

    monitor-enter p0

    .line 204
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mInputSamples:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/Codec$Input;

    .line 205
    iget-object v2, v1, Lorg/mozilla/gecko/media/Codec$Input;->sample:Lorg/mozilla/gecko/media/Sample;

    invoke-virtual {v2}, Lorg/mozilla/gecko/media/Sample;->isEOS()Z

    move-result v2

    if-nez v2, :cond_0

    .line 206
    iget-object v2, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v2

    iget-object v1, v1, Lorg/mozilla/gecko/media/Codec$Input;->sample:Lorg/mozilla/gecko/media/Sample;

    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/media/SamplePool;->recycleInput(Lorg/mozilla/gecko/media/Sample;)V

    goto :goto_0

    .line 209
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mInputSamples:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    .line 211
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mDequeuedSamples:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/Sample;

    .line 212
    iget-object v2, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/media/SamplePool;->recycleInput(Lorg/mozilla/gecko/media/Sample;)V

    goto :goto_1

    .line 214
    :cond_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mDequeuedSamples:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    .line 216
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mAvailableInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 217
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

    .line 220
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mStopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 221
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 223
    :try_start_1
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mStopped:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 224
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

    .line 227
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mStopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 228
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 230
    :try_start_1
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$InputProcessor;->mStopped:Z

    .line 231
    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->reset()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 232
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
