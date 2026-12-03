.class public final Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;
.super Ljava/lang/Object;
.source "SimpleGlFrameProcessor.kt"

# interfaces
.implements Landroidx/media3/common/video/FrameProcessor$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/SimpleGlFrameProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B/\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0014\u0008\u0002\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007\u00a2\u0006\u0004\u0008\n\u0010\u000bJ \u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;",
        "Landroidx/media3/common/video/FrameProcessor$Factory;",
        "context",
        "Landroid/content/Context;",
        "hardwareBufferJniWrapper",
        "Landroidx/media3/effect/HardwareBufferJniWrapper;",
        "overlaySettingsProvider",
        "Lkotlin/Function1;",
        "Landroidx/media3/common/video/HardwareBufferFrame;",
        "Landroidx/media3/common/OverlaySettings;",
        "<init>",
        "(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)V",
        "create",
        "Landroidx/media3/common/video/FrameProcessor;",
        "output",
        "Landroidx/media3/common/video/FrameWriter;",
        "listenerExecutor",
        "Ljava/util/concurrent/Executor;",
        "listener",
        "Landroidx/media3/common/video/FrameProcessor$Listener;",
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


# instance fields
.field private final context:Landroid/content/Context;

.field private final hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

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


# direct methods
.method public static synthetic $r8$lambda$3uBUU0xq06fdxRYg9PZ0fD312DY(Landroidx/media3/common/video/HardwareBufferFrame;)Landroidx/media3/effect/StaticOverlaySettings;
    .locals 0

    invoke-static {p0}, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;->_init_$lambda$0(Landroidx/media3/common/video/HardwareBufferFrame;)Landroidx/media3/effect/StaticOverlaySettings;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hardwareBufferJniWrapper"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;-><init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)V
    .locals 1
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
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hardwareBufferJniWrapper"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overlaySettingsProvider"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;->context:Landroid/content/Context;

    .line 79
    iput-object p2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 80
    iput-object p3, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;->overlaySettingsProvider:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    .line 80
    new-instance p3, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory$$ExternalSyntheticLambda0;

    invoke-direct {p3}, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory$$ExternalSyntheticLambda0;-><init>()V

    .line 76
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;-><init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final _init_$lambda$0(Landroidx/media3/common/video/HardwareBufferFrame;)Landroidx/media3/effect/StaticOverlaySettings;
    .locals 1

    const-string v0, "<unused var>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    new-instance p0, Landroidx/media3/effect/StaticOverlaySettings$Builder;

    invoke-direct {p0}, Landroidx/media3/effect/StaticOverlaySettings$Builder;-><init>()V

    invoke-virtual {p0}, Landroidx/media3/effect/StaticOverlaySettings$Builder;->build()Landroidx/media3/effect/StaticOverlaySettings;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public create(Landroidx/media3/common/video/FrameWriter;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)Landroidx/media3/common/video/FrameProcessor;
    .locals 9

    const-string v0, "output"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listenerExecutor"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    new-instance v1, Landroidx/media3/effect/SimpleGlFrameProcessor;

    .line 90
    iget-object v2, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;->context:Landroid/content/Context;

    .line 91
    iget-object v3, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;->hardwareBufferJniWrapper:Landroidx/media3/effect/HardwareBufferJniWrapper;

    .line 92
    iget-object v4, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;->overlaySettingsProvider:Lkotlin/jvm/functions/Function1;

    const/4 v8, 0x0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    .line 89
    invoke-direct/range {v1 .. v8}, Landroidx/media3/effect/SimpleGlFrameProcessor;-><init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;Landroidx/media3/common/video/FrameWriter;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v1, Landroidx/media3/common/video/FrameProcessor;

    return-object v1
.end method
