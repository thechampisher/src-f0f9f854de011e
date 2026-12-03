.class final Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;
.super Ljava/lang/Object;
.source "GlTextureFrameAggregator.java"

# interfaces
.implements Landroidx/media3/effect/GlTextureFrameConsumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/GlTextureFrameAggregator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "InputFrameConsumer"
.end annotation


# instance fields
.field private isActive:Z

.field private isEnded:Z

.field private pendingFrame:Landroidx/media3/effect/GlTextureFrame;

.field private pendingWakeupExecutor:Ljava/util/concurrent/Executor;

.field private pendingWakeupListener:Ljava/lang/Runnable;

.field private final sequenceIndex:I

.field final synthetic this$0:Landroidx/media3/effect/GlTextureFrameAggregator;


# direct methods
.method constructor <init>(Landroidx/media3/effect/GlTextureFrameAggregator;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 309
    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->this$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 310
    iput p2, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->sequenceIndex:I

    return-void
.end method

.method static synthetic access$000(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z
    .locals 0

    .line 300
    iget-boolean p0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->isActive:Z

    return p0
.end method

.method static synthetic access$002(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;Z)Z
    .locals 0

    .line 300
    iput-boolean p1, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->isActive:Z

    return p1
.end method

.method static synthetic access$100(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Landroidx/media3/effect/GlTextureFrame;
    .locals 0

    .line 300
    iget-object p0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingFrame:Landroidx/media3/effect/GlTextureFrame;

    return-object p0
.end method

.method static synthetic access$102(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;Landroidx/media3/effect/GlTextureFrame;)Landroidx/media3/effect/GlTextureFrame;
    .locals 0

    .line 300
    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingFrame:Landroidx/media3/effect/GlTextureFrame;

    return-object p1
.end method

.method static synthetic access$200(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Ljava/lang/Runnable;
    .locals 0

    .line 300
    iget-object p0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingWakeupListener:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;)Z
    .locals 0

    .line 300
    iget-boolean p0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->isEnded:Z

    return p0
.end method


# virtual methods
.method public close()V
    .locals 0

    return-void
.end method

.method synthetic lambda$maybeInvokeWakeupListener$0$androidx-media3-effect-GlTextureFrameAggregator$InputFrameConsumer(Ljava/lang/Runnable;)V
    .locals 1

    .line 362
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 364
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->this$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-static {v0}, Landroidx/media3/effect/GlTextureFrameAggregator;->access$1000(Landroidx/media3/effect/GlTextureFrameAggregator;)Landroidx/media3/common/util/Consumer;

    move-result-object v0

    invoke-static {p1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    invoke-interface {v0, p1}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method maybeInvokeWakeupListener()V
    .locals 3

    .line 352
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingWakeupListener:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v1, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 357
    iput-object v2, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingWakeupListener:Ljava/lang/Runnable;

    .line 358
    iput-object v2, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    .line 359
    new-instance v2, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;Ljava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public queue(Landroidx/media3/effect/GlTextureFrame;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z
    .locals 4

    .line 315
    iget-boolean v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->isActive:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->this$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    .line 317
    invoke-static {v0}, Landroidx/media3/effect/GlTextureFrameAggregator;->access$400(Landroidx/media3/effect/GlTextureFrameAggregator;)Lcom/google/common/collect/ImmutableSet;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->this$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-static {v0}, Landroidx/media3/effect/GlTextureFrameAggregator;->access$400(Landroidx/media3/effect/GlTextureFrameAggregator;)Lcom/google/common/collect/ImmutableSet;

    move-result-object v0

    iget v3, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->sequenceIndex:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/common/collect/ImmutableSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    :goto_1
    const-string v3, "Sequence is not active"

    .line 315
    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 319
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->this$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-static {v0}, Landroidx/media3/effect/GlTextureFrameAggregator;->access$500(Landroidx/media3/effect/GlTextureFrameAggregator;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v2

    .line 323
    :cond_2
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->this$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-static {v0}, Landroidx/media3/effect/GlTextureFrameAggregator;->access$600(Landroidx/media3/effect/GlTextureFrameAggregator;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingFrame:Landroidx/media3/effect/GlTextureFrame;

    if-eqz v0, :cond_3

    goto :goto_2

    .line 329
    :cond_3
    iput-boolean v2, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->isEnded:Z

    .line 330
    iget-object p2, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->this$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-static {p2, v2}, Landroidx/media3/effect/GlTextureFrameAggregator;->access$702(Landroidx/media3/effect/GlTextureFrameAggregator;Z)Z

    .line 331
    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingFrame:Landroidx/media3/effect/GlTextureFrame;

    .line 332
    iget-object p1, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->this$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-static {p1}, Landroidx/media3/effect/GlTextureFrameAggregator;->access$800(Landroidx/media3/effect/GlTextureFrameAggregator;)V

    return v1

    .line 324
    :cond_4
    :goto_2
    iput-object p3, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingWakeupListener:Ljava/lang/Runnable;

    .line 325
    iput-object p2, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->pendingWakeupExecutor:Ljava/util/concurrent/Executor;

    return v2
.end method

.method public signalEndOfStream()V
    .locals 1

    const/4 v0, 0x1

    .line 340
    iput-boolean v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->isEnded:Z

    .line 341
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->this$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-static {v0}, Landroidx/media3/effect/GlTextureFrameAggregator;->access$600(Landroidx/media3/effect/GlTextureFrameAggregator;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 342
    iget-object v0, p0, Landroidx/media3/effect/GlTextureFrameAggregator$InputFrameConsumer;->this$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-static {v0}, Landroidx/media3/effect/GlTextureFrameAggregator;->access$900(Landroidx/media3/effect/GlTextureFrameAggregator;)V

    :cond_0
    return-void
.end method
