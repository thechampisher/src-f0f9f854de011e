.class public Landroidx/media3/effect/BitmapToHardwareBufferProcessor;
.super Ljava/lang/Object;
.source "BitmapToHardwareBufferProcessor.java"

# interfaces
.implements Landroidx/media3/effect/HardwareBufferFrameProcessor;


# static fields
.field private static final RELEASE_TIMEOUT:Lj$/time/Duration;


# instance fields
.field private currentBitmap:Landroid/graphics/Bitmap;

.field private currentBitmapGenerationId:I

.field private currentFrame:Landroidx/media3/effect/HardwareBufferFrame;

.field private final errorCallback:Landroidx/media3/common/util/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;"
        }
    .end annotation
.end field

.field private final errorExecutor:Ljava/util/concurrent/Executor;

.field private final hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

.field private final internalExecutor:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/16 v0, 0x1f4

    .line 55
    invoke-static {v0, v1}, Lj$/time/Duration;->ofMillis(J)Lj$/time/Duration;

    move-result-object v0

    sput-object v0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->RELEASE_TIMEOUT:Lj$/time/Duration;

    return-void
.end method

.method public constructor <init>(Landroidx/media3/effect/HardwareBufferJniWrapper;Ljava/util/concurrent/ExecutorService;Ljava/util/concurrent/Executor;Landroidx/media3/common/util/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/effect/HardwareBufferJniWrapper;",
            "Ljava/util/concurrent/ExecutorService;",
            "Ljava/util/concurrent/Executor;",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;)V"
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 91
    iput-object p2, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->internalExecutor:Ljava/util/concurrent/ExecutorService;

    .line 92
    iput-object p3, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->errorExecutor:Ljava/util/concurrent/Executor;

    .line 93
    iput-object p4, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->errorCallback:Landroidx/media3/common/util/Consumer;

    return-void
.end method

.method private static copyCpuBitmapToHardwareBuffer(Landroid/graphics/Bitmap;Landroidx/media3/effect/HardwareBufferJniWrapper;)Landroid/hardware/HardwareBuffer;
    .locals 6

    .line 216
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 217
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const/4 v3, 0x1

    const-wide/16 v4, 0x333

    const/4 v2, 0x1

    .line 215
    invoke-static/range {v0 .. v5}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(IIIIJ)Landroid/hardware/HardwareBuffer;

    move-result-object v0

    .line 225
    invoke-interface {p1, p0, v0}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeCopyBitmapToHardwareBuffer(Landroid/graphics/Bitmap;Landroid/hardware/HardwareBuffer;)Z

    move-result p0

    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    return-object v0
.end method

.method static synthetic lambda$process$1(Landroidx/media3/effect/HardwareBufferFrame;Landroidx/media3/effect/HardwareBufferFrame;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 0

    .line 172
    invoke-virtual {p0, p2}, Landroidx/media3/effect/HardwareBufferFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    const/4 p0, 0x0

    .line 176
    invoke-virtual {p1, p0}, Landroidx/media3/effect/HardwareBufferFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method

.method private releaseBuffer(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 2

    if-nez p2, :cond_0

    .line 231
    invoke-static {p1}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)V

    return-void

    .line 235
    :cond_0
    :try_start_0
    iget-object v0, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->internalExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p2, p1}, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/effect/BitmapToHardwareBufferProcessor;Landroidx/media3/common/video/SyncFenceWrapper;Landroid/hardware/HardwareBuffer;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 251
    :catch_0
    invoke-virtual {p2}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    .line 252
    invoke-static {p1}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 189
    monitor-enter p0

    .line 190
    :try_start_0
    iget-object v0, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentFrame:Landroidx/media3/effect/HardwareBufferFrame;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 191
    invoke-virtual {v0, v1}, Landroidx/media3/effect/HardwareBufferFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 192
    iput-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentFrame:Landroidx/media3/effect/HardwareBufferFrame;

    .line 193
    iput-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentBitmap:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    .line 194
    iput v0, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentBitmapGenerationId:I

    .line 196
    :cond_0
    iget-object v0, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->internalExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_1

    .line 197
    iget-object v0, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->internalExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 199
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method synthetic lambda$process$0$androidx-media3-effect-BitmapToHardwareBufferProcessor(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 0

    .line 150
    invoke-direct {p0, p1, p2}, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->releaseBuffer(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method

.method synthetic lambda$releaseBuffer$2$androidx-media3-effect-BitmapToHardwareBufferProcessor(Ljava/lang/IllegalStateException;)V
    .locals 2

    .line 242
    iget-object v0, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->errorCallback:Landroidx/media3/common/util/Consumer;

    new-instance v1, Landroidx/media3/common/VideoFrameProcessingException;

    invoke-direct {v1, p1}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {v0, v1}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method synthetic lambda$releaseBuffer$3$androidx-media3-effect-BitmapToHardwareBufferProcessor(Landroidx/media3/common/video/SyncFenceWrapper;Landroid/hardware/HardwareBuffer;)V
    .locals 3

    .line 239
    :try_start_0
    sget-object v0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->RELEASE_TIMEOUT:Lj$/time/Duration;

    invoke-virtual {p1, v0}, Landroidx/media3/common/video/SyncFenceWrapper;->await(Lj$/time/Duration;)Z

    move-result v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 244
    invoke-virtual {p1}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    .line 245
    invoke-static {p2}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 241
    :try_start_1
    iget-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->errorExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/effect/BitmapToHardwareBufferProcessor;Ljava/lang/IllegalStateException;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 244
    invoke-virtual {p1}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    .line 245
    invoke-static {p2}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)V

    return-void

    .line 244
    :goto_0
    invoke-virtual {p1}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    .line 245
    invoke-static {p2}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)V

    .line 246
    throw v0
