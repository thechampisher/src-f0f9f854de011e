.class public final Landroidx/media3/effect/SimpleGlFrameProcessor;
.super Ljava/lang/Object;
.source "SimpleGlFrameProcessor.kt"

# interfaces
.implements Landroidx/media3/common/video/FrameProcessor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/effect/SimpleGlFrameProcessor$Companion;,
        Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;,
        Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;,
        Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSimpleGlFrameProcessor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SimpleGlFrameProcessor.kt\nandroidx/media3/effect/SimpleGlFrameProcessor\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,613:1\n1#2:614\n1869#3,2:615\n*S KotlinDebug\n*F\n+ 1 SimpleGlFrameProcessor.kt\nandroidx/media3/effect/SimpleGlFrameProcessor\n*L\n517#1:615,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00b2\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0007\u0018\u0000 F2\u00020\u0001:\u0004CDEFBE\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\u0006\u0010\u000c\u001a\u00020\r\u0012\u0006\u0010\u000e\u001a\u00020\u000f\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J\u0016\u00101\u001a\u00020.2\u000c\u00102\u001a\u0008\u0012\u0004\u0012\u00020403H\u0016J\u0008\u00105\u001a\u000206H\u0016J\u0008\u00107\u001a\u000206H\u0016J\u0016\u00108\u001a\u0002062\u000c\u00109\u001a\u0008\u0012\u0004\u0012\u00020403H\u0002J\u0008\u0010:\u001a\u000206H\u0002J\u001e\u0010;\u001a\u00020<2\u000c\u0010=\u001a\u0008\u0012\u0004\u0012\u000204032\u0006\u0010>\u001a\u000204H\u0002J\u0012\u0010?\u001a\u0002062\u0008\u0010@\u001a\u0004\u0018\u00010AH\u0002J\u0008\u0010B\u001a\u000206H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0012\u001a\n \u0014*\u0004\u0018\u00010\u00130\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0015\u001a\u00060\u0016R\u00020\u0000X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\'\u001a\u0004\u0018\u00010(X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010*X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010-\u001a\u00020.8\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010/\u001a\u00020.8\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020.X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006G"
    }
    d2 = {
        "Landroidx/media3/effect/SimpleGlFrameProcessor;",
        "Landroidx/media3/common/video/FrameProcessor;",
        "context",
        "Landroid/content/Context;",
        "hardwareBufferJniWrapper",
        "Landroidx/media3/effect/HardwareBufferJniWrapper;",
        "overlaySettingsProvider",
        "Lkotlin/Function1;",
        "Landroidx/media3/common/video/HardwareBufferFrame;",
        "Landroidx/media3/common/OverlaySettings;",
        "output",
        "Landroidx/media3/common/video/FrameWriter;",
        "listenerExecutor",
        "Ljava/util/concurrent/Executor;",
        "listener",
        "Landroidx/media3/common/video/FrameProcessor$Listener;",
        "<init>",
        "(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;Landroidx/media3/common/video/FrameWriter;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V",
        "glExecutorService",
        "Lcom/google/common/util/concurrent/ListeningExecutorService;",
        "kotlin.jvm.PlatformType",
        "internalExecutor",
        "Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;",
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
        "overlayMatrixProvider",
        "Landroidx/media3/effect/OverlayMatrixProvider;",
        "targetFormat",
        "Landroidx/media3/common/Format;",
        "presentationEffect",
        "Landroidx/media3/effect/Presentation;",
        "lock",
        "",
        "needsWakeup",
        "",
        "hasPendingTask",
        "endOfStreamSignaled",
        "queue",
        "frames",
        "",
        "Landroidx/media3/common/video/AsyncFrame;",
        "signalEndOfStream",
        "",
        "close",
        "queueInternal",
        "inputFrames",
        "maybeSetupGl",
        "processFrames",
        "Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;",
        "inputAsyncFrames",
        "outputAsyncFrame",
        "waitAndClose",
        "fence",
        "Landroidx/media3/common/video/SyncFenceWrapper;",
        "maybeTriggerWakeup",
        "Factory",
        "ProcessedFrameResult",
        "InternalExecutor",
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
.field public static final Companion:Landroidx/media3/effect/SimpleGlFrameProcessor$Companion;

.field private static final FENCE_TIMEOUT:Lj$/time/Duration;

.field private static final USAGE:J


# instance fields
.field private compositorGlProgram:Landroidx/media3/effect/DefaultCompositorGlProgram;

.field private final context:Landroid/content/Context;

.field private eglContext:Landroid/opengl/EGLContext;

.field private eglDisplay:Landroid/opengl/EGLDisplay;

.field private eglSurface:Landroid/opengl/EGLSurface;

.field private endOfStreamSignaled:Z

.field private externalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

.field private final glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

.field private final glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

.field private final hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

.field private hasPendingTask:Z

.field private final internalExecutor:Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;

.field private final isReleased:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final listener:Landroidx/media3/common/video/FrameProcessor$Listener;

.field private final listenerExecutor:Ljava/util/concurrent/Executor;

.field private final lock:Ljava/lang/Object;

.field private needsWakeup:Z

.field private final output:Landroidx/media3/common/video/FrameWriter;

.field private final overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;

.field private final overlaySettingsProvider:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/media3/common/video/HardwareBufferFrame;",
            "Landroidx/media3/common/OverlaySettings;",
            ">;"
        }
    .end annotation
.end field

.field private presentationEffect:Landroidx/media3/effect/Presentation;

.field private targetFormat:Landroidx/media3/common/Format;


