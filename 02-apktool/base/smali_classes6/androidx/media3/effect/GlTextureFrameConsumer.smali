.class public interface abstract Landroidx/media3/effect/GlTextureFrameConsumer;
.super Ljava/lang/Object;
.source "GlTextureFrameConsumer.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/effect/GlTextureFrameConsumer$GlTextureFrameProcessor;
    }
.end annotation


# virtual methods
.method public abstract close()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation
.end method

.method public abstract queue(Landroidx/media3/effect/GlTextureFrame;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation
.end method

.method public abstract signalEndOfStream()V
.end method
