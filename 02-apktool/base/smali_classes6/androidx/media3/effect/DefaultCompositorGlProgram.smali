.class final Landroidx/media3/effect/DefaultCompositorGlProgram;
.super Ljava/lang/Object;
.source "DefaultCompositorGlProgram.java"

# interfaces
.implements Landroidx/media3/effect/DefaultGlTextureFrameCompositingProcessor$CompositorGlProgram;


# static fields
.field private static final TAG:Ljava/lang/String; = "CompositorGlProgram"


# instance fields
.field private final context:Landroid/content/Context;

.field private glProgram:Landroidx/media3/common/util/GlProgram;

.field private final overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->context:Landroid/content/Context;

    .line 54
    new-instance p1, Landroidx/media3/effect/OverlayMatrixProvider;

    invoke-direct {p1}, Landroidx/media3/effect/OverlayMatrixProvider;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;

    return-void
.end method

.method private blendOntoFocusedTexture(Landroidx/media3/effect/GlCompositionFrame;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 129
    iget-object v0, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->glProgram:Landroidx/media3/common/util/GlProgram;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/util/GlProgram;

    .line 130
    iget-object v1, p1, Landroidx/media3/effect/GlCompositionFrame;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    .line 131
    iget v2, v1, Landroidx/media3/common/GlTextureInfo;->texId:I

    const-string/jumbo v3, "uTexSampler"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v2, v4}, Landroidx/media3/common/util/GlProgram;->setSamplerTexIdUniform(Ljava/lang/String;II)V

    .line 132
    iget-object v2, p1, Landroidx/media3/effect/GlCompositionFrame;->transformationMatrix:[F

    if-nez v2, :cond_0

    .line 134
    iget-object v2, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;

    new-instance v3, Landroidx/media3/common/util/Size;

    iget v5, v1, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v1, v1, Landroidx/media3/common/GlTextureInfo;->height:I

    invoke-direct {v3, v5, v1}, Landroidx/media3/common/util/Size;-><init>(II)V

    iget-object v1, p1, Landroidx/media3/effect/GlCompositionFrame;->overlaySettings:Landroidx/media3/common/OverlaySettings;

    .line 135
    invoke-virtual {v2, v3, v1}, Landroidx/media3/effect/OverlayMatrixProvider;->getTransformationMatrix(Landroidx/media3/common/util/Size;Landroidx/media3/common/OverlaySettings;)[F

    move-result-object v2

    .line 139
    :cond_0
    const-string/jumbo v1, "uTransformationMatrix"

    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 140
    iget-object p1, p1, Landroidx/media3/effect/GlCompositionFrame;->overlaySettings:Landroidx/media3/common/OverlaySettings;

    invoke-interface {p1}, Landroidx/media3/common/OverlaySettings;->getAlphaScale()F

    move-result p1

    const-string/jumbo v1, "uAlphaScale"

    invoke-virtual {v0, v1, p1}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 141
    invoke-virtual {v0}, Landroidx/media3/common/util/GlProgram;->bindAttributesAndUniforms()V

    const/4 p1, 0x5

    const/4 v0, 0x4

    .line 144
    invoke-static {p1, v4, v0}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 145
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V

    return-void
.end method

.method private ensureConfigured()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;,
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 108
    iget-object v0, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->glProgram:Landroidx/media3/common/util/GlProgram;

    if-eqz v0, :cond_0

    return-void

    .line 112
    :cond_0
    :try_start_0
    new-instance v0, Landroidx/media3/common/util/GlProgram;

    iget-object v1, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->context:Landroid/content/Context;

    sget v2, Landroidx/media3/effect/R$raw;->vertex_shader_transformation_es2:I

    sget v3, Landroidx/media3/effect/R$raw;->fragment_shader_alpha_scale_es2:I

    invoke-direct {v0, v1, v2, v3}, Landroidx/media3/common/util/GlProgram;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->glProgram:Landroidx/media3/common/util/GlProgram;

    .line 117
    const-string v1, "aFramePosition"

    .line 119
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getNormalizedCoordinateBounds()[F

    move-result-object v2

    const/4 v3, 0x4

    .line 117
    invoke-virtual {v0, v1, v2, v3}, Landroidx/media3/common/util/GlProgram;->setBufferAttribute(Ljava/lang/String;[FI)V

    .line 121
    iget-object v0, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->glProgram:Landroidx/media3/common/util/GlProgram;

    const-string/jumbo v1, "uTexTransformationMatrix"

    invoke-static {}, Landroidx/media3/common/util/GlUtil;->create4x4IdentityMatrix()[F

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 123
    new-instance v1, Landroidx/media3/common/VideoFrameProcessingException;

    invoke-direct {v1, v0}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public drawFrame(Ljava/util/List;Landroidx/media3/common/GlTextureInfo;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/effect/GlCompositionFrame;",
            ">;",
            "Landroidx/media3/common/GlTextureInfo;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/util/GlUtil$GlException;,
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Landroidx/media3/effect/DefaultCompositorGlProgram;->ensureConfigured()V

    .line 67
    iget v0, p2, Landroidx/media3/common/GlTextureInfo;->fboId:I

    iget v1, p2, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v2, p2, Landroidx/media3/common/GlTextureInfo;->height:I

    invoke-static {v0, v1, v2}, Landroidx/media3/common/util/GlUtil;->focusFramebufferUsingCurrentContext(III)V

    .line 69
    iget-object v0, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;

    new-instance v1, Landroidx/media3/common/util/Size;

    iget v2, p2, Landroidx/media3/common/GlTextureInfo;->width:I

    iget p2, p2, Landroidx/media3/common/GlTextureInfo;->height:I

    invoke-direct {v1, v2, p2}, Landroidx/media3/common/util/Size;-><init>(II)V

    invoke-virtual {v0, v1}, Landroidx/media3/effect/OverlayMatrixProvider;->configure(Landroidx/media3/common/util/Size;)V

    .line 70
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->clearFocusedBuffers()V

    .line 72
    iget-object p2, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->glProgram:Landroidx/media3/common/util/GlProgram;

    invoke-static {p2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/media3/common/util/GlProgram;

    .line 73
    invoke-virtual {p2}, Landroidx/media3/common/util/GlProgram;->use()V

    const/16 p2, 0xbe2

    .line 76
    invoke-static {p2}, Landroid/opengl/GLES20;->glEnable(I)V

    const/16 v0, 0x302

    const/16 v1, 0x303

    const/4 v2, 0x1

    .line 80
    invoke-static {v0, v1, v2, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 85
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V

    .line 88
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    :goto_0
    if-ltz v0, :cond_0

    .line 89
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/effect/GlCompositionFrame;

    invoke-direct {p0, v1}, Landroidx/media3/effect/DefaultCompositorGlProgram;->blendOntoFocusedTexture(Landroidx/media3/effect/GlCompositionFrame;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 92
    :cond_0
    invoke-static {p2}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 93
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V

    return-void
.end method

.method public release()V
    .locals 3

    .line 99
    :try_start_0
    iget-object v0, p0, Landroidx/media3/effect/DefaultCompositorGlProgram;->glProgram:Landroidx/media3/common/util/GlProgram;

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v0}, Landroidx/media3/common/util/GlProgram;->delete()V
    :try_end_0
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    .line 103
    const-string v1, "CompositorGlProgram"

    const-string v2, "Error releasing GL Program"

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
