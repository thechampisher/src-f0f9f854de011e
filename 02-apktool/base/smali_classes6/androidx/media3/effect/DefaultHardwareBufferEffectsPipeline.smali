.class public final Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;
.super Ljava/lang/Object;
.source "DefaultHardwareBufferEffectsPipeline.kt"

# interfaces
.implements Landroidx/media3/effect/RenderingPacketConsumer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;,
        Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/media3/effect/RenderingPacketConsumer<",
        "Lcom/google/common/collect/ImmutableList<",
        "Landroidx/media3/effect/HardwareBufferFrame;",
        ">;",
        "Landroidx/media3/effect/HardwareBufferFrameQueue;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00aa\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 C2\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u0002\u0012\u0004\u0012\u00020\u00040\u0001:\u0002BCB-\u0008\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u000b0\n\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u0012\u0010(\u001a\u00020)2\u0008\u0010*\u001a\u0004\u0018\u00010\u0004H\u0016J\u001a\u0010+\u001a\u00020)2\u0010\u0010,\u001a\u000c\u0012\u0008\u0012\u00060.j\u0002`/0-H\u0016J\"\u00100\u001a\u00020)2\u0012\u00101\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u000202H\u0096@\u00a2\u0006\u0002\u00103J\u000e\u00104\u001a\u00020)H\u0096@\u00a2\u0006\u0002\u00105J\u0008\u00106\u001a\u00020)H\u0002J$\u00107\u001a\u0002082\u000c\u00109\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00022\u0006\u0010:\u001a\u00020\u0003H\u0082@\u00a2\u0006\u0002\u0010;J\u0016\u0010<\u001a\u00020\u00032\u0006\u0010=\u001a\u00020%H\u0082@\u00a2\u0006\u0002\u0010>J\u0012\u0010?\u001a\u00020)2\u0008\u0010@\u001a\u0004\u0018\u00010AH\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u000e\u001a\n \u0010*\u0004\u0018\u00010\u000f0\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010$\u001a\u0004\u0018\u00010%X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010&\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006D"
    }
    d2 = {
        "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;",
        "Landroidx/media3/effect/RenderingPacketConsumer;",
        "Lcom/google/common/collect/ImmutableList;",
        "Landroidx/media3/effect/HardwareBufferFrame;",
        "Landroidx/media3/effect/HardwareBufferFrameQueue;",
        "context",
        "Landroid/content/Context;",
        "hardwareBufferJniWrapper",
        "Landroidx/media3/effect/HardwareBufferJniWrapper;",
        "overlaySettingsProvider",
        "Lkotlin/Function1;",
        "Landroidx/media3/common/OverlaySettings;",
        "<init>",
        "(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)V",
        "internalExecutor",
        "Ljava/util/concurrent/ExecutorService;",
        "kotlin.jvm.PlatformType",
        "internalDispatcher",
        "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
        "isReleased",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "glObjectsProvider",
        "Landroidx/media3/common/GlObjectsProvider;",
        "eglDisplay",
        "Landroid/opengl/EGLDisplay;",
        "eglContext",
        "Landroid/opengl/EGLContext;",
        "eglSurface",
        "Landroid/opengl/EGLSurface;",
        "compositorGlProgram",
        "Landroidx/media3/effect/DefaultCompositorGlProgram;",
        "externalCopyGlProgram",
        "Landroidx/media3/common/util/GlProgram;",
        "outputBufferQueue",
        "overlayMatrixProvider",
        "Landroidx/media3/effect/OverlayMatrixProvider;",
        "targetFormat",
        "Landroidx/media3/common/Format;",
        "presentationEffect",
        "Landroidx/media3/effect/Presentation;",
        "setRenderOutput",
        "",
        "output",
        "setErrorConsumer",
        "errorConsumer",
        "Landroidx/media3/common/util/Consumer;",
        "Ljava/lang/Exception;",
        "Lkotlin/Exception;",
        "queuePacket",
        "packet",
        "Landroidx/media3/effect/PacketConsumer$Packet;",
        "(Landroidx/media3/effect/PacketConsumer$Packet;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "release",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "maybeSetupGl",
        "processFrames",
        "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;",
        "inputFrames",
        "outputFrame",
        "(Lcom/google/common/collect/ImmutableList;Landroidx/media3/effect/HardwareBufferFrame;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getOutputFrame",
        "format",
        "(Landroidx/media3/common/Format;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "waitAndClose",
        "fence",
        "Landroidx/media3/common/video/SyncFenceWrapper;",
        "ProcessedFrameResult",
        "Companion",
        "lib-effect"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;

.field private static final FENCE_TIMEOUT:Lj$/time/Duration;

.field private static final TIMEOUT_MS:J = 0x2710L


# instance fields
.field private compositorGlProgram:Landroidx/media3/effect/DefaultCompositorGlProgram;

.field private final context:Landroid/content/Context;

.field private eglContext:Landroid/opengl/EGLContext;

.field private eglDisplay:Landroid/opengl/EGLDisplay;

.field private eglSurface:Landroid/opengl/EGLSurface;

.field private externalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

.field private final glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

.field private final hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

.field private final internalDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

.field private final internalExecutor:Ljava/util/concurrent/ExecutorService;

.field private final isReleased:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private outputBufferQueue:Landroidx/media3/effect/HardwareBufferFrameQueue;

.field private final overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;

.field private final overlaySettingsProvider:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            "Landroidx/media3/common/OverlaySettings;",
            ">;"
        }
    .end annotation
