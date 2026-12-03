.class final Landroidx/media3/effect/GlTextureFrameAggregator;
.super Ljava/lang/Object;
.source "GlTextureFrameAggregator.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;
    }
.end annotation


# instance fields
.field private allInputStreamsEnded:Z

.field private final compositingProcessor:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;

.field private final errorConsumer:Landroidx/media3/common/util/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;"
        }
    .end annotation
.end field

.field private final glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

.field private isClosed:Z

.field private pendingSequenceIndices:Lcom/google/common/collect/ImmutableSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final sequenceConsumers:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$wd4os5rUPJZI2wgUEoJHFv5CxiE(Landroidx/media3/effect/GlTextureFrameAggregator;)V
    .locals 0

    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->tryQueueToCompositingProcessor()V

    return-void
.end method

.method public constructor <init>(Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/util/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;",
            "Lcom/google/common/util/concurrent/ListeningExecutorService;",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;)V"
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->compositingProcessor:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;

    .line 63
    iput-object p2, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    .line 64
    iput-object p3, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->errorConsumer:Landroidx/media3/common/util/Consumer;

    .line 65
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    return-void
.end method

.method static synthetic access$1000(Landroidx/media3/effect/GlTextureFrameAggregator;)Landroidx/media3/common/util/Consumer;
    .locals 0

    .line 47
    iget-object p0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->errorConsumer:Landroidx/media3/common/util/Consumer;

    return-object p0
.end method

.method static synthetic access$400(Landroidx/media3/effect/GlTextureFrameAggregator;)Lcom/google/common/collect/ImmutableSet;
    .locals 0

    .line 47
    iget-object p0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->pendingSequenceIndices:Lcom/google/common/collect/ImmutableSet;

    return-object p0
.end method

