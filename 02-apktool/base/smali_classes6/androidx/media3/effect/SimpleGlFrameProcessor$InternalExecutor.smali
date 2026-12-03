.class final Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;
.super Ljava/lang/Object;
.source "SimpleGlFrameProcessor.kt"

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/SimpleGlFrameProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "InternalExecutor"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;",
        "Ljava/util/concurrent/Executor;",
        "<init>",
        "(Landroidx/media3/effect/SimpleGlFrameProcessor;)V",
        "execute",
        "",
        "runnable",
        "Ljava/lang/Runnable;",
        "lib-effect"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/media3/effect/SimpleGlFrameProcessor;


# direct methods
.method public static synthetic $r8$lambda$F7oaj7VoZk51QCofWf6FuLRAOfo(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/concurrent/RejectedExecutionException;)V
    .locals 0

    invoke-static {p0, p1}, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->execute$lambda$0(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/concurrent/RejectedExecutionException;)V

    return-void
.end method

.method public constructor <init>(Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 588
    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->this$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final execute$lambda$0(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/concurrent/RejectedExecutionException;)V
    .locals 1

    .line 603
    invoke-static {p0}, Landroidx/media3/effect/SimpleGlFrameProcessor;->access$getListener$p(Landroidx/media3/effect/SimpleGlFrameProcessor;)Landroidx/media3/common/video/FrameProcessor$Listener;

    move-result-object p0

    new-instance v0, Landroidx/media3/common/VideoFrameProcessingException;

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {v0, p1}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroidx/media3/common/video/FrameProcessor$Listener;->onError(Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .locals 3

    const-string v0, "runnable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 592
    :try_start_0
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->this$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

    invoke-static {v0}, Landroidx/media3/effect/SimpleGlFrameProcessor;->access$getGlExecutorService$p(Landroidx/media3/effect/SimpleGlFrameProcessor;)Lcom/google/common/util/concurrent/ListeningExecutorService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/google/common/util/concurrent/ListeningExecutorService;->submit(Ljava/lang/Runnable;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    .line 593
    new-instance v0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$execute$1;

    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->this$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

    invoke-direct {v0, v1}, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$execute$1;-><init>(Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    check-cast v0, Lcom/google/common/util/concurrent/FutureCallback;

    .line 600
    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->this$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

    invoke-static {v1}, Landroidx/media3/effect/SimpleGlFrameProcessor;->access$getListenerExecutor$p(Landroidx/media3/effect/SimpleGlFrameProcessor;)Ljava/util/concurrent/Executor;

    move-result-object v1

    .line 591
    invoke-static {p1, v0, v1}, Lcom/google/common/util/concurrent/Futures;->addCallback(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 603
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->this$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

    invoke-static {v0}, Landroidx/media3/effect/SimpleGlFrameProcessor;->access$getListenerExecutor$p(Landroidx/media3/effect/SimpleGlFrameProcessor;)Ljava/util/concurrent/Executor;

    move-result-object v0

    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->this$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

    new-instance v2, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/concurrent/RejectedExecutionException;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
