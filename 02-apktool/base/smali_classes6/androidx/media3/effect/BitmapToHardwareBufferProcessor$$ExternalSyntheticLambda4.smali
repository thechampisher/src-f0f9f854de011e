.class public final synthetic Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/effect/BitmapToHardwareBufferProcessor;

.field public final synthetic f$1:Landroidx/media3/common/video/SyncFenceWrapper;

.field public final synthetic f$2:Landroid/hardware/HardwareBuffer;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/effect/BitmapToHardwareBufferProcessor;Landroidx/media3/common/video/SyncFenceWrapper;Landroid/hardware/HardwareBuffer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda4;->f$0:Landroidx/media3/effect/BitmapToHardwareBufferProcessor;

    iput-object p2, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda4;->f$1:Landroidx/media3/common/video/SyncFenceWrapper;

    iput-object p3, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda4;->f$2:Landroid/hardware/HardwareBuffer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda4;->f$0:Landroidx/media3/effect/BitmapToHardwareBufferProcessor;

    iget-object v1, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda4;->f$1:Landroidx/media3/common/video/SyncFenceWrapper;

    iget-object v2, p0, Landroidx/media3/effect/BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda4;->f$2:Landroid/hardware/HardwareBuffer;

    invoke-virtual {v0, v1, v2}, Landroidx/media3/effect/BitmapToHardwareBufferProcessor;->lambda$releaseBuffer$3$androidx-media3-effect-BitmapToHardwareBufferProcessor(Landroidx/media3/common/video/SyncFenceWrapper;Landroid/hardware/HardwareBuffer;)V

    return-void
.end method
