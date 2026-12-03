.class public final synthetic Landroidx/media3/effect/DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/common/util/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/Executor;

.field public final synthetic f$1:Landroidx/media3/common/video/FrameProcessor$Listener;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda0;->f$0:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/common/video/FrameProcessor$Listener;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda0;->f$0:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/common/video/FrameProcessor$Listener;

    check-cast p1, Landroidx/media3/common/VideoFrameProcessingException;

    invoke-static {v0, v1, p1}, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->lambda$create$1(Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method
