.class public final synthetic Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/common/util/ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/effect/DefaultGlFrameProcessor;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/effect/DefaultGlFrameProcessor;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda7;->f$0:Landroidx/media3/effect/DefaultGlFrameProcessor;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda7;->f$0:Landroidx/media3/effect/DefaultGlFrameProcessor;

    invoke-virtual {v0}, Landroidx/media3/effect/DefaultGlFrameProcessor;->lambda$getReleaseUnqueuedFramesActions$8$androidx-media3-effect-DefaultGlFrameProcessor()V

    return-void
.end method
