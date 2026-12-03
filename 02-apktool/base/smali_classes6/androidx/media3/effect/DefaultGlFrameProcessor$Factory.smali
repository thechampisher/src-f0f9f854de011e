.class public final Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;
.super Ljava/lang/Object;
.source "DefaultGlFrameProcessor.java"

# interfaces
.implements Landroidx/media3/common/video/FrameProcessor$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/DefaultGlFrameProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# instance fields
.field private final compositorGlProgram:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;

.field private final compositorTexturePool:Landroidx/media3/effect/TexturePool;

.field private final context:Landroid/content/Context;

.field private final frameWriterGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

.field private final glExecutorService:Ljava/util/concurrent/ExecutorService;

.field private final glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

.field private final hardwareBufferConverter:Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;

.field private final hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/effect/HardwareBufferJniWrapper;Lcom/google/common/util/concurrent/ListeningExecutorService;)V
    .locals 1

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->context:Landroid/content/Context;

    .line 128
    iput-object p2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 129
    iput-object p3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 130
    iput-object p4, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->glExecutorService:Ljava/util/concurrent/ExecutorService;

    const/4 p2, 0x0

    .line 131
    iput-object p2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->hardwareBufferConverter:Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;

    .line 132
    iput-object p2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->frameWriterGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    .line 133
    new-instance p2, Landroidx/media3/effect/DefaultCompositorGlProgram;

    invoke-direct {p2, p1}, Landroidx/media3/effect/DefaultCompositorGlProgram;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->compositorGlProgram:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;

    .line 134
    new-instance p1, Landroidx/media3/effect/TexturePool;

    const/4 p2, 0x0

    const/4 p3, 0x2

    invoke-direct {p1, p2, p3}, Landroidx/media3/effect/TexturePool;-><init>(ZI)V

    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->compositorTexturePool:Landroidx/media3/effect/TexturePool;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroidx/media3/common/GlObjectsProvider;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;Landroidx/media3/effect/GlTextureFrameConsumer;Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;Landroidx/media3/effect/TexturePool;)V
    .locals 0

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->context:Landroid/content/Context;

    .line 156
    iput-object p2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 157
    iput-object p3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->glExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 158
    iput-object p4, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->hardwareBufferConverter:Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;

    .line 159
    iput-object p5, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->frameWriterGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    .line 160
    iput-object p6, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->compositorGlProgram:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;

    .line 161
    iput-object p7, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->compositorTexturePool:Landroidx/media3/effect/TexturePool;

    const/4 p1, 0x0

    .line 162
    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    return-void
.end method

.method static synthetic lambda$create$0(Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/VideoFrameProcessingException;)V
    .locals 0

    .line 182
    invoke-interface {p0, p1}, Landroidx/media3/common/video/FrameProcessor$Listener;->onError(Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method

.method static synthetic lambda$create$1(Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/VideoFrameProcessingException;)V
    .locals 1

    .line 182
    new-instance v0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p2}, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/VideoFrameProcessingException;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic create(Landroidx/media3/common/video/FrameWriter;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)Landroidx/media3/common/video/FrameProcessor;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 105
    invoke-virtual {p0, p1, p2, p3}, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->create(Landroidx/media3/common/video/FrameWriter;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)Landroidx/media3/effect/DefaultGlFrameProcessor;

    move-result-object p1

    return-object p1
.end method

.method public create(Landroidx/media3/common/video/FrameWriter;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)Landroidx/media3/effect/DefaultGlFrameProcessor;
    .locals 12

    .line 168
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->frameWriterGlTextureFrameConsumer:Landroidx/media3/effect/GlTextureFrameConsumer;

    if-nez v0, :cond_0

    .line 170
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    if-eqz v1, :cond_0

    .line 171
    new-instance v0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;

    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->context:Landroid/content/Context;

    iget-object v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-direct {v0, v1, p1, v2}, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;-><init>(Landroid/content/Context;Landroidx/media3/common/video/FrameWriter;Landroidx/media3/effect/HardwareBufferJniWrapper;)V

    .line 174
    :cond_0
    iget-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->hardwareBufferConverter:Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;

    if-nez p1, :cond_1

    .line 175
    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    if-eqz v1, :cond_1

    .line 176
    new-instance p1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;

    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->context:Landroid/content/Context;

    iget-object v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    sget-object v3, Landroidx/media3/common/ColorInfo;->SDR_BT709_LIMITED:Landroidx/media3/common/ColorInfo;

    new-instance v4, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda0;

    invoke-direct {v4, p2, p3}, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V

    invoke-direct {p1, v1, v2, v3, v4}, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;-><init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Landroidx/media3/common/ColorInfo;Landroidx/media3/common/util/Consumer;)V

    .line 184
    :cond_1
    new-instance v1, Landroidx/media3/effect/DefaultGlFrameProcessor;

    iget-object v2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->context:Landroid/content/Context;

    iget-object v3, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->glExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 186
    invoke-static {v3}, Lcom/google/common/util/concurrent/MoreExecutors;->listeningDecorator(Ljava/util/concurrent/ExecutorService;)Lcom/google/common/util/concurrent/ListeningExecutorService;

    move-result-object v3

    iget-object v4, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 188
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;

    .line 189
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Landroidx/media3/effect/GlTextureFrameConsumer;

    iget-object v7, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->compositorGlProgram:Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;

    iget-object v8, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$Factory;->compositorTexturePool:Landroidx/media3/effect/TexturePool;

    const/4 v11, 0x0

    move-object v9, p2

    move-object v10, p3

    invoke-direct/range {v1 .. v11}, Landroidx/media3/effect/DefaultGlFrameProcessor;-><init>(Landroid/content/Context;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;Landroidx/media3/effect/GlTextureFrameConsumer;Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;Landroidx/media3/effect/TexturePool;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/effect/DefaultGlFrameProcessor$1;)V

    return-object v1
.end method
