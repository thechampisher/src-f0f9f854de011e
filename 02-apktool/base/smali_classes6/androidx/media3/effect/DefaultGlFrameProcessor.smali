.class public final Landroidx/media3/effect/DefaultGlFrameProcessor;
.super Ljava/lang/Object;
.source "DefaultGlFrameProcessor.java"

# interfaces
.implements Landroidx/media3/common/video/FrameProcessor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;,
        Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;
    }
.end annotation


# static fields
.field private static final DEFAULT_COMPOSITOR_CAPACITY:I = 0x2

.field public static final KEY_COMPOSITION_EFFECTS:Ljava/lang/String; = "KEY_COMPOSITION_EFFECTS"

.field public static final KEY_COMPOSITION_SEQUENCE_INDEX:Ljava/lang/String; = "KEY_COMPOSITION_SEQUENCE_INDEX"

.field public static final KEY_COMPOSITOR_SETTINGS:Ljava/lang/String; = "KEY_COMPOSITOR_SETTINGS"

.field public static final KEY_FRAME_DISCONTINUITY_NUMBER:Ljava/lang/String; = "KEY_FRAME_DISCONTINUITY_NUMBER"

.field public static final KEY_ITEM_EFFECTS:Ljava/lang/String; = "KEY_ITEM_EFFECTS"

.field private static final TAG:Ljava/lang/String; = "GlFrameProcessor"


# instance fields
.field private final activeSequenceIndices:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private closed:Z

.field private final compositingProcessor:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;

.field private final context:Landroid/content/Context;

.field private final convertedGlTextureFrames:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroidx/media3/effect/GlTextureFrame;",
            ">;"
        }
    .end annotation
.end field

.field private final errorConsumer:Landroidx/media3/common/util/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;"
        }
    .end annotation
.end field

.field private final frameAggregator:Landroidx/media3/effect/GlTextureFrameAggregator;

.field private final frameWriterGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

.field private final glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

.field private final glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

.field private final glTextureFramesQueuedDownstream:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroidx/media3/effect/GlTextureFrame;",
            ">;"
        }
    .end annotation
.end field

.field private final hardwareBufferConverter:Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;

.field private final listener:Landroidx/media3/common/video/FrameProcessor$Listener;

.field private final listenerExecutor:Ljava/util/concurrent/Executor;

.field private final lock:Ljava/lang/Object;

.field private pendingFrames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/common/video/AsyncFrame;",
            ">;"
        }
    .end annotation
.end field

.field private final postProcessingChain:Landroidx/media3/effect/GlTextureFrameProcessorChain;

.field private final preProcessingChains:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroidx/media3/effect/GlTextureFrameProcessorChain;",
            ">;"
        }
    .end annotation
.end field

.field private shouldSignalEos:Z

