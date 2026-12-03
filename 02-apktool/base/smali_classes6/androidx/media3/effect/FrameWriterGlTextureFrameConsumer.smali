.class final Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;
.super Ljava/lang/Object;
.source "FrameWriterGlTextureFrameConsumer.java"

# interfaces
.implements Landroidx/media3/effect/GlTextureFrameConsumer;


# static fields
.field private static final OUTPUT_USAGE:J = 0x200L

.field private static final TAG:Ljava/lang/String; = "FrameWriterGlTexCons"


# instance fields
.field private final context:Landroid/content/Context;

.field private defaultShaderProgram:Landroidx/media3/effect/DefaultShaderProgram;

.field private eglDisplay:Landroid/opengl/EGLDisplay;

.field private final frameWriter:Landroidx/media3/common/video/FrameWriter;

.field private final hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

.field private inputColorInfo:Landroidx/media3/common/ColorInfo;

.field private inputSize:Landroidx/media3/common/util/Size;

.field private isFrameWriterConfigured:Z

.field private outputFormat:Landroidx/media3/common/Format;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroidx/media3/common/video/FrameWriter;Landroidx/media3/effect/HardwareBufferJniWrapper;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->context:Landroid/content/Context;

    .line 72
    iput-object p2, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->frameWriter:Landroidx/media3/common/video/FrameWriter;

    .line 73
    iput-object p3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    return-void
.end method

.method private calculateOutputRotationDegrees(Landroidx/media3/common/Format;)I
    .locals 8

    .line 237
    iget v0, p1, Landroidx/media3/common/Format;->width:I

    iget v1, p1, Landroidx/media3/common/Format;->height:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    return v2

    .line 242
    :cond_0
    iget-object v0, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->frameWriter:Landroidx/media3/common/video/FrameWriter;

    invoke-interface {v0}, Landroidx/media3/common/video/FrameWriter;->getInfo()Landroidx/media3/common/video/FrameWriter$Info;

    move-result-object v0

    const-wide/16 v3, 0x200

    invoke-interface {v0, p1, v3, v4}, Landroidx/media3/common/video/FrameWriter$Info;->isSupported(Landroidx/media3/common/Format;J)Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 249
    :cond_1
    iget v0, p1, Landroidx/media3/common/Format;->height:I

    .line 250
    iget v1, p1, Landroidx/media3/common/Format;->width:I

    const/16 v5, 0x5a

    .line 252
    invoke-static {p1, v0, v1, v5}, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->updateFormat(Landroidx/media3/common/Format;III)Landroidx/media3/common/Format;

    move-result-object v6

    .line 253
    iget-object v7, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->frameWriter:Landroidx/media3/common/video/FrameWriter;

    invoke-interface {v7}, Landroidx/media3/common/video/FrameWriter;->getInfo()Landroidx/media3/common/video/FrameWriter$Info;

    move-result-object v7

    invoke-interface {v7, v6, v3, v4}, Landroidx/media3/common/video/FrameWriter$Info;->isSupported(Landroidx/media3/common/Format;J)Z

    move-result v6

    if-eqz v6, :cond_2

    return v5

    :cond_2
    const/16 v5, 0x10e

    .line 258
    invoke-static {p1, v0, v1, v5}, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->updateFormat(Landroidx/media3/common/Format;III)Landroidx/media3/common/Format;

    move-result-object p1

    .line 259
    iget-object v0, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->frameWriter:Landroidx/media3/common/video/FrameWriter;

    invoke-interface {v0}, Landroidx/media3/common/video/FrameWriter;->getInfo()Landroidx/media3/common/video/FrameWriter$Info;

    move-result-object v0

    invoke-interface {v0, p1, v3, v4}, Landroidx/media3/common/video/FrameWriter$Info;->isSupported(Landroidx/media3/common/Format;J)Z

    move-result p1

    if-eqz p1, :cond_3

    return v5

    :cond_3
    return v2
.end method

.method private establishOutputFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;
    .locals 4

    .line 170
    invoke-direct {p0, p1}, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->calculateOutputRotationDegrees(Landroidx/media3/common/Format;)I

    move-result v0

    const/16 v1, 0x10e

    const/16 v2, 0x5a

    if-eq v0, v2, :cond_1

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 172
    :cond_0
    iget v3, p1, Landroidx/media3/common/Format;->width:I

    goto :goto_1

    :cond_1
    :goto_0
    iget v3, p1, Landroidx/media3/common/Format;->height:I

    :goto_1
    if-eq v0, v2, :cond_3

    if-ne v0, v1, :cond_2

    goto :goto_2

    .line 174
    :cond_2
    iget v1, p1, Landroidx/media3/common/Format;->height:I

    goto :goto_3

    :cond_3
    :goto_2
    iget v1, p1, Landroidx/media3/common/Format;->width:I

    :goto_3
    rsub-int v0, v0, 0x168

    .line 175
    rem-int/lit16 v0, v0, 0x168

    invoke-static {p1, v3, v1, v0}, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->updateFormat(Landroidx/media3/common/Format;III)Landroidx/media3/common/Format;

    move-result-object p1

    return-object p1
