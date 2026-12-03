.class final Landroidx/media3/effect/GlShaderProgramAdapter;
.super Ljava/lang/Object;
.source "GlShaderProgramAdapter.java"

# interfaces
.implements Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;
.implements Landroidx/media3/effect/GlShaderProgram$InputListener;
.implements Landroidx/media3/effect/GlShaderProgram$OutputListener;


# instance fields
.field private currentFormat:Landroidx/media3/common/Format;

.field private currentStreamDiscontinuityNumber:I

.field private downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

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

.field private final glShaderProgram:Landroidx/media3/effect/GlShaderProgram;

.field private final inFlightFrames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroidx/media3/effect/GlTextureFrame;",
            ">;"
        }
    .end annotation
.end field

.field private inputStreamEnded:Z

.field private lastQueuedMetadata:Lcom/google/common/collect/ImmutableMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final pendingOutputFrames:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Landroidx/media3/effect/GlTextureFrame;",
            ">;"
        }
    .end annotation
.end field

.field private pendingWakeupExecutor:Ljava/util/concurrent/Executor;

.field private pendingWakeupListener:Ljava/lang/Runnable;

.field private receivedEosSignal:Z

.field private shaderInputCapacity:I


# direct methods
.method public static synthetic $r8$lambda$JKotUW51MtjbZ2qCzIfWiKmmCHU(Landroidx/media3/effect/GlShaderProgramAdapter;)V
    .locals 0

    invoke-direct {p0}, Landroidx/media3/effect/GlShaderProgramAdapter;->tryQueueFramesDownstream()V

    return-void
.end method

.method public constructor <init>(Landroidx/media3/effect/GlShaderProgram;Landroidx/media3/common/GlObjectsProvider;Ljava/util/concurrent/Executor;Landroidx/media3/common/util/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/effect/GlShaderProgram;",
            "Landroidx/media3/common/GlObjectsProvider;",
            "Ljava/util/concurrent/Executor;",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;)V"
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glShaderProgram:Landroidx/media3/effect/GlShaderProgram;

    .line 82
    iput-object p2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 83
    iput-object p3, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glExecutor:Ljava/util/concurrent/Executor;

    .line 84
    iput-object p4, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->errorConsumer:Landroidx/media3/common/util/Consumer;

    .line 88
    invoke-interface {p1, p0}, Landroidx/media3/effect/GlShaderProgram;->setInputListener(Landroidx/media3/effect/GlShaderProgram$InputListener;)V

    .line 89
    invoke-interface {p1, p0}, Landroidx/media3/effect/GlShaderProgram;->setOutputListener(Landroidx/media3/effect/GlShaderProgram$OutputListener;)V

    .line 90
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object p2

    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p3, Landroidx/media3/effect/GlShaderProgramAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p3, p4}, Landroidx/media3/effect/GlShaderProgramAdapter$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/common/util/Consumer;)V

    invoke-interface {p1, p2, p3}, Landroidx/media3/effect/GlShaderProgram;->setErrorListener(Ljava/util/concurrent/Executor;Landroidx/media3/effect/GlShaderProgram$ErrorListener;)V

    .line 91
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inFlightFrames:Ljava/util/Map;

    .line 92
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingOutputFrames:Ljava/util/Queue;

    const/4 p1, -0x1

    .line 93
    iput p1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->currentStreamDiscontinuityNumber:I

    return-void
.end method

.method private flushInternal()V
    .locals 2

    const/4 v0, 0x0

    .line 243
    iput v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->shaderInputCapacity:I

    .line 244
    invoke-direct {p0}, Landroidx/media3/effect/GlShaderProgramAdapter;->releasePendingFrames()V

    .line 245
    iget-object v1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glShaderProgram:Landroidx/media3/effect/GlShaderProgram;

    invoke-interface {v1}, Landroidx/media3/effect/GlShaderProgram;->flush()V

    .line 246
    iput-boolean v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->receivedEosSignal:Z

    return-void
.end method

