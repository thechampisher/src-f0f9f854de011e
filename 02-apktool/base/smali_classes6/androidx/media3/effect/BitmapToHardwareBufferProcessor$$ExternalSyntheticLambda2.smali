.class public final synthetic Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;


# instance fields
.field public final synthetic f$0:Landroidx/media3/effect/BitmapToHardwareBufferProcessor;

.field public final synthetic f$1:Landroid/hardware/HardwareBuffer;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/effect/BitmapToHardwareBufferProcessor;Landroid/hardware/HardwareBuffer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda2;->f$0:Landroidx/media3/effect/BitmapToHardwareBufferProcessor;

    iput-object p2, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda2;->f$1:Landroid/hardware/HardwareBuffer;

    return-void
.end method


# virtual methods
.method public final release(Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda2;->f$0:Landroidx/media3/effect/BitmapToHardwareBufferProcessor;

    iget-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda2;->f$1:Landroid/hardware/HardwareBuffer;

    invoke-virtual {v0, v1, p1}, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->lambda$process$0$androidx-media3-effect-BitmapToHardwareBufferProcessor(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method