.end method

.method private maybeReconfigureShader(Landroidx/media3/effect/GlTextureFrame;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 187
    iget-object v0, p1, Landroidx/media3/effect/GlTextureFrame;->format:Landroidx/media3/common/Format;

    .line 189
    iget v1, v0, Landroidx/media3/common/Format;->rotationDegrees:I

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 190
    iget-object v1, v0, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/ColorInfo;

    .line 191
    iget-object v3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->inputSize:Landroidx/media3/common/util/Size;

    if-eqz v3, :cond_1

    iget v3, v0, Landroidx/media3/common/Format;->width:I

    iget-object v4, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->inputSize:Landroidx/media3/common/util/Size;

    .line 192
    invoke-virtual {v4}, Landroidx/media3/common/util/Size;->getWidth()I

    move-result v4

    if-ne v3, v4, :cond_1

    iget v3, v0, Landroidx/media3/common/Format;->height:I

    iget-object v4, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->inputSize:Landroidx/media3/common/util/Size;

    .line 193
    invoke-virtual {v4}, Landroidx/media3/common/util/Size;->getHeight()I

    move-result v4

    if-ne v3, v4, :cond_1

    iget-object v3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->inputColorInfo:Landroidx/media3/common/ColorInfo;

    .line 194
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-void

    .line 198
    :cond_1
    iget-object v3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->defaultShaderProgram:Landroidx/media3/effect/DefaultShaderProgram;

    if-eqz v3, :cond_2

    .line 199
    invoke-virtual {v3}, Landroidx/media3/effect/DefaultShaderProgram;->release()V

    const/4 v3, 0x0

    .line 200
    iput-object v3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->defaultShaderProgram:Landroidx/media3/effect/DefaultShaderProgram;

    .line 206
    :cond_2
    iget-object v3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->outputFormat:Landroidx/media3/common/Format;

    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/Format;

    iget v3, v3, Landroidx/media3/common/Format;->rotationDegrees:I

    rsub-int v3, v3, 0x168

    rem-int/lit16 v3, v3, 0x168

    .line 209
    new-instance v4, Landroidx/media3/effect/ScaleAndRotateTransformation$Builder;

    invoke-direct {v4}, Landroidx/media3/effect/ScaleAndRotateTransformation$Builder;-><init>()V

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, -0x40800000    # -1.0f

    .line 211
    invoke-virtual {v4, v5, v6}, Landroidx/media3/effect/ScaleAndRotateTransformation$Builder;->setScale(FF)Landroidx/media3/effect/ScaleAndRotateTransformation$Builder;

    move-result-object v4

    int-to-float v3, v3

    .line 212
    invoke-virtual {v4, v3}, Landroidx/media3/effect/ScaleAndRotateTransformation$Builder;->setRotationDegrees(F)Landroidx/media3/effect/ScaleAndRotateTransformation$Builder;

    move-result-object v3

    .line 213
    invoke-virtual {v3}, Landroidx/media3/effect/ScaleAndRotateTransformation$Builder;->build()Landroidx/media3/effect/ScaleAndRotateTransformation;

    move-result-object v3

    .line 215
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->builder()Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v4

    .line 217
    invoke-virtual {v4, v3}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v3

    iget-object v5, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->outputFormat:Landroidx/media3/common/Format;

    iget v5, v5, Landroidx/media3/common/Format;->width:I

    iget-object v6, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->outputFormat:Landroidx/media3/common/Format;

    iget v6, v6, Landroidx/media3/common/Format;->height:I

    .line 219
    invoke-static {v5, v6, v2}, Landroidx/media3/effect/Presentation;->createForWidthAndHeight(III)Landroidx/media3/effect/Presentation;

    move-result-object v2

    .line 218
    invoke-virtual {v3, v2}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 222
    iget-object v2, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->context:Landroid/content/Context;

    .line 225
    invoke-virtual {v4}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v3

    .line 226
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object v4

    .line 227
    invoke-static {v1}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result v5

    .line 223
    invoke-static {v2, v3, v4, v5}, Landroidx/media3/effect/DefaultShaderProgram;->create(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Z)Landroidx/media3/effect/DefaultShaderProgram;

    move-result-object v2

    iput-object v2, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->defaultShaderProgram:Landroidx/media3/effect/DefaultShaderProgram;

    .line 229
    new-instance v2, Landroidx/media3/common/util/Size;

    iget v3, v0, Landroidx/media3/common/Format;->width:I

    iget v0, v0, Landroidx/media3/common/Format;->height:I

    invoke-direct {v2, v3, v0}, Landroidx/media3/common/util/Size;-><init>(II)V

    iput-object v2, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->inputSize:Landroidx/media3/common/util/Size;

    .line 230
    iput-object v1, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->inputColorInfo:Landroidx/media3/common/ColorInfo;

    .line 231
    iget-object v0, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->defaultShaderProgram:Landroidx/media3/effect/DefaultShaderProgram;

    iget-object v1, p1, Landroidx/media3/effect/GlTextureFrame;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    iget v1, v1, Landroidx/media3/common/GlTextureInfo;->width:I

    iget-object p1, p1, Landroidx/media3/effect/GlTextureFrame;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    iget p1, p1, Landroidx/media3/common/GlTextureInfo;->height:I

    .line 232
    invoke-virtual {v0, v1, p1}, Landroidx/media3/effect/DefaultShaderProgram;->configure(II)Landroidx/media3/common/util/Size;

    return-void
.end method

.method private static updateFormat(Landroidx/media3/common/Format;III)Landroidx/media3/common/Format;
    .locals 0

    .line 269
    invoke-virtual {p0}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object p0

    .line 270
    invoke-virtual {p0, p1}, Landroidx/media3/common/Format$Builder;->setWidth(I)Landroidx/media3/common/Format$Builder;

    move-result-object p0

    .line 271
    invoke-virtual {p0, p2}, Landroidx/media3/common/Format$Builder;->setHeight(I)Landroidx/media3/common/Format$Builder;

    move-result-object p0

    .line 272
    invoke-virtual {p0, p3}, Landroidx/media3/common/Format$Builder;->setRotationDegrees(I)Landroidx/media3/common/Format$Builder;

    move-result-object p0

    .line 273
    invoke-virtual {p0}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 161
    iget-object v0, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->frameWriter:Landroidx/media3/common/video/FrameWriter;

    invoke-interface {v0}, Landroidx/media3/common/video/FrameWriter;->close()V

    .line 162
    iget-object v0, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->defaultShaderProgram:Landroidx/media3/effect/DefaultShaderProgram;

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0}, Landroidx/media3/effect/DefaultShaderProgram;->release()V

    const/4 v0, 0x0

    .line 164
    iput-object v0, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->defaultShaderProgram:Landroidx/media3/effect/DefaultShaderProgram;

    :cond_0
    return-void