.end field

.field private presentationEffect:Landroidx/media3/effect/Presentation;

.field private targetFormat:Landroidx/media3/common/Format;


# direct methods
.method public static synthetic $r8$lambda$QDtRIx-h4_Xm9-bQeWf-DT0HskA()V
    .locals 0

    invoke-static {}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->getOutputFrame$lambda$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$b_hxDNCmP3oUv6cryIvfgkAFpgQ(Lkotlinx/coroutines/CompletableDeferred;)V
    .locals 0

    invoke-static {p0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->getOutputFrame$lambda$0(Lkotlinx/coroutines/CompletableDeferred;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->Companion:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;

    const-wide/16 v0, 0x1f4

    .line 505
    invoke-static {v0, v1}, Lj$/time/Duration;->ofMillis(J)Lj$/time/Duration;

    move-result-object v0

    sput-object v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->FENCE_TIMEOUT:Lj$/time/Duration;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/effect/HardwareBufferJniWrapper;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            "+",
            "Landroidx/media3/common/OverlaySettings;",
            ">;)V"
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->context:Landroid/content/Context;

    .line 66
    iput-object p2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 67
    iput-object p3, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->overlaySettingsProvider:Lkotlin/jvm/functions/Function1;

    .line 71
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->internalExecutor:Ljava/util/concurrent/ExecutorService;

    .line 72
    const-string p2, "internalExecutor"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->internalDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    .line 73
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->isReleased:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 74
    new-instance p1, Landroidx/media3/effect/DefaultGlObjectsProvider;

    invoke-direct {p1}, Landroidx/media3/effect/DefaultGlObjectsProvider;-><init>()V

    check-cast p1, Landroidx/media3/common/GlObjectsProvider;

    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 84
    new-instance p1, Landroidx/media3/effect/OverlayMatrixProvider;

    invoke-direct {p1}, Landroidx/media3/effect/OverlayMatrixProvider;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;-><init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final synthetic access$getCompositorGlProgram$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/DefaultCompositorGlProgram;
    .locals 0

    .line 61
    iget-object p0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->compositorGlProgram:Landroidx/media3/effect/DefaultCompositorGlProgram;

    return-object p0
.end method

.method public static final synthetic access$getEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLDisplay;
    .locals 0

    .line 61
    iget-object p0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->eglDisplay:Landroid/opengl/EGLDisplay;

    return-object p0
.end method

.method public static final synthetic access$getEglSurface$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLSurface;
    .locals 0

    .line 61
    iget-object p0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->eglSurface:Landroid/opengl/EGLSurface;

    return-object p0
.end method

.method public static final synthetic access$getExternalCopyGlProgram$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/common/util/GlProgram;
    .locals 0

    .line 61
    iget-object p0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->externalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    return-object p0
.end method

.method public static final synthetic access$getGlObjectsProvider$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/common/GlObjectsProvider;
    .locals 0

    .line 61
    iget-object p0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    return-object p0
.end method

.method public static final synthetic access$getHardwareBufferJniWrapper$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/HardwareBufferJniWrapper;
    .locals 0

    .line 61
    iget-object p0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    return-object p0
.end method

.method public static final synthetic access$getOutputFrame(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/common/Format;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->getOutputFrame(Landroidx/media3/common/Format;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getOverlayMatrixProvider$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/OverlayMatrixProvider;
    .locals 0

    .line 61
    iget-object p0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;

    return-object p0
.end method

.method public static final synthetic access$getOverlaySettingsProvider$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 61
    iget-object p0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->overlaySettingsProvider:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getPresentationEffect$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/Presentation;
    .locals 0

    .line 61
    iget-object p0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->presentationEffect:Landroidx/media3/effect/Presentation;

    return-object p0
.end method

.method public static final synthetic access$getTargetFormat$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/common/Format;
    .locals 0

    .line 61
    iget-object p0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->targetFormat:Landroidx/media3/common/Format;

    return-object p0
.end method

.method public static final synthetic access$maybeSetupGl(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->maybeSetupGl()V

    return-void
.end method

.method public static final synthetic access$processFrames(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Lcom/google/common/collect/ImmutableList;Landroidx/media3/effect/HardwareBufferFrame;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2, p3}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->processFrames(Lcom/google/common/collect/ImmutableList;Landroidx/media3/effect/HardwareBufferFrame;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setCompositorGlProgram$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/effect/DefaultCompositorGlProgram;)V
    .locals 0

    .line 61
    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->compositorGlProgram:Landroidx/media3/effect/DefaultCompositorGlProgram;

    return-void
.end method

.method public static final synthetic access$setEglContext$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroid/opengl/EGLContext;)V
    .locals 0

    .line 61
    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->eglContext:Landroid/opengl/EGLContext;

    return-void
.end method

.method public static final synthetic access$setEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroid/opengl/EGLDisplay;)V
    .locals 0

    .line 61
    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->eglDisplay:Landroid/opengl/EGLDisplay;

    return-void
.end method

.method public static final synthetic access$setEglSurface$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroid/opengl/EGLSurface;)V
    .locals 0

    .line 61
    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->eglSurface:Landroid/opengl/EGLSurface;

    return-void
.end method

.method public static final synthetic access$setExternalCopyGlProgram$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/common/util/GlProgram;)V
    .locals 0

    .line 61
    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->externalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    return-void
.end method

.method public static final synthetic access$waitAndClose(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->waitAndClose(Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method

.method public static final create(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->Companion:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;

    invoke-virtual {v0, p0, p1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;->create(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    move-result-object p0

    return-object p0
.end method

.method public static final create(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/effect/HardwareBufferJniWrapper;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            "+",
            "Landroidx/media3/common/OverlaySettings;",
            ">;)",
            "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->Companion:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;

    invoke-virtual {v0, p0, p1, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;->create(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    move-result-object p0

    return-object p0
.end method

.method private final getOutputFrame(Landroidx/media3/common/Format;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/Format;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;

    iget v1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;

    invoke-direct {v0, p0, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;-><init>(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 445
    iget v2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->I$1:I

    iget p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->I$0:I

    iget-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->L$3:Ljava/lang/Object;

    check-cast p1, Landroidx/media3/effect/HardwareBufferFrame;

    iget-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->L$2:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CompletableDeferred;

    iget-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->L$1:Ljava/lang/Object;

    check-cast p1, Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat;

    iget-object v0, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->L$0:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/common/Format;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 446
    iget p2, p1, Landroidx/media3/common/Format;->width:I

    .line 447
    iget v2, p1, Landroidx/media3/common/Format;->height:I

    .line 450
    new-instance v4, Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;

    invoke-direct {v4}, Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;-><init>()V

    .line 451
    invoke-virtual {v4, p2}, Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;->setWidth(I)Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;

    move-result-object v4

    .line 452
    invoke-virtual {v4, v2}, Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;->setHeight(I)Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;

    move-result-object v4

    .line 453
    iget v5, p1, Landroidx/media3/common/Format;->rotationDegrees:I

    invoke-virtual {v4, v5}, Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;->setRotationDegrees(I)Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;

    move-result-object v4

    .line 455
    iget-object v5, p1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    invoke-static {v5}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/16 v5, 0x2b

    goto :goto_1

    :cond_3
    move v5, v3

    .line 454
    :goto_1
    invoke-virtual {v4, v5}, Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;->setPixelFormat(I)Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;

    move-result-object v4

    const-wide/16 v5, 0x300

    .line 458
    invoke-virtual {v4, v5, v6}, Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;->setUsageFlags(J)Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;

    move-result-object v4

    .line 461
    iget-object v5, p1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    if-nez v5, :cond_4

    sget-object v5, Landroidx/media3/common/ColorInfo;->SDR_BT709_LIMITED:Landroidx/media3/common/ColorInfo;

    const-string v6, "SDR_BT709_LIMITED"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_4
    invoke-virtual {v4, v5}, Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;->setColorInfo(Landroidx/media3/common/ColorInfo;)Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;

    move-result-object v4

    .line 462
    invoke-virtual {v4}, Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat$Builder;->build()Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat;

    move-result-object v4

    const/4 v5, 0x0

    .line 466
    invoke-static {v5, v3, v5}, Lkotlinx/coroutines/CompletableDeferredKt;->CompletableDeferred$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableDeferred;

    move-result-object v6

    .line 468
    iget-object v7, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->outputBufferQueue:Landroidx/media3/effect/HardwareBufferFrameQueue;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v8, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$$ExternalSyntheticLambda0;

    invoke-direct {v8, v6}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$$ExternalSyntheticLambda0;-><init>(Lkotlinx/coroutines/CompletableDeferred;)V

    invoke-interface {v7, v4, v8}, Landroidx/media3/effect/HardwareBufferFrameQueue;->dequeue(Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat;Ljava/lang/Runnable;)Landroidx/media3/effect/HardwareBufferFrame;

    move-result-object v7

    if-nez v7, :cond_7

    .line 473
    new-instance v8, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$2;

    invoke-direct {v8, v6, v5}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$2;-><init>(Lkotlinx/coroutines/CompletableDeferred;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->L$0:Ljava/lang/Object;

    iput-object v4, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->L$1:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->L$2:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->L$3:Ljava/lang/Object;

    iput p2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->I$0:I

    iput v2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->I$1:I

    iput v3, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$getOutputFrame$1;->label:I

    const-wide/16 p1, 0x2710

    invoke-static {p1, p2, v8, v0}, Lkotlinx/coroutines/TimeoutKt;->withTimeout(JLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    return-object v1

    :cond_5
    move-object p1, v4

    .line 474
    :goto_2
    iget-object p2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->outputBufferQueue:Landroidx/media3/effect/HardwareBufferFrameQueue;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p2, p1, v0}, Landroidx/media3/effect/HardwareBufferFrameQueue;->dequeue(Landroidx/media3/effect/HardwareBufferFrameQueue$FrameFormat;Ljava/lang/Runnable;)Landroidx/media3/effect/HardwareBufferFrame;

    move-result-object p1

    if-eqz p1, :cond_6

    return-object p1

    .line 476
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Check failed."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    return-object v7
.end method

.method private static final getOutputFrame$lambda$0(Lkotlinx/coroutines/CompletableDeferred;)V
    .locals 1

    .line 470
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {p0, v0}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method private static final getOutputFrame$lambda$1()V
    .locals 0

    return-void
.end method

.method private final maybeSetupGl()V
    .locals 5

    .line 156
    iget-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->eglContext:Landroid/opengl/EGLContext;

    if-eqz v0, :cond_0

    return-void

    .line 159
    :cond_0
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getDefaultEglDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v0

    const-string v1, "getDefaultEglDisplay(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 160
    iput-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 162
    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 165
    sget-object v2, Landroidx/media3/common/util/GlUtil;->EGL_CONFIG_ATTRIBUTES_RGBA_8888:[I

    const/4 v3, 0x3

    .line 162
    invoke-interface {v1, v0, v3, v2}, Landroidx/media3/common/GlObjectsProvider;->createEglContext(Landroid/opengl/EGLDisplay;I[I)Landroid/opengl/EGLContext;

    move-result-object v1

    const-string v2, "createEglContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 167
    iput-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->eglContext:Landroid/opengl/EGLContext;

    .line 168
    iget-object v2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    invoke-interface {v2, v1, v0}, Landroidx/media3/common/GlObjectsProvider;->createFocusedPlaceholderEglSurface(Landroid/opengl/EGLContext;Landroid/opengl/EGLDisplay;)Landroid/opengl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->eglSurface:Landroid/opengl/EGLSurface;

    .line 169
    new-instance v0, Landroidx/media3/effect/DefaultCompositorGlProgram;

    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/media3/effect/DefaultCompositorGlProgram;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->compositorGlProgram:Landroidx/media3/effect/DefaultCompositorGlProgram;

    .line 171
    new-instance v0, Landroidx/media3/common/util/GlProgram;

    .line 172
    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->context:Landroid/content/Context;

    .line 173
    sget v2, Landroidx/media3/effect/R$raw;->vertex_shader_transformation_es2:I

    .line 174
    sget v4, Landroidx/media3/effect/R$raw;->fragment_shader_transformation_sdr_external_es2:I

    .line 171
    invoke-direct {v0, v1, v2, v4}, Landroidx/media3/common/util/GlProgram;-><init>(Landroid/content/Context;II)V

    .line 178
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getNormalizedCoordinateBounds()[F

    move-result-object v1

    const/4 v2, 0x4

    .line 176
    const-string v4, "aFramePosition"

    invoke-virtual {v0, v4, v1, v2}, Landroidx/media3/common/util/GlProgram;->setBufferAttribute(Ljava/lang/String;[FI)V

    .line 183
    const-string/jumbo v1, "uTexTransformationMatrix"

    .line 184
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->create4x4IdentityMatrix()[F

    move-result-object v2

    .line 182
    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 187
    const-string/jumbo v1, "uTransformationMatrix"

    .line 188
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->create4x4IdentityMatrix()[F

    move-result-object v2

    .line 186
    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 190
    const-string/jumbo v1, "uRgbMatrix"

    invoke-static {}, Landroidx/media3/common/util/GlUtil;->create4x4IdentityMatrix()[F

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 191
    const-string/jumbo v1, "uSdrWorkingColorSpace"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    .line 192
    const-string/jumbo v1, "uOutputColorTransfer"

    invoke-virtual {v0, v1, v3}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    .line 193
    iput-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->externalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    return-void
.end method

.method private final processFrames(Lcom/google/common/collect/ImmutableList;Landroidx/media3/effect/HardwareBufferFrame;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            ">;",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 200
    iget-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->internalDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p2, p1, v2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$processFrames$2;-><init>(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/effect/HardwareBufferFrame;Lcom/google/common/collect/ImmutableList;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private final waitAndClose(Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 484
    sget-object v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->FENCE_TIMEOUT:Lj$/time/Duration;

    invoke-virtual {p1, v0}, Landroidx/media3/common/video/SyncFenceWrapper;->await(Lj$/time/Duration;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 485
    invoke-virtual {p1}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    return-void

    .line 484
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Check failed."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-void
.end method


# virtual methods
.method public queuePacket(Landroidx/media3/effect/PacketConsumer$Packet;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/effect/PacketConsumer$Packet<",
            "+",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;

    iget v1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;

    invoke-direct {v0, p0, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;-><init>(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 94
    iget v2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v6, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->L$2:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iget-object v1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->L$1:Ljava/lang/Object;

    check-cast v1, Landroidx/media3/effect/HardwareBufferFrame;

    iget-object v0, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->L$0:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/effect/PacketConsumer$Packet;

    :try_start_0
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_3

    :catchall_0
    move-exception p2

    goto/16 :goto_7

    :catch_0
    move-exception p2

    goto/16 :goto_6

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->L$0:Ljava/lang/Object;

    check-cast p1, Landroidx/media3/effect/PacketConsumer$Packet;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 95
    iget-object p2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->isReleased:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-nez p2, :cond_d

    .line 97
    instance-of p2, p1, Landroidx/media3/effect/PacketConsumer$Packet$EndOfStream;

    if-eqz p2, :cond_4

    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->outputBufferQueue:Landroidx/media3/effect/HardwareBufferFrameQueue;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {p1}, Landroidx/media3/effect/HardwareBufferFrameQueue;->signalEndOfStream()V

    goto/16 :goto_a

    .line 98
    :cond_4
    instance-of p2, p1, Landroidx/media3/effect/PacketConsumer$Packet$Payload;

    if-eqz p2, :cond_c

    .line 99
    move-object p2, p1

    check-cast p2, Landroidx/media3/effect/PacketConsumer$Packet$Payload;

    invoke-virtual {p2}, Landroidx/media3/effect/PacketConsumer$Packet$Payload;->getPayload()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    .line 100
    iget-object v2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->targetFormat:Landroidx/media3/common/Format;

    if-nez v2, :cond_5

    .line 101
    invoke-virtual {p2}, Landroidx/media3/effect/PacketConsumer$Packet$Payload;->getPayload()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/common/collect/ImmutableList;

    invoke-virtual {p2, v5}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/media3/effect/HardwareBufferFrame;

    .line 102
    iget-object p2, p2, Landroidx/media3/effect/HardwareBufferFrame;->format:Landroidx/media3/common/Format;

    iput-object p2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->targetFormat:Landroidx/media3/common/Format;

    .line 105
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget p2, p2, Landroidx/media3/common/Format;->width:I

    .line 106
    iget-object v2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->targetFormat:Landroidx/media3/common/Format;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v2, v2, Landroidx/media3/common/Format;->height:I

    .line 104
    invoke-static {p2, v2, v5}, Landroidx/media3/effect/Presentation;->createForWidthAndHeight(III)Landroidx/media3/effect/Presentation;

    move-result-object p2

    .line 103
    iput-object p2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->presentationEffect:Landroidx/media3/effect/Presentation;

    .line 111
    :cond_5
    iget-object p2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->targetFormat:Landroidx/media3/common/Format;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iput-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->L$0:Ljava/lang/Object;

    iput v6, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->label:I

    invoke-direct {p0, p2, v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->getOutputFrame(Landroidx/media3/common/Format;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_6

    goto :goto_2

    .line 94
    :cond_6
    :goto_1
    check-cast p2, Landroidx/media3/effect/HardwareBufferFrame;

    .line 112
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    .line 115
    :try_start_1
    move-object v6, p1

    check-cast v6, Landroidx/media3/effect/PacketConsumer$Packet$Payload;

    invoke-virtual {v6}, Landroidx/media3/effect/PacketConsumer$Packet$Payload;->getPayload()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/common/collect/ImmutableList;

    iput-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->L$1:Ljava/lang/Object;

    iput-object v2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->L$2:Ljava/lang/Object;

    iput v3, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$queuePacket$1;->label:I

    invoke-direct {p0, v6, p2, v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->processFrames(Lcom/google/common/collect/ImmutableList;Landroidx/media3/effect/HardwareBufferFrame;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v0, v1, :cond_7

    :goto_2
    return-object v1

    :cond_7
    move-object v1, p2

    move-object p2, v0

    move-object v0, p1

    move-object p1, v2

    .line 94
    :goto_3
    :try_start_2
    check-cast p2, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;

    .line 116
    invoke-virtual {p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->getOutputFrame()Landroidx/media3/effect/HardwareBufferFrame;

    move-result-object v2

    .line 117
    invoke-virtual {p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->getInputReleaseFences()Ljava/util/List;

    move-result-object p1

    .line 119
    iget-object p2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->outputBufferQueue:Landroidx/media3/effect/HardwareBufferFrameQueue;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {p2, v2}, Landroidx/media3/effect/HardwareBufferFrameQueue;->queue(Landroidx/media3/effect/HardwareBufferFrame;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 127
    check-cast v0, Landroidx/media3/effect/PacketConsumer$Packet$Payload;

    invoke-virtual {v0}, Landroidx/media3/effect/PacketConsumer$Packet$Payload;->getPayload()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    :goto_4
    if-ge v5, p2, :cond_b

    .line 128
    invoke-virtual {v0}, Landroidx/media3/effect/PacketConsumer$Packet$Payload;->getPayload()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v1, v5}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/effect/HardwareBufferFrame;

    .line 129
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v5, v2, :cond_8

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/common/video/SyncFenceWrapper;

    goto :goto_5

    :cond_8
    move-object v2, v4

    .line 130
    :goto_5
    invoke-virtual {v1, v2}, Landroidx/media3/effect/HardwareBufferFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :catchall_1
    move-exception p2

    move-object v0, p1

    move-object p1, v2

    goto :goto_7

    :catch_1
    move-exception v0

    move-object v1, p2

    move-object p2, v0

    move-object v0, p1

    move-object p1, v2

    .line 122
    :goto_6
    :try_start_3
    invoke-virtual {v1, v4}, Landroidx/media3/effect/HardwareBufferFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 123
    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 127
    :goto_7
    check-cast v0, Landroidx/media3/effect/PacketConsumer$Packet$Payload;

    invoke-virtual {v0}, Landroidx/media3/effect/PacketConsumer$Packet$Payload;->getPayload()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    :goto_8
    if-ge v5, v1, :cond_a

    .line 128
    invoke-virtual {v0}, Landroidx/media3/effect/PacketConsumer$Packet$Payload;->getPayload()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v2, v5}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/effect/HardwareBufferFrame;

    .line 129
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v5, v3, :cond_9

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/video/SyncFenceWrapper;

    goto :goto_9

    :cond_9
    move-object v3, v4

    .line 130
    :goto_9
    invoke-virtual {v2, v3}, Landroidx/media3/effect/HardwareBufferFrame;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 127
    :cond_a
    throw p2

    .line 136
    :cond_b
    :goto_a
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 96
    :cond_c
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 95
    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Check failed."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public release(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$1;

    iget v1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$1;->label:I

    sub-int/2addr p1, v2

    iput p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$1;

    invoke-direct {v0, p0, p1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$1;-><init>(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 138
    iget v2, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 139
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->isReleased:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result p1

    if-nez p1, :cond_4

    .line 140
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->internalDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;

    const/4 v4, 0x0

    invoke-direct {v2, p0, v4}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;-><init>(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    iput v3, v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$1;->label:I

    invoke-static {p1, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    .line 151
    :cond_3
    :goto_1
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->internalExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 153
    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public setErrorConsumer(Landroidx/media3/common/util/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/Consumer<",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    const-string v0, "errorConsumer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public setRenderOutput(Landroidx/media3/effect/HardwareBufferFrameQueue;)V
    .locals 0

    .line 89
    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->outputBufferQueue:Landroidx/media3/effect/HardwareBufferFrameQueue;

    return-void
.end method

.method public bridge synthetic setRenderOutput(Ljava/lang/Object;)V
    .locals 0

    .line 61
    check-cast p1, Landroidx/media3/effect/HardwareBufferFrameQueue;

    invoke-virtual {p0, p1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->setRenderOutput(Landroidx/media3/effect/HardwareBufferFrameQueue;)V

    return-void
.end method
