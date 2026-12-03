.class final Landroidx/media3/effect/HardwareBufferToGlTextureConverter;
.super Ljava/lang/Object;
.source "HardwareBufferToGlTextureConverter.java"

# interfaces
.implements Landroidx/media3/effect/DefaultGlFrameProcessor$HardwareBufferConverter;


# static fields
.field private static final TAG:Ljava/lang/String; = "HB2GLConverter"


# instance fields
.field private final activeEglImageTextureWrappers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroidx/media3/common/video/HardwareBufferFrame;",
            "Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private eglDisplay:Landroid/opengl/EGLDisplay;

.field private final errorConsumer:Landroidx/media3/common/util/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;"
        }
    .end annotation
.end field

.field private glTextureCopier:Landroidx/media3/effect/GlTextureCopier;

.field private final hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

.field private final outputColorInfo:Landroidx/media3/common/ColorInfo;

.field private final textureTransformMatrix:[F


# direct methods
.method constructor <init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Landroidx/media3/common/ColorInfo;Landroidx/media3/common/util/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/effect/HardwareBufferJniWrapper;",
            "Landroidx/media3/common/ColorInfo;",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;)V"
        }
    .end annotation

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->context:Landroid/content/Context;

    .line 73
    iput-object p2, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 74
    iput-object p3, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->outputColorInfo:Landroidx/media3/common/ColorInfo;

    .line 75
    iput-object p4, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->errorConsumer:Landroidx/media3/common/util/Consumer;

    .line 76
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->activeEglImageTextureWrappers:Ljava/util/Map;

    const/16 p1, 0x10

    .line 77
    new-array p1, p1, [F

    iput-object p1, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->textureTransformMatrix:[F

    return-void
.end method

.method static synthetic lambda$convert$0(Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/video/HardwareBufferFrame;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 0

    .line 196
    invoke-interface {p0, p1, p2}, Landroidx/media3/common/video/FrameProcessor$Listener;->onFrameProcessed(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 233
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->glTextureCopier:Landroidx/media3/effect/GlTextureCopier;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 235
    :try_start_0
    invoke-virtual {v0}, Landroidx/media3/effect/GlTextureCopier;->release()V
    :try_end_0
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 239
    :goto_0
    iput-object v1, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->glTextureCopier:Landroidx/media3/effect/GlTextureCopier;

    move-object v1, v0

    .line 241
    :cond_0
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->activeEglImageTextureWrappers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;

    .line 243
    :try_start_1
    iget-object v3, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-static {v2, v3}, Landroidx/media3/effect/FrameProcessorUtils;->releaseEglImageTexture(Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;Landroidx/media3/effect/HardwareBufferJniWrapper;)V
    :try_end_1
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    if-nez v1, :cond_1

    move-object v1, v2

    goto :goto_1

    .line 248
    :cond_1
    const-string v3, "HB2GLConverter"

    const-string v4, "Failed to release EGLImage during close"

    invoke-static {v3, v4, v2}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 252
    :cond_2
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->activeEglImageTextureWrappers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    if-nez v1, :cond_3

    return-void

    .line 254
    :cond_3
    invoke-static {v1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object v0

    throw v0
.end method

.method public convert(Landroidx/media3/common/video/HardwareBufferFrame;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)Landroidx/media3/effect/GlTextureFrame;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 94
    invoke-interface {v0}, Landroidx/media3/common/video/HardwareBufferFrame;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/hardware/HardwareBuffer;

    move-result-object v2

    .line 95
    invoke-static {v2}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/hardware/HardwareBuffer;)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v3, v5, :cond_0

    move v14, v5

    goto :goto_0

    :cond_0
    move v14, v4

    .line 99
    :goto_0
    invoke-interface {v0}, Landroidx/media3/common/video/HardwareBufferFrame;->getFormat()Landroidx/media3/common/Format;

    move-result-object v3

    .line 100
    iget v6, v3, Landroidx/media3/common/Format;->rotationDegrees:I

    const/16 v7, 0x5a

    if-eq v6, v7, :cond_2

    iget v6, v3, Landroidx/media3/common/Format;->rotationDegrees:I

    const/16 v7, 0x10e

    if-ne v6, v7, :cond_1

    goto :goto_1

    :cond_1
    move v5, v4

    :cond_2
    :goto_1
    if-eqz v5, :cond_3

    .line 101
    iget v6, v3, Landroidx/media3/common/Format;->height:I

    goto :goto_2

    :cond_3
    iget v6, v3, Landroidx/media3/common/Format;->width:I

    :goto_2
    move v11, v6

    if-eqz v5, :cond_4

    .line 102
    iget v5, v3, Landroidx/media3/common/Format;->width:I

    goto :goto_3

    :cond_4
    iget v5, v3, Landroidx/media3/common/Format;->height:I

    :goto_3
    move v12, v5

    const/4 v5, -0x1

    const/4 v6, 0x0

    .line 104
    :try_start_0
    iget-object v7, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-nez v7, :cond_5

    .line 105
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getDefaultEglDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v7

    iput-object v7, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 107
    :cond_5
    iget-object v7, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v8, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    if-eqz v14, :cond_6

    const v9, 0x8d65

    goto :goto_4

    :cond_6
    const/16 v9, 0xde1

    .line 108
    :goto_4
    invoke-static {v7, v2, v8, v9, v4}, Landroidx/media3/effect/FrameProcessorUtils;->createAndBindEglImage(Landroid/opengl/EGLDisplay;Landroid/hardware/HardwareBuffer;Landroidx/media3/effect/HardwareBufferJniWrapper;IZ)Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;

    move-result-object v15
    :try_end_0
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_0} :catch_6

    .line 116
    :try_start_1
    iget v6, v15, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->texId:I

    .line 119
    iget-object v7, v3, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    if-eqz v7, :cond_7

    iget-object v7, v3, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    goto :goto_5

    :cond_7
    sget-object v7, Landroidx/media3/common/ColorInfo;->SDR_BT709_LIMITED:Landroidx/media3/common/ColorInfo;

    :goto_5
    move-object v13, v7

    .line 120
    iget-object v7, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->glTextureCopier:Landroidx/media3/effect/GlTextureCopier;

    if-nez v7, :cond_8

    .line 122
    new-instance v7, Landroidx/media3/effect/GlTextureCopier;

    iget-object v8, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->context:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroidx/media3/effect/GlTextureCopier;-><init>(Landroid/content/Context;)V

    .line 123
    iput-object v7, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->glTextureCopier:Landroidx/media3/effect/GlTextureCopier;

    :cond_8
    move-object/from16 v16, v7

    .line 125
    iget-object v7, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->outputColorInfo:Landroidx/media3/common/ColorInfo;

    .line 129
    invoke-static {v7}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result v7

    .line 126
    invoke-static {v11, v12, v7}, Landroidx/media3/common/util/GlUtil;->createTexture(IIZ)I

    move-result v17
    :try_end_1
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_1 .. :try_end_1} :catch_4

    .line 131
    :try_start_2
    iget-object v7, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->textureTransformMatrix:[F

    .line 133
    invoke-static {v2}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v8

    .line 134
    invoke-static {v2}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v9

    iget v2, v3, Landroidx/media3/common/Format;->rotationDegrees:I

    move v10, v11

    move v11, v12

    move v12, v2

    .line 131
    invoke-static/range {v7 .. v12}, Landroidx/media3/effect/MatrixUtils;->populateTransformationMatrix([FIIIII)V

    move v12, v11

    move v11, v10

    move v10, v12

    .line 139
    iget-object v12, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->outputColorInfo:Landroidx/media3/common/ColorInfo;

    move v9, v11

    move-object v11, v13

    iget-object v13, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->textureTransformMatrix:[F
    :try_end_2
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_2 .. :try_end_2} :catch_2

    move v7, v6

    move-object/from16 v6, v16

    move/from16 v8, v17

    :try_start_3
    invoke-virtual/range {v6 .. v14}, Landroidx/media3/effect/GlTextureCopier;->copyTexture(IIIILandroidx/media3/common/ColorInfo;Landroidx/media3/common/ColorInfo;[FZ)V
    :try_end_3
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_3 .. :try_end_3} :catch_0

    move v11, v9

    move v12, v10

    .line 151
    :try_start_4
    invoke-virtual {v15, v8}, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->withOutputTexId(I)Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;

    move-result-object v2
    :try_end_4
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_4 .. :try_end_4} :catch_5
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_4 .. :try_end_4} :catch_4

    .line 172
    iget-object v3, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->activeEglImageTextureWrappers:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    new-instance v2, Landroidx/media3/effect/GlTextureFrame$Builder;

    new-instance v7, Landroidx/media3/common/GlTextureInfo;

    const/4 v9, -0x1

    const/4 v10, -0x1

    invoke-direct/range {v7 .. v12}, Landroidx/media3/common/GlTextureInfo;-><init>(IIIII)V

    new-instance v3, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    invoke-direct {v3, v1, v0, v5, v6}, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/effect/HardwareBufferToGlTextureConverter;Landroidx/media3/common/video/HardwareBufferFrame;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V

    move-object/from16 v5, p2

    invoke-direct {v2, v7, v5, v3}, Landroidx/media3/effect/GlTextureFrame$Builder;-><init>(Landroidx/media3/common/GlTextureInfo;Ljava/util/concurrent/Executor;Landroidx/media3/common/util/Consumer;)V

    .line 201
    invoke-interface {v0}, Landroidx/media3/common/video/HardwareBufferFrame;->getContentTimeUs()J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Landroidx/media3/effect/GlTextureFrame$Builder;->setPresentationTimeUs(J)Landroidx/media3/effect/GlTextureFrame$Builder;

    move-result-object v2

    .line 204
    invoke-interface {v0}, Landroidx/media3/common/video/HardwareBufferFrame;->getFormat()Landroidx/media3/common/Format;

    move-result-object v3

    .line 205
    invoke-virtual {v3}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object v3

    .line 206
    invoke-virtual {v3, v11}, Landroidx/media3/common/Format$Builder;->setWidth(I)Landroidx/media3/common/Format$Builder;

    move-result-object v3

    .line 207
    invoke-virtual {v3, v12}, Landroidx/media3/common/Format$Builder;->setHeight(I)Landroidx/media3/common/Format$Builder;

    move-result-object v3

    .line 210
    invoke-virtual {v3, v4}, Landroidx/media3/common/Format$Builder;->setRotationDegrees(I)Landroidx/media3/common/Format$Builder;

    move-result-object v3

    .line 211
    invoke-virtual {v3}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v3

    .line 202
    invoke-virtual {v2, v3}, Landroidx/media3/effect/GlTextureFrame$Builder;->setFormat(Landroidx/media3/common/Format;)Landroidx/media3/effect/GlTextureFrame$Builder;

    move-result-object v2

    .line 212
    invoke-interface {v0}, Landroidx/media3/common/video/HardwareBufferFrame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroidx/media3/effect/GlTextureFrame$Builder;->setMetadata(Ljava/util/Map;)Landroidx/media3/effect/GlTextureFrame$Builder;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Landroidx/media3/effect/GlTextureFrame$Builder;->build()Landroidx/media3/effect/GlTextureFrame;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    goto :goto_7

    :catch_1
    move-exception v0

    goto :goto_7

    :catch_2
    move-exception v0

    goto :goto_6

    :catch_3
    move-exception v0

    :goto_6
    move/from16 v8, v17

    :goto_7
    move-object v2, v0

    goto :goto_9

    :catch_4
    move-exception v0

    goto :goto_8

    :catch_5
    move-exception v0

    :goto_8
    move-object v2, v0

    move v8, v5

    :goto_9
    move-object v6, v15

    goto :goto_b

    :catch_6
    move-exception v0

    goto :goto_a

    :catch_7
    move-exception v0

    :goto_a
    move-object v2, v0

    move v8, v5

    .line 153
    :goto_b
    const-string v3, "HB2GLConverter"

    if-eqz v6, :cond_9

    .line 155
    :try_start_5
    iget-object v0, v1, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-static {v6, v0}, Landroidx/media3/effect/FrameProcessorUtils;->releaseEglImageTexture(Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;Landroidx/media3/effect/HardwareBufferJniWrapper;)V
    :try_end_5
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_5 .. :try_end_5} :catch_8

    goto :goto_c

    :catch_8
    move-exception v0

    .line 157
    const-string v4, "Failed to release EGLImage during error recovery"

    invoke-static {v3, v4, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 158
    invoke-virtual {v2, v0}, Ljava/lang/Exception;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_c
    if-eq v8, v5, :cond_a

    .line 163
    :try_start_6
    invoke-static {v8}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V
    :try_end_6
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_6 .. :try_end_6} :catch_9

    goto :goto_d

    :catch_9
    move-exception v0

    .line 165
    const-string v4, "Failed to delete internal texture during error recovery"

    invoke-static {v3, v4, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 166
    invoke-virtual {v2, v0}, Ljava/lang/Exception;->addSuppressed(Ljava/lang/Throwable;)V

    .line 169
    :cond_a
    :goto_d
    invoke-static {v2}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object v0

    throw v0
.end method

.method synthetic lambda$convert$1$androidx-media3-effect-HardwareBufferToGlTextureConverter(Landroidx/media3/common/video/HardwareBufferFrame;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/GlTextureInfo;)V
    .locals 1

    .line 183
    :try_start_0
    iget-object p4, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->activeEglImageTextureWrappers:Ljava/util/Map;

    .line 184
    invoke-interface {p4, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;

    if-eqz p4, :cond_0

    .line 186
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-static {p4, v0}, Landroidx/media3/effect/FrameProcessorUtils;->releaseEglImageTexture(Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;Landroidx/media3/effect/HardwareBufferJniWrapper;)V

    :cond_0
    const/4 p4, 0x1

    .line 191
    invoke-static {p4}, Landroidx/media3/effect/FrameProcessorUtils;->generateSyncFences(I)Lcom/google/common/collect/ImmutableList;

    move-result-object p4

    const/4 v0, 0x0

    invoke-static {p4, v0}, Lcom/google/common/collect/Iterables;->getFirst(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroidx/media3/common/video/SyncFenceWrapper;

    if-nez p4, :cond_1

    .line 193
    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    .line 195
    :cond_1
    new-instance v0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda1;

    invoke-direct {v0, p3, p1, p4}, Landroidx/media3/effect/HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/common/video/FrameProcessor$Listener;Landroidx/media3/common/video/HardwareBufferFrame;Landroidx/media3/common/video/SyncFenceWrapper;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 198
    iget-object p2, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->errorConsumer:Landroidx/media3/common/util/Consumer;

    invoke-static {p1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    invoke-interface {p2, p1}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public releaseGlResources(Landroidx/media3/common/video/HardwareBufferFrame;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 219
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->activeEglImageTextureWrappers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;

    if-nez p1, :cond_0

    return-void

    .line 224
    :cond_0
    :try_start_0
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferToGlTextureConverter;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-static {p1, v0}, Landroidx/media3/effect/FrameProcessorUtils;->releaseEglImageTexture(Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;Landroidx/media3/effect/HardwareBufferJniWrapper;)V
    :try_end_0
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 226
    invoke-static {p1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    throw p1
.end method
