.class final Landroidx/media3/effect/FrameProcessorUtils;
.super Ljava/lang/Object;
.source "FrameProcessorUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;
    }
.end annotation


# static fields
.field private static final FENCE_TIMEOUT_DURATION:Lj$/time/Duration;

.field private static final TAG:Ljava/lang/String; = "FrameProcessorUtils"

.field private static final TIMEOUT_MS:J = 0x1f4L


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/16 v0, 0x1f4

    .line 58
    invoke-static {v0, v1}, Lj$/time/Duration;->ofMillis(J)Lj$/time/Duration;

    move-result-object v0

    sput-object v0, Landroidx/media3/effect/FrameProcessorUtils;->FENCE_TIMEOUT_DURATION:Lj$/time/Duration;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 319
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createAndBindEglImage(Landroid/opengl/EGLDisplay;Landroid/hardware/HardwareBuffer;Landroidx/media3/effect/HardwareBufferJniWrapper;IZ)Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v0

    .line 136
    invoke-interface {p2, v0, v1, p1}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeCreateEglImageFromHardwareBuffer(JLandroid/hardware/HardwareBuffer;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-eqz p0, :cond_2

    .line 141
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->generateTexture()I

    move-result p0

    .line 142
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V

    .line 143
    invoke-static {p3, p0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 144
    invoke-interface {p2, p3, v2, v3}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeBindEGLImage(IJ)Z

    move-result p3

    if-eqz p3, :cond_1

    if-eqz p4, :cond_0

    .line 152
    invoke-static {p0}, Landroidx/media3/common/util/GlUtil;->createFboForTexture(I)I

    move-result p2

    .line 153
    invoke-static {p1}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result p3

    invoke-static {p1}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result p1

    invoke-static {p2, p3, p1}, Landroidx/media3/common/util/GlUtil;->focusFramebufferUsingCurrentContext(III)V

    goto :goto_0

    :cond_0
    const/4 p2, -0x1

    .line 156
    :goto_0
    new-instance p1, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;

    invoke-direct {p1, v2, v3, p0, p2}, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;-><init>(JII)V

    return-object p1

    .line 145
    :cond_1
    invoke-interface {p2, v0, v1, v2, v3}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeDestroyEGLImage(JJ)Z

    .line 146
    invoke-static {p0}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    .line 147
    new-instance p0, Landroidx/media3/common/util/GlUtil$GlException;

    const-string p1, "Failed to bind EGLImage to texture"

    invoke-direct {p0, p1}, Landroidx/media3/common/util/GlUtil$GlException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 138
    :cond_2
    new-instance p0, Landroidx/media3/common/util/GlUtil$GlException;

    const-string p1, "Failed to create EGLImage from HardwareBuffer"

    invoke-direct {p0, p1}, Landroidx/media3/common/util/GlUtil$GlException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static generateSyncFences(I)Lcom/google/common/collect/ImmutableList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/video/SyncFenceWrapper;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 177
    const-string v0, "eglDestroySync failed"

    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getDefaultEglDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v1

    const/16 v2, 0x3055

    .line 178
    invoke-static {v1, v2}, Landroid/opengl/EGL14;->eglQueryString(Landroid/opengl/EGLDisplay;I)Ljava/lang/String;

    move-result-object v2

    .line 179
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v3, v4, :cond_5

    const-string v3, "EGL_ANDROID_native_fence_sync"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 182
    :cond_0
    invoke-static {}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m()Landroid/opengl/EGLSync;

    move-result-object v2

    .line 183
    new-instance v3, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v3}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    const/4 v4, 0x1

    .line 185
    :try_start_0
    new-array v5, v4, [J

    const/4 v6, 0x0

    const-wide/16 v7, 0x3038

    aput-wide v7, v5, v6

    const/16 v7, 0x3144

    .line 186
    invoke-static {v1, v7, v5, v6}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;I[JI)Landroid/opengl/EGLSync;

    move-result-object v2

    .line 191
    const-string v5, "eglCreateSync failed"

    invoke-static {v5}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 192
    invoke-static {}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m()Landroid/opengl/EGLSync;

    move-result-object v5

    if-ne v2, v5, :cond_1

    .line 193
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    invoke-static {v1, v2}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Z

    .line 217
    invoke-static {v0}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    return-object p0

    .line 195
    :cond_1
    :try_start_1
    invoke-static {v1, v2}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Landroid/hardware/SyncFence;

    move-result-object v5

    .line 196
    const-string v7, "eglDupNativeFenceFDANDROID failed"

    invoke-static {v7}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 197
    invoke-static {v5}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/SyncFence;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 200
    invoke-static {}, Landroid/opengl/GLES20;->glFlush()V

    .line 201
    invoke-static {v1, v2}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Landroid/hardware/SyncFence;

    move-result-object v5

    .line 202
    const-string v7, "eglDupNativeFenceFDANDROID failed after glFlush"

    invoke-static {v7}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 204
    :cond_2
    invoke-static {v5}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/SyncFence;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 205
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 216
    invoke-static {v1, v2}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Z

    .line 217
    invoke-static {v0}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    return-object p0

    .line 207
    :cond_3
    :try_start_2
    invoke-static {v5}, Landroidx/media3/common/video/SyncFenceWrapper;->of(Landroid/hardware/SyncFence;)Landroidx/media3/common/video/SyncFenceWrapper;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    :goto_0
    add-int/lit8 v5, p0, -0x1

    if-ge v6, v5, :cond_4

    .line 209
    invoke-static {v1, v2}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Landroid/hardware/SyncFence;

    move-result-object v5

    .line 210
    const-string v7, "eglDupNativeFenceFDANDROID failed for input frame"

    invoke-static {v7}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 211
    invoke-static {v5}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/SyncFence;)Z

    move-result v7

    invoke-static {v7}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 212
    invoke-static {v5}, Landroidx/media3/common/video/SyncFenceWrapper;->of(Landroid/hardware/SyncFence;)Landroidx/media3/common/video/SyncFenceWrapper;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 216
    :cond_4
    invoke-static {v1, v2}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Z

    .line 217
    invoke-static {v0}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 219
    invoke-virtual {v3}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 216
    invoke-static {v1, v2}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Z

    .line 217
    invoke-static {v0}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 218
    throw p0

    .line 180
    :cond_5
    :goto_1
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method public static releaseEglImageTexture(Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;Landroidx/media3/effect/HardwareBufferJniWrapper;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 163
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getDefaultEglDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v0

    invoke-virtual {v0}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v0

    .line 164
    iget v2, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->fboId:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 165
    iget v2, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->fboId:I

    invoke-static {v2}, Landroidx/media3/common/util/GlUtil;->deleteFbo(I)V

    .line 167
    :cond_0
    iget v2, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->outputTexId:I

    iget v3, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->texId:I

    if-eq v2, v3, :cond_1

    .line 168
    iget v2, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->outputTexId:I

    invoke-static {v2}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    .line 170
    :cond_1
    iget v2, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->texId:I

    invoke-static {v2}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    .line 171
    iget-wide v2, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->eglImage:J

    invoke-interface {p1, v0, v1, v2, v3}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeDestroyEGLImage(JJ)Z

    return-void
.end method

.method public static releaseOpenGl(Landroidx/media3/common/GlObjectsProvider;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 108
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getDefaultEglDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v0

    invoke-interface {p0, v0}, Landroidx/media3/common/GlObjectsProvider;->release(Landroid/opengl/EGLDisplay;)V

    return-void
.end method

.method private static varargs runAllAndAccumulateExceptionInternal([Landroidx/media3/common/util/ThrowingRunnable;)Landroidx/media3/common/VideoFrameProcessingException;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroidx/media3/common/util/ThrowingRunnable<",
            "*>;)",
            "Landroidx/media3/common/VideoFrameProcessingException;"
        }
    .end annotation

    .line 301
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p0, v2

    if-nez v3, :cond_0

    goto :goto_1

    .line 306
    :cond_0
    :try_start_0
    invoke-interface {v3}, Landroidx/media3/common/util/ThrowingRunnable;->run()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 308
    invoke-static {v3}, Landroidx/media3/common/VideoFrameProcessingException;->from(Ljava/lang/Exception;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object v3

    if-nez v1, :cond_1

    move-object v1, v3

    goto :goto_1

    .line 312
    :cond_1
    invoke-virtual {v1, v3}, Landroidx/media3/common/VideoFrameProcessingException;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public static varargs runAllAndAccumulateExceptions(Landroidx/media3/common/util/Consumer;[Landroidx/media3/common/util/ThrowingRunnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;[",
            "Landroidx/media3/common/util/ThrowingRunnable<",
            "*>;)V"
        }
    .end annotation

    .line 291
    invoke-static {p1}, Landroidx/media3/effect/FrameProcessorUtils;->runAllAndAccumulateExceptionInternal([Landroidx/media3/common/util/ThrowingRunnable;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 293
    invoke-interface {p0, p1}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static varargs runAllAndAccumulateExceptions([Landroidx/media3/common/util/ThrowingRunnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroidx/media3/common/util/ThrowingRunnable<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 272
    invoke-static {p0}, Landroidx/media3/effect/FrameProcessorUtils;->runAllAndAccumulateExceptionInternal([Landroidx/media3/common/util/ThrowingRunnable;)Landroidx/media3/common/VideoFrameProcessingException;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 274
    :cond_0
    throw p0
.end method

.method public static setupOpenGl(Landroidx/media3/common/GlObjectsProvider;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 95
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getDefaultEglDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v0

    const/4 v1, 0x2

    .line 96
    sget-object v2, Landroidx/media3/common/util/GlUtil;->EGL_CONFIG_ATTRIBUTES_RGBA_8888:[I

    .line 97
    invoke-interface {p0, v0, v1, v2}, Landroidx/media3/common/GlObjectsProvider;->createEglContext(Landroid/opengl/EGLDisplay;I[I)Landroid/opengl/EGLContext;

    move-result-object v1

    .line 96
    invoke-interface {p0, v1, v0}, Landroidx/media3/common/GlObjectsProvider;->createFocusedPlaceholderEglSurface(Landroid/opengl/EGLContext;Landroid/opengl/EGLDisplay;)Landroid/opengl/EGLSurface;

    return-void
.end method

.method public static shutdownGlExecutorService(Ljava/util/concurrent/ExecutorService;)V
    .locals 3

    .line 113
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 115
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1f4

    invoke-interface {p0, v1, v2, v0}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 116
    const-string p0, "FrameProcessorUtils"

    const-string v0, "Failed to shut down GL Executor"

    invoke-static {p0, v0}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    .line 119
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method

.method public static submitToGlExecutor(Ljava/util/concurrent/Callable;Lcom/google/common/util/concurrent/ListeningExecutorService;Landroidx/media3/common/util/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Void;",
            ">;",
            "Lcom/google/common/util/concurrent/ListeningExecutorService;",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/VideoFrameProcessingException;",
            ">;)V"
        }
    .end annotation

    .line 247
    invoke-interface {p1, p0}, Lcom/google/common/util/concurrent/ListeningExecutorService;->submit(Ljava/util/concurrent/Callable;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    new-instance p1, Landroidx/media3/effect/FrameProcessorUtils$1;

    invoke-direct {p1, p2}, Landroidx/media3/effect/FrameProcessorUtils$1;-><init>(Landroidx/media3/common/util/Consumer;)V

    .line 257
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object p2

    .line 246
    invoke-static {p0, p1, p2}, Lcom/google/common/util/concurrent/Futures;->addCallback(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public static waitAndCloseFence(Landroidx/media3/common/video/AsyncFrame;)Z
    .locals 1

    .line 227
    iget-object p0, p0, Landroidx/media3/common/video/AsyncFrame;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 232
    :cond_0
    sget-object v0, Landroidx/media3/effect/FrameProcessorUtils;->FENCE_TIMEOUT_DURATION:Lj$/time/Duration;

    invoke-virtual {p0, v0}, Landroidx/media3/common/video/SyncFenceWrapper;->await(Lj$/time/Duration;)Z

    move-result v0

    .line 233
    invoke-virtual {p0}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    return v0
.end method