.method static synthetic access$500(Landroidx/media3/effect/GlTextureFrameAggregator;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->isClosed:Z

    return p0
.end method

.method static synthetic access$600(Landroidx/media3/effect/GlTextureFrameAggregator;)Z
    .locals 0

    .line 47
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->isBatchPendingComposition()Z

    move-result p0

    return p0
.end method

.method static synthetic access$702(Landroidx/media3/effect/GlTextureFrameAggregator;Z)Z
    .locals 0

    .line 47
    iput-boolean p1, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->allInputStreamsEnded:Z

    return p1
.end method

.method static synthetic access$800(Landroidx/media3/effect/GlTextureFrameAggregator;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->tryQueueToCompositingProcessor()V

    return-void
.end method

.method static synthetic access$900(Landroidx/media3/effect/GlTextureFrameAggregator;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->maybeSignalEndOfStream()V

    return-void
.end method

.method private applyPendingConfiguration()V
    .locals 8

    .line 143
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->pendingSequenceIndices:Lcom/google/common/collect/ImmutableSet;

    .line 144
    iget-boolean v1, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->isClosed:Z

    if-nez v1, :cond_9

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 149
    :cond_0
    iget-object v1, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x0

    if-ltz v1, :cond_4

    .line 150
    iget-object v6, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v6, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v6

    .line 151
    iget-object v7, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v7, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    .line 152
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/google/common/collect/ImmutableSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 153
    invoke-static {v7}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$000(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 155
    invoke-static {v7}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$200(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Ljava/lang/Runnable;

    move-result-object v4

    if-nez v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 156
    invoke-static {v7, v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$002(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;Z)Z

    .line 157
    invoke-static {v7}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$100(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Landroidx/media3/effect/GlTextureFrame;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 159
    invoke-static {v7, v5}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$102(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;Landroidx/media3/effect/GlTextureFrame;)Landroidx/media3/effect/GlTextureFrame;

    .line 161
    :try_start_0
    invoke-static {v4}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v4

    invoke-direct {p0, v4}, Landroidx/media3/effect/GlTextureFrameAggregator;->releaseFrames(Ljava/util/List;)V
    :try_end_0
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v4

    goto :goto_2

    :catch_1
    move-exception v4

    .line 163
    :goto_2
    iget-object v5, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->errorConsumer:Landroidx/media3/common/util/Consumer;

    invoke-static {v4}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object v4

    invoke-interface {v5, v4}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    :cond_2
    :goto_3
    move v4, v2

    :cond_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 169
    :cond_4
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableSet;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v0

    :cond_5
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 170
    iget-object v3, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    if-nez v3, :cond_6

    .line 172
    new-instance v3, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {v3, p0, v6}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;-><init>(Landroidx/media3/effect/GlTextureFrameAggregator;I)V

    .line 173
    iget-object v6, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v6, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 175
    :cond_6
    invoke-static {v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$000(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z

    move-result v1

    .line 176
    invoke-static {v3, v2}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$002(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;Z)Z

    if-nez v1, :cond_5

    .line 178
    invoke-virtual {v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->maybeInvokeWakeupListener()V

    goto :goto_4

    .line 181
    :cond_7
    iput-object v5, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->pendingSequenceIndices:Lcom/google/common/collect/ImmutableSet;

    if-eqz v4, :cond_8

    .line 184
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->maybeSignalEndOfStream()V

    .line 186
    :cond_8
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->tryQueueToCompositingProcessor()V

    :cond_9
    :goto_5
    return-void
.end method

.method private isBatchPendingComposition()Z
    .locals 5

    .line 264
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 270
    iget-object v3, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    .line 271
    invoke-static {v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$000(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$100(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Landroidx/media3/effect/GlTextureFrame;

    move-result-object v3

    if-nez v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic lambda$releaseFrames$0(Landroidx/media3/effect/GlTextureFrame;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 295
    invoke-virtual {p0, v0}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method

.method private maybeSignalEndOfStream()V
    .locals 5

    .line 190
    iget-boolean v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->allInputStreamsEnded:Z

    if-eqz v0, :cond_0

    goto :goto_3

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 195
    :goto_0
    iget-object v3, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 196
    iget-object v3, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    .line 197
    invoke-static {v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$000(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z

    move-result v4

    if-eqz v4, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 199
    invoke-static {v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$300(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    if-lez v1, :cond_3

    if-ne v2, v1, :cond_3

    const/4 v0, 0x1

    .line 205
    iput-boolean v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->allInputStreamsEnded:Z

    .line 207
    :try_start_0
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->retrieveAndClearPendingFrames()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/media3/effect/GlTextureFrameAggregator;->releaseFrames(Ljava/util/List;)V
    :try_end_0
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 209
    :goto_1
    iget-object v1, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->errorConsumer:Landroidx/media3/common/util/Consumer;

    invoke-static {v0}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object v0

    invoke-interface {v1, v0}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    .line 211
    :goto_2
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->compositingProcessor:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;

    invoke-virtual {v0}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->signalEndOfStream()V

    :cond_3
    :goto_3
    return-void
.end method

.method private releaseFrames(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/effect/GlTextureFrame;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 292
    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v0}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 293
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 294
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/GlTextureFrame;

    .line 295
    new-instance v4, Landroidx/media3/effect/GlTextureFrameAggregator$$ExternalSyntheticLambda1;

    invoke-direct {v4, v3}, Landroidx/media3/effect/GlTextureFrameAggregator$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/effect/GlTextureFrame;)V

    invoke-virtual {v0, v4}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 297
    :cond_0
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    new-array v0, v1, [Landroidx/media3/common/util/ThrowingRunnable;

    invoke-virtual {p1, v0}, Lcom/google/common/collect/ImmutableList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroidx/media3/common/util/ThrowingRunnable;

    invoke-static {p1}, Landroidx/media3/effect/FrameProcessorUtils;->runAllAndAccumulateExceptions([Landroidx/media3/common/util/ThrowingRunnable;)V

    return-void
.end method

.method private retrieveAndClearPendingFrames()Lcom/google/common/collect/ImmutableList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/effect/GlTextureFrame;",
            ">;"
        }
    .end annotation

    .line 279
    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v0}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    const/4 v1, 0x0

    .line 280
    :goto_0
    iget-object v2, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 281
    iget-object v2, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    .line 282
    invoke-static {v2}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$100(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Landroidx/media3/effect/GlTextureFrame;

    move-result-object v3

    if-eqz v3, :cond_0

    const/4 v4, 0x0

    .line 284
    invoke-static {v2, v4}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$102(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;Landroidx/media3/effect/GlTextureFrame;)Landroidx/media3/effect/GlTextureFrame;

    .line 285
    invoke-virtual {v0, v3}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 288
    :cond_1
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    return-object v0
.end method

.method private tryQueueToCompositingProcessor()V
    .locals 5

    .line 216
    iget-boolean v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->isClosed:Z

    if-nez v0, :cond_8

    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->isBatchPendingComposition()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 219
    :cond_0
    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v0}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 220
    :goto_0
    iget-object v3, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 221
    iget-object v3, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    .line 222
    invoke-static {v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$000(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 223
    invoke-static {v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$100(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Landroidx/media3/effect/GlTextureFrame;

    move-result-object v3

    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/GlTextureFrame;

    invoke-virtual {v0, v3}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 228
    :cond_2
    :try_start_0
    iget-object v2, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->compositingProcessor:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;

    .line 230
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iget-object v3, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    new-instance v4, Landroidx/media3/effect/GlTextureFrameAggregator$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Landroidx/media3/effect/GlTextureFrameAggregator$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/effect/GlTextureFrameAggregator;)V

    .line 229
    invoke-virtual {v2, v0, v3, v4}, Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor;->queue(Ljava/util/List;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_8

    move v0, v1

    .line 244
    :goto_1
    iget-object v2, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 245
    iget-object v2, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    .line 246
    invoke-static {v2}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$000(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x0

    .line 247
    invoke-static {v2, v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$102(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;Landroidx/media3/effect/GlTextureFrame;)Landroidx/media3/effect/GlTextureFrame;

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 250
    :cond_4
    :goto_2
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    .line 251
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    .line 252
    invoke-static {v0}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$000(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 253
    invoke-virtual {v0}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->maybeInvokeWakeupListener()V

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 256
    :cond_6
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->pendingSequenceIndices:Lcom/google/common/collect/ImmutableSet;

    if-eqz v0, :cond_7

    .line 257
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->applyPendingConfiguration()V

    .line 259
    :cond_7
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->maybeSignalEndOfStream()V

    return-void

    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    .line 237
    :goto_3
    :try_start_1
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->retrieveAndClearPendingFrames()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    invoke-direct {p0, v1}, Landroidx/media3/effect/GlTextureFrameAggregator;->releaseFrames(Ljava/util/List;)V
    :try_end_1
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_5

    :catch_2
    move-exception v1

    goto :goto_4

    :catch_3
    move-exception v1

    .line 239
    :goto_4
    invoke-virtual {v0, v1}, Ljava/lang/Exception;->addSuppressed(Ljava/lang/Throwable;)V

    .line 241
    :goto_5
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_8
    :goto_6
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

    .line 130
    iget-boolean v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->isClosed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 133
    iput-boolean v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->isClosed:Z

    const/4 v0, 0x0

    .line 134
    iput-boolean v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->allInputStreamsEnded:Z

    .line 136
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->retrieveAndClearPendingFrames()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    .line 137
    iget-object v1, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 139
    invoke-direct {p0, v0}, Landroidx/media3/effect/GlTextureFrameAggregator;->releaseFrames(Ljava/util/List;)V

    return-void
.end method

.method public configureSequenceIndices(Ljava/util/Set;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 102
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 103
    iget-boolean v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->isClosed:Z

    if-eqz v0, :cond_0

    goto :goto_3

    .line 106
    :cond_0
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->isBatchPendingComposition()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    move v2, v0

    .line 110
    :goto_0
    iget-object v3, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 111
    iget-object v3, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    .line 112
    invoke-static {v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$000(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 113
    iget-object v4, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    .line 117
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-static {v3}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$100(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Landroidx/media3/effect/GlTextureFrame;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v0

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v1

    :goto_2
    const-string v4, "Sequence disappeared while its frame is still pending composition"

    .line 116
    invoke-static {v3, v4}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 122
    :cond_4
    invoke-static {p1}, Lcom/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableSet;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->pendingSequenceIndices:Lcom/google/common/collect/ImmutableSet;

    .line 123
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->isBatchPendingComposition()Z

    move-result p1

    if-nez p1, :cond_5

    .line 124
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameAggregator;->applyPendingConfiguration()V

    :cond_5
    :goto_3
    return-void
.end method

.method public getInputConsumer(I)Landroidx/media3/effect/GlTextureFrameConsumer;
    .locals 2

    .line 79
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->pendingSequenceIndices:Lcom/google/common/collect/ImmutableSet;

    if-nez v0, :cond_1

    .line 80
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-static {v0, p1}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    .line 81
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    invoke-static {v0}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->access$000(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 82
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    const-string/jumbo v1, "sequenceIndex %s not configured"

    .line 78
    invoke-static {v0, v1, p1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;I)V

    .line 85
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    if-nez v0, :cond_2

    .line 87
    new-instance v0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;

    invoke-direct {v0, p0, p1}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;-><init>(Landroidx/media3/effect/GlTextureFrameAggregator;I)V

    .line 88
    iget-object v1, p0, Landroidx/media3/effect/GlTextureFrameAggregator;->sequenceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_2
    return-object v0
.end method
