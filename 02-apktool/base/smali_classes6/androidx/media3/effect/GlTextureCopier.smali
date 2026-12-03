.class final Landroidx/media3/effect/GlTextureCopier;
.super Ljava/lang/Object;
.source "GlTextureCopier.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GlTextureCopier"


# instance fields
.field private final context:Landroid/content/Context;

.field private fboId:I

.field private sdrExternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

.field private sdrInternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 51
    iput v0, p0, Landroidx/media3/effect/GlTextureCopier;->fboId:I

    .line 54
    iput-object p1, p0, Landroidx/media3/effect/GlTextureCopier;->context:Landroid/content/Context;

    return-void
.end method

.method private static setupCommonAttributesAndUniforms(Landroidx/media3/common/util/GlProgram;)V
    .locals 3

    .line 187
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getNormalizedCoordinateBounds()[F

    move-result-object v0

    const/4 v1, 0x4

    .line 185
    const-string v2, "aFramePosition"

    invoke-virtual {p0, v2, v0, v1}, Landroidx/media3/common/util/GlProgram;->setBufferAttribute(Ljava/lang/String;[FI)V

    .line 189
    const-string/jumbo v0, "uTransformationMatrix"

    invoke-static {}, Landroidx/media3/common/util/GlUtil;->create4x4IdentityMatrix()[F

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 190
    const-string/jumbo v0, "uRgbMatrix"

    invoke-static {}, Landroidx/media3/common/util/GlUtil;->create4x4IdentityMatrix()[F

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    return-void
.end method


# virtual methods
.method public copyTexture(IIIILandroidx/media3/common/ColorInfo;Landroidx/media3/common/ColorInfo;[FZ)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p8, :cond_1

    .line 82
    invoke-virtual {p5, p6}, Landroidx/media3/common/ColorInfo;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v0

    :goto_1
    const-string v3, "Color conversion for external textures is not supported yet. Input: %s, Output: %s"

    filled-new-array {p5, p6}, [Ljava/lang/Object;

    move-result-object v4

    .line 83
    invoke-static {v3, v4}, Landroidx/media3/common/util/Util;->formatInvariant(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 81
    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 88
    const-string/jumbo v2, "uOutputColorTransfer"

    if-eqz p8, :cond_3

    .line 89
    :try_start_0
    iget-object p5, p0, Landroidx/media3/effect/GlTextureCopier;->sdrExternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    if-nez p5, :cond_2

    .line 90
    new-instance p5, Landroidx/media3/common/util/GlProgram;

    iget-object p6, p0, Landroidx/media3/effect/GlTextureCopier;->context:Landroid/content/Context;

    sget p8, Landroidx/media3/effect/R$raw;->vertex_shader_transformation_es2:I

    sget v3, Landroidx/media3/effect/R$raw;->fragment_shader_transformation_sdr_external_es2:I

    invoke-direct {p5, p6, p8, v3}, Landroidx/media3/common/util/GlProgram;-><init>(Landroid/content/Context;II)V

    iput-object p5, p0, Landroidx/media3/effect/GlTextureCopier;->sdrExternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    .line 95
    invoke-static {p5}, Landroidx/media3/effect/GlTextureCopier;->setupCommonAttributesAndUniforms(Landroidx/media3/common/util/GlProgram;)V

    .line 96
    iget-object p5, p0, Landroidx/media3/effect/GlTextureCopier;->sdrExternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    const/4 p6, 0x3

    invoke-virtual {p5, v2, p6}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    .line 98
    :cond_2
    iget-object p5, p0, Landroidx/media3/effect/GlTextureCopier;->sdrExternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    goto :goto_2

    .line 100
    :cond_3
    iget-object p8, p0, Landroidx/media3/effect/GlTextureCopier;->sdrInternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    if-nez p8, :cond_4

    .line 101
    new-instance p8, Landroidx/media3/common/util/GlProgram;

    iget-object v3, p0, Landroidx/media3/effect/GlTextureCopier;->context:Landroid/content/Context;

    sget v4, Landroidx/media3/effect/R$raw;->vertex_shader_transformation_es2:I

    sget v5, Landroidx/media3/effect/R$raw;->fragment_shader_transformation_sdr_internal_es2:I

    invoke-direct {p8, v3, v4, v5}, Landroidx/media3/common/util/GlProgram;-><init>(Landroid/content/Context;II)V

    iput-object p8, p0, Landroidx/media3/effect/GlTextureCopier;->sdrInternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    .line 106
    invoke-static {p8}, Landroidx/media3/effect/GlTextureCopier;->setupCommonAttributesAndUniforms(Landroidx/media3/common/util/GlProgram;)V

    .line 107
    iget-object p8, p0, Landroidx/media3/effect/GlTextureCopier;->sdrInternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    const-string/jumbo v3, "uSdrWorkingColorSpace"

    invoke-virtual {p8, v3, v1}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    .line 109
    :cond_4
    iget-object p8, p0, Landroidx/media3/effect/GlTextureCopier;->sdrInternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    .line 110
    const-string/jumbo v3, "uInputColorTransfer"

    iget p5, p5, Landroidx/media3/common/ColorInfo;->colorTransfer:I

    invoke-virtual {p8, v3, p5}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    .line 111
    iget p5, p6, Landroidx/media3/common/ColorInfo;->colorTransfer:I

    invoke-virtual {p8, v2, p5}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    move-object p5, p8

    .line 114
    :goto_2
    const-string/jumbo p6, "uTexTransformationMatrix"

    invoke-virtual {p5, p6, p7}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 116
    iget p6, p0, Landroidx/media3/effect/GlTextureCopier;->fboId:I

    const/4 p7, -0x1

    if-ne p6, p7, :cond_5

    .line 117
    new-array p6, v0, [I

    .line 118
    invoke-static {v0, p6, v1}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 119
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V

    .line 120
    aget p6, p6, v1

    iput p6, p0, Landroidx/media3/effect/GlTextureCopier;->fboId:I

    .line 123
    :cond_5
    iget p6, p0, Landroidx/media3/effect/GlTextureCopier;->fboId:I

    const p7, 0x8d40

    invoke-static {p7, p6}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 124
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V

    const p6, 0x8ce0

    const/16 p8, 0xde1

    .line 125
    invoke-static {p7, p6, p8, p2, v1}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 127
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V

    .line 129
    iget p2, p0, Landroidx/media3/effect/GlTextureCopier;->fboId:I

    invoke-static {p2, p3, p4}, Landroidx/media3/common/util/GlUtil;->focusFramebufferUsingCurrentContext(III)V

    if-eqz p5, :cond_6

    goto :goto_3

    :cond_6
    move v0, v1

    .line 131
    :goto_3
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 132
    invoke-virtual {p5}, Landroidx/media3/common/util/GlProgram;->use()V

    .line 133
    const-string/jumbo p2, "uTexSampler"

    invoke-virtual {p5, p2, p1, v1}, Landroidx/media3/common/util/GlProgram;->setSamplerTexIdUniform(Ljava/lang/String;II)V

    .line 134
    invoke-virtual {p5}, Landroidx/media3/common/util/GlProgram;->bindAttributesAndUniforms()V

    const/4 p1, 0x5

    const/4 p2, 0x4

    .line 135
    invoke-static {p1, v1, p2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 136
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V
    :try_end_0
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception p1

    .line 138
    :goto_4
    invoke-static {p1}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    throw p1
.end method

.method public release()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 145
    iget-object v0, p0, Landroidx/media3/effect/GlTextureCopier;->sdrExternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 147
    :try_start_0
    invoke-virtual {v0}, Landroidx/media3/common/util/GlProgram;->delete()V
    :try_end_0
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 151
    :goto_0
    iput-object v1, p0, Landroidx/media3/effect/GlTextureCopier;->sdrExternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    goto :goto_1

    :cond_0
    move-object v0, v1

    .line 153
    :goto_1
    iget-object v2, p0, Landroidx/media3/effect/GlTextureCopier;->sdrInternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    const-string v3, "GlTextureCopier"

    if-eqz v2, :cond_2

    .line 155
    :try_start_1
    invoke-virtual {v2}, Landroidx/media3/common/util/GlProgram;->delete()V
    :try_end_1
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v2

    if-nez v0, :cond_1

    move-object v0, v2

    goto :goto_2

    .line 160
    :cond_1
    const-string v4, "Failed to delete sdrInternalCopyGlProgram"

    invoke-static {v3, v4, v2}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 161
    invoke-virtual {v0, v2}, Ljava/lang/Exception;->addSuppressed(Ljava/lang/Throwable;)V

    .line 164
    :goto_2
    iput-object v1, p0, Landroidx/media3/effect/GlTextureCopier;->sdrInternalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    .line 166
    :cond_2
    iget v1, p0, Landroidx/media3/effect/GlTextureCopier;->fboId:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_4

    .line 168
    :try_start_2
    invoke-static {v1}, Landroidx/media3/common/util/GlUtil;->deleteFbo(I)V
    :try_end_2
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception v1

    if-nez v0, :cond_3

    move-object v0, v1

    goto :goto_3

    .line 173
    :cond_3
    const-string v4, "Failed to delete FBO"

    invoke-static {v3, v4, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 174
    invoke-virtual {v0, v1}, Ljava/lang/Exception;->addSuppressed(Ljava/lang/Throwable;)V

    .line 177
    :goto_3
    iput v2, p0, Landroidx/media3/effect/GlTextureCopier;->fboId:I

    :cond_4
    if-nez v0, :cond_5

    return-void

    .line 180
    :cond_5
    invoke-static {v0}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object v0

    throw v0
.end method