.method private maybeInvokePendingWakeupListener()V
    .locals 3

    .line 224
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingWakeupListener:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 229
    iput-object v2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingWakeupListener:Ljava/lang/Runnable;

    .line 230
    iput-object v2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    .line 231
    new-instance v2, Landroidx/media3/effect/GlShaderProgramAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Landroidx/media3/effect/GlShaderProgramAdapter$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/effect/GlShaderProgramAdapter;Ljava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private releasePendingFrames()V
    .locals 3

    .line 250
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inFlightFrames:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 251
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inFlightFrames:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/effect/GlTextureFrame;

    .line 252
    invoke-virtual {v2, v1}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    goto :goto_0

    .line 254
    :cond_0
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inFlightFrames:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 256
    :cond_1
    :goto_1
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingOutputFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 257
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingOutputFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/effect/GlTextureFrame;

    invoke-virtual {v0, v1}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    goto :goto_1

    .line 259
    :cond_2
    iput-object v1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingWakeupListener:Ljava/lang/Runnable;

    .line 260
    iput-object v1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    .line 261
    iput-object v1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->currentFormat:Landroidx/media3/common/Format;

    const/4 v0, 0x0

    .line 262
    iput-boolean v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inputStreamEnded:Z

    .line 263
    iput-object v1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->lastQueuedMetadata:Lcom/google/common/collect/ImmutableMap;

    return-void
.end method