.end method

.method public process(Landroidx/media3/effect/HardwareBufferFrame;)Landroidx/media3/effect/HardwareBufferFrame;
    .locals 6

    .line 98
    iget-object v0, p1, Landroidx/media3/effect/HardwareBufferFrame;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    if-nez v0, :cond_9

    iget-object v0, p1, Landroidx/media3/effect/HardwareBufferFrame;->internalFrame:Ljava/lang/Object;

    instance-of v0, v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 101
    :cond_0
    iget-object v0, p1, Landroidx/media3/effect/HardwareBufferFrame;->internalFrame:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 104
    monitor-enter p0

    .line 106
    :try_start_0
    iget-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->internalExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 108
    iget-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentFrame:Landroidx/media3/effect/HardwareBufferFrame;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentBitmap:Landroid/graphics/Bitmap;

    if-ne v1, v0, :cond_1

    iget v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentBitmapGenerationId:I

    .line 110
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getGenerationId()I

    move-result v3

    if-eq v1, v3, :cond_2

    .line 112
    :cond_1
    iget-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentFrame:Landroidx/media3/effect/HardwareBufferFrame;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/effect/HardwareBufferFrame;

    invoke-virtual {v1, v2}, Landroidx/media3/effect/HardwareBufferFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 113
    iput-object v2, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentFrame:Landroidx/media3/effect/HardwareBufferFrame;

    .line 116
    :cond_2
    iget-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentFrame:Landroidx/media3/effect/HardwareBufferFrame;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_8

    .line 119
    :try_start_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    const/4 v4, 0x0

    if-lt v1, v3, :cond_4

    .line 120
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    invoke-static {}, Landroidx/compose/ui/graphics/Api26Bitmap$$ExternalSyntheticApiModelOutline0;->m()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    if-ne v1, v3, :cond_3

    .line 122
    invoke-static {v0}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/graphics/Bitmap;)Landroid/hardware/HardwareBuffer;

    move-result-object v2

    goto :goto_0

    .line 126
    :cond_3
    invoke-static {}, Landroidx/compose/ui/graphics/Api26Bitmap$$ExternalSyntheticApiModelOutline0;->m()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/graphics/Bitmap;)Landroid/hardware/HardwareBuffer;

    move-result-object v2

    :cond_4
    :goto_0
    if-nez v2, :cond_6

    .line 132
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    invoke-static {}, Landroidx/compose/ui/graphics/Api26Bitmap$$ExternalSyntheticApiModelOutline0;->m()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    if-ne v1, v3, :cond_5

    .line 136
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 137
    iget-object v3, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-static {v1, v3}, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->copyCpuBitmapToHardwareBuffer(Landroid/graphics/Bitmap;Landroidx/media3/effect/HardwareBufferJniWrapper;)Landroid/hardware/HardwareBuffer;

    move-result-object v1

    goto :goto_1

    .line 140
    :cond_5
    iget-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-static {v0, v1}, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->copyCpuBitmapToHardwareBuffer(Landroid/graphics/Bitmap;Landroidx/media3/effect/HardwareBufferJniWrapper;)Landroid/hardware/HardwareBuffer;

    move-result-object v1

    :goto_1
    move-object v2, v1

    .line 144
    :cond_6
    iput-object v0, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentBitmap:Landroid/graphics/Bitmap;

    .line 146
    new-instance v1, Landroidx/media3/effect/HardwareBufferFrame$Builder;

    .line 149
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, v2}, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/effect/BitmapToHardwareBufferProcessor;Landroid/hardware/HardwareBuffer;)V

    invoke-direct {v1, v2, v3, v4}, Landroidx/media3/effect/HardwareBufferFrame$Builder;-><init>(Landroid/hardware/HardwareBuffer;Ljava/util/concurrent/Executor;Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;)V

    .line 151
    invoke-virtual {v1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->build()Landroidx/media3/effect/HardwareBufferFrame;

    move-result-object v1

    iput-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentFrame:Landroidx/media3/effect/HardwareBufferFrame;

    .line 154
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getGenerationId()I

    move-result v1

    iput v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentBitmapGenerationId:I
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catch_0
    move-exception p1

    if-eqz v2, :cond_7

    .line 159
    :try_start_2
    invoke-static {v2}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)V

    .line 161
    :cond_7
    throw p1

    .line 165
    :cond_8
    :goto_2
    iget-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->currentFrame:Landroidx/media3/effect/HardwareBufferFrame;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/effect/HardwareBufferFrame;

    invoke-virtual {v1}, Landroidx/media3/effect/HardwareBufferFrame;->retain()Landroidx/media3/effect/HardwareBufferFrame;

    move-result-object v1

    .line 166
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 168
    new-instance v2, Landroidx/media3/effect/HardwareBufferFrame$Builder;

    iget-object v3, v1, Landroidx/media3/effect/HardwareBufferFrame;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 169
    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/hardware/HardwareBuffer;

    move-result-object v3

    .line 170
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    new-instance v5, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda3;

    invoke-direct {v5, v1, p1}, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/effect/HardwareBufferFrame;Landroidx/media3/effect/HardwareBufferFrame;)V

    invoke-direct {v2, v3, v4, v5}, Landroidx/media3/effect/HardwareBufferFrame$Builder;-><init>(Landroid/hardware/HardwareBuffer;Ljava/util/concurrent/Executor;Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;)V

    iget-object v1, p1, Landroidx/media3/effect/HardwareBufferFrame;->format:Landroidx/media3/common/Format;

    .line 178
    invoke-virtual {v2, v1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setFormat(Landroidx/media3/common/Format;)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v1

    .line 179
    invoke-virtual {v1, v0}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setInternalFrame(Ljava/lang/Object;)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    iget-wide v1, p1, Landroidx/media3/effect/HardwareBufferFrame;->releaseTimeNs:J

    .line 180
    invoke-virtual {v0, v1, v2}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setReleaseTimeNs(J)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    iget-wide v1, p1, Landroidx/media3/effect/HardwareBufferFrame;->presentationTimeUs:J

    .line 181
    invoke-virtual {v0, v1, v2}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setPresentationTimeUs(J)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    iget-wide v1, p1, Landroidx/media3/effect/HardwareBufferFrame;->sequencePresentationTimeUs:J

    .line 182
    invoke-virtual {v0, v1, v2}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setSequencePresentationTimeUs(J)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    .line 183
    invoke-virtual {p1}, Landroidx/media3/effect/HardwareBufferFrame;->getMetadata()Landroidx/media3/effect/HardwareBufferFrame$Metadata;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setMetadata(Landroidx/media3/effect/HardwareBufferFrame$Metadata;)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object p1

    .line 184
    invoke-virtual {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->build()Landroidx/media3/effect/HardwareBufferFrame;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    .line 166
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    :cond_9
    :goto_3
    return-object p1
.end method
