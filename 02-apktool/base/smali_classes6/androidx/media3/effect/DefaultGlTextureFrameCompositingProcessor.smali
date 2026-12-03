.class final Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;
.super Ljava/lang/Object;
.source "DefaultGlTextureFrameCompositingProcessor.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;
    }
.end annotation


# instance fields
.field private final compositorGlProgram:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;

.field private final downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

.field private final errorConsumer:Landroidx/media3/common/util/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;"
        }
    .end annotation
.end field

.field private final glExecutor:Ljava/util/concurrent/Executor;

.field private final glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

.field private inputStreamEnded:Z

.field private final lock:Ljava/lang/Object;

.field private final outputTexturePool:Landroidx/media3/effect/TexturePool;

.field private pendingOutputFrame:Landroidx/media3/effect/GlTextureFrame;

.field private pendingWakeupExecutor:Ljava/util/concurrent/Executor;

.field private pendingWakeupListener:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$oU6mhEbEFBicdDA6qZvF6k6Qifg(Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;)V
    .locals 0

    invoke-direct {p0}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->tryQueueToDownstream()V

    return-void
.end method

.method public constructor <init>(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/effect/TexturePool;Landroidx/media3/common/util/Consumer;Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;Ljava/util/concurrent/Executor;Landroidx/media3/effect/GlTextureFrameConsumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/GlObjectsProvider;",
            "Landroidx/media3/effect/TexturePool;",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;",
            "Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;",
            "Ljava/util/concurrent/Executor;",
            "Landroidx/media3/effect/GlTextureFrameConsumer;",
            ")V"
        }
    .end annotation

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput-object p1, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 108
    iput-object p2, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    .line 109
    iput-object p3, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->errorConsumer:Landroidx/media3/common/util/Consumer;

    .line 110
    iput-object p4, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->compositorGlProgram:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;

    .line 111
    iput-object p5, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->glExecutor:Ljava/util/concurrent/Executor;

    .line 112
    iput-object p6, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    .line 113
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->lock:Ljava/lang/Object;

    return-void
.end method

