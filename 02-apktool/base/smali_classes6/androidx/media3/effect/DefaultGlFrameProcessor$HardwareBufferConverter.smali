.class interface abstract Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;
.super Ljava/lang/Object;
.source "DefaultGlFrameProcessor.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/DefaultGlFrameProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "HardwareBufferConverter"
.end annotation


# virtual methods
.method public abstract close()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation
.end method

.method public abstract convert(Landroidx/media3/common/video/HardwareBufferFrame;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)Landroidx/media3/effect/GlTextureFrame;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation
.end method

.method public abstract releaseGlResources(Landroidx/media3/common/video/HardwareBufferFrame;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation
.end method