.end method

.method public queue(Landroidx/media3/effect/GlTextureFrame;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 81
    iget-boolean v0, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->isFrameWriterConfigured:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 82
    iget-object v0, p1, Landroidx/media3/effect/GlTextureFrame;->format:Landroidx/media3/common/Format;

    invoke-direct {p0, v0}, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->establishOutputFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->outputFormat:Landroidx/media3/common/Format;

    .line 83
    iget-object v2, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->frameWriter:Landroidx/media3/common/video/FrameWriter;

    const-wide/16 v3, 0x200

    invoke-interface {v2, v0, v3, v4}, Landroidx/media3/common/video/FrameWriter;->configure(Landroidx/media3/common/Format;J)V

    .line 84
    iput-boolean v1, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->isFrameWriterConfigured:Z

    .line 87
    :cond_0
    invoke-direct {p0, p1}, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->maybeReconfigureShader(Landroidx/media3/effect/GlTextureFrame;)V

    .line 89
    iget-object v0, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->frameWriter:Landroidx/media3/common/video/FrameWriter;

    invoke-interface {v0, p2, p3}, Landroidx/media3/common/video/FrameWriter;->dequeueInputFrame(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Landroidx/media3/common/video/AsyncFrame;

    move-result-object p2

    const/4 p3, 0x0

    if-nez p2, :cond_1

    return p3

    .line 93
    :cond_1
    invoke-static {p2}, Landroidx/media3/effect/FrameProcessorUtils;->waitAndCloseFence(Landroidx/media3/common/video/AsyncFrame;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 94
    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    .line 97
    :cond_2
    iget-object v0, p2, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    instance-of v0, v0, Landroidx/media3/common/video/HardwareBufferFrame;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 98
    iget-object p2, p2, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    check-cast p2, Landroidx/media3/common/video/HardwareBufferFrame;

    .line 99
    invoke-interface {p2}, Landroidx/media3/common/video/HardwareBufferFrame;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v0

    const/4 v2, 0x0

    .line 105
    :try_start_0
    iget-object v3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-nez v3, :cond_3

    .line 106
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getDefaultEglDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v3

    iput-object v3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 108
    :cond_3
    iget-object v3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v4, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    const/16 v5, 0xde1

    .line 109
    invoke-static {v3, v0, v4, v5, v1}, Landroidx/media3/effect/FrameProcessorUtils;->createAndBindEglImage(Landroid/opengl/EGLDisplay;Landroid/hardware/HardwareBuffer;Landroidx/media3/effect/HardwareBufferJniWrapper;IZ)Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;

    move-result-object v0
    :try_end_0
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_0} :catch_2

    .line 116
    :try_start_1
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->clearFocusedBuffersOpaque()V

    .line 117
    iget-object v3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->defaultShaderProgram:Landroidx/media3/effect/DefaultShaderProgram;

    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/DefaultShaderProgram;

    iget-object v4, p1, Landroidx/media3/effect/GlTextureFrame;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    iget v4, v4, Landroidx/media3/common/GlTextureInfo;->texId:I

    iget-wide v5, p1, Landroidx/media3/effect/GlTextureFrame;->presentationTimeUs:J

    .line 118
    invoke-virtual {v3, v4, v5, v6}, Landroidx/media3/effect/DefaultShaderProgram;->drawFrame(IJ)V

    .line 119
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V

    const/4 v3, 0x2

    .line 120
    invoke-static {v3}, Landroidx/media3/effect/FrameProcessorUtils;->generateSyncFences(I)Lcom/google/common/collect/ImmutableList;

    move-result-object v4

    .line 121
    invoke-virtual {v4}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v5

    if-ne v5, v3, :cond_4

    .line 122
    invoke-virtual {v4, p3}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object p3

    move-object v2, p3

    check-cast v2, Landroidx/media3/common/video/SyncFenceWrapper;

    .line 123
    invoke-virtual {v4, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroidx/media3/common/video/SyncFenceWrapper;
    :try_end_1
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v7, v2

    move-object v2, p3

    move-object p3, v7

    goto :goto_0

    :cond_4
    move-object p3, v2

    .line 137
    :goto_0
    invoke-interface {p2}, Landroidx/media3/common/video/HardwareBufferFrame;->buildUpon()Landroidx/media3/common/video/HardwareBufferFrame$Builder;

    move-result-object p2

    iget-wide v3, p1, Landroidx/media3/effect/GlTextureFrame;->presentationTimeUs:J

    .line 138
    invoke-interface {p2, v3, v4}, Landroidx/media3/common/video/HardwareBufferFrame$Builder;->setContentTimeUs(J)Landroidx/media3/common/video/HardwareBufferFrame$Builder;

    move-result-object p2

    .line 139
    invoke-interface {p2}, Landroidx/media3/common/video/HardwareBufferFrame$Builder;->build()Landroidx/media3/common/video/HardwareBufferFrame;

    move-result-object p2

    if-eqz v2, :cond_5

    if-nez p3, :cond_6

    .line 141
    :cond_5
    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    .line 143
    :cond_6
    iget-object v3, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->frameWriter:Landroidx/media3/common/video/FrameWriter;

    invoke-interface {v3, p2, v2}, Landroidx/media3/common/video/FrameWriter;->queueInputFrame(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 144
    invoke-virtual {p1, p3}, Landroidx/media3/effect/GlTextureFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 146
    :try_start_2
    iget-object p1, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-static {v0, p1}, Landroidx/media3/effect/FrameProcessorUtils;->releaseEglImageTexture(Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;Landroidx/media3/effect/HardwareBufferJniWrapper;)V
    :try_end_2
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_2 .. :try_end_2} :catch_0

    return v1

    :catch_0
    move-exception p1

    .line 148
    invoke-static {p1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    throw p1

    :catch_1
    move-exception p1

    move-object v2, v0

    goto :goto_1

    :catch_2
    move-exception p1

    :goto_1
    if-eqz v2, :cond_7

    .line 128
    :try_start_3
    iget-object p2, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-static {v2, p2}, Landroidx/media3/effect/FrameProcessorUtils;->releaseEglImageTexture(Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;Landroidx/media3/effect/HardwareBufferJniWrapper;)V
    :try_end_3
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    :catch_3
    move-exception p2

    .line 130
    const-string p3, "FrameWriterGlTexCons"

    const-string v0, "Failed to release EGLImage during error recovery"

    invoke-static {p3, v0, p2}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 133
    :cond_7
    :goto_2
    invoke-static {p1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    throw p1
.end method

.method public signalEndOfStream()V
    .locals 1

    .line 155
    iget-object v0, p0, Landroidx/media3/effect/FrameWriterGlTextureFrameConsumer;->frameWriter:Landroidx/media3/common/video/FrameWriter;

    invoke-interface {v0}, Landroidx/media3/common/video/FrameWriter;->signalEndOfStream()V

    return-void
.end method
