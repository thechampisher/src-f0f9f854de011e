.class final Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "DefaultHardwareBufferEffectsPipeline.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->processFrames(Lcom/google/common/collect/ImmutableList;Landroidx/media3/effect/HardwareBufferFrame;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$processFrames$2"
    f = "DefaultHardwareBufferEffectsPipeline.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $inputFrames:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

.field label:I

.field final synthetic this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;


# direct methods
.method constructor <init>(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/effect/HardwareBufferFrame;Lcom/google/common/collect/ImmutableList;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    iput-object p2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    iput-object p3, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;

    iget-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    iget-object v2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    invoke-direct {p1, v0, v1, v2, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;-><init>(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/effect/HardwareBufferFrame;Lcom/google/common/collect/ImmutableList;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 33

    move-object/from16 v1, p0

    const-string v2, "eglDestroySync failed"

    const-string v0, "eglDupNativeFenceFDANDROID(...)"

    const-string v3, "Check failed."

    const-string v4, "Required value was null."

    const-string v5, "Invalid output dimensions: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 200
    iget v6, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->label:I

    if-nez v6, :cond_2b

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 201
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/List;

    .line 202
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/List;

    .line 203
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/List;

    .line 204
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/List;

    .line 211
    :try_start_0
    iget-object v13, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v13}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$maybeSetupGl(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)V

    .line 213
    iget-object v13, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    iget-object v13, v13, Landroidx/media3/effect/HardwareBufferFrame;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    if-eqz v13, :cond_20

    .line 214
    invoke-static {v13}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v18

    .line 215
    invoke-static {v13}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v19

    if-lez v18, :cond_1f

    if-lez v19, :cond_1f

    .line 224
    iget-object v5, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v5}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getTargetFormat$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/common/Format;

    move-result-object v5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v5, v5, Landroidx/media3/common/Format;->width:I

    .line 225
    iget-object v14, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v14}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getTargetFormat$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/common/Format;

    move-result-object v14

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v14, v14, Landroidx/media3/common/Format;->height:I

    .line 226
    iget-object v15, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v15}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getOverlayMatrixProvider$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/OverlayMatrixProvider;

    move-result-object v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_c

    const-wide/16 v20, 0x0

    :try_start_1
    new-instance v10, Landroidx/media3/common/util/Size;

    invoke-direct {v10, v5, v14}, Landroidx/media3/common/util/Size;-><init>(II)V

    invoke-virtual {v15, v10}, Landroidx/media3/effect/OverlayMatrixProvider;->configure(Landroidx/media3/common/util/Size;)V

    .line 228
    iget-object v10, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    const/4 v11, 0x0

    :goto_0
    if-ge v11, v10, :cond_8

    .line 229
    :try_start_2
    iget-object v12, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v12, v11}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/media3/effect/HardwareBufferFrame;

    .line 230
    iget-object v15, v12, Landroidx/media3/effect/HardwareBufferFrame;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    if-eqz v15, :cond_7

    move-object/from16 v23, v2

    .line 234
    iget-object v2, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object/from16 v24, v4

    :try_start_3
    iget-object v4, v12, Landroidx/media3/effect/HardwareBufferFrame;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    invoke-static {v2, v4}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$waitAndClose(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 238
    iget-object v2, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getHardwareBufferJniWrapper$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/HardwareBufferJniWrapper;

    move-result-object v2

    .line 239
    iget-object v4, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v4}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLDisplay;

    move-result-object v4

    if-eqz v4, :cond_6

    move/from16 v17, v10

    move/from16 v25, v11

    invoke-virtual {v4}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v10

    .line 238
    invoke-interface {v2, v10, v11, v15}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeCreateEglImageFromHardwareBuffer(JLandroid/hardware/HardwareBuffer;)J

    move-result-wide v10

    cmp-long v2, v10, v20

    if-eqz v2, :cond_5

    .line 243
    invoke-static {v10, v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 245
    invoke-static {v15}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/hardware/HardwareBuffer;)I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_1

    const/16 v2, 0xde1

    goto :goto_2

    :cond_1
    const v2, 0x8d65

    :goto_2
    move/from16 v16, v4

    .line 249
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->generateTexture()I

    move-result v4

    .line 250
    invoke-static {v2, v4}, Landroid/opengl/GLES20;->glBindTexture(II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object/from16 v26, v7

    .line 251
    :try_start_4
    iget-object v7, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v7}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getHardwareBufferJniWrapper$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/HardwareBufferJniWrapper;

    move-result-object v7

    invoke-interface {v7, v2, v10, v11}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeBindEGLImage(IJ)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 252
    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v16, :cond_3

    .line 266
    invoke-static {v15}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v2

    .line 267
    invoke-static {v15}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v7

    const/4 v10, 0x0

    .line 265
    invoke-static {v2, v7, v10}, Landroidx/media3/common/util/GlUtil;->createTexture(IIZ)I

    move-result v2

    .line 270
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 271
    invoke-static {v2}, Landroidx/media3/common/util/GlUtil;->createFboForTexture(I)I

    move-result v7

    .line 272
    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 275
    invoke-static {v15}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v10

    .line 276
    invoke-static {v15}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v11

    .line 273
    invoke-static {v7, v10, v11}, Landroidx/media3/common/util/GlUtil;->focusFramebufferUsingCurrentContext(III)V

    .line 278
    iget-object v7, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v7}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getExternalCopyGlProgram$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/common/util/GlProgram;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 279
    invoke-virtual {v7}, Landroidx/media3/common/util/GlProgram;->use()V

    .line 280
    const-string/jumbo v10, "uTexSampler"

    const/4 v11, 0x0

    invoke-virtual {v7, v10, v4, v11}, Landroidx/media3/common/util/GlProgram;->setSamplerTexIdUniform(Ljava/lang/String;II)V

    .line 281
    invoke-virtual {v7}, Landroidx/media3/common/util/GlProgram;->bindAttributesAndUniforms()V

    const/4 v4, 0x5

    const/4 v7, 0x4

    .line 282
    invoke-static {v4, v11, v7}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 283
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V

    move/from16 v28, v2

    goto :goto_3

    .line 278
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    move/from16 v28, v4

    .line 290
    :goto_3
    new-instance v27, Landroidx/media3/common/GlTextureInfo;

    .line 294
    invoke-static {v15}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v31

    .line 295
    invoke-static {v15}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v32

    const/16 v29, -0x1

    const/16 v30, -0x1

    .line 290
    invoke-direct/range {v27 .. v32}, Landroidx/media3/common/GlTextureInfo;-><init>(IIIII)V

    move-object/from16 v2, v27

    .line 297
    iget-object v4, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v4}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getOverlaySettingsProvider$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Lkotlin/jvm/functions/Function1;

    move-result-object v4

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v4, v12}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/common/OverlaySettings;

    .line 300
    iget-object v7, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v7}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getPresentationEffect$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/Presentation;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v15}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v10

    invoke-static {v15}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v11

    invoke-virtual {v7, v10, v11}, Landroidx/media3/effect/Presentation;->configure(II)Landroidx/media3/common/util/Size;

    .line 302
    iget-object v7, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v7}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getPresentationEffect$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/Presentation;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-wide v10, v12, Landroidx/media3/effect/HardwareBufferFrame;->presentationTimeUs:J

    invoke-virtual {v7, v10, v11}, Landroidx/media3/effect/Presentation;->getGlMatrixArray(J)[F

    move-result-object v31

    .line 306
    iget-object v7, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v7}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getOverlayMatrixProvider$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/OverlayMatrixProvider;

    move-result-object v7

    .line 307
    new-instance v10, Landroidx/media3/common/util/Size;

    invoke-direct {v10, v5, v14}, Landroidx/media3/common/util/Size;-><init>(II)V

    .line 306
    invoke-virtual {v7, v10, v4}, Landroidx/media3/effect/OverlayMatrixProvider;->getTransformationMatrix(Landroidx/media3/common/util/Size;Landroidx/media3/common/OverlaySettings;)[F

    move-result-object v29

    const/16 v7, 0x10

    .line 312
    new-array v7, v7, [F

    const/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v28, 0x0

    move-object/from16 v27, v7

    .line 313
    invoke-static/range {v27 .. v32}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 322
    new-instance v10, Landroidx/media3/effect/GlCompositionFrame;

    invoke-direct {v10, v2, v4, v7}, Landroidx/media3/effect/GlCompositionFrame;-><init>(Landroidx/media3/common/GlTextureInfo;Landroidx/media3/common/OverlaySettings;[F)V

    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v25, 0x1

    move/from16 v10, v17

    move-object/from16 v2, v23

    move-object/from16 v4, v24

    move-object/from16 v7, v26

    goto/16 :goto_0

    .line 251
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    move-object/from16 v26, v7

    .line 242
    new-instance v0, Landroidx/media3/common/util/GlUtil$GlException;

    const-string v2, "Failed to create input EGLImage"

    invoke-direct {v0, v2}, Landroidx/media3/common/util/GlUtil$GlException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    move-object/from16 v26, v7

    .line 239
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_7
    move-object/from16 v24, v4

    move-object/from16 v26, v7

    .line 230
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object/from16 v24, v4

    :goto_4
    move-object/from16 v26, v7

    :goto_5
    move-wide/from16 v10, v20

    const/4 v12, 0x0

    const/16 v22, 0x0

    goto/16 :goto_10

    :cond_8
    move-object/from16 v23, v2

    move-object/from16 v24, v4

    move-object/from16 v26, v7

    const/4 v4, 0x1

    .line 326
    :try_start_5
    iget-object v2, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    iget-object v5, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    iget-object v5, v5, Landroidx/media3/effect/HardwareBufferFrame;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    invoke-static {v2, v5}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$waitAndClose(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 330
    iget-object v2, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getHardwareBufferJniWrapper$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/HardwareBufferJniWrapper;

    move-result-object v2

    .line 331
    iget-object v5, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v5}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLDisplay;

    move-result-object v5

    if-eqz v5, :cond_1e

    invoke-virtual {v5}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v10

    .line 330
    invoke-interface {v2, v10, v11, v13}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeCreateEglImageFromHardwareBuffer(JLandroid/hardware/HardwareBuffer;)J

    move-result-wide v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    cmp-long v2, v10, v20

    if-eqz v2, :cond_1d

    .line 339
    :try_start_6
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->generateTexture()I

    move-result v15
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    const/16 v5, 0xde1

    .line 340
    :try_start_7
    invoke-static {v5, v15}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 341
    iget-object v7, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v7}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getHardwareBufferJniWrapper$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/HardwareBufferJniWrapper;

    move-result-object v7

    invoke-interface {v7, v5, v10, v11}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeBindEGLImage(IJ)Z

    move-result v5

    if-eqz v5, :cond_1c

    .line 343
    invoke-static {v15}, Landroidx/media3/common/util/GlUtil;->createFboForTexture(I)I

    move-result v16
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 345
    :try_start_8
    new-instance v14, Landroidx/media3/common/GlTextureInfo;

    const/16 v17, -0x1

    invoke-direct/range {v14 .. v19}, Landroidx/media3/common/GlTextureInfo;-><init>(IIIII)V

    .line 354
    iget-object v5, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v5}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getCompositorGlProgram$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/DefaultCompositorGlProgram;

    move-result-object v5

    if-eqz v5, :cond_1b

    invoke-virtual {v5, v6, v14}, Landroidx/media3/effect/DefaultCompositorGlProgram;->drawFrame(Ljava/util/List;Landroidx/media3/common/GlTextureInfo;)V

    .line 358
    new-instance v5, Ljava/util/ArrayList;

    iget-object v6, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v6}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 359
    iget-object v6, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v6}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLDisplay;

    move-result-object v6

    if-eqz v6, :cond_1a

    const/16 v7, 0x3055

    .line 360
    invoke-static {v6, v7}, Landroid/opengl/EGL14;->eglQueryString(Landroid/opengl/EGLDisplay;I)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_9

    const-string v7, ""

    .line 361
    :cond_9
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v13, 0x21

    const/4 v14, 0x0

    if-lt v12, v13, :cond_e

    check-cast v7, Ljava/lang/CharSequence;

    const-string v12, "EGL_ANDROID_native_fence_sync"

    check-cast v12, Ljava/lang/CharSequence;

    const/4 v13, 0x2

    const/4 v4, 0x0

    invoke-static {v7, v12, v4, v13, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e

    const/4 v7, 0x1

    .line 366
    new-array v7, v7, [J

    const-wide/16 v12, 0x3038

    aput-wide v12, v7, v4

    const/16 v12, 0x3144

    .line 363
    invoke-static {v6, v12, v7, v4}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;I[JI)Landroid/opengl/EGLSync;

    move-result-object v7

    .line 369
    const-string v4, "eglCreateSync failed"

    invoke-static {v4}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 370
    invoke-static {}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m()Landroid/opengl/EGLSync;

    move-result-object v4

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    if-nez v4, :cond_e

    .line 372
    :try_start_9
    invoke-static {v6, v7}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Landroid/hardware/SyncFence;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 373
    const-string v12, "eglDupNativeFenceFDANDROID failed"

    invoke-static {v12}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 374
    invoke-static {v4}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/SyncFence;)Z

    move-result v12

    if-nez v12, :cond_a

    .line 377
    invoke-static {}, Landroid/opengl/GLES20;->glFlush()V

    .line 378
    invoke-static {v6, v7}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Landroid/hardware/SyncFence;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 379
    const-string v12, "eglDupNativeFenceFDANDROID failed after glFlush"

    invoke-static {v12}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 381
    :cond_a
    invoke-static {v4}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/SyncFence;)Z

    move-result v12

    if-eqz v12, :cond_d

    .line 382
    invoke-static {v4}, Landroidx/media3/common/video/SyncFenceWrapper;->of(Landroid/hardware/SyncFence;)Landroidx/media3/common/video/SyncFenceWrapper;

    move-result-object v4

    .line 383
    iget-object v12, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v12

    const/4 v13, 0x0

    :goto_6
    if-ge v13, v12, :cond_c

    .line 384
    invoke-static {v6, v7}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Landroid/hardware/SyncFence;

    move-result-object v14

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 385
    const-string v17, "eglDupNativeFenceFDANDROID failed for input frame"

    invoke-static/range {v17 .. v17}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 386
    invoke-static {v14}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/SyncFence;)Z

    move-result v17

    if-eqz v17, :cond_b

    .line 387
    invoke-static {v14}, Landroidx/media3/common/video/SyncFenceWrapper;->of(Landroid/hardware/SyncFence;)Landroidx/media3/common/video/SyncFenceWrapper;

    move-result-object v14

    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    goto :goto_6

    .line 386
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :cond_c
    move-object v14, v4

    .line 391
    :cond_d
    :try_start_a
    invoke-static {v6, v7}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Z

    .line 392
    invoke-static/range {v23 .. v23}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    goto :goto_7

    :catchall_3
    move-exception v0

    .line 391
    invoke-static {v6, v7}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Z

    .line 392
    invoke-static/range {v23 .. v23}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    throw v0

    :cond_e
    :goto_7
    if-nez v14, :cond_f

    .line 398
    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    .line 402
    :cond_f
    iget-object v0, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    .line 403
    invoke-virtual {v0}, Landroidx/media3/effect/HardwareBufferFrame;->buildUpon()Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    .line 404
    iget-object v4, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/effect/HardwareBufferFrame;

    iget-wide v12, v4, Landroidx/media3/effect/HardwareBufferFrame;->presentationTimeUs:J

    invoke-virtual {v0, v12, v13}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setPresentationTimeUs(J)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    .line 405
    iget-object v4, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v4, v6}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/effect/HardwareBufferFrame;

    iget-wide v12, v4, Landroidx/media3/effect/HardwareBufferFrame;->sequencePresentationTimeUs:J

    invoke-virtual {v0, v12, v13}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setSequencePresentationTimeUs(J)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    .line 406
    iget-object v4, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v4, v6}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/effect/HardwareBufferFrame;

    iget-wide v12, v4, Landroidx/media3/effect/HardwareBufferFrame;->releaseTimeNs:J

    invoke-virtual {v0, v12, v13}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setReleaseTimeNs(J)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    .line 407
    iget-object v4, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v4, v6}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/effect/HardwareBufferFrame;

    iget-object v4, v4, Landroidx/media3/effect/HardwareBufferFrame;->format:Landroidx/media3/common/Format;

    invoke-virtual {v0, v4}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setFormat(Landroidx/media3/common/Format;)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    .line 408
    iget-object v4, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$inputFrames:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v4, v6}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/effect/HardwareBufferFrame;

    invoke-virtual {v4}, Landroidx/media3/effect/HardwareBufferFrame;->getMetadata()Landroidx/media3/effect/HardwareBufferFrame$Metadata;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setMetadata(Landroidx/media3/effect/HardwareBufferFrame$Metadata;)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    .line 409
    invoke-virtual {v0, v14}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setAcquireFence(Landroidx/media3/common/video/SyncFenceWrapper;)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    .line 410
    invoke-virtual {v0}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->build()Landroidx/media3/effect/HardwareBufferFrame;

    move-result-object v0

    .line 411
    new-instance v4, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v5, Ljava/util/List;

    invoke-direct {v4, v0, v5}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;-><init>(Landroidx/media3/effect/HardwareBufferFrame;Ljava/util/List;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 414
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 415
    invoke-static {v5}, Landroidx/media3/common/util/GlUtil;->deleteFbo(I)V

    goto :goto_8

    :cond_10
    if-eqz v16, :cond_11

    .line 418
    invoke-static/range {v16 .. v16}, Landroidx/media3/common/util/GlUtil;->deleteFbo(I)V

    :cond_11
    if-eqz v15, :cond_12

    .line 421
    invoke-static {v15}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    :cond_12
    if-eqz v2, :cond_15

    .line 425
    iget-object v0, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getHardwareBufferJniWrapper$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/HardwareBufferJniWrapper;

    move-result-object v0

    .line 426
    iget-object v2, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLDisplay;

    move-result-object v2

    if-eqz v2, :cond_14

    invoke-virtual {v2}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v5

    .line 425
    invoke-interface {v0, v5, v6, v10, v11}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeDestroyEGLImage(JJ)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_9

    .line 424
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 426
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 431
    :cond_15
    :goto_9
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 432
    invoke-static {v2}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    goto :goto_a

    .line 434
    :cond_16
    invoke-interface/range {v26 .. v26}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    .line 436
    iget-object v2, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getHardwareBufferJniWrapper$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/HardwareBufferJniWrapper;

    move-result-object v2

    .line 437
    iget-object v7, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v7}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLDisplay;

    move-result-object v7

    if-eqz v7, :cond_18

    invoke-virtual {v7}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v7

    .line 436
    invoke-interface {v2, v7, v8, v5, v6}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeDestroyEGLImage(JJ)Z

    move-result v2

    if-eqz v2, :cond_17

    goto :goto_b

    .line 435
    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 437
    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_19
    return-object v4

    .line 359
    :cond_1a
    :try_start_b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 354
    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception v0

    move/from16 v22, v15

    move/from16 v12, v16

    goto/16 :goto_10

    :cond_1c
    const/4 v6, 0x0

    .line 341
    :try_start_c
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-exception v0

    goto :goto_c

    :catchall_6
    move-exception v0

    const/4 v6, 0x0

    :goto_c
    move v12, v6

    move/from16 v22, v15

    goto/16 :goto_10

    :catchall_7
    move-exception v0

    const/4 v6, 0x0

    :goto_d
    move v12, v6

    move/from16 v22, v12

    goto/16 :goto_10

    :cond_1d
    const/4 v6, 0x0

    .line 335
    :try_start_d
    new-instance v0, Landroidx/media3/common/util/GlUtil$GlException;

    const-string v2, "Failed to create output EGLImage"

    invoke-direct {v0, v2}, Landroidx/media3/common/util/GlUtil$GlException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    :catchall_8
    move-exception v0

    goto :goto_d

    :cond_1e
    const/4 v6, 0x0

    .line 331
    :try_start_e
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_9
    move-exception v0

    goto :goto_e

    :catchall_a
    move-exception v0

    move-object/from16 v24, v4

    move-object/from16 v26, v7

    :goto_e
    const/4 v6, 0x0

    goto/16 :goto_f

    :cond_1f
    move-object/from16 v24, v4

    move-object/from16 v26, v7

    move/from16 v0, v18

    move/from16 v2, v19

    const/4 v6, 0x0

    const-wide/16 v20, 0x0

    .line 217
    new-instance v4, Landroidx/media3/common/VideoFrameProcessingException;

    .line 218
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v0, 0x78

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". Format: "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    iget-object v2, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    iget-object v2, v2, Landroidx/media3/effect/HardwareBufferFrame;->format:Landroidx/media3/common/Format;

    iget v2, v2, Landroidx/media3/common/Format;->width:I

    .line 218
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 219
    iget-object v2, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->$outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    iget-object v2, v2, Landroidx/media3/effect/HardwareBufferFrame;->format:Landroidx/media3/common/Format;

    iget v2, v2, Landroidx/media3/common/Format;->height:I

    .line 218
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 219
    const-string v2, ". HardwareBuffer: "

    .line 218
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    invoke-static {v13}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v2

    .line 218
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 220
    invoke-static {v13}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v0

    .line 218
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v0, 0x2e

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 217
    invoke-direct {v4, v0}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/String;)V

    throw v4

    :cond_20
    move-object/from16 v24, v4

    move-object/from16 v26, v7

    const/4 v6, 0x0

    const-wide/16 v20, 0x0

    .line 213
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    :catchall_b
    move-exception v0

    goto :goto_f

    :catchall_c
    move-exception v0

    move-object/from16 v24, v4

    move-object/from16 v26, v7

    const/4 v6, 0x0

    const-wide/16 v20, 0x0

    :goto_f
    move v12, v6

    move/from16 v22, v12

    move-wide/from16 v10, v20

    .line 414
    :goto_10
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_21

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 415
    invoke-static {v4}, Landroidx/media3/common/util/GlUtil;->deleteFbo(I)V

    goto :goto_11

    :cond_21
    if-eqz v12, :cond_22

    .line 418
    invoke-static {v12}, Landroidx/media3/common/util/GlUtil;->deleteFbo(I)V

    :cond_22
    if-eqz v22, :cond_23

    .line 421
    invoke-static/range {v22 .. v22}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    :cond_23
    cmp-long v2, v10, v20

    if-eqz v2, :cond_26

    .line 425
    iget-object v2, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getHardwareBufferJniWrapper$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/HardwareBufferJniWrapper;

    move-result-object v2

    .line 426
    iget-object v4, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v4}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLDisplay;

    move-result-object v4

    if-eqz v4, :cond_25

    invoke-virtual {v4}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v4

    .line 425
    invoke-interface {v2, v4, v5, v10, v11}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeDestroyEGLImage(JJ)Z

    move-result v2

    if-eqz v2, :cond_24

    goto :goto_12

    .line 424
    :cond_24
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 426
    :cond_25
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 431
    :cond_26
    :goto_12
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_27

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 432
    invoke-static {v4}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    goto :goto_13

    .line 434
    :cond_27
    invoke-interface/range {v26 .. v26}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    .line 436
    iget-object v6, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v6}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getHardwareBufferJniWrapper$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/HardwareBufferJniWrapper;

    move-result-object v6

    .line 437
    iget-object v7, v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v7}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLDisplay;

    move-result-object v7

    if-eqz v7, :cond_29

    invoke-virtual {v7}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v7

    .line 436
    invoke-interface {v6, v7, v8, v4, v5}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeDestroyEGLImage(JJ)Z

    move-result v4

    if-eqz v4, :cond_28

    goto :goto_14

    .line 435
    :cond_28
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 437
    :cond_29
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 435
    :cond_2a
    throw v0

    .line 200
    :cond_2b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
