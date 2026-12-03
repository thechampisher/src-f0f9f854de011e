.class final Landroidx/media3/effect/GlTextureFrameProcessorChain;
.super Ljava/lang/Object;
.source "GlTextureFrameProcessorChain.java"

# interfaces
.implements Landroidx/media3/effect/GlTextureFrameConsumer;


# instance fields
.field private final context:Landroid/content/Context;

.field private final currentEffects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/common/Effect;",
            ">;"
        }
    .end annotation
.end field

.field private final downstreamFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

.field private final effectKey:Ljava/lang/String;

.field private final effectProcessorChain:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;",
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

.field private firstGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

.field private final glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

.field private final glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/media3/common/GlObjectsProvider;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/util/Consumer;Landroidx/media3/effect/GlTextureFrameConsumer;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/common/GlObjectsProvider;",
            "Lcom/google/common/util/concurrent/ListeningExecutorService;",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;",
            "Landroidx/media3/effect/GlTextureFrameConsumer;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->context:Landroid/content/Context;

    .line 63
    iput-object p2, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 64
    iput-object p3, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    .line 65
    iput-object p4, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->errorConsumer:Landroidx/media3/common/util/Consumer;

    .line 66
    iput-object p5, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->downstreamFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    .line 67
    iput-object p6, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->effectKey:Ljava/lang/String;

    .line 68
    iput-object p5, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->firstGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    .line 69
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->effectProcessorChain:Ljava/util/List;

    .line 70
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->currentEffects:Ljava/util/List;

    return-void
.end method

.method private closeAllProcessors()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 159
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->effectProcessorChain:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Landroidx/media3/common/util/ThrowingRunnable;

    const/4 v1, 0x0

    .line 160
    :goto_0
    iget-object v2, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->effectProcessorChain:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 161
    iget-object v2, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->effectProcessorChain:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Landroidx/media3/effect/GlTextureFrameProcessorChain$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Landroidx/media3/effect/GlTextureFrameProcessorChain$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;)V

    aput-object v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 163
    :cond_0
    iget-object v1, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->effectProcessorChain:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 164
    invoke-static {v0}, Landroidx/media3/effect/FrameProcessorUtils;->runAllAndAccumulateExceptions([Landroidx/media3/common/util/ThrowingRunnable;)V

    return-void
.end method

.method private configure(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/Effect;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 102
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->currentEffects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 108
    :cond_0
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameProcessorChain;->closeAllProcessors()V

    .line 109
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->currentEffects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 111
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 112
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/Effect;

    .line 113
    instance-of v4, v3, Landroidx/media3/effect/GlEffect;

    .line 115
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%s supports only GlEffects"

    invoke-static {v6, v5}, Landroidx/media3/common/util/Util;->formatInvariant(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 113
    invoke-static {v4, v5}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 118
    :try_start_0
    new-instance v4, Landroidx/media3/effect/GlShaderProgramAdapter;

    check-cast v3, Landroidx/media3/effect/GlEffect;

    iget-object v5, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->context:Landroid/content/Context;

    .line 120
    invoke-interface {v3, v5, v1}, Landroidx/media3/effect/GlEffect;->toGlShaderProgram(Landroid/content/Context;Z)Landroidx/media3/effect/GlShaderProgram;

    move-result-object v3

    iget-object v5, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    iget-object v6, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    iget-object v7, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->errorConsumer:Landroidx/media3/common/util/Consumer;

    invoke-direct {v4, v3, v5, v6, v7}, Landroidx/media3/effect/GlShaderProgramAdapter;-><init>(Landroidx/media3/effect/GlShaderProgram;Landroidx/media3/common/GlObjectsProvider;Ljava/util/concurrent/Executor;Landroidx/media3/common/util/Consumer;)V

    .line 118
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 125
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 127
    :try_start_1
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;

    invoke-interface {v2}, Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;->close()V
    :try_end_1
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    :catch_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 132
    :cond_1
    throw p1

    .line 135
    :cond_2
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_3

    .line 136
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/GlTextureFrameConsumer;

    invoke-interface {v2, v3}, Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;->setOutput(Landroidx/media3/effect/GlTextureFrameConsumer;)V

    goto :goto_2

    .line 138
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 139
    invoke-static {v0}, Lcom/google/common/collect/Iterables;->getLast(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;

    iget-object v2, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->downstreamFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    invoke-interface {v1, v2}, Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;->setOutput(Landroidx/media3/effect/GlTextureFrameConsumer;)V

    .line 141
    :cond_4
    iget-object v1, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->downstreamFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    .line 142
    invoke-static {v0, v1}, Lcom/google/common/collect/Iterables;->getFirst(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/effect/GlTextureFrameConsumer;

    iput-object v1, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->firstGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    .line 144
    iget-object v1, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->effectProcessorChain:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 145
    iget-object v1, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->effectProcessorChain:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 147
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->currentEffects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private extractEffects(Landroidx/media3/effect/GlTextureFrame;)Lcom/google/common/collect/ImmutableList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/effect/GlTextureFrame;",
            ")",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/Effect;",
            ">;"
        }
    .end annotation

    .line 152
    invoke-virtual {p1}, Landroidx/media3/effect/GlTextureFrame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object v0

    iget-object v1, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->effectKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 153
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    return-object p1

    .line 155
    :cond_0
    invoke-virtual {p1}, Landroidx/media3/effect/GlTextureFrame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object p1

    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->effectKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/common/collect/ImmutableList;

    return-object p1
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 87
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->currentEffects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 88
    invoke-direct {p0}, Landroidx/media3/effect/GlTextureFrameProcessorChain;->closeAllProcessors()V

    return-void
.end method

.method public queue(Landroidx/media3/effect/GlTextureFrame;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 76
    invoke-direct {p0, p1}, Landroidx/media3/effect/GlTextureFrameProcessorChain;->extractEffects(Landroidx/media3/effect/GlTextureFrame;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/media3/effect/GlTextureFrameProcessorChain;->configure(Ljava/util/List;)V

    .line 77
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->firstGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/effect/GlTextureFrameConsumer;->queue(Landroidx/media3/effect/GlTextureFrame;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method public signalEndOfStream()V
    .locals 1

    .line 82
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameProcessorChain;->firstGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    invoke-interface {v0}, Landroidx/media3/effect/GlTextureFrameConsumer;->signalEndOfStream()V

    return-void
.end method