# direct methods
.method public static synthetic $r8$lambda$0SxM4rOsRRhJtV0u2ju4C0IALXE(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Landroidx/media3/effect/SimpleGlFrameProcessor;->queue$lambda$1(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6HqYUs6hWWp2CQdKKxxhXFeQRB0(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Landroidx/media3/effect/SimpleGlFrameProcessor;->queueInternal$lambda$9(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TIbTKLPZrDpuFb_t3blRRmgHLrI(Ljava/util/List;Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 0

    invoke-static {p0, p1, p2}, Landroidx/media3/effect/SimpleGlFrameProcessor;->queueInternal$lambda$10(Ljava/util/List;Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    return-void
.end method

.method public static synthetic $r8$lambda$aiTaPaFl7L7GjDiCvqdG2GEi2ts(Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 0

    invoke-static {p0}, Landroidx/media3/effect/SimpleGlFrameProcessor;->close$lambda$6(Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    return-void
.end method

.method public static synthetic $r8$lambda$but2U3zi0Wz39oRg-x-dagDHQEo(Ljava/util/List;Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 0

    invoke-static {p0, p1}, Landroidx/media3/effect/SimpleGlFrameProcessor;->queueInternal$lambda$7(Ljava/util/List;Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ckCUSnsCatQ1fI-Mm5zC91atJLA(Landroidx/media3/effect/SimpleGlFrameProcessor;Landroidx/media3/common/video/Frame;)V
    .locals 0

    invoke-static {p0, p1}, Landroidx/media3/effect/SimpleGlFrameProcessor;->queueInternal$lambda$8(Landroidx/media3/effect/SimpleGlFrameProcessor;Landroidx/media3/common/video/Frame;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dxLEjk-bo3qzoWLEqdMpzYt9C5g(Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 0

    invoke-static {p0}, Landroidx/media3/effect/SimpleGlFrameProcessor;->maybeTriggerWakeup$lambda$15(Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tpmQmlX48ZVllBOlUjZ4bGiKFpc(Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 0

    invoke-static {p0}, Landroidx/media3/effect/SimpleGlFrameProcessor;->signalEndOfStream$lambda$3(Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/media3/effect/SimpleGlFrameProcessor$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/media3/effect/SimpleGlFrameProcessor$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/media3/effect/SimpleGlFrameProcessor;->Companion:Landroidx/media3/effect/SimpleGlFrameProcessor$Companion;

    const-wide/16 v0, 0x1f4

    .line 609
    invoke-static {v0, v1}, Lj$/time/Duration;->ofMillis(J)Lj$/time/Duration;

    move-result-object v0

    sput-object v0, Landroidx/media3/effect/SimpleGlFrameProcessor;->FENCE_TIMEOUT:Lj$/time/Duration;

    const-wide/16 v0, 0x300

    .line 610
    sput-wide v0, Landroidx/media3/effect/SimpleGlFrameProcessor;->USAGE:J

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;Landroidx/media3/common/video/FrameWriter;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/effect/HardwareBufferJniWrapper;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/media3/common/video/HardwareBufferFrame;",
            "+",
            "Landroidx/media3/common/OverlaySettings;",
            ">;",
            "Landroidx/media3/common/video/FrameWriter;",
            "Ljava/util/concurrent/Executor;",
            "Landroidx/media3/common/video/FrameProcessor$Listener;",
            ")V"
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->context:Landroid/content/Context;

    .line 68
    iput-object p2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 69
    iput-object p3, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->overlaySettingsProvider:Lkotlin/jvm/functions/Function1;

    .line 70
    iput-object p4, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->output:Landroidx/media3/common/video/FrameWriter;

    .line 71
    iput-object p5, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    .line 72
    iput-object p6, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listener:Landroidx/media3/common/video/FrameProcessor$Listener;

    .line 103
    const-string p1, "SimpleGlFrameProcessor::InternalThread"

    invoke-static {p1}, Landroidx/media3/common/util/Util;->newSingleThreadExecutor(Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    .line 102
    invoke-static {p1}, Lcom/google/common/util/concurrent/MoreExecutors;->listeningDecorator(Ljava/util/concurrent/ExecutorService;)Lcom/google/common/util/concurrent/ListeningExecutorService;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    .line 105
    new-instance p1, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;

    invoke-direct {p1, p0}, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;-><init>(Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->internalExecutor:Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;

    .line 106
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->isReleased:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 107
    new-instance p1, Landroidx/media3/effect/DefaultGlObjectsProvider;

    invoke-direct {p1}, Landroidx/media3/effect/DefaultGlObjectsProvider;-><init>()V

    check-cast p1, Landroidx/media3/common/GlObjectsProvider;

    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 115
    new-instance p1, Landroidx/media3/effect/OverlayMatrixProvider;

    invoke-direct {p1}, Landroidx/media3/effect/OverlayMatrixProvider;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;

    .line 119
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->lock:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;Landroidx/media3/common/video/FrameWriter;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Landroidx/media3/effect/SimpleGlFrameProcessor;-><init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;Landroidx/media3/common/video/FrameWriter;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V

    return-void
.end method

.method public static final synthetic access$getGlExecutorService$p(Landroidx/media3/effect/SimpleGlFrameProcessor;)Lcom/google/common/util/concurrent/ListeningExecutorService;
    .locals 0

    .line 63
    iget-object p0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    return-object p0
.end method

.method public static final synthetic access$getListener$p(Landroidx/media3/effect/SimpleGlFrameProcessor;)Landroidx/media3/common/video/FrameProcessor$Listener;
    .locals 0

    .line 63
    iget-object p0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listener:Landroidx/media3/common/video/FrameProcessor$Listener;

    return-object p0
.end method

.method public static final synthetic access$getListenerExecutor$p(Landroidx/media3/effect/SimpleGlFrameProcessor;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 63
    iget-object p0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method private static final close$lambda$6(Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 3

    .line 159
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->compositorGlProgram:Landroidx/media3/effect/DefaultCompositorGlProgram;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/media3/effect/DefaultCompositorGlProgram;->release()V

    :cond_0
    const/4 v0, 0x0

    .line 160
    iput-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->compositorGlProgram:Landroidx/media3/effect/DefaultCompositorGlProgram;

    .line 161
    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->externalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/media3/common/util/GlProgram;->delete()V

    .line 162
    :cond_1
    iput-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->externalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    .line 163
    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglSurface:Landroid/opengl/EGLSurface;

    if-eqz v1, :cond_3

    iget-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-eqz v2, :cond_2

    invoke-static {v2, v1}, Landroidx/media3/common/util/GlUtil;->destroyEglSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)V

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Required value was null."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 164
    :cond_3
    :goto_0
    iput-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglSurface:Landroid/opengl/EGLSurface;

    .line 165
    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-eqz v1, :cond_4

    iget-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    invoke-interface {v2, v1}, Landroidx/media3/common/GlObjectsProvider;->release(Landroid/opengl/EGLDisplay;)V

    .line 166
    :cond_4
    iput-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 167
    iput-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglContext:Landroid/opengl/EGLContext;

    return-void
.end method

.method private final maybeSetupGl()V
    .locals 5

    .line 264
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglContext:Landroid/opengl/EGLContext;

    if-eqz v0, :cond_0

    return-void

    .line 267
    :cond_0
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getDefaultEglDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v0

    const-string v1, "getDefaultEglDisplay(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 268
    iput-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 270
    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 273
    sget-object v2, Landroidx/media3/common/util/GlUtil;->EGL_CONFIG_ATTRIBUTES_RGBA_8888:[I

    const/4 v3, 0x3

    .line 270
    invoke-interface {v1, v0, v3, v2}, Landroidx/media3/common/GlObjectsProvider;->createEglContext(Landroid/opengl/EGLDisplay;I[I)Landroid/opengl/EGLContext;

    move-result-object v1

    const-string v2, "createEglContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 275
    iput-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglContext:Landroid/opengl/EGLContext;

    .line 276
    iget-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    invoke-interface {v2, v1, v0}, Landroidx/media3/common/GlObjectsProvider;->createFocusedPlaceholderEglSurface(Landroid/opengl/EGLContext;Landroid/opengl/EGLDisplay;)Landroid/opengl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglSurface:Landroid/opengl/EGLSurface;

    .line 277
    new-instance v0, Landroidx/media3/effect/DefaultCompositorGlProgram;

    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/media3/effect/DefaultCompositorGlProgram;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->compositorGlProgram:Landroidx/media3/effect/DefaultCompositorGlProgram;

    .line 279
    new-instance v0, Landroidx/media3/common/util/GlProgram;

    .line 280
    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->context:Landroid/content/Context;

    .line 281
    sget v2, Landroidx/media3/effect/R$raw;->vertex_shader_transformation_es2:I

    .line 282
    sget v4, Landroidx/media3/effect/R$raw;->fragment_shader_transformation_sdr_external_es2:I

    .line 279
    invoke-direct {v0, v1, v2, v4}, Landroidx/media3/common/util/GlProgram;-><init>(Landroid/content/Context;II)V

    .line 286
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getNormalizedCoordinateBounds()[F

    move-result-object v1

    const/4 v2, 0x4

    .line 284
    const-string v4, "aFramePosition"

    invoke-virtual {v0, v4, v1, v2}, Landroidx/media3/common/util/GlProgram;->setBufferAttribute(Ljava/lang/String;[FI)V

    .line 291
    const-string/jumbo v1, "uTexTransformationMatrix"

    .line 292
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->create4x4IdentityMatrix()[F

    move-result-object v2

    .line 290
    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 295
    const-string/jumbo v1, "uTransformationMatrix"

    .line 296
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->create4x4IdentityMatrix()[F

    move-result-object v2

    .line 294
    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 298
    const-string/jumbo v1, "uRgbMatrix"

    invoke-static {}, Landroidx/media3/common/util/GlUtil;->create4x4IdentityMatrix()[F

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 299
    const-string/jumbo v1, "uSdrWorkingColorSpace"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    .line 300
    const-string/jumbo v1, "uOutputColorTransfer"

    invoke-virtual {v0, v1, v3}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    .line 301
    iput-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->externalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    return-void
.end method

.method private final maybeTriggerWakeup()V
    .locals 3

    .line 566
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 567
    :try_start_0
    iget-boolean v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->needsWakeup:Z

    const/4 v2, 0x0

    .line 568
    iput-boolean v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->needsWakeup:Z

    .line 569
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 566
    monitor-exit v0

    if-eqz v1, :cond_0

    .line 571
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda6;-><init>(Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void

    :catchall_0
    move-exception v1

    .line 566
    monitor-exit v0

    throw v1
.end method

.method private static final maybeTriggerWakeup$lambda$15(Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 0

    .line 571
    iget-object p0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listener:Landroidx/media3/common/video/FrameProcessor$Listener;

    invoke-interface {p0}, Landroidx/media3/common/video/FrameProcessor$Listener;->onWakeup()V

    return-void
.end method

.method private final processFrames(Ljava/util/List;Landroidx/media3/common/video/AsyncFrame;)Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;
    .locals 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/video/AsyncFrame;",
            ">;",
            "Landroidx/media3/common/video/AsyncFrame;",
            ")",
            "Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    .line 313
    const-string v3, "eglDestroySync failed"

    const-string v4, "getHardwareBuffer(...)"

    const-string v5, "null cannot be cast to non-null type androidx.media3.common.video.HardwareBufferFrame"

    const-string v6, "eglDupNativeFenceFDANDROID(...)"

    const-string v7, "Check failed."

    const-string v8, "Required value was null."

    .line 0
    const-string v9, "Invalid output dimensions: "

    .line 313
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/List;

    .line 314
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/List;

    .line 315
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/List;

    .line 316
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/List;

    .line 322
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    check-cast v14, Ljava/util/List;

    const-wide/16 v17, 0x0

    .line 326
    :try_start_0
    invoke-direct {v1}, Landroidx/media3/effect/SimpleGlFrameProcessor;->maybeSetupGl()V

    .line 328
    iget-object v15, v2, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    invoke-static {v15, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Landroidx/media3/common/video/HardwareBufferFrame;

    move-object/from16 v19, v3

    .line 329
    invoke-interface {v15}, Landroidx/media3/common/video/HardwareBufferFrame;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 330
    invoke-static {v3}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v24

    .line 331
    invoke-static {v3}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v25

    if-lez v24, :cond_1f

    if-lez v25, :cond_1f

    .line 340
    iget-object v9, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->targetFormat:Landroidx/media3/common/Format;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v9, v9, Landroidx/media3/common/Format;->width:I

    .line 341
    iget-object v15, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->targetFormat:Landroidx/media3/common/Format;

    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v15, v15, Landroidx/media3/common/Format;->height:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_10
    .catchall {:try_start_0 .. :try_end_0} :catchall_f

    move-object/from16 v26, v8

    .line 342
    :try_start_1
    iget-object v8, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_e
    .catchall {:try_start_1 .. :try_end_1} :catchall_d

    move-object/from16 v27, v14

    :try_start_2
    new-instance v14, Landroidx/media3/common/util/Size;

    invoke-direct {v14, v9, v15}, Landroidx/media3/common/util/Size;-><init>(II)V

    invoke-virtual {v8, v14}, Landroidx/media3/effect/OverlayMatrixProvider;->configure(Landroidx/media3/common/util/Size;)V

    .line 344
    move-object v8, v0

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v8
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_d
    .catchall {:try_start_2 .. :try_end_2} :catchall_d

    move-object/from16 v28, v6

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v8, :cond_7

    .line 345
    :try_start_3
    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v6, v21

    check-cast v6, Landroidx/media3/common/video/AsyncFrame;

    .line 346
    iget-object v0, v6, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroidx/media3/common/video/HardwareBufferFrame;

    move-object/from16 v21, v5

    .line 347
    invoke-interface {v0}, Landroidx/media3/common/video/HardwareBufferFrame;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 351
    iget-object v6, v6, Landroidx/media3/common/video/AsyncFrame;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    invoke-direct {v1, v6}, Landroidx/media3/effect/SimpleGlFrameProcessor;->waitAndClose(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 355
    iget-object v6, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    move-object/from16 v22, v4

    .line 356
    iget-object v4, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-eqz v4, :cond_6

    move-object/from16 v23, v3

    invoke-virtual {v4}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v3

    .line 355
    invoke-interface {v6, v3, v4, v5}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeCreateEglImageFromHardwareBuffer(JLandroid/hardware/HardwareBuffer;)J

    move-result-wide v3

    cmp-long v6, v3, v17

    if-eqz v6, :cond_5

    .line 360
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v11, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 362
    invoke-static {v5}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/hardware/HardwareBuffer;)I

    move-result v6

    move-object/from16 v30, v5

    const/4 v5, 0x1

    if-ne v6, v5, :cond_0

    const/16 v29, 0x1

    goto :goto_1

    :cond_0
    const/16 v29, 0x0

    :goto_1
    if-eqz v29, :cond_1

    const/16 v6, 0xde1

    goto :goto_2

    :cond_1
    const v6, 0x8d65

    .line 366
    :goto_2
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->generateTexture()I

    move-result v5

    .line 367
    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    move/from16 v31, v8

    .line 368
    iget-object v8, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-interface {v8, v6, v3, v4}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeBindEGLImage(IJ)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 369
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v29, :cond_3

    .line 383
    invoke-static/range {v30 .. v30}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v3

    .line 384
    invoke-static/range {v30 .. v30}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v4

    const/4 v6, 0x0

    .line 382
    invoke-static {v3, v4, v6}, Landroidx/media3/common/util/GlUtil;->createTexture(IIZ)I

    move-result v3

    .line 387
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v12, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    invoke-static {v3}, Landroidx/media3/common/util/GlUtil;->createFboForTexture(I)I

    move-result v4

    .line 389
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v13, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 392
    invoke-static/range {v30 .. v30}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v6

    .line 393
    invoke-static/range {v30 .. v30}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v8

    .line 390
    invoke-static {v4, v6, v8}, Landroidx/media3/common/util/GlUtil;->focusFramebufferUsingCurrentContext(III)V

    .line 395
    iget-object v4, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->externalCopyGlProgram:Landroidx/media3/common/util/GlProgram;

    if-eqz v4, :cond_2

    .line 396
    invoke-virtual {v4}, Landroidx/media3/common/util/GlProgram;->use()V

    .line 397
    const-string/jumbo v6, "uTexSampler"

    const/4 v8, 0x0

    invoke-virtual {v4, v6, v5, v8}, Landroidx/media3/common/util/GlProgram;->setSamplerTexIdUniform(Ljava/lang/String;II)V

    .line 398
    invoke-virtual {v4}, Landroidx/media3/common/util/GlProgram;->bindAttributesAndUniforms()V

    const/4 v4, 0x5

    const/4 v5, 0x4

    .line 399
    invoke-static {v4, v8, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 400
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->checkGlError()V

    move/from16 v33, v3

    goto :goto_3

    .line 395
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    move/from16 v33, v5

    .line 407
    :goto_3
    new-instance v32, Landroidx/media3/common/GlTextureInfo;

    .line 411
    invoke-static/range {v30 .. v30}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v36

    .line 412
    invoke-static/range {v30 .. v30}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v37

    const/16 v34, -0x1

    const/16 v35, -0x1

    .line 407
    invoke-direct/range {v32 .. v37}, Landroidx/media3/common/GlTextureInfo;-><init>(IIIII)V

    move-object/from16 v3, v32

    .line 414
    iget-object v4, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->overlaySettingsProvider:Lkotlin/jvm/functions/Function1;

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/common/OverlaySettings;

    .line 417
    iget-object v5, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->presentationEffect:Landroidx/media3/effect/Presentation;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static/range {v30 .. v30}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v6

    invoke-static/range {v30 .. v30}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v8

    invoke-virtual {v5, v6, v8}, Landroidx/media3/effect/Presentation;->configure(II)Landroidx/media3/common/util/Size;

    .line 418
    iget-object v5, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->presentationEffect:Landroidx/media3/effect/Presentation;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v6, v11

    move-object v8, v12

    :try_start_4
    invoke-interface {v0}, Landroidx/media3/common/video/HardwareBufferFrame;->getContentTimeUs()J

    move-result-wide v11

    invoke-virtual {v5, v11, v12}, Landroidx/media3/effect/Presentation;->getGlMatrixArray(J)[F

    move-result-object v36

    .line 422
    iget-object v0, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->overlayMatrixProvider:Landroidx/media3/effect/OverlayMatrixProvider;

    .line 423
    new-instance v5, Landroidx/media3/common/util/Size;

    invoke-direct {v5, v9, v15}, Landroidx/media3/common/util/Size;-><init>(II)V

    .line 422
    invoke-virtual {v0, v5, v4}, Landroidx/media3/effect/OverlayMatrixProvider;->getTransformationMatrix(Landroidx/media3/common/util/Size;Landroidx/media3/common/OverlaySettings;)[F

    move-result-object v34

    const/16 v0, 0x10

    .line 428
    new-array v0, v0, [F

    const/16 v35, 0x0

    const/16 v37, 0x0

    const/16 v33, 0x0

    move-object/from16 v32, v0

    .line 429
    invoke-static/range {v32 .. v37}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 438
    new-instance v5, Landroidx/media3/effect/GlCompositionFrame;

    invoke-direct {v5, v3, v4, v0}, Landroidx/media3/effect/GlCompositionFrame;-><init>(Landroidx/media3/common/GlTextureInfo;Landroidx/media3/common/OverlaySettings;[F)V

    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p1

    move-object v11, v6

    move-object v12, v8

    move-object/from16 v5, v21

    move-object/from16 v4, v22

    move-object/from16 v3, v23

    move/from16 v8, v31

    goto/16 :goto_0

    :cond_4
    move-object v6, v11

    move-object v8, v12

    .line 368
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    move-object v6, v11

    move-object v8, v12

    .line 359
    new-instance v0, Landroidx/media3/common/util/GlUtil$GlException;

    const-string v2, "Failed to create input EGLImage"

    invoke-direct {v0, v2}, Landroidx/media3/common/util/GlUtil$GlException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    move-object v6, v11

    move-object v8, v12

    .line 356
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception v0

    goto :goto_4

    :catch_0
    move-exception v0

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v6, v11

    move-object v8, v12

    :goto_4
    move-wide/from16 v2, v17

    const/4 v15, 0x0

    const/16 v16, 0x0

    goto/16 :goto_24

    :catch_1
    move-exception v0

    move-object v6, v11

    move-object v8, v12

    :goto_5
    move-wide/from16 v2, v17

    move-object/from16 v14, v27

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    goto/16 :goto_21

    :cond_7
    move-object/from16 v23, v3

    move-object v6, v11

    move-object v8, v12

    .line 442
    :try_start_5
    iget-object v0, v2, Landroidx/media3/common/video/AsyncFrame;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    invoke-direct {v1, v0}, Landroidx/media3/effect/SimpleGlFrameProcessor;->waitAndClose(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 446
    iget-object v0, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 447
    iget-object v2, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-eqz v2, :cond_1e

    invoke-virtual {v2}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v2

    move-object/from16 v4, v23

    .line 446
    invoke-interface {v0, v2, v3, v4}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeCreateEglImageFromHardwareBuffer(JLandroid/hardware/HardwareBuffer;)J

    move-result-wide v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_c
    .catchall {:try_start_5 .. :try_end_5} :catchall_c

    cmp-long v0, v2, v17

    if-eqz v0, :cond_1d

    .line 455
    :try_start_6
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->generateTexture()I

    move-result v4
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_a
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    const/16 v5, 0xde1

    .line 456
    :try_start_7
    invoke-static {v5, v4}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 457
    iget-object v9, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    invoke-interface {v9, v5, v2, v3}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeBindEGLImage(IJ)Z

    move-result v5

    if-eqz v5, :cond_1c

    .line 459
    invoke-static {v4}, Landroidx/media3/common/util/GlUtil;->createFboForTexture(I)I

    move-result v22
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_9
    .catchall {:try_start_7 .. :try_end_7} :catchall_9

    .line 461
    :try_start_8
    new-instance v20, Landroidx/media3/common/GlTextureInfo;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_7
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    const/16 v23, -0x1

    move/from16 v21, v4

    :try_start_9
    invoke-direct/range {v20 .. v25}, Landroidx/media3/common/GlTextureInfo;-><init>(IIIII)V

    move-object/from16 v4, v20

    .line 470
    iget-object v5, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->compositorGlProgram:Landroidx/media3/effect/DefaultCompositorGlProgram;

    if-eqz v5, :cond_1b

    invoke-virtual {v5, v10, v4}, Landroidx/media3/effect/DefaultCompositorGlProgram;->drawFrame(Ljava/util/List;Landroidx/media3/common/GlTextureInfo;)V

    .line 472
    iget-object v4, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-eqz v4, :cond_1a

    const/16 v5, 0x3055

    .line 473
    invoke-static {v4, v5}, Landroid/opengl/EGL14;->eglQueryString(Landroid/opengl/EGLDisplay;I)Ljava/lang/String;

    move-result-object v5
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    if-nez v5, :cond_8

    :try_start_a
    const-string v5, ""
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    goto :goto_6

    :catch_2
    move-exception v0

    move/from16 v16, v21

    move/from16 v11, v22

    move-object/from16 v14, v27

    const/4 v15, 0x0

    goto/16 :goto_21

    .line 474
    :cond_8
    :goto_6
    :try_start_b
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x21

    if-lt v9, v10, :cond_e

    check-cast v5, Ljava/lang/CharSequence;

    const-string v9, "EGL_ANDROID_native_fence_sync"

    check-cast v9, Ljava/lang/CharSequence;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x0

    :try_start_c
    invoke-static {v5, v9, v11, v10, v12}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    const/4 v5, 0x1

    .line 479
    new-array v5, v5, [J

    const-wide/16 v9, 0x3038

    aput-wide v9, v5, v11

    const/16 v9, 0x3144

    .line 476
    invoke-static {v4, v9, v5, v11}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;I[JI)Landroid/opengl/EGLSync;

    move-result-object v5

    .line 482
    const-string v9, "eglCreateSync failed"

    invoke-static {v9}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 483
    invoke-static {}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m()Landroid/opengl/EGLSync;

    move-result-object v9

    invoke-static {v5, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    if-nez v9, :cond_d

    .line 485
    :try_start_d
    invoke-static {v4, v5}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Landroid/hardware/SyncFence;

    move-result-object v9

    move-object/from16 v10, v28

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 486
    const-string v14, "eglDupNativeFenceFDANDROID failed"

    invoke-static {v14}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 487
    invoke-static {v9}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/SyncFence;)Z

    move-result v14
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    if-nez v14, :cond_9

    .line 490
    :try_start_e
    invoke-static {}, Landroid/opengl/GLES20;->glFlush()V

    .line 491
    invoke-static {v4, v5}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Landroid/hardware/SyncFence;

    move-result-object v9

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 492
    const-string v14, "eglDupNativeFenceFDANDROID failed after glFlush"

    invoke-static {v14}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object v15, v12

    move-object/from16 v14, v27

    goto :goto_b

    .line 494
    :cond_9
    :goto_7
    :try_start_f
    invoke-static {v9}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/SyncFence;)Z

    move-result v14

    if-eqz v14, :cond_c

    .line 495
    invoke-static {v9}, Landroidx/media3/common/video/SyncFenceWrapper;->of(Landroid/hardware/SyncFence;)Landroidx/media3/common/video/SyncFenceWrapper;

    move-result-object v9
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 496
    :try_start_10
    move-object/from16 v12, p1

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v12

    move v15, v11

    :goto_8
    if-ge v15, v12, :cond_b

    .line 497
    invoke-static {v4, v5}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Landroid/hardware/SyncFence;

    move-result-object v11

    invoke-static {v11, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 498
    const-string v14, "eglDupNativeFenceFDANDROID failed for input frame"

    invoke-static {v14}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    .line 499
    invoke-static {v11}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/SyncFence;)Z

    move-result v14

    if-eqz v14, :cond_a

    .line 500
    invoke-static {v11}, Landroidx/media3/common/video/SyncFenceWrapper;->of(Landroid/hardware/SyncFence;)Landroidx/media3/common/video/SyncFenceWrapper;

    move-result-object v11
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    move-object/from16 v14, v27

    :try_start_11
    invoke-interface {v14, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v27, v14

    goto :goto_8

    :cond_a
    move-object/from16 v14, v27

    .line 499
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    :catchall_3
    move-exception v0

    goto :goto_9

    :cond_b
    move-object v15, v9

    goto :goto_a

    :catchall_4
    move-exception v0

    move-object/from16 v14, v27

    :goto_9
    move-object v15, v9

    goto :goto_b

    :cond_c
    move-object v15, v12

    :goto_a
    move-object/from16 v14, v27

    .line 504
    :try_start_12
    invoke-static {v4, v5}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Z

    .line 505
    invoke-static/range {v19 .. v19}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    goto :goto_d

    :catchall_5
    move-exception v0

    move-object/from16 v14, v27

    move-object v15, v12

    .line 504
    :goto_b
    invoke-static {v4, v5}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSync;)Z

    .line 505
    invoke-static/range {v19 .. v19}, Landroidx/media3/common/util/GlUtil;->checkEglException(Ljava/lang/String;)V

    throw v0

    :cond_d
    move-object/from16 v14, v27

    goto :goto_c

    :catch_3
    move-exception v0

    move-object/from16 v14, v27

    goto/16 :goto_14

    :cond_e
    move-object/from16 v14, v27

    const/4 v12, 0x0

    :goto_c
    move-object v15, v12

    :goto_d
    if-nez v15, :cond_f

    .line 511
    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    .line 514
    :cond_f
    new-instance v4, Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;

    invoke-direct {v4, v15, v14}, Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;-><init>(Landroidx/media3/common/video/SyncFenceWrapper;Ljava/util/List;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_4
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    .line 521
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_10

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 522
    invoke-static {v9}, Landroidx/media3/common/util/GlUtil;->deleteFbo(I)V

    goto :goto_e

    :cond_10
    if-eqz v22, :cond_11

    .line 525
    invoke-static/range {v22 .. v22}, Landroidx/media3/common/util/GlUtil;->deleteFbo(I)V

    :cond_11
    if-eqz v21, :cond_12

    .line 528
    invoke-static/range {v21 .. v21}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    :cond_12
    if-eqz v0, :cond_15

    .line 532
    iget-object v0, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 533
    iget-object v5, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-eqz v5, :cond_14

    invoke-virtual {v5}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v9

    .line 532
    invoke-interface {v0, v9, v10, v2, v3}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeDestroyEGLImage(JJ)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_f

    .line 531
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 533
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 538
    :cond_15
    :goto_f
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 539
    invoke-static {v2}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    goto :goto_10

    .line 541
    :cond_16
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    .line 543
    iget-object v5, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 544
    iget-object v6, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-eqz v6, :cond_18

    invoke-virtual {v6}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v8

    .line 543
    invoke-interface {v5, v8, v9, v2, v3}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeDestroyEGLImage(JJ)Z

    move-result v2

    if-eqz v2, :cond_17

    goto :goto_11

    .line 542
    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 544
    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_19
    return-object v4

    :catch_4
    move-exception v0

    goto :goto_15

    :cond_1a
    move-object/from16 v14, v27

    const/4 v12, 0x0

    .line 472
    :try_start_13
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1b
    move-object/from16 v14, v27

    const/4 v12, 0x0

    .line 470
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_5
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    :catch_5
    move-exception v0

    goto :goto_14

    :catchall_6
    move-exception v0

    goto :goto_12

    :catch_6
    move-exception v0

    goto :goto_13

    :catchall_7
    move-exception v0

    move/from16 v21, v4

    :goto_12
    move/from16 v16, v21

    move/from16 v15, v22

    goto/16 :goto_24

    :catch_7
    move-exception v0

    move/from16 v21, v4

    :goto_13
    move-object/from16 v14, v27

    const/4 v12, 0x0

    :goto_14
    move-object v15, v12

    :goto_15
    move/from16 v16, v21

    move/from16 v11, v22

    goto/16 :goto_21

    :cond_1c
    move/from16 v21, v4

    move-object/from16 v14, v27

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 457
    :try_start_14
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_8
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    :catchall_8
    move-exception v0

    goto :goto_16

    :catch_8
    move-exception v0

    goto :goto_17

    :catchall_9
    move-exception v0

    move/from16 v21, v4

    const/4 v11, 0x0

    :goto_16
    move v15, v11

    move/from16 v16, v21

    goto/16 :goto_24

    :catch_9
    move-exception v0

    move/from16 v21, v4

    move-object/from16 v14, v27

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_17
    move-object v15, v12

    move/from16 v16, v21

    goto/16 :goto_21

    :catchall_a
    move-exception v0

    const/4 v11, 0x0

    :goto_18
    move v15, v11

    move/from16 v16, v15

    goto/16 :goto_24

    :catch_a
    move-exception v0

    move-object/from16 v14, v27

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_19
    move/from16 v16, v11

    move-object v15, v12

    goto/16 :goto_21

    :cond_1d
    move-object/from16 v14, v27

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 451
    :try_start_15
    new-instance v0, Landroidx/media3/common/util/GlUtil$GlException;

    const-string v4, "Failed to create output EGLImage"

    invoke-direct {v0, v4}, Landroidx/media3/common/util/GlUtil$GlException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_b
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    :catchall_b
    move-exception v0

    goto :goto_18

    :catch_b
    move-exception v0

    goto :goto_19

    :cond_1e
    move-object/from16 v14, v27

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 447
    :try_start_16
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_c
    move-exception v0

    goto/16 :goto_1c

    :catch_c
    move-exception v0

    goto :goto_1a

    :catch_d
    move-exception v0

    move-object v6, v11

    move-object v8, v12

    :goto_1a
    move-object/from16 v14, v27

    goto/16 :goto_1f

    :catchall_d
    move-exception v0

    goto :goto_1b

    :catch_e
    move-exception v0

    goto/16 :goto_1e

    :cond_1f
    move-object v4, v3

    move-object/from16 v26, v8

    move-object v6, v11

    move-object v8, v12

    move/from16 v0, v24

    move/from16 v2, v25

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 333
    new-instance v3, Landroidx/media3/common/VideoFrameProcessingException;

    .line 334
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v0, 0x78

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". Format: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    invoke-interface {v15}, Landroidx/media3/common/video/HardwareBufferFrame;->getFormat()Landroidx/media3/common/Format;

    move-result-object v2

    iget v2, v2, Landroidx/media3/common/Format;->width:I

    .line 334
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 335
    invoke-interface {v15}, Landroidx/media3/common/video/HardwareBufferFrame;->getFormat()Landroidx/media3/common/Format;

    move-result-object v2

    iget v2, v2, Landroidx/media3/common/Format;->height:I

    .line 334
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 335
    const-string v2, ". HardwareBuffer: "

    .line 334
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    invoke-static {v4}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)I

    move-result v2

    .line 334
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 336
    invoke-static {v4}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/hardware/HardwareBuffer;)I

    move-result v0

    .line 334
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v0, 0x2e

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 333
    invoke-direct {v3, v0}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_f
    .catchall {:try_start_16 .. :try_end_16} :catchall_e

    :catchall_e
    move-exception v0

    goto :goto_1d

    :catch_f
    move-exception v0

    goto :goto_20

    :catchall_f
    move-exception v0

    move-object/from16 v26, v8

    :goto_1b
    move-object v6, v11

    move-object v8, v12

    :goto_1c
    const/4 v11, 0x0

    :goto_1d
    move v15, v11

    move/from16 v16, v15

    move-wide/from16 v2, v17

    goto :goto_24

    :catch_10
    move-exception v0

    move-object/from16 v26, v8

    :goto_1e
    move-object v6, v11

    move-object v8, v12

    :goto_1f
    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_20
    move/from16 v16, v11

    move-object v15, v12

    move-wide/from16 v2, v17

    :goto_21
    if-eqz v15, :cond_20

    .line 516
    :try_start_17
    invoke-virtual {v15}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    goto :goto_22

    :catchall_10
    move-exception v0

    move v15, v11

    goto :goto_24

    .line 517
    :cond_20
    :goto_22
    check-cast v14, Ljava/lang/Iterable;

    .line 615
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_21
    :goto_23
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_22

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/common/video/SyncFenceWrapper;

    if-eqz v5, :cond_21

    .line 517
    invoke-virtual {v5}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    goto :goto_23

    .line 518
    :cond_22
    throw v0
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_10

    .line 521
    :goto_24
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_25
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_23

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 522
    invoke-static {v5}, Landroidx/media3/common/util/GlUtil;->deleteFbo(I)V

    goto :goto_25

    :cond_23
    if-eqz v15, :cond_24

    .line 525
    invoke-static {v15}, Landroidx/media3/common/util/GlUtil;->deleteFbo(I)V

    :cond_24
    if-eqz v16, :cond_25

    .line 528
    invoke-static/range {v16 .. v16}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    :cond_25
    cmp-long v4, v2, v17

    if-eqz v4, :cond_28

    .line 532
    iget-object v4, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 533
    iget-object v5, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-eqz v5, :cond_27

    invoke-virtual {v5}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v9

    .line 532
    invoke-interface {v4, v9, v10, v2, v3}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeDestroyEGLImage(JJ)Z

    move-result v2

    if-eqz v2, :cond_26

    goto :goto_26

    .line 531
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 533
    :cond_27
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 538
    :cond_28
    :goto_26
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_27
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_29

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 539
    invoke-static {v3}, Landroidx/media3/common/util/GlUtil;->deleteTexture(I)V

    goto :goto_27

    .line 541
    :cond_29
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_28
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    .line 543
    iget-object v5, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 544
    iget-object v6, v1, Landroidx/media3/effect/SimpleGlFrameProcessor;->eglDisplay:Landroid/opengl/EGLDisplay;

    if-eqz v6, :cond_2b

    invoke-virtual {v6}, Landroid/opengl/EGLDisplay;->getNativeHandle()J

    move-result-wide v8

    .line 543
    invoke-interface {v5, v8, v9, v3, v4}, Landroidx/media3/effect/HardwareBufferJniWrapper;->nativeDestroyEGLImage(JJ)Z

    move-result v3

    if-eqz v3, :cond_2a

    goto :goto_28

    .line 542
    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 544
    :cond_2b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 542
    :cond_2c
    throw v0
.end method

.method private static final queue$lambda$1(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/List;)V
    .locals 0

    .line 135
    invoke-direct {p0, p1}, Landroidx/media3/effect/SimpleGlFrameProcessor;->queueInternal(Ljava/util/List;)V

    return-void
.end method

.method private final queueInternal(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/video/AsyncFrame;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 179
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/video/AsyncFrame;

    iget-object v1, v1, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    const-string v2, "frame"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 181
    iget-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->targetFormat:Landroidx/media3/common/Format;

    if-nez v2, :cond_1

    .line 184
    iget-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->output:Landroidx/media3/common/video/FrameWriter;

    invoke-interface {v2}, Landroidx/media3/common/video/FrameWriter;->getInfo()Landroidx/media3/common/video/FrameWriter$Info;

    move-result-object v2

    invoke-interface {v1}, Landroidx/media3/common/video/Frame;->getFormat()Landroidx/media3/common/Format;

    move-result-object v3

    sget-wide v4, Landroidx/media3/effect/SimpleGlFrameProcessor;->USAGE:J

    invoke-interface {v2, v3, v4, v5}, Landroidx/media3/common/video/FrameWriter$Info;->isSupported(Landroidx/media3/common/Format;J)Z

    move-result v2

    if-nez v2, :cond_0

    .line 185
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, p0}, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 190
    iget-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v0, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, v1}, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/effect/SimpleGlFrameProcessor;Landroidx/media3/common/video/Frame;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 197
    :cond_0
    invoke-interface {v1}, Landroidx/media3/common/video/Frame;->getFormat()Landroidx/media3/common/Format;

    move-result-object v2

    iput-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->targetFormat:Landroidx/media3/common/Format;

    .line 200
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v2, v2, Landroidx/media3/common/Format;->width:I

    .line 201
    iget-object v3, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->targetFormat:Landroidx/media3/common/Format;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v3, v3, Landroidx/media3/common/Format;->height:I

    .line 199
    invoke-static {v2, v3, v0}, Landroidx/media3/effect/Presentation;->createForWidthAndHeight(III)Landroidx/media3/effect/Presentation;

    move-result-object v2

    .line 198
    iput-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->presentationEffect:Landroidx/media3/effect/Presentation;

    .line 204
    iget-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->output:Landroidx/media3/common/video/FrameWriter;

    .line 205
    iget-object v3, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->targetFormat:Landroidx/media3/common/Format;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-wide/16 v4, 0x300

    .line 204
    invoke-interface {v2, v3, v4, v5}, Landroidx/media3/common/video/FrameWriter;->configure(Landroidx/media3/common/Format;J)V

    .line 212
    :cond_1
    iget-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->output:Landroidx/media3/common/video/FrameWriter;

    .line 213
    iget-object v3, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->internalExecutor:Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;

    check-cast v3, Ljava/util/concurrent/Executor;

    .line 212
    new-instance v4, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, p1}, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/List;)V

    invoke-interface {v2, v3, v4}, Landroidx/media3/common/video/FrameWriter;->dequeueInputFrame(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Landroidx/media3/common/video/AsyncFrame;

    move-result-object v2

    if-nez v2, :cond_2

    return-void

    .line 220
    :cond_2
    new-instance v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 224
    :try_start_0
    invoke-direct {p0, p1, v2}, Landroidx/media3/effect/SimpleGlFrameProcessor;->processFrames(Ljava/util/List;Landroidx/media3/common/video/AsyncFrame;)Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;

    move-result-object v4

    .line 225
    invoke-virtual {v4}, Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;->getDrawCompleteFence()Landroidx/media3/common/video/SyncFenceWrapper;

    move-result-object v5

    .line 226
    invoke-virtual {v4}, Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;->getReadCompleteFences()Ljava/util/List;

    move-result-object v4

    iput-object v4, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 230
    iget-object v2, v2, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    const-string v4, "null cannot be cast to non-null type androidx.media3.common.video.HardwareBufferFrame"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroidx/media3/common/video/HardwareBufferFrame;

    .line 231
    invoke-interface {v2}, Landroidx/media3/common/video/HardwareBufferFrame;->buildUpon()Landroidx/media3/common/video/HardwareBufferFrame$Builder;

    move-result-object v2

    .line 232
    invoke-interface {v1}, Landroidx/media3/common/video/Frame;->getContentTimeUs()J

    move-result-wide v6

    invoke-interface {v2, v6, v7}, Landroidx/media3/common/video/HardwareBufferFrame$Builder;->setContentTimeUs(J)Landroidx/media3/common/video/HardwareBufferFrame$Builder;

    move-result-object v2

    .line 233
    invoke-interface {v1}, Landroidx/media3/common/video/Frame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v2, v1}, Landroidx/media3/common/video/HardwareBufferFrame$Builder;->setMetadata(Ljava/util/Map;)Landroidx/media3/common/video/HardwareBufferFrame$Builder;

    move-result-object v1

    .line 234
    invoke-interface {v1}, Landroidx/media3/common/video/HardwareBufferFrame$Builder;->build()Landroidx/media3/common/video/HardwareBufferFrame;

    move-result-object v1

    .line 230
    const-string v2, "build(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 237
    iget-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->output:Landroidx/media3/common/video/FrameWriter;

    check-cast v1, Landroidx/media3/common/video/Frame;

    invoke-interface {v2, v1, v5}, Landroidx/media3/common/video/FrameWriter;->queueInputFrame(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 240
    iget-boolean v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->endOfStreamSignaled:Z

    if-eqz v1, :cond_3

    .line 241
    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->output:Landroidx/media3/common/video/FrameWriter;

    invoke-interface {v1}, Landroidx/media3/common/video/FrameWriter;->signalEndOfStream()V

    .line 242
    iput-boolean v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->endOfStreamSignaled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 246
    :cond_3
    iget-object v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda3;

    invoke-direct {v2, p1, v3, p0}, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda3;-><init>(Ljava/util/List;Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 255
    iget-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter p1

    :try_start_1
    iput-boolean v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->hasPendingTask:Z

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p1

    .line 258
    invoke-direct {p0}, Landroidx/media3/effect/SimpleGlFrameProcessor;->maybeTriggerWakeup()V

    return-void

    :catchall_0
    move-exception v0

    .line 255
    monitor-exit p1

    throw v0

    :catchall_1
    move-exception v1

    .line 246
    iget-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v4, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda3;

    invoke-direct {v4, p1, v3, p0}, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda3;-><init>(Ljava/util/List;Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    invoke-interface {v2, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 255
    iget-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter p1

    :try_start_2
    iput-boolean v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->hasPendingTask:Z

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    monitor-exit p1

    .line 258
    invoke-direct {p0}, Landroidx/media3/effect/SimpleGlFrameProcessor;->maybeTriggerWakeup()V

    throw v1

    :catchall_2
    move-exception v0

    .line 255
    monitor-exit p1

    throw v0
.end method

.method private static final queueInternal$lambda$10(Ljava/util/List;Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 5

    .line 247
    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 248
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/common/video/AsyncFrame;

    .line 249
    iget-object v3, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_0

    iget-object v3, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/video/SyncFenceWrapper;

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 250
    :goto_1
    iget-object v4, p2, Landroidx/media3/effect/SimpleGlFrameProcessor;->listener:Landroidx/media3/common/video/FrameProcessor$Listener;

    iget-object v2, v2, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    invoke-interface {v4, v2, v3}, Landroidx/media3/common/video/FrameProcessor$Listener;->onFrameProcessed(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static final queueInternal$lambda$7(Ljava/util/List;Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 5

    .line 186
    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 187
    iget-object v2, p1, Landroidx/media3/effect/SimpleGlFrameProcessor;->listener:Landroidx/media3/common/video/FrameProcessor$Listener;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/video/AsyncFrame;

    iget-object v3, v3, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroidx/media3/common/video/FrameProcessor$Listener;->onFrameProcessed(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static final queueInternal$lambda$8(Landroidx/media3/effect/SimpleGlFrameProcessor;Landroidx/media3/common/video/Frame;)V
    .locals 3

    .line 191
    iget-object p0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->listener:Landroidx/media3/common/video/FrameProcessor$Listener;

    .line 192
    new-instance v0, Landroidx/media3/common/VideoFrameProcessingException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Format "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Landroidx/media3/common/video/Frame;->getFormat()Landroidx/media3/common/Format;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is unsupported."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/String;)V

    .line 191
    invoke-interface {p0, v0}, Landroidx/media3/common/video/FrameProcessor$Listener;->onError(Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method

.method private static final queueInternal$lambda$9(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/List;)V
    .locals 0

    .line 214
    invoke-direct {p0, p1}, Landroidx/media3/effect/SimpleGlFrameProcessor;->queueInternal(Ljava/util/List;)V

    return-void
.end method

.method private static final signalEndOfStream$lambda$3(Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 2

    .line 144
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 147
    :try_start_0
    iget-boolean v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->hasPendingTask:Z

    if-nez v1, :cond_0

    .line 148
    iget-object p0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->output:Landroidx/media3/common/video/FrameWriter;

    invoke-interface {p0}, Landroidx/media3/common/video/FrameWriter;->signalEndOfStream()V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 150
    iput-boolean v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->endOfStreamSignaled:Z

    .line 152
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private final waitAndClose(Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 558
    :cond_0
    :try_start_0
    sget-object v0, Landroidx/media3/effect/SimpleGlFrameProcessor;->FENCE_TIMEOUT:Lj$/time/Duration;

    invoke-virtual {p1, v0}, Landroidx/media3/common/video/SyncFenceWrapper;->await(Lj$/time/Duration;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 560
    invoke-virtual {p1}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    return-void

    .line 558
    :cond_1
    :try_start_1
    const-string v0, "Fence timeout"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 560
    invoke-virtual {p1}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    throw v0
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 157
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->isReleased:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 158
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->internalExecutor:Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;

    new-instance v1, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda5;-><init>(Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    invoke-virtual {v0, v1}, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->execute(Ljava/lang/Runnable;)V

    .line 169
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->glExecutorService:Lcom/google/common/util/concurrent/ListeningExecutorService;

    invoke-interface {v0}, Lcom/google/common/util/concurrent/ListeningExecutorService;->shutdown()V

    :cond_0
    return-void
.end method

.method public queue(Ljava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/video/AsyncFrame;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "frames"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->isReleased:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    .line 127
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 128
    :try_start_0
    iget-boolean v1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->hasPendingTask:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 129
    iput-boolean v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->needsWakeup:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    .line 132
    :cond_0
    :try_start_1
    iput-boolean v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->hasPendingTask:Z

    .line 133
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 127
    monitor-exit v0

    .line 135
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->internalExecutor:Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;

    new-instance v1, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/effect/SimpleGlFrameProcessor;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->execute(Ljava/lang/Runnable;)V

    return v2

    :catchall_0
    move-exception p1

    .line 127
    monitor-exit v0

    throw p1

    .line 125
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Check failed."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public signalEndOfStream()V
    .locals 2

    .line 140
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->isReleased:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 143
    :cond_0
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor;->internalExecutor:Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;

    new-instance v1, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Landroidx/media3/effect/SimpleGlFrameProcessor$$ExternalSyntheticLambda7;-><init>(Landroidx/media3/effect/SimpleGlFrameProcessor;)V

    invoke-virtual {v0, v1}, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
