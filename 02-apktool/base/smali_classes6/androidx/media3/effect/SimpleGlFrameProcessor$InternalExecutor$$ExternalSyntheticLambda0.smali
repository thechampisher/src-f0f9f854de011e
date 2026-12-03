.class public final synthetic Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

.field public final synthetic f$1:Ljava/util/concurrent/RejectedExecutionException;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/concurrent/RejectedExecutionException;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

    iput-object p2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/RejectedExecutionException;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/RejectedExecutionException;

    invoke-static {v0, v1}, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->$r8$lambda$F7oaj7VoZk51QCofWf6FuLRAOfo(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/concurrent/RejectedExecutionException;)V

    return-void
.end method