.method private tryQueueFramesDownstream()V
    .locals 4

    .line 268
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    :goto_0
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingOutputFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 270
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingOutputFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/effect/GlTextureFrame;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/effect/GlTextureFrame;

    .line 272
    :try_start_0
    iget-object v1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    iget-object v2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroidx/media3/effect/GlShaderProgramAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Landroidx/media3/effect/GlShaderProgramAdapter$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/effect/GlShaderProgramAdapter;)V

    .line 273
    invoke-interface {v1, v0, v2, v3}, Landroidx/media3/effect/GlTextureFrameConsumer;->queue(Landroidx/media3/effect/GlTextureFrame;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 276
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingOutputFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 281
    :goto_1
    iget-object v1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->errorConsumer:Landroidx/media3/common/util/Consumer;

    invoke-static {v0}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object v0

    invoke-interface {v1, v0}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 285
    :cond_0
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingOutputFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->receivedEosSignal:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    if-eqz v0, :cond_1

    .line 286
    invoke-interface {v0}, Landroidx/media3/effect/GlTextureFrameConsumer;->signalEndOfStream()V

    :cond_1
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 216
    :try_start_0
    iget-object v1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glShaderProgram:Landroidx/media3/effect/GlShaderProgram;

    invoke-interface {v1}, Landroidx/media3/effect/GlShaderProgram;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    invoke-direct {p0}, Landroidx/media3/effect/GlShaderProgramAdapter;->releasePendingFrames()V

    .line 219
    iput-boolean v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->receivedEosSignal:Z

    return-void

    :catchall_0
    move-exception v1

    .line 218
    invoke-direct {p0}, Landroidx/media3/effect/GlShaderProgramAdapter;->releasePendingFrames()V

    .line 219
    iput-boolean v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->receivedEosSignal:Z

    .line 220
    throw v1
.end method

.method synthetic lambda$maybeInvokePendingWakeupListener$0$androidx-media3-effect-GlShaderProgramAdapter(Ljava/lang/Runnable;)V
    .locals 1

    .line 234
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 236
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->errorConsumer:Landroidx/media3/common/util/Consumer;

    invoke-static {p1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    invoke-interface {v0, p1}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public onCurrentOutputStreamEnded()V
    .locals 1

    const/4 v0, 0x1

    .line 197
    iput-boolean v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->receivedEosSignal:Z

    const/4 v0, 0x0

    .line 198
    iput-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->currentFormat:Landroidx/media3/common/Format;

    .line 199
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingOutputFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    if-eqz v0, :cond_0

    .line 200
    invoke-interface {v0}, Landroidx/media3/effect/GlTextureFrameConsumer;->signalEndOfStream()V

    .line 202
    :cond_0
    invoke-direct {p0}, Landroidx/media3/effect/GlShaderProgramAdapter;->maybeInvokePendingWakeupListener()V

    return-void
.end method

.method public onInputFrameProcessed(Landroidx/media3/common/GlTextureInfo;)V
    .locals 1

    .line 166
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inFlightFrames:Ljava/util/Map;

    iget p1, p1, Landroidx/media3/common/GlTextureInfo;->texId:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/effect/GlTextureFrame;

    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/effect/GlTextureFrame;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method

.method public onOutputFrameAvailable(Landroidx/media3/common/GlTextureInfo;J)V
    .locals 5

    .line 172
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->currentFormat:Landroidx/media3/common/Format;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/Format;

    .line 173
    new-instance v1, Landroidx/media3/effect/GlTextureFrame$Builder;

    .line 177
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    iget-object v3, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glShaderProgram:Landroidx/media3/effect/GlShaderProgram;

    .line 178
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Landroidx/media3/effect/GlShaderProgramAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v4, v3}, Landroidx/media3/effect/GlShaderProgramAdapter$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/effect/GlShaderProgram;)V

    invoke-direct {v1, p1, v2, v4}, Landroidx/media3/effect/GlTextureFrame$Builder;-><init>(Landroidx/media3/common/GlTextureInfo;Ljava/util/concurrent/Executor;Landroidx/media3/common/util/Consumer;)V

    .line 180
    invoke-virtual {v1, p2, p3}, Landroidx/media3/effect/GlTextureFrame$Builder;->setPresentationTimeUs(J)Landroidx/media3/effect/GlTextureFrame$Builder;

    move-result-object p2

    .line 183
    invoke-virtual {v0}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object p3

    iget v0, p1, Landroidx/media3/common/GlTextureInfo;->width:I

    .line 185
    invoke-virtual {p3, v0}, Landroidx/media3/common/Format$Builder;->setWidth(I)Landroidx/media3/common/Format$Builder;

    move-result-object p3

    iget p1, p1, Landroidx/media3/common/GlTextureInfo;->height:I

    .line 186
    invoke-virtual {p3, p1}, Landroidx/media3/common/Format$Builder;->setHeight(I)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    .line 187
    invoke-virtual {p1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object p1

    .line 181
    invoke-virtual {p2, p1}, Landroidx/media3/effect/GlTextureFrame$Builder;->setFormat(Landroidx/media3/common/Format;)Landroidx/media3/effect/GlTextureFrame$Builder;

    move-result-object p1

    iget-object p2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->lastQueuedMetadata:Lcom/google/common/collect/ImmutableMap;

    .line 188
    invoke-static {p2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    invoke-virtual {p1, p2}, Landroidx/media3/effect/GlTextureFrame$Builder;->setMetadata(Ljava/util/Map;)Landroidx/media3/effect/GlTextureFrame$Builder;

    move-result-object p1

    .line 189
    invoke-virtual {p1}, Landroidx/media3/effect/GlTextureFrame$Builder;->build()Landroidx/media3/effect/GlTextureFrame;

    move-result-object p1

    .line 191
    iget-object p2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingOutputFrames:Ljava/util/Queue;

    invoke-interface {p2, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 192
    invoke-direct {p0}, Landroidx/media3/effect/GlShaderProgramAdapter;->tryQueueFramesDownstream()V

    return-void
.end method

.method public onReadyToAcceptInputFrame()V
    .locals 1

    .line 159
    iget v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->shaderInputCapacity:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->shaderInputCapacity:I

    .line 160
    invoke-direct {p0}, Landroidx/media3/effect/GlShaderProgramAdapter;->maybeInvokePendingWakeupListener()V

    return-void
.end method

.method public queue(Landroidx/media3/effect/GlTextureFrame;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z
    .locals 5

    .line 105
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string/jumbo v2, "wakeupListener must not be executed on a direct executor"

    .line 104
    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 111
    invoke-virtual {p1}, Landroidx/media3/effect/GlTextureFrame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object v0

    const/4 v2, -0x1

    .line 112
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "KEY_FRAME_DISCONTINUITY_NUMBER"

    invoke-virtual {v0, v4, v3}, Lcom/google/common/collect/ImmutableMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 110
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, v2, :cond_1

    .line 115
    iget v2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->currentStreamDiscontinuityNumber:I

    if-le v2, v0, :cond_0

    const/4 p2, 0x0

    .line 117
    invoke-virtual {p1, p2}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    return v1

    :cond_0
    if-ge v2, v0, :cond_1

    .line 123
    invoke-direct {p0}, Landroidx/media3/effect/GlShaderProgramAdapter;->flushInternal()V

    .line 124
    iput v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->currentStreamDiscontinuityNumber:I

    .line 128
    :cond_1
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->currentFormat:Landroidx/media3/common/Format;

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 129
    iget-object v0, p1, Landroidx/media3/effect/GlTextureFrame;->format:Landroidx/media3/common/Format;

    iput-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->currentFormat:Landroidx/media3/common/Format;

    .line 130
    iput-boolean v2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inputStreamEnded:Z

    .line 132
    :cond_2
    iget-object v0, p1, Landroidx/media3/effect/GlTextureFrame;->format:Landroidx/media3/common/Format;

    iget-object v3, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->currentFormat:Landroidx/media3/common/Format;

    invoke-virtual {v0, v3}, Landroidx/media3/common/Format;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 133
    iput-object p3, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingWakeupListener:Ljava/lang/Runnable;

    .line 134
    iput-object p2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    .line 135
    iget-boolean p1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inputStreamEnded:Z

    if-nez p1, :cond_3

    .line 136
    iput-boolean v1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inputStreamEnded:Z

    .line 137
    iget-object p1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glShaderProgram:Landroidx/media3/effect/GlShaderProgram;

    invoke-interface {p1}, Landroidx/media3/effect/GlShaderProgram;->signalEndOfCurrentInputStream()V

    :cond_3
    return v2

    .line 142
    :cond_4
    iget v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->shaderInputCapacity:I

    if-lez v0, :cond_5

    sub-int/2addr v0, v1

    .line 143
    iput v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->shaderInputCapacity:I

    .line 144
    iget-object p2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inFlightFrames:Ljava/util/Map;

    iget-object p3, p1, Landroidx/media3/effect/GlTextureFrame;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    iget p3, p3, Landroidx/media3/common/GlTextureInfo;->texId:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    invoke-virtual {p1}, Landroidx/media3/effect/GlTextureFrame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object p2

    iput-object p2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->lastQueuedMetadata:Lcom/google/common/collect/ImmutableMap;

    .line 146
    iget-object p2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glShaderProgram:Landroidx/media3/effect/GlShaderProgram;

    iget-object p3, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    iget-object v0, p1, Landroidx/media3/effect/GlTextureFrame;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    iget-wide v2, p1, Landroidx/media3/effect/GlTextureFrame;->presentationTimeUs:J

    invoke-interface {p2, p3, v0, v2, v3}, Landroidx/media3/effect/GlShaderProgram;->queueInputFrame(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/common/GlTextureInfo;J)V

    return v1

    .line 151
    :cond_5
    iput-object p3, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingWakeupListener:Ljava/lang/Runnable;

    .line 152
    iput-object p2, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    return v2
.end method

.method public setOutput(Landroidx/media3/effect/GlTextureFrameConsumer;)V
    .locals 1

    .line 98
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inFlightFrames:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 99
    iput-object p1, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->downstreamConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    return-void
.end method

.method public signalEndOfStream()V
    .locals 1

    .line 207
    iget-boolean v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inputStreamEnded:Z

    if-nez v0, :cond_0

    .line 208
    iget-object v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->glShaderProgram:Landroidx/media3/effect/GlShaderProgram;

    invoke-interface {v0}, Landroidx/media3/effect/GlShaderProgram;->signalEndOfCurrentInputStream()V

    const/4 v0, 0x1

    .line 209
    iput-boolean v0, p0, Landroidx/media3/effect/GlShaderProgramAdapter;->inputStreamEnded:Z

    :cond_0
    return-void
.end method