.field private shouldTriggerWakeupListener:Z


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;Landroidx/media3/effect/GlTextureFrameConsumer;Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;Landroidx/media3/effect/TexturePool;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V
    .locals 7

    move-object/from16 v0, p9

    .line 289
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 290
    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->context:Landroid/content/Context;

    .line 291
    iput-object p3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 292
    iput-object p2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    .line 293
    iput-object p4, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->hardwareBufferConverter:Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;

    .line 294
    iput-object p5, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->frameWriterGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    .line 295
    iput-object p8, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    .line 296
    iput-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->listener:Landroidx/media3/common/video/FrameProcessor$Listener;

    .line 297
    new-instance v3, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda5;

    invoke-direct {v3, p8, v0}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda5;-><init>(Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V

    iput-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->errorConsumer:Landroidx/media3/common/util/Consumer;

    .line 298
    new-instance p4, Ljava/util/IdentityHashMap;

    invoke-direct {p4}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {p4}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object p4

    iput-object p4, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glTextureFramesQueuedDownstream:Ljava/util/Set;

    .line 299
    new-instance p4, Landroid/util/SparseArray;

    invoke-direct {p4}, Landroid/util/SparseArray;-><init>()V

    iput-object p4, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->convertedGlTextureFrames:Landroid/util/SparseArray;

    .line 301
    new-instance v6, Landroidx/media3/effect/GlTextureFrameProcessorChain;

    move-object v0, v6

    const-string v6, "KEY_COMPOSITION_EFFECTS"

    move-object v1, p1

    move-object v2, p3

    move-object v5, p5

    move-object v4, v3

    move-object v3, p2

    invoke-direct/range {v0 .. v6}, Landroidx/media3/effect/GlTextureFrameProcessorChain;-><init>(Landroid/content/Context;Landroidx/media3/common/GlObjectsProvider;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/util/Consumer;Landroidx/media3/effect/GlTextureFrameConsumer;Ljava/lang/String;)V

    move-object v3, v4

    iput-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->postProcessingChain:Landroidx/media3/effect/GlTextureFrameProcessorChain;

    move-object v6, v0

    .line 310
    new-instance v0, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;

    move-object v5, p2

    move-object v1, p3

    move-object v4, p6

    move-object v2, p7

    invoke-direct/range {v0 .. v6}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;-><init>(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/effect/TexturePool;Landroidx/media3/common/util/Consumer;Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;Ljava/util/concurrent/Executor;Landroidx/media3/effect/GlTextureFrameConsumer;)V

    move-object v4, v3

    iput-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->compositingProcessor:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;

    .line 319
    new-instance p1, Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-direct {p1, v0, p2, v4}, Landroidx/media3/effect/GlTextureFrameAggregator;-><init>(Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/util/Consumer;)V

    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->frameAggregator:Landroidx/media3/effect/GlTextureFrameAggregator;

    .line 321
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->preProcessingChains:Landroid/util/SparseArray;

    .line 322
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->lock:Ljava/lang/Object;

    .line 323
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->activeSequenceIndices:Ljava/util/Set;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;Landroidx/media3/effect/GlTextureFrameConsumer;Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;Landroidx/media3/effect/TexturePool;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/effect/DefaultGlFrameProcessor$1;)V
    .locals 0

    .line 64
    invoke-direct/range {p0 .. p9}, Landroidx/media3/effect/DefaultGlFrameProcessor;-><init>(Landroid/content/Context;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;Landroidx/media3/effect/GlTextureFrameConsumer;Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;Landroidx/media3/effect/TexturePool;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V

    return-void
.end method

.method private convertToGlTextureFrames(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/video/AsyncFrame;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 461
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 462
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/video/AsyncFrame;

    .line 463
    iget-object v2, v1, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    .line 464
    invoke-static {v2}, Landroidx/media3/effect/DefaultGlFrameProcessor;->extractSequenceIndex(Landroidx/media3/common/video/Frame;)I

    move-result v3

    .line 465
    invoke-static {v1}, Landroidx/media3/effect/FrameProcessorUtils;->waitAndCloseFence(Landroidx/media3/common/video/AsyncFrame;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 466
    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    .line 468
    :cond_0
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->convertedGlTextureFrames:Landroid/util/SparseArray;

    iget-object v4, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->hardwareBufferConverter:Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;

    check-cast v2, Landroidx/media3/common/video/HardwareBufferFrame;

    iget-object v5, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    iget-object v6, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    iget-object v7, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->listener:Landroidx/media3/common/video/FrameProcessor$Listener;

    .line 471
    invoke-interface {v4, v2, v5, v6, v7}, Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;->convert(Landroidx/media3/common/video/HardwareBufferFrame;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)Landroidx/media3/effect/GlTextureFrame;

    move-result-object v2

    .line 470
    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/effect/GlTextureFrame;

    .line 468
    invoke-virtual {v1, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static extractSequenceIndex(Landroidx/media3/common/video/Frame;)I
    .locals 3

    .line 523
    invoke-interface {p0}, Landroidx/media3/common/video/Frame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object v0

    const-string v1, "KEY_COMPOSITION_SEQUENCE_INDEX"

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "Frame metadata must contain KEY_COMPOSITION_SEQUENCE_INDEX"

    .line 522
    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 525
    invoke-interface {p0}, Landroidx/media3/common/video/Frame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getReleaseUnqueuedFramesActions()Lcom/google/common/collect/ImmutableList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/util/ThrowingRunnable<",
            "*>;>;"
        }
    .end annotation

    .line 529
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->builder()Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 530
    :goto_0
    iget-object v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->convertedGlTextureFrames:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 531
    iget-object v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->convertedGlTextureFrames:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/effect/GlTextureFrame;

    .line 532
    iget-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glTextureFramesQueuedDownstream:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 533
    new-instance v3, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/effect/GlTextureFrame;)V

    invoke-virtual {v0, v3}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 536
    :cond_1
    new-instance v1, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda7;-><init>(Landroidx/media3/effect/DefaultGlFrameProcessor;)V

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 541
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    return-object v0
.end method

.method private handleError(Ljava/lang/Exception;)V
    .locals 3

    .line 477
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 478
    :try_start_0
    iput-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->pendingFrames:Ljava/util/List;

    .line 479
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 481
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda8;

    invoke-direct {v0, p1}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Exception;)V

    .line 482
    invoke-direct {p0}, Landroidx/media3/effect/DefaultGlFrameProcessor;->getReleaseUnqueuedFramesActions()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Landroidx/media3/common/util/ThrowingRunnable;

    invoke-virtual {v1, v2}, Lcom/google/common/collect/ImmutableList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroidx/media3/common/util/ThrowingRunnable;

    .line 480
    invoke-static {v0, v1}, Landroidx/media3/effect/FrameProcessorUtils;->runAllAndAccumulateExceptions(Landroidx/media3/common/util/Consumer;[Landroidx/media3/common/util/ThrowingRunnable;)V

    .line 483
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->convertedGlTextureFrames:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 484
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glTextureFramesQueuedDownstream:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 485
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda9;-><init>(Landroidx/media3/effect/DefaultGlFrameProcessor;Ljava/lang/Exception;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception p1

    .line 479
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method static synthetic lambda$getReleaseUnqueuedFramesActions$7(Landroidx/media3/effect/GlTextureFrame;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 533
    invoke-virtual {p0, v0}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method

.method static synthetic lambda$new$0(Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/VideoFrameProcessingException;)V
    .locals 0

    .line 297
    invoke-interface {p0, p1}, Landroidx/media3/common/video/FrameProcessor$Listener;->onError(Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method

.method static synthetic lambda$new$1(Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/VideoFrameProcessingException;)V
    .locals 1

    .line 297
    new-instance v0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda10;

    invoke-direct {v0, p1, p2}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda10;-><init>(Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/VideoFrameProcessingException;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onFramesQueued()V
    .locals 5

    .line 489
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 490
    :try_start_0
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->pendingFrames:Ljava/util/List;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glTextureFramesQueuedDownstream:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-eq v1, v2, :cond_0

    .line 491
    monitor-exit v0

    return-void

    .line 493
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 498
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->convertedGlTextureFrames:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 499
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glTextureFramesQueuedDownstream:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 500
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    .line 501
    :try_start_1
    iput-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->pendingFrames:Ljava/util/List;

    .line 502
    iget-boolean v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->shouldTriggerWakeupListener:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 503
    iput-boolean v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->shouldTriggerWakeupListener:Z

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v3

    .line 506
    :goto_0
    iget-boolean v4, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->shouldSignalEos:Z

    if-eqz v4, :cond_2

    .line 507
    iput-boolean v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->shouldSignalEos:Z

    goto :goto_1

    :cond_2
    move v2, v3

    .line 510
    :goto_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_3

    .line 512
    :goto_2
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->preProcessingChains:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v3, v1, :cond_3

    .line 513
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->preProcessingChains:Landroid/util/SparseArray;

    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/effect/GlTextureFrameProcessorChain;

    invoke-virtual {v1}, Landroidx/media3/effect/GlTextureFrameProcessorChain;->signalEndOfStream()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    if-eqz v0, :cond_4

    .line 517
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->listener:Landroidx/media3/common/video/FrameProcessor$Listener;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda11;

    invoke-direct {v2, v1}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda11;-><init>(Landroidx/media3/common/video/FrameProcessor$Listener;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_4
    return-void

    :catchall_0
    move-exception v0

    .line 510
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v1

    .line 493
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method private queueOrRetry(I)V
    .locals 9

    .line 417
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 418
    :try_start_0
    iget-boolean v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->closed:Z

    if-eqz v0, :cond_0

    .line 419
    monitor-exit v1

    return-void

    .line 421
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 422
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->convertedGlTextureFrames:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/effect/GlTextureFrame;

    if-nez v0, :cond_1

    .line 424
    const-string v0, "GlFrameProcessor"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Converted GL frame not found for sequence="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroidx/media3/common/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 429
    :cond_1
    :try_start_1
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->preProcessingChains:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/effect/GlTextureFrameProcessorChain;

    if-nez v1, :cond_2

    .line 431
    new-instance v2, Landroidx/media3/effect/GlTextureFrameProcessorChain;

    iget-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->context:Landroid/content/Context;

    iget-object v4, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    iget-object v5, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    iget-object v6, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->errorConsumer:Landroidx/media3/common/util/Consumer;

    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->frameAggregator:Landroidx/media3/effect/GlTextureFrameAggregator;

    .line 437
    invoke-virtual {v1, p1}, Landroidx/media3/effect/GlTextureFrameAggregator;->getInputConsumer(I)Landroidx/media3/effect/GlTextureFrameConsumer;

    move-result-object v7

    const-string v8, "KEY_ITEM_EFFECTS"

    invoke-direct/range {v2 .. v8}, Landroidx/media3/effect/GlTextureFrameProcessorChain;-><init>(Landroid/content/Context;Landroidx/media3/common/GlObjectsProvider;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/util/Consumer;Landroidx/media3/effect/GlTextureFrameConsumer;Ljava/lang/String;)V

    .line 439
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->preProcessingChains:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    move-object v1, v2

    .line 442
    :cond_2
    iget-object v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    new-instance v3, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, p1}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda13;-><init>(Landroidx/media3/effect/DefaultGlFrameProcessor;I)V

    .line 443
    invoke-virtual {v1, v0, v2, v3}, Landroidx/media3/effect/GlTextureFrameProcessorChain;->queue(Landroidx/media3/effect/GlTextureFrame;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 451
    iget-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glTextureFramesQueuedDownstream:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 452
    invoke-direct {p0}, Landroidx/media3/effect/DefaultGlFrameProcessor;->onFramesQueued()V
    :try_end_1
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_3
    return-void

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    :goto_0
    move-object p1, v0

    .line 455
    invoke-direct {p0, p1}, Landroidx/media3/effect/DefaultGlFrameProcessor;->handleError(Ljava/lang/Exception;)V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 421
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private submitToGlExecutor(Ljava/util/concurrent/Callable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 412
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->errorConsumer:Landroidx/media3/common/util/Consumer;

    invoke-static {p1, v0, v1}, Landroidx/media3/effect/FrameProcessorUtils;->submitToGlExecutor(Ljava/util/concurrent/Callable;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/util/Consumer;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 388
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 389
    :try_start_0
    iput-boolean v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->closed:Z

    const/4 v1, 0x0

    .line 390
    iput-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->pendingFrames:Ljava/util/List;

    .line 391
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 392
    new-instance v0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda14;-><init>(Landroidx/media3/effect/DefaultGlFrameProcessor;)V

    invoke-direct {p0, v0}, Landroidx/media3/effect/DefaultGlFrameProcessor;->submitToGlExecutor(Ljava/util/concurrent/Callable;)V

    return-void

    :catchall_0
    move-exception v1

    .line 391
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method synthetic lambda$close$4$androidx-media3-effect-DefaultGlFrameProcessor()Ljava/lang/Void;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 394
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->builder()Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v0

    .line 395
    invoke-direct {p0}, Landroidx/media3/effect/DefaultGlFrameProcessor;->getReleaseUnqueuedFramesActions()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList$Builder;->addAll(Ljava/lang/Iterable;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 396
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->hardwareBufferConverter:Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda15;

    invoke-direct {v2, v1}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda15;-><init>(Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;)V

    invoke-virtual {v0, v2}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    const/4 v1, 0x0

    move v2, v1

    .line 397
    :goto_0
    iget-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->preProcessingChains:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 398
    iget-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->preProcessingChains:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/GlTextureFrameProcessorChain;

    .line 399
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda1;

    invoke-direct {v4, v3}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/effect/GlTextureFrameProcessorChain;)V

    invoke-virtual {v0, v4}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 401
    :cond_0
    iget-object v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->frameAggregator:Landroidx/media3/effect/GlTextureFrameAggregator;

    .line 402
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda2;

    invoke-direct {v3, v2}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/effect/GlTextureFrameAggregator;)V

    invoke-virtual {v0, v3}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v2

    iget-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->compositingProcessor:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;

    .line 403
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda3;

    invoke-direct {v4, v3}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;)V

    invoke-virtual {v2, v4}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v2

    iget-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->postProcessingChain:Landroidx/media3/effect/GlTextureFrameProcessorChain;

    .line 404
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda1;

    invoke-direct {v4, v3}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/effect/GlTextureFrameProcessorChain;)V

    invoke-virtual {v2, v4}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v2

    iget-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->frameWriterGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    .line 405
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda4;

    invoke-direct {v4, v3}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/effect/GlTextureFrameConsumer;)V

    invoke-virtual {v2, v4}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 406
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    new-array v1, v1, [Landroidx/media3/common/util/ThrowingRunnable;

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/media3/common/util/ThrowingRunnable;

    invoke-static {v0}, Landroidx/media3/effect/FrameProcessorUtils;->runAllAndAccumulateExceptions([Landroidx/media3/common/util/ThrowingRunnable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method synthetic lambda$getReleaseUnqueuedFramesActions$8$androidx-media3-effect-DefaultGlFrameProcessor()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 538
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->convertedGlTextureFrames:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 539
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->glTextureFramesQueuedDownstream:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method synthetic lambda$handleError$6$androidx-media3-effect-DefaultGlFrameProcessor(Ljava/lang/Exception;)V
    .locals 1

    .line 485
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->listener:Landroidx/media3/common/video/FrameProcessor$Listener;

    invoke-static {p1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    invoke-interface {v0, p1}, Landroidx/media3/common/video/FrameProcessor$Listener;->onError(Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method

.method synthetic lambda$queue$2$androidx-media3-effect-DefaultGlFrameProcessor(Ljava/util/List;)Ljava/lang/Void;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const/4 v0, 0x0

    .line 343
    :try_start_0
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 344
    :try_start_1
    iget-boolean v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->closed:Z

    if-eqz v2, :cond_0

    .line 345
    monitor-exit v1

    return-object v0

    .line 347
    :cond_0
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 348
    :try_start_2
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->activeSequenceIndices:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    const/4 v1, 0x0

    move v2, v1

    .line 349
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 350
    iget-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->activeSequenceIndices:Ljava/util/Set;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/common/video/AsyncFrame;

    iget-object v4, v4, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    invoke-static {v4}, Landroidx/media3/effect/DefaultGlFrameProcessor;->extractSequenceIndex(Landroidx/media3/common/video/Frame;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 353
    :cond_1
    iget-object v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->frameAggregator:Landroidx/media3/effect/GlTextureFrameAggregator;

    iget-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->activeSequenceIndices:Ljava/util/Set;

    invoke-virtual {v2, v3}, Landroidx/media3/effect/GlTextureFrameAggregator;->configureSequenceIndices(Ljava/util/Set;)V

    .line 355
    invoke-direct {p0, p1}, Landroidx/media3/effect/DefaultGlFrameProcessor;->convertToGlTextureFrames(Ljava/util/List;)V

    .line 356
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 357
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/common/video/AsyncFrame;

    iget-object v2, v2, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    invoke-static {v2}, Landroidx/media3/effect/DefaultGlFrameProcessor;->extractSequenceIndex(Landroidx/media3/common/video/Frame;)I

    move-result v2

    .line 358
    invoke-direct {p0, v2}, Landroidx/media3/effect/DefaultGlFrameProcessor;->queueOrRetry(I)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_2 .. :try_end_2} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 347
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 361
    :goto_2
    invoke-direct {p0, p1}, Landroidx/media3/effect/DefaultGlFrameProcessor;->handleError(Ljava/lang/Exception;)V

    :cond_2
    return-object v0
.end method

.method synthetic lambda$queueOrRetry$5$androidx-media3-effect-DefaultGlFrameProcessor(I)V
    .locals 0

    .line 446
    invoke-direct {p0, p1}, Landroidx/media3/effect/DefaultGlFrameProcessor;->queueOrRetry(I)V

    return-void
.end method

.method synthetic lambda$signalEndOfStream$3$androidx-media3-effect-DefaultGlFrameProcessor()Ljava/lang/Void;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 373
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 374
    :try_start_0
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->pendingFrames:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 375
    iput-boolean v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->shouldSignalEos:Z

    .line 376
    monitor-exit v0

    return-object v2

    .line 378
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 379
    :goto_0
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->preProcessingChains:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 380
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->preProcessingChains:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/effect/GlTextureFrameProcessorChain;

    invoke-virtual {v1}, Landroidx/media3/effect/GlTextureFrameProcessorChain;->signalEndOfStream()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object v2

    :catchall_0
    move-exception v1

    .line 378
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public queue(Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/video/AsyncFrame;",
            ">;)Z"
        }
    .end annotation

    .line 328
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 329
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 330
    :try_start_0
    iget-boolean v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->closed:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 331
    monitor-exit v0

    return v3

    .line 333
    :cond_0
    iget-object v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->pendingFrames:Ljava/util/List;

    if-eqz v2, :cond_1

    .line 334
    iput-boolean v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->shouldTriggerWakeupListener:Z

    .line 335
    monitor-exit v0

    return v3

    .line 337
    :cond_1
    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor;->pendingFrames:Ljava/util/List;

    .line 338
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 340
    new-instance v0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda6;-><init>(Landroidx/media3/effect/DefaultGlFrameProcessor;Ljava/util/List;)V

    invoke-direct {p0, v0}, Landroidx/media3/effect/DefaultGlFrameProcessor;->submitToGlExecutor(Ljava/util/concurrent/Callable;)V

    return v1

    :catchall_0
    move-exception p1

    .line 338
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public signalEndOfStream()V
    .locals 1

    .line 371
    new-instance v0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda12;-><init>(Landroidx/media3/effect/DefaultGlFrameProcessor;)V

    invoke-direct {p0, v0}, Landroidx/media3/effect/DefaultGlFrameProcessor;->submitToGlExecutor(Ljava/util/concurrent/Callable;)V

    return-void
.end method
