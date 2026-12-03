.class public final synthetic Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/common/util/ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/effect/GlTextureFrameAggregator;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/effect/GlTextureFrameAggregator;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda2;->f$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda2;->f$0:Landroidx/media3/effect/GlTextureFrameAggregator;

    invoke-virtual {v0}, Landroidx/media3/effect/GlTextureFrameAggregator;->close()V

    return-void
.end method