.method private maybeInvokeWakeupListener()V
    .locals 4

    .line 277
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 278
    :try_start_0
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingWakeupListener:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    iget-object v2, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 283
    iput-object v3, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingWakeupListener:Ljava/lang/Runnable;

    .line 284
    iput-object v3, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    .line 285
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 286
    new-instance v0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, v1}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda5;-><init>(Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;Ljava/lang/Runnable;)V

    invoke-interface {v2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 279
    :cond_1
    :goto_0
    :try_start_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 285
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static varargs stripKeys(Ljava/util/Map;[Ljava/lang/String;)Lcom/google/common/collect/ImmutableMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;[",
            "Ljava/lang/String;",
            ")",
            "Lcom/google/common/collect/ImmutableMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 298
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 299
    array-length p0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_0

    aget-object v2, p1, v1

    .line 300
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 302
    :cond_0
    invoke-static {v0}, Lcom/google/common/collect/ImmutableMap;->copyOf(Ljava/util/Map;)Lcom/google/common/collect/ImmutableMap;

    move-result-object p0

    return-object p0
.end method

.method private tryQueueToDownstream()V
    .locals 5

    .line 247
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingOutputFrame:Landroidx/media3/effect/GlTextureFrame;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 254
    :try_start_0
    iget-object v2, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    iget-object v3, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->glExecutor:Ljava/util/concurrent/Executor;

    new-instance v4, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;)V

    .line 255
    invoke-interface {v2, v0, v3, v4}, Landroidx/media3/effect/GlTextureFrameConsumer;->queue(Landroidx/media3/effect/GlTextureFrame;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    .line 266
    iput-object v1, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingOutputFrame:Landroidx/media3/effect/GlTextureFrame;

    .line 267
    invoke-direct {p0}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->maybeInvokeWakeupListener()V

    .line 268
    iget-boolean v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->inputStreamEnded:Z

    if-eqz v0, :cond_1

    .line 269
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    invoke-interface {v0}, Landroidx/media3/effect/GlTextureFrameConsumer;->signalEndOfStream()V

    :cond_1
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 258
    :goto_1
    iget-object v2, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingOutputFrame:Landroidx/media3/effect/GlTextureFrame;

    if-eqz v2, :cond_2

    .line 259
    invoke-virtual {v2, v1}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 260
    iput-object v1, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingOutputFrame:Landroidx/media3/effect/GlTextureFrame;

    .line 262
    :cond_2
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->errorConsumer:Landroidx/media3/common/util/Consumer;

    invoke-static {v0}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object v0

    invoke-interface {v1, v0}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 235
    iput-boolean v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->inputStreamEnded:Z

    const/4 v1, 0x3

    .line 236
    new-array v1, v1, [Landroidx/media3/common/util/ThrowingRunnable;

    iget-object v2, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->compositorGlProgram:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;

    .line 237
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;)V

    aput-object v3, v1, v0

    new-instance v0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;)V

    const/4 v2, 0x1

    aput-object v0, v1, v2

    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    .line 243
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/effect/TexturePool;)V

    const/4 v0, 0x2

    aput-object v2, v1, v0

    .line 236
    invoke-static {v1}, Landroidx/media3/effect/FrameProcessorUtils;->runAllAndAccumulateExceptions([Landroidx/media3/common/util/ThrowingRunnable;)V

    return-void
.end method

.method synthetic lambda$close$1$androidx-media3-effect-DefaultGlTextureFrameCompositingProcessor()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 239
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingOutputFrame:Landroidx/media3/effect/GlTextureFrame;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 240
    invoke-virtual {v0, v1}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$maybeInvokeWakeupListener$2$androidx-media3-effect-DefaultGlTextureFrameCompositingProcessor(Ljava/lang/Runnable;)V
    .locals 1

    .line 289
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 291
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->errorConsumer:Landroidx/media3/common/util/Consumer;

    invoke-static {p1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    invoke-interface {v0, p1}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method synthetic lambda$queue$0$androidx-media3-effect-DefaultGlTextureFrameCompositingProcessor(Landroidx/media3/common/GlTextureInfo;)V
    .locals 1

    .line 186
    :try_start_0
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    invoke-virtual {v0, p1}, Landroidx/media3/effect/TexturePool;->freeTexture(Landroidx/media3/common/GlTextureInfo;)V

    .line 187
    invoke-direct {p0}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->maybeInvokeWakeupListener()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 189
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->errorConsumer:Landroidx/media3/common/util/Consumer;

    invoke-static {p1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    invoke-interface {v0, p1}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public queue(Ljava/util/List;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/effect/GlTextureFrame;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/lang/Runnable;",
            ")Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 134
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 135
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingOutputFrame:Landroidx/media3/effect/GlTextureFrame;

    const/4 v2, 0x0

    if-nez v0, :cond_6

    .line 136
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v1, :cond_0

    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    .line 137
    invoke-virtual {v0}, Landroidx/media3/effect/TexturePool;->isConfigured()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    .line 138
    invoke-virtual {v0}, Landroidx/media3/effect/TexturePool;->freeTextureCount()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 146
    :cond_0
    iput-boolean v2, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->inputStreamEnded:Z

    .line 147
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 148
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/effect/GlTextureFrame;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/effect/GlTextureFrameConsumer;->queue(Landroidx/media3/effect/GlTextureFrame;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z

    move-result p1

    return p1

    .line 152
    :cond_1
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/media3/effect/GlTextureFrame;

    .line 155
    invoke-virtual {p2}, Landroidx/media3/effect/GlTextureFrame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object p3

    const-string v0, "KEY_COMPOSITOR_SETTINGS"

    invoke-virtual {p3, v0}, Lcom/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroidx/media3/common/VideoCompositorSettings;

    .line 157
    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v0}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    .line 158
    new-instance v3, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v3}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    .line 159
    iget-wide v4, p2, Landroidx/media3/effect/GlTextureFrame;->presentationTimeUs:J

    move v6, v2

    .line 160
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_2

    .line 161
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/media3/effect/GlTextureFrame;

    .line 162
    iget-object v8, v7, Landroidx/media3/effect/GlTextureFrame;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    .line 164
    invoke-virtual {v7}, Landroidx/media3/effect/GlTextureFrame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object v7

    const-string v9, "KEY_COMPOSITION_SEQUENCE_INDEX"

    invoke-virtual {v7, v9}, Lcom/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 165
    new-instance v9, Landroidx/media3/effect/GlCompositionFrame;

    .line 168
    invoke-interface {p3, v7, v4, v5}, Landroidx/media3/common/VideoCompositorSettings;->getOverlaySettings(IJ)Landroidx/media3/common/OverlaySettings;

    move-result-object v7

    invoke-direct {v9, v8, v7}, Landroidx/media3/effect/GlCompositionFrame;-><init>(Landroidx/media3/common/GlTextureInfo;Landroidx/media3/common/OverlaySettings;)V

    .line 165
    invoke-virtual {v0, v9}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 169
    new-instance v7, Landroidx/media3/common/util/Size;

    iget v9, v8, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v8, v8, Landroidx/media3/common/GlTextureInfo;->height:I

    invoke-direct {v7, v9, v8}, Landroidx/media3/common/util/Size;-><init>(II)V

    invoke-virtual {v3, v7}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 172
    :cond_2
    invoke-virtual {v3}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v3

    invoke-interface {p3, v3}, Landroidx/media3/common/VideoCompositorSettings;->getOutputSize(Ljava/util/List;)Landroidx/media3/common/util/Size;

    move-result-object p3

    const/4 v3, 0x0

    .line 175
    :try_start_0
    iget-object v6, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    iget-object v7, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 176
    invoke-virtual {p3}, Landroidx/media3/common/util/Size;->getWidth()I

    move-result v8

    invoke-virtual {p3}, Landroidx/media3/common/util/Size;->getHeight()I

    move-result p3

    .line 175
    invoke-virtual {v6, v7, v8, p3}, Landroidx/media3/effect/TexturePool;->ensureConfigured(Landroidx/media3/common/GlObjectsProvider;II)V

    .line 177
    iget-object p3, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    invoke-virtual {p3}, Landroidx/media3/effect/TexturePool;->useTexture()Landroidx/media3/common/GlTextureInfo;

    move-result-object p3
    :try_end_0
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    :try_start_1
    iget-object v6, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->compositorGlProgram:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;

    invoke-static {v6}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-interface {v6, v0, p3}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;->drawFrame(Ljava/util/List;Landroidx/media3/common/GlTextureInfo;)V

    .line 180
    new-instance v0, Landroidx/media3/effect/GlTextureFrame$Builder;

    iget-object v6, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->glExecutor:Ljava/util/concurrent/Executor;

    new-instance v7, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda4;

    invoke-direct {v7, p0}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;)V

    invoke-direct {v0, p3, v6, v7}, Landroidx/media3/effect/GlTextureFrame$Builder;-><init>(Landroidx/media3/common/GlTextureInfo;Ljava/util/concurrent/Executor;Landroidx/media3/common/util/Consumer;)V

    .line 192
    invoke-virtual {v0, v4, v5}, Landroidx/media3/effect/GlTextureFrame$Builder;->setPresentationTimeUs(J)Landroidx/media3/effect/GlTextureFrame$Builder;

    move-result-object v0

    .line 195
    invoke-virtual {p2}, Landroidx/media3/effect/GlTextureFrame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object v4

    const-string v5, "KEY_COMPOSITION_SEQUENCE_INDEX"

    const-string v6, "KEY_COMPOSITOR_SETTINGS"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 194
    invoke-static {v4, v5}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->stripKeys(Ljava/util/Map;[Ljava/lang/String;)Lcom/google/common/collect/ImmutableMap;

    move-result-object v4

    .line 193
    invoke-virtual {v0, v4}, Landroidx/media3/effect/GlTextureFrame$Builder;->setMetadata(Ljava/util/Map;)Landroidx/media3/effect/GlTextureFrame$Builder;

    move-result-object v0

    iget-object p2, p2, Landroidx/media3/effect/GlTextureFrame;->format:Landroidx/media3/common/Format;

    .line 201
    invoke-virtual {p2}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object p2

    iget v4, p3, Landroidx/media3/common/GlTextureInfo;->width:I

    .line 202
    invoke-virtual {p2, v4}, Landroidx/media3/common/Format$Builder;->setWidth(I)Landroidx/media3/common/Format$Builder;

    move-result-object p2

    iget v4, p3, Landroidx/media3/common/GlTextureInfo;->height:I

    .line 203
    invoke-virtual {p2, v4}, Landroidx/media3/common/Format$Builder;->setHeight(I)Landroidx/media3/common/Format$Builder;

    move-result-object p2

    .line 204
    invoke-virtual {p2}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object p2

    .line 198
    invoke-virtual {v0, p2}, Landroidx/media3/effect/GlTextureFrame$Builder;->setFormat(Landroidx/media3/common/Format;)Landroidx/media3/effect/GlTextureFrame$Builder;

    move-result-object p2

    .line 205
    invoke-virtual {p2}, Landroidx/media3/effect/GlTextureFrame$Builder;->build()Landroidx/media3/effect/GlTextureFrame;

    move-result-object p2

    .line 207
    iput-object p2, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingOutputFrame:Landroidx/media3/effect/GlTextureFrame;
    :try_end_1
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 214
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-ge v2, p2, :cond_3

    .line 215
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/media3/effect/GlTextureFrame;

    invoke-virtual {p2, v3}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 219
    :cond_3
    invoke-direct {p0}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->tryQueueToDownstream()V

    return v1

    :catch_0
    move-exception p2

    goto :goto_3

    :catch_1
    move-exception p2

    goto :goto_3

    :catch_2
    move-exception p2

    goto :goto_3

    :catchall_0
    move-exception p2

    goto :goto_4

    :catch_3
    move-exception p2

    goto :goto_2

    :catch_4
    move-exception p2

    goto :goto_2

    :catch_5
    move-exception p2

    :goto_2
    move-object p3, v3

    :goto_3
    if-eqz p3, :cond_4

    .line 210
    :try_start_2
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    invoke-virtual {v0, p3}, Landroidx/media3/effect/TexturePool;->freeTexture(Landroidx/media3/common/GlTextureInfo;)V

    .line 212
    :cond_4
    invoke-static {p2}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p2

    throw p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 214
    :goto_4
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    if-ge v2, p3, :cond_5

    .line 215
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroidx/media3/effect/GlTextureFrame;

    invoke-virtual {p3, v3}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 217
    :cond_5
    throw p2

    .line 139
    :cond_6
    :goto_5
    iget-object p1, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 140
    :try_start_3
    iput-object p3, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingWakeupListener:Ljava/lang/Runnable;

    .line 141
    iput-object p2, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    .line 142
    monitor-exit p1

    return v2

    :catchall_1
    move-exception p2

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p2
.end method

.method public signalEndOfStream()V
    .locals 1

    const/4 v0, 0x1

    .line 227
    iput-boolean v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->inputStreamEnded:Z

    .line 228
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->pendingOutputFrame:Landroidx/media3/effect/GlTextureFrame;

    if-nez v0, :cond_0

    .line 229
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    invoke-interface {v0}, Landroidx/media3/effect/GlTextureFrameConsumer;->signalEndOfStream()V

    :cond_0
    return-void
.end method
