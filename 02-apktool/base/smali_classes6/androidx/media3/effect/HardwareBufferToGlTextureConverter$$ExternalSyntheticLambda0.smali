.class public final synthetic Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/common/util/Consumer;


# instance fields
.field public final synthetic f$0:Landroidx/media3/effect/HardwareBufferToGlTextureConverter;

.field public final synthetic f$1:Landroidx/media3/common/video/HardwareBufferFrame;

.field public final synthetic f$2:Ljava/util/concurrent/Executor;

.field public final synthetic f$3:Landroidx/media3/common/video/FrameProcessor$Listener;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/effect/HardwareBufferToGlTextureConverter;Landroidx/media3/common/video/HardwareBufferFrame;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/effect/HardwareBufferToGlTextureConverter;

    iput-object p2, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/common/video/HardwareBufferFrame;

    iput-object p3, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;->f$2:Ljava/util/concurrent/Executor;

    iput-object p4, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;->f$3:Landroidx/media3/common/video/FrameProcessor$Listener;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 4

    .line 0
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/effect/HardwareBufferToGlTextureConverter;

    iget-object v1, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/common/video/HardwareBufferFrame;

    iget-object v2, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;->f$2:Ljava/util/concurrent/Executor;

    iget-object v3, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;->f$3:Landroidx/media3/common/video/FrameProcessor$Listener;

    check-cast p1, Landroidx/media3/common/GlTextureInfo;

    invoke-virtual {v0, v1, v2, v3, p1}, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->lambda$convert$1$androidx-media3-effect-HardwareBufferToGlTextureConverter(Landroidx/media3/common/video/HardwareBufferFrame;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/GlTextureInfo;)V

    return-void
.end method
